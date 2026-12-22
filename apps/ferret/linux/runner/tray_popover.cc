#include "tray_popover.h"

#include <dlfcn.h>
#include <flutter_linux/flutter_linux.h>

#ifdef GDK_WINDOWING_X11
#include <gdk/gdkx.h>
#endif

static const int kMargin = 8;

// A press on the icon can take the focus, which closes the popover before the
// click arrives. That click must not open it again.
static const gint64 kSameClick = 400 * G_TIME_SPAN_MILLISECOND;

struct _TrayPopover {
  GtkWindow* window;
  int width;
  int height;
  int anchor_x;
  int anchor_y;
  gboolean on_layer;
  gboolean held_open;
  gint64 closed_at;
  GList* catchers;
  gboolean dragging;
  TrayPopoverVisible on_visible;
  gpointer user_data;
};

// gtk-layer-shell, loaded only when it is installed, so Ferret starts without
// it. The values are its GtkLayerShell enums.
enum { kLayerTop = 2, kLayerOverlay = 3 };
enum { kEdgeLeft, kEdgeRight, kEdgeTop, kEdgeBottom, kEdgeCount };
enum { kKeyboardExclusive = 1 };

struct LayerShell {
  gboolean (*is_supported)();
  void (*init_for_window)(GtkWindow*);
  void (*set_namespace)(GtkWindow*, const char*);
  void (*set_layer)(GtkWindow*, int);
  void (*set_monitor)(GtkWindow*, GdkMonitor*);
  void (*set_anchor)(GtkWindow*, int, gboolean);
  void (*set_margin)(GtkWindow*, int, int);
  void (*set_keyboard_mode)(GtkWindow*, int);
};

template <typename T>
static gboolean find(void* library, const char* name, T* function) {
  *function = reinterpret_cast<T>(dlsym(library, name));
  return *function != nullptr;
}

static const LayerShell* layer_shell() {
  static LayerShell shell = {};
  static gboolean looked = FALSE;
  static gboolean found = FALSE;
  if (looked) {
    return found ? &shell : nullptr;
  }

  looked = TRUE;
  void* library = dlopen("libgtk-layer-shell.so.0", RTLD_NOW | RTLD_LOCAL);
  if (library == nullptr) {
    return nullptr;
  }

  found =
      find(library, "gtk_layer_is_supported", &shell.is_supported) &&
      find(library, "gtk_layer_init_for_window", &shell.init_for_window) &&
      find(library, "gtk_layer_set_namespace", &shell.set_namespace) &&
      find(library, "gtk_layer_set_layer", &shell.set_layer) &&
      find(library, "gtk_layer_set_monitor", &shell.set_monitor) &&
      find(library, "gtk_layer_set_anchor", &shell.set_anchor) &&
      find(library, "gtk_layer_set_margin", &shell.set_margin) &&
      find(library, "gtk_layer_set_keyboard_mode", &shell.set_keyboard_mode);
  return found ? &shell : nullptr;
}

static gboolean is_x11() {
#ifdef GDK_WINDOWING_X11
  return GDK_IS_X11_DISPLAY(gdk_display_get_default());
#else
  return FALSE;
#endif
}

gboolean tray_popover_is_supported() {
  if (is_x11()) {
    return TRUE;
  }
  const LayerShell* shell = layer_shell();
  return shell != nullptr && shell->is_supported();
}

// The pointer is on the icon at a click, and unlike the panel's word for it,
// it is always there and in GTK's own scale.
static void place_on_x11(TrayPopover* self) {
  GdkDisplay* display = gdk_display_get_default();
  int x = 0;
  int y = 0;
  gdk_device_get_position(
      gdk_seat_get_pointer(gdk_display_get_default_seat(display)), nullptr, &x,
      &y);
  GdkMonitor* monitor = gdk_display_get_monitor_at_point(display, x, y);
  GdkRectangle screen;
  GdkRectangle work;
  gdk_monitor_get_geometry(monitor, &screen);
  gdk_monitor_get_workarea(monitor, &work);

  int left = x - self->width / 2;
  int top = work.y + work.height - self->height - kMargin;
  if (x < work.x) {
    left = work.x + kMargin;
    top = y - self->height / 2;
  } else if (x >= work.x + work.width) {
    left = work.x + work.width - self->width - kMargin;
    top = y - self->height / 2;
  } else if (y < screen.y + screen.height / 2) {
    top = work.y + kMargin;
  }

  left = CLAMP(left, work.x + kMargin,
               MAX(work.x + kMargin,
                   work.x + work.width - self->width - kMargin));
  top = CLAMP(top, work.y + kMargin,
              MAX(work.y + kMargin,
                  work.y + work.height - self->height - kMargin));
  gtk_window_move(self->window, left, top);
}

