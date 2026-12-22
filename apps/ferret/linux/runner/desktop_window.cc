#include "desktop_window.h"

#include "app_lifecycle.h"
#include "tray_popover.h"

#ifdef GDK_WINDOWING_X11
#include <gdk/gdkx.h>
#endif

static const char kChannel[] = "io.sofluffy.ferret/desktop";
static const char kGroup[] = "window";
static const int kDefaultWidth = 1100;
static const int kDefaultHeight = 720;

struct _DesktopWindow {
  GtkWindow* window;
  FlMethodChannel* channel;
  gboolean hide_on_close;
  gboolean started_hidden;
  gchar* state_path;
  gboolean popover_enabled;
  TrayPopover* popover;
  AppLifecycle* lifecycle;
  gulong focus_hooks[2];
};

static const char* const kFocusSignals[] = {"focus-in-event",
                                            "focus-out-event"};

static gchar* state_path() {
  const gchar* home = g_getenv("FERRET_HOME");
  if (home != nullptr && home[0] != '\0') {
    return g_build_filename(home, "window.ini", nullptr);
  }
  return g_build_filename(g_get_home_dir(), ".sofluffy", "ferret",
                          "window.ini", nullptr);
}

static gboolean is_x11() {
#ifdef GDK_WINDOWING_X11
  return GDK_IS_X11_DISPLAY(gdk_display_get_default());
#else
  return FALSE;
#endif
}

// A place saved on a monitor that is gone would open the window off screen.
static gboolean on_some_monitor(int x, int y) {
  GdkDisplay* display = gdk_display_get_default();
  int count = gdk_display_get_n_monitors(display);
  for (int index = 0; index < count; index++) {
    GdkRectangle area;
    gdk_monitor_get_geometry(gdk_display_get_monitor(display, index), &area);
    if (x + 40 >= area.x && x + 40 < area.x + area.width && y + 40 >= area.y &&
        y + 40 < area.y + area.height) {
      return TRUE;
    }
  }
  return FALSE;
}

static void restore(DesktopWindow* self) {
  int width = kDefaultWidth;
  int height = kDefaultHeight;
  g_autoptr(GKeyFile) file = g_key_file_new();
  if (!g_key_file_load_from_file(file, self->state_path, G_KEY_FILE_NONE,
                                 nullptr)) {
    gtk_window_set_default_size(self->window, width, height);
    return;
  }

  int saved_width = g_key_file_get_integer(file, kGroup, "width", nullptr);
  int saved_height = g_key_file_get_integer(file, kGroup, "height", nullptr);
  if (saved_width >= 360 && saved_height >= 400) {
    width = saved_width;
    height = saved_height;
  }
  gtk_window_set_default_size(self->window, width, height);

  // Wayland leaves placing windows to the compositor.
  if (is_x11() && g_key_file_has_key(file, kGroup, "x", nullptr)) {
    int x = g_key_file_get_integer(file, kGroup, "x", nullptr);
    int y = g_key_file_get_integer(file, kGroup, "y", nullptr);
    if (on_some_monitor(x, y)) {
      gtk_window_move(self->window, x, y);
    }
  }

  if (g_key_file_get_boolean(file, kGroup, "maximized", nullptr)) {
    gtk_window_maximize(self->window);
  }
}

static void save(DesktopWindow* self) {
  if (self->window == nullptr ||
      !gtk_widget_get_visible(GTK_WIDGET(self->window))) {
    return;
  }

  g_autoptr(GKeyFile) file = g_key_file_new();
  gboolean maximized = gtk_window_is_maximized(self->window);
  g_key_file_set_boolean(file, kGroup, "maximized", maximized);
  if (!maximized) {
    int width = 0;
    int height = 0;
    gtk_window_get_size(self->window, &width, &height);
    g_key_file_set_integer(file, kGroup, "width", width);
    g_key_file_set_integer(file, kGroup, "height", height);
    if (is_x11()) {
      int x = 0;
      int y = 0;
      gtk_window_get_position(self->window, &x, &y);
      g_key_file_set_integer(file, kGroup, "x", x);
      g_key_file_set_integer(file, kGroup, "y", y);
    }
  }

  g_autofree gchar* directory = g_path_get_dirname(self->state_path);
  g_mkdir_with_parents(directory, 0700);
  g_key_file_save_to_file(file, self->state_path, nullptr);
}

