#include "app_lifecycle.h"

struct _AppLifecycle {
  GtkWindow* main_window;
  GtkWindow* popover;
  gboolean popover_was_shown;
  FlBinaryMessenger* messenger;
  guint pending;
  gulong hooks[3];
};

static const char* const kHooked[] = {"window-state-event", "realize",
                                      "unrealize"};

static gboolean is_minimized(GtkWidget* window) {
  GdkWindow* surface = gtk_widget_get_window(window);
  return surface != nullptr &&
         (gdk_window_get_state(surface) & GDK_WINDOW_STATE_ICONIFIED) != 0;
}

static gboolean shows(AppLifecycle* self, GtkWindow* window) {
  GtkWidget* widget = GTK_WIDGET(window);
  if (is_minimized(widget)) {
    return FALSE;
  }
  if (window == self->main_window) {
    return gtk_widget_get_visible(widget);
  }
  if (window == self->popover) {
    return gtk_widget_get_visible(widget) || !self->popover_was_shown;
  }
  // A phone's window: Flutter realizes it before its first frame and only
  // then shows it, so waiting for it to be visible would wait forever.
  GtkWidget* child = gtk_bin_get_child(GTK_BIN(window));
  return child != nullptr && FL_IS_VIEW(child) &&
         gtk_widget_get_realized(widget);
}

static gboolean report(gpointer user_data) {
  AppLifecycle* self = static_cast<AppLifecycle*>(user_data);
  self->pending = 0;

  if (self->popover != nullptr &&
      gtk_widget_get_visible(GTK_WIDGET(self->popover))) {
    self->popover_was_shown = TRUE;
  }

  gboolean is_shown = FALSE;
  gboolean is_focused = FALSE;
  g_autoptr(GList) windows = gtk_window_list_toplevels();
  for (GList* item = windows; item != nullptr; item = item->next) {
    GtkWindow* window = GTK_WINDOW(item->data);
    if (!shows(self, window)) {
      continue;
    }
    is_shown = TRUE;
    is_focused = is_focused || gtk_window_is_active(window);
  }

  const char* state = "AppLifecycleState.hidden";
  if (is_focused) {
    state = "AppLifecycleState.resumed";
  } else if (is_shown) {
    state = "AppLifecycleState.inactive";
  }

  g_autoptr(FlStringCodec) codec = fl_string_codec_new();
  g_autoptr(FlValue) value = fl_value_new_string(state);
  g_autoptr(GBytes) message = fl_message_codec_encode_message(
      FL_MESSAGE_CODEC(codec), value, nullptr);
  fl_binary_messenger_send_on_channel(self->messenger, "flutter/lifecycle",
                                      message, nullptr, nullptr, nullptr);
  return G_SOURCE_REMOVE;
}

static gboolean on_any_window(GSignalInvocationHint* hint, guint count,
                              const GValue* values, gpointer user_data) {
  if (GTK_IS_WINDOW(g_value_get_object(&values[0]))) {
    app_lifecycle_update(static_cast<AppLifecycle*>(user_data));
  }
  return TRUE;
}

AppLifecycle* app_lifecycle_new(GtkWindow* main_window,
                                FlBinaryMessenger* messenger) {
  AppLifecycle* self = g_new0(AppLifecycle, 1);
  self->main_window = main_window;
  self->messenger = FL_BINARY_MESSENGER(g_object_ref(messenger));
  for (guint index = 0; index < G_N_ELEMENTS(kHooked); index++) {
    self->hooks[index] = g_signal_add_emission_hook(
        g_signal_lookup(kHooked[index], GTK_TYPE_WIDGET), 0, on_any_window,
        self, nullptr);
  }
  return self;
}

void app_lifecycle_set_popover(AppLifecycle* self, GtkWindow* popover) {
  self->popover = popover;
  self->popover_was_shown = FALSE;
  app_lifecycle_update(self);
}

// Later, so it comes after Flutter's own report of the same change.
void app_lifecycle_update(AppLifecycle* self) {
  if (self->pending == 0) {
    self->pending = g_idle_add_full(G_PRIORITY_HIGH, report, self, nullptr);
  }
}

void app_lifecycle_free(AppLifecycle* self) {
  if (self == nullptr) {
    return;
  }
  for (guint index = 0; index < G_N_ELEMENTS(kHooked); index++) {
    g_signal_remove_emission_hook(
        g_signal_lookup(kHooked[index], GTK_TYPE_WIDGET), self->hooks[index]);
  }
  if (self->pending != 0) {
    g_source_remove(self->pending);
  }
  g_clear_object(&self->messenger);
  g_free(self);
}