// The compositor keeps a layer clear of its panels. Without a place from the
// panel, the top right corner is where the trays of the compositors that say
// none (Sway, Hyprland) usually are.
static void place_on_layer(TrayPopover* self) {
  const LayerShell* shell = layer_shell();
  int horizontal = kEdgeRight;
  int vertical = kEdgeTop;
  int side = kMargin;

  GdkDisplay* display = gdk_display_get_default();
  if (self->anchor_x > 0 || self->anchor_y > 0) {
    GdkMonitor* monitor = gdk_display_get_monitor_at_point(
        display, self->anchor_x, self->anchor_y);
    GdkRectangle screen;
    gdk_monitor_get_geometry(monitor, &screen);
    int left = self->anchor_x - screen.x - self->width / 2;
    horizontal = kEdgeLeft;
    side = CLAMP(left, kMargin,
                 MAX(kMargin, screen.width - self->width - kMargin));
    if (self->anchor_y >= screen.y + screen.height / 2) {
      vertical = kEdgeBottom;
    }
    shell->set_monitor(self->window, monitor);
  }

  for (int edge = 0; edge < kEdgeCount; edge++) {
    shell->set_anchor(self->window, edge,
                      edge == horizontal || edge == vertical);
    shell->set_margin(self->window, edge, edge == horizontal ? side : kMargin);
  }
}

static void place(TrayPopover* self) {
  if (self->on_layer) {
    place_on_layer(self);
    return;
  }
  place_on_x11(self);
}

static void focus(TrayPopover* self) {
#ifdef GDK_WINDOWING_X11
  if (is_x11()) {
    // The click came over D-Bus, with no time a window manager would accept.
    GdkWindow* window = gtk_widget_get_window(GTK_WIDGET(self->window));
    gtk_window_present_with_time(self->window,
                                 gdk_x11_get_server_time(window));
    return;
  }
#endif
  gtk_window_present(self->window);
}

static gboolean on_click_elsewhere(GtkWidget* widget, GdkEvent* event,
                                   gpointer user_data) {
  TrayPopover* self = static_cast<TrayPopover*>(user_data);
  if (!self->held_open) {
    gtk_widget_hide(GTK_WIDGET(self->window));
  }
  return TRUE;
}

// A layer under the popover, over everything else but the panels, that is
// see-through and closes it at a click. On Wayland the keyboard can't tell:
// Sway takes it back at once from a layer that doesn't insist on it, and
// never moves it from one that does.
static void catch_clicks(TrayPopover* self) {
  const LayerShell* shell = layer_shell();
  GdkDisplay* display = gdk_display_get_default();
  int count = gdk_display_get_n_monitors(display);
  for (int index = 0; index < count; index++) {
    GtkWidget* catcher = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    GtkWindow* window = GTK_WINDOW(catcher);
    gtk_widget_set_app_paintable(catcher, TRUE);
    gtk_widget_add_events(catcher, GDK_BUTTON_PRESS_MASK | GDK_TOUCH_MASK);
    shell->init_for_window(window);
    shell->set_namespace(window, "ferret-popover-outside");
    shell->set_layer(window, kLayerTop);
    shell->set_monitor(window, gdk_display_get_monitor(display, index));
    for (int edge = 0; edge < kEdgeCount; edge++) {
      shell->set_anchor(window, edge, TRUE);
    }
    g_signal_connect(catcher, "button-press-event",
                     G_CALLBACK(on_click_elsewhere), self);
    g_signal_connect(catcher, "touch-event", G_CALLBACK(on_click_elsewhere),
                     self);
    gtk_widget_show(catcher);
    self->catchers = g_list_prepend(self->catchers, catcher);
  }
}