static void show(DesktopWindow* self) {
  gtk_widget_show(GTK_WIDGET(self->window));
  gtk_window_present(self->window);
}

static void hide(DesktopWindow* self) {
  save(self);
  gtk_widget_hide(GTK_WIDGET(self->window));
}

static gboolean on_delete(GtkWidget* widget, GdkEvent* event,
                          gpointer user_data) {
  DesktopWindow* self = static_cast<DesktopWindow*>(user_data);
  if (!self->hide_on_close) {
    save(self);
    return FALSE;
  }

  hide(self);
  if (self->channel != nullptr) {
    fl_method_channel_invoke_method(self->channel, "window.closedToTray",
                                    nullptr, nullptr, nullptr, nullptr);
  }
  return TRUE;
}

static void toggle(DesktopWindow* self) {
  if (gtk_widget_get_visible(GTK_WIDGET(self->window)) &&
      gtk_window_is_active(self->window)) {
    hide(self);
    return;
  }
  show(self);
}

static void on_popover_visible(gboolean visible, gpointer user_data) {
  DesktopWindow* self = static_cast<DesktopWindow*>(user_data);
  app_lifecycle_update(self->lifecycle);
  g_autoptr(FlValue) args = fl_value_new_map();
  fl_value_set_string_take(args, "value", fl_value_new_bool(visible));
  fl_method_channel_invoke_method(self->channel, "popover.visible", args,
                                  nullptr, nullptr, nullptr);
}

// Flutter's Linux side never says which window has the keyboard, so Dart is
// told here, for every window Ferret has.
static gboolean on_any_focus(GSignalInvocationHint* hint, guint count,
                             const GValue* values, gpointer user_data) {
  DesktopWindow* self = static_cast<DesktopWindow*>(user_data);
  gpointer widget = g_value_get_object(&values[0]);
  if (!GTK_IS_WINDOW(widget)) {
    return TRUE;
  }
  GtkWidget* view = gtk_bin_get_child(GTK_BIN(widget));
  if (view == nullptr || !FL_IS_VIEW(view)) {
    return TRUE;
  }

  GdkEvent* event = static_cast<GdkEvent*>(g_value_get_boxed(&values[1]));
  g_autoptr(FlValue) args = fl_value_new_map();
  fl_value_set_string_take(args, "view",
                           fl_value_new_int(fl_view_get_id(FL_VIEW(view))));
  fl_value_set_string_take(args, "value",
                           fl_value_new_bool(event->focus_change.in != 0));
  fl_method_channel_invoke_method(self->channel, "view.focus", args, nullptr,
                                  nullptr, nullptr);
  return TRUE;
}

static FlValue* lookup(FlValue* args, const char* key, FlValueType type) {
  if (args == nullptr || fl_value_get_type(args) != FL_VALUE_TYPE_MAP) {
    return nullptr;
  }
  FlValue* value = fl_value_lookup_string(args, key);
  if (value == nullptr || fl_value_get_type(value) != type) {
    return nullptr;
  }
  return value;
}

static gboolean bool_of(FlValue* args, const char* key) {
  FlValue* value = lookup(args, key, FL_VALUE_TYPE_BOOL);
  return value != nullptr && fl_value_get_bool(value);
}

static int64_t int_of(FlValue* args, const char* key) {
  FlValue* value = lookup(args, key, FL_VALUE_TYPE_INT);
  return value != nullptr ? fl_value_get_int(value) : 0;
}

static void on_tray_click(DesktopWindow* self, FlValue* args) {
  if (!self->popover_enabled || !tray_popover_is_supported()) {
    toggle(self);
    return;
  }

  tray_popover_set_anchor(self->popover, int_of(args, "x"), int_of(args, "y"));
  if (tray_popover_window(self->popover) == nullptr) {
    fl_method_channel_invoke_method(self->channel, "popover.wanted", nullptr,
                                    nullptr, nullptr, nullptr);
    return;
  }
  tray_popover_on_icon_clicked(self->popover);
}

static gboolean adopt_popover(DesktopWindow* self, FlValue* args) {
  GtkWindow* window = reinterpret_cast<GtkWindow*>(int_of(args, "handle"));
  if (window == nullptr ||
      !tray_popover_adopt(self->popover, window, int_of(args, "width"),
                          int_of(args, "height"))) {
    return FALSE;
  }
  app_lifecycle_set_popover(self->lifecycle, window);
  return TRUE;
}