// Later: one of them may be handling the click that closed the popover.
static gboolean destroy_window(gpointer window) {
  gtk_widget_destroy(GTK_WIDGET(window));
  return G_SOURCE_REMOVE;
}

static void stop_catching(TrayPopover* self) {
  for (GList* item = self->catchers; item != nullptr; item = item->next) {
    g_signal_handlers_disconnect_by_data(item->data, self);
    gtk_widget_hide(GTK_WIDGET(item->data));
    g_idle_add(destroy_window, item->data);
  }
  g_clear_pointer(&self->catchers, g_list_free);
}

// On Wayland a window gets a new surface each time it shows, after the view
// in it looked for one. What draws the view, deep inside it, looks again when
// it is measured, which a window that never changes its size has no other
// reason for; without this it reopens empty.
static void measure_again(GtkWidget* widget, gpointer user_data) {
  gtk_widget_queue_resize(widget);
  if (GTK_IS_CONTAINER(widget)) {
    gtk_container_forall(GTK_CONTAINER(widget), measure_again, nullptr);
  }
}

static void on_map(GtkWidget* widget, gpointer user_data) {
  TrayPopover* self = static_cast<TrayPopover*>(user_data);
  if (is_x11()) {
    // Window managers may place a window as they map it.
    place(self);
    focus(self);
  } else {
    measure_again(widget, nullptr);
    stop_catching(self);
    catch_clicks(self);
  }
  self->on_visible(TRUE, self->user_data);
}

static void on_unmap(GtkWidget* widget, gpointer user_data) {
  TrayPopover* self = static_cast<TrayPopover*>(user_data);
  stop_catching(self);
  self->on_visible(FALSE, self->user_data);
}

// A drag out of the popover lands in the windows around it, which the
// see-through ones would keep it from.
static void on_drag_begin(GtkWidget* view, GdkDragContext* context,
                          gpointer user_data) {
  TrayPopover* self = static_cast<TrayPopover*>(user_data);
  self->dragging = TRUE;
  stop_catching(self);
}

static void on_drag_end(GtkWidget* view, GdkDragContext* context,
                        gpointer user_data) {
  TrayPopover* self = static_cast<TrayPopover*>(user_data);
  self->dragging = FALSE;
  if (self->on_layer && gtk_widget_get_mapped(view)) {
    stop_catching(self);
    catch_clicks(self);
  }
}

static gboolean on_focus_out(GtkWidget* widget, GdkEventFocus* event,
                             gpointer user_data) {
  TrayPopover* self = static_cast<TrayPopover*>(user_data);
  if (!self->held_open && !self->dragging &&
      gtk_widget_get_visible(widget)) {
    self->closed_at = g_get_monotonic_time();
    gtk_widget_hide(widget);
  }
  return FALSE;
}

// Alt+F4 hides it, ahead of Flutter, which would destroy the window.
static gboolean on_event(GtkWidget* widget, GdkEvent* event,
                         gpointer user_data) {
  if (event->type != GDK_DELETE) {
    return FALSE;
  }
  gtk_widget_hide(widget);
  return TRUE;
}

static void on_destroy(GtkWidget* widget, gpointer user_data) {
  TrayPopover* self = static_cast<TrayPopover*>(user_data);
  stop_catching(self);
  self->window = nullptr;
}

static void make_see_through(GtkWindow* window) {
  gtk_widget_set_app_paintable(GTK_WIDGET(window), TRUE);
  GtkWidget* view = gtk_bin_get_child(GTK_BIN(window));
  if (view != nullptr && FL_IS_VIEW(view)) {
    GdkRGBA clear = {0, 0, 0, 0};
    fl_view_set_background_color(FL_VIEW(view), &clear);
  }
}

TrayPopover* tray_popover_new(TrayPopoverVisible on_visible,
                              gpointer user_data) {
  TrayPopover* self = g_new0(TrayPopover, 1);
  self->on_visible = on_visible;
  self->user_data = user_data;
  self->closed_at = -kSameClick;
  return self;
}

gboolean tray_popover_adopt(TrayPopover* self, GtkWindow* window, int width,
                            int height) {
  if (self->window != nullptr || !GTK_IS_WINDOW(window) ||
      !tray_popover_is_supported()) {
    return FALSE;
  }

  self->window = window;
  self->width = width;
  self->height = height;
  gtk_window_set_decorated(window, FALSE);
  gtk_window_set_resizable(window, FALSE);
  gtk_widget_set_size_request(GTK_WIDGET(window), width, height);
  gtk_window_set_skip_taskbar_hint(window, TRUE);
  gtk_window_set_skip_pager_hint(window, TRUE);
  gtk_window_set_keep_above(window, TRUE);
  make_see_through(window);

  if (!is_x11()) {
    const LayerShell* shell = layer_shell();
    self->on_layer = TRUE;
    shell->init_for_window(window);
    shell->set_namespace(window, "ferret-popover");
    shell->set_layer(window, kLayerOverlay);
    shell->set_keyboard_mode(window, kKeyboardExclusive);
    // The library takes the layer's size from the window being laid out, which
    // may have happened already. Without one it asks for 0 by 0, and KDE
    // Plasma ends an app for that. The view sits this one out: it would wait
    // for a frame of that size, and nothing draws in it yet.
    GtkWidget* view = gtk_bin_get_child(GTK_BIN(window));
    if (view != nullptr) {
      gtk_widget_hide(view);
    }
    GtkAllocation area = {0, 0, width, height};
    gtk_widget_size_allocate(GTK_WIDGET(window), &area);
    if (view != nullptr) {
      gtk_widget_show(view);
    }
  }

  GtkWidget* content = gtk_bin_get_child(GTK_BIN(window));
  if (content != nullptr) {
    g_signal_connect(content, "drag-begin", G_CALLBACK(on_drag_begin), self);
    g_signal_connect(content, "drag-end", G_CALLBACK(on_drag_end), self);
  }
  g_signal_connect(window, "map", G_CALLBACK(on_map), self);
  g_signal_connect(window, "unmap", G_CALLBACK(on_unmap), self);
  g_signal_connect(window, "focus-out-event", G_CALLBACK(on_focus_out), self);
  g_signal_connect(window, "event", G_CALLBACK(on_event), self);
  g_signal_connect(window, "destroy", G_CALLBACK(on_destroy), self);
  // Flutter shows the window itself at its first frame.
  place(self);
  return TRUE;
}

static void let_go(TrayPopover* self) {
  GtkWidget* content = gtk_bin_get_child(GTK_BIN(self->window));
  if (content != nullptr) {
    g_signal_handlers_disconnect_by_data(content, self);
  }
  g_signal_handlers_disconnect_by_data(self->window, self);
}

void tray_popover_release(TrayPopover* self) {
  if (self->window == nullptr) {
    return;
  }
  tray_popover_hide(self);
  let_go(self);
  self->window = nullptr;
}

GtkWindow* tray_popover_window(TrayPopover* self) { return self->window; }

void tray_popover_set_anchor(TrayPopover* self, int x, int y) {
  self->anchor_x = x;
  self->anchor_y = y;
}

void tray_popover_on_icon_clicked(TrayPopover* self) {
  if (self->window == nullptr) {
    return;
  }
  if (gtk_widget_get_visible(GTK_WIDGET(self->window))) {
    tray_popover_hide(self);
    return;
  }
  if (g_get_monotonic_time() - self->closed_at < kSameClick) {
    return;
  }
  place(self);
  gtk_widget_show(GTK_WIDGET(self->window));
}

void tray_popover_hide(TrayPopover* self) {
  if (self->window != nullptr) {
    gtk_widget_hide(GTK_WIDGET(self->window));
  }
}

void tray_popover_set_held_open(TrayPopover* self, gboolean held_open) {
  self->held_open = held_open;
}

void tray_popover_free(TrayPopover* self) {
  if (self == nullptr) {
    return;
  }
  stop_catching(self);
  if (self->window != nullptr) {
    let_go(self);
  }
  g_free(self);
}