static void on_destroy(GtkWidget* widget, gpointer user_data) {
  DesktopWindow* self = static_cast<DesktopWindow*>(user_data);
  self->window = nullptr;
}

static void on_call(FlMethodChannel* channel, FlMethodCall* call,
                    gpointer user_data) {
  DesktopWindow* self = static_cast<DesktopWindow*>(user_data);
  const gchar* method = fl_method_call_get_name(call);
  if (self->window == nullptr) {
    fl_method_call_respond_success(call, nullptr, nullptr);
    return;
  }

  FlValue* args = fl_method_call_get_args(call);
  g_autoptr(FlValue) result = nullptr;

  if (g_strcmp0(method, "window.setHideOnClose") == 0) {
    self->hide_on_close = bool_of(args, "value");
  } else if (g_strcmp0(method, "window.show") == 0) {
    show(self);
  } else if (g_strcmp0(method, "window.hide") == 0) {
    hide(self);
  } else if (g_strcmp0(method, "window.toggle") == 0) {
    toggle(self);
  } else if (g_strcmp0(method, "tray.click") == 0) {
    on_tray_click(self, args);
  } else if (g_strcmp0(method, "popover.setEnabled") == 0) {
    self->popover_enabled = bool_of(args, "value");
    if (!self->popover_enabled) {
      tray_popover_release(self->popover);
    }
  } else if (g_strcmp0(method, "popover.adopt") == 0) {
    result = fl_value_new_bool(adopt_popover(self, args));
  } else if (g_strcmp0(method, "popover.hide") == 0) {
    tray_popover_hide(self->popover);
  } else if (g_strcmp0(method, "popover.setHeldOpen") == 0) {
    tray_popover_set_held_open(self->popover, bool_of(args, "value"));
  } else if (g_strcmp0(method, "window.quit") == 0) {
    save(self);
    g_application_quit(g_application_get_default());
  } else if (g_strcmp0(method, "window.startedHidden") == 0) {
    result = fl_value_new_bool(self->started_hidden);
  } else {
    fl_method_call_respond_not_implemented(call, nullptr);
    return;
  }

  fl_method_call_respond_success(call, result, nullptr);
}

DesktopWindow* desktop_window_new(GtkWindow* window, gboolean started_hidden) {
  DesktopWindow* self = g_new0(DesktopWindow, 1);
  self->window = window;
  self->started_hidden = started_hidden;
  self->state_path = state_path();
  self->popover = tray_popover_new(on_popover_visible, self);
  restore(self);
  g_signal_connect(window, "delete-event", G_CALLBACK(on_delete), self);
  g_signal_connect(window, "destroy", G_CALLBACK(on_destroy), self);
  return self;
}

void desktop_window_attach(DesktopWindow* self, FlView* view) {
  FlEngine* engine = fl_view_get_engine(view);
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  self->channel = fl_method_channel_new(
      fl_engine_get_binary_messenger(engine), kChannel, FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(self->channel, on_call, self,
                                            nullptr);
  self->lifecycle = app_lifecycle_new(self->window,
                                      fl_engine_get_binary_messenger(engine));
  for (guint index = 0; index < G_N_ELEMENTS(kFocusSignals); index++) {
    self->focus_hooks[index] = g_signal_add_emission_hook(
        g_signal_lookup(kFocusSignals[index], GTK_TYPE_WIDGET), 0,
        on_any_focus, self, nullptr);
  }
}

gboolean desktop_window_shows_at_start(DesktopWindow* self) {
  return !self->started_hidden;
}

void desktop_window_free(DesktopWindow* self) {
  if (self == nullptr) {
    return;
  }
  save(self);
  if (self->window != nullptr) {
    g_signal_handlers_disconnect_by_data(self->window, self);
  }
  for (guint index = 0; index < G_N_ELEMENTS(kFocusSignals); index++) {
    if (self->focus_hooks[index] != 0) {
      g_signal_remove_emission_hook(
          g_signal_lookup(kFocusSignals[index], GTK_TYPE_WIDGET),
          self->focus_hooks[index]);
    }
  }
  g_clear_pointer(&self->popover, tray_popover_free);
  g_clear_pointer(&self->lifecycle, app_lifecycle_free);
  g_clear_object(&self->channel);
  g_free(self->state_path);
  g_free(self);
}
