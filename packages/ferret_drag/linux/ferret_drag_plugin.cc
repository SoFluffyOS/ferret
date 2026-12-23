#include "include/ferret_drag/ferret_drag_plugin.h"

#include <flutter_linux/flutter_linux.h>
#include <gio/gio.h>
#include <glib/gstdio.h>
#include <gtk/gtk.h>

#include <cstring>
#include <initializer_list>

#define FERRET_DRAG_PLUGIN(obj)                                     \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), ferret_drag_plugin_get_type(), \
                              FerretDragPlugin))

// The dragged picture's longest side, and the widest dragged text.
static constexpr int kPictureSide = 72;
static constexpr int kTextChars = 40;

static constexpr char kPortalTarget[] = "application/vnd.portal.filetransfer";
static constexpr char kUriTarget[] = "text/uri-list";
static constexpr char kNetscapeTarget[] = "_NETSCAPE_URL";
static constexpr char kMozillaTarget[] = "text/x-moz-url";
static constexpr char kPngTarget[] = "image/png";

enum SourceInfo { kSourceUris, kSourceText, kSourceNetscape, kSourceMozilla };

// What is dragged out. Kept by reference count: another app may still read
// it after the drag ended.
struct Source {
  GStrv uris;
  gchar* text;
  gboolean is_link;
  // Files that aren't here yet, by the ids Dart fetches them by.
  GStrv promised;
  guint asked;
  guint answered;
  GPtrArray* fetched;
  FlMethodChannel* channel;
};

struct _FerretDragPlugin {
  GObject parent_instance;
  FlMethodChannel* channel;
  gulong press_hook;
  gulong release_hook;
  // The press under way, which a drag out starts from.
  GdkEvent* press;
  // What this app is dragging, while it is.
  Source* source;
};

G_DEFINE_TYPE(FerretDragPlugin, ferret_drag_plugin, g_object_get_type())

// Drags over one view.
struct Target {
  FerretDragPlugin* plugin;
  GtkWidget* view;
  GdkDragContext* context;
  // What a drop is read as; the preview may read something else.
  GdkAtom format;
  const char* content;
  gboolean previewing;
  gboolean entered;
  gboolean dropping;
  // Whether a drop where the pointer is now would be taken; Dart says so as
  // the pointer moves over its targets.
  gboolean allowed;
  guint leaving;
  int x;
  int y;
  guint time;
};

static void source_clear(gpointer data) {
  Source* source = static_cast<Source*>(data);
  g_strfreev(source->uris);
  g_free(source->text);
  g_strfreev(source->promised);
  g_clear_pointer(&source->fetched, g_ptr_array_unref);
  g_clear_object(&source->channel);
}

static void source_unref(Source* source) {
  g_rc_box_release_full(source, source_clear);
}

// Drops in.

static void send(Target* self, const char* method, FlValue* arguments) {
  g_autoptr(FlValue) owned = arguments;
  fl_value_set_string_take(
      owned, "view",
      fl_value_new_int(fl_view_get_id(FL_VIEW(self->view))));
  fl_value_set_string_take(owned, "x", fl_value_new_float(self->x));
  fl_value_set_string_take(owned, "y", fl_value_new_float(self->y));
  fl_method_channel_invoke_method(self->plugin->channel, method, owned,
                                  nullptr, nullptr, nullptr);
}

static void send_entered(Target* self, int count) {
  self->entered = TRUE;
  FlValue* arguments = fl_value_new_map();
  fl_value_set_string_take(arguments, "count", fl_value_new_int(count));
  fl_value_set_string_take(arguments, "content",
                           fl_value_new_string(self->content));
  fl_value_set_string_take(
      arguments, "fromApp",
      fl_value_new_bool(self->plugin->source != nullptr));
  send(self, "entered", arguments);
}

static void send_text(Target* self, const gchar* text, gboolean is_link) {
  FlValue* arguments = fl_value_new_map();
  fl_value_set_string_take(arguments, "text", fl_value_new_string(text));
  fl_value_set_string_take(arguments, "isLink", fl_value_new_bool(is_link));
  send(self, "text", arguments);
}

static gboolean send_files(Target* self, const gchar* const* paths) {
  if (paths == nullptr || paths[0] == nullptr) {
    return FALSE;
  }
  FlValue* list = fl_value_new_list();
  for (int index = 0; paths[index] != nullptr; index++) {
    fl_value_append_take(list, fl_value_new_string(paths[index]));
  }
  FlValue* arguments = fl_value_new_map();
  fl_value_set_string_take(arguments, "paths", list);
  send(self, "files", arguments);
  return TRUE;
}

// Back to rest; tells Dart unless something was dropped.
static void finish(Target* self, gboolean is_dropped) {
  if (self->entered && !is_dropped) {
    send(self, "exited", fl_value_new_map());
  }
  if (self->leaving != 0) {
    g_source_remove(self->leaving);
    self->leaving = 0;
  }
  self->previewing = FALSE;
  self->entered = FALSE;
  self->dropping = FALSE;
  self->format = GDK_NONE;
  g_clear_object(&self->context);
}

static void end_drop(Target* self, gboolean is_dropped) {
  gtk_drag_finish(self->context, is_dropped, FALSE, self->time);
  finish(self, is_dropped);
}

static gboolean is_web_link(const gchar* uri) {
  return g_ascii_strncasecmp(uri, "http://", 7) == 0 ||
         g_ascii_strncasecmp(uri, "https://", 8) == 0;
}

// Local paths, also of files the file manager reaches over the network.
static GStrv paths_of(const gchar* const* uris) {
  GPtrArray* paths = g_ptr_array_new();
  for (int index = 0; uris != nullptr && uris[index] != nullptr; index++) {
    g_autoptr(GFile) file = g_file_new_for_uri(uris[index]);
    gchar* path = g_file_get_path(file);
    if (path != nullptr) {
      g_ptr_array_add(paths, path);
    }
  }
  g_ptr_array_add(paths, nullptr);
  return reinterpret_cast<GStrv>(g_ptr_array_free(paths, FALSE));
}

static gboolean offers(GdkDragContext* context, GdkAtom format) {
  return g_list_find(gdk_drag_context_list_targets(context),
                     GDK_ATOM_TO_POINTER(format)) != nullptr;
}

static GdkAtom text_format(GdkDragContext* context) {
  g_autoptr(GtkTargetList) texts = gtk_target_list_new(nullptr, 0);
  gtk_target_list_add_text_targets(texts, 0);
  for (GList* item = gdk_drag_context_list_targets(context); item != nullptr;
       item = item->next) {
    GdkAtom format = GDK_POINTER_TO_ATOM(item->data);
    if (gtk_target_list_find(texts, format, nullptr)) {
      return format;
    }
  }
  return GDK_NONE;
}

// Files win, since a file drag also carries its name as text; then a link,
// then text, then a picture. The portal comes first: only it hands files
// over to and from sandboxed apps.
static void choose_format(Target* self) {
  GdkDragContext* context = self->context;
  self->content = "files";
  for (const char* name : {kPortalTarget, kUriTarget}) {
    self->format = gdk_atom_intern_static_string(name);
    if (offers(context, self->format)) {
      return;
    }
  }

  self->content = "link";
  for (const char* name : {kNetscapeTarget, kMozillaTarget}) {
    self->format = gdk_atom_intern_static_string(name);
    if (offers(context, self->format)) {
      return;
    }
  }

  self->content = "text";
  self->format = text_format(context);
  if (self->format != GDK_NONE) {
    return;
  }

  self->content = "files";
  self->format = gdk_atom_intern_static_string(kPngTarget);
  if (!offers(context, self->format)) {
    self->format = GDK_NONE;
  }
}

static void enter(Target* self, GdkDragContext* context) {
  self->context = GDK_DRAG_CONTEXT(g_object_ref(context));
  Source* source = self->plugin->source;
  // A drag out of the app itself lands only where Dart says yes.
  self->allowed = source == nullptr;
  choose_format(self);
  if (self->format == GDK_NONE) {
    return;
  }

  // Asking a drag of our own what it holds would fetch it.
  if (source != nullptr) {
    int count = 1;
    if (source->uris != nullptr) {
      count = static_cast<int>(g_strv_length(source->uris));
    } else if (source->promised != nullptr) {
      count = static_cast<int>(g_strv_length(source->promised));
    } else {
      self->content = source->is_link ? "link" : "text";
    }
    send_entered(self, count);
    return;
  }

  // Only the list says how many files there are, or that it is a link.
  GdkAtom uris = gdk_atom_intern_static_string(kUriTarget);
  if (offers(context, uris)) {
    self->previewing = TRUE;
    gtk_drag_get_data(self->view, context, uris, self->time);
    return;
  }
  send_entered(self, strcmp(self->content, "files") == 0 ? 0 : 1);
}

static void answer(Target* self) {
  if (self->context == nullptr) {
    return;
  }
  int action = 0;
  if (self->format != GDK_NONE && self->allowed) {
    GdkDragAction offered = gdk_drag_context_get_actions(self->context);
    action = (offered & GDK_ACTION_COPY) != 0 ? GDK_ACTION_COPY
                                              : offered & GDK_ACTION_LINK;
  }
  gdk_drag_status(self->context, static_cast<GdkDragAction>(action),
                  self->time);
}

static gboolean on_motion(GtkWidget* view, GdkDragContext* context, gint x,
                          gint y, guint time, gpointer user_data) {
  Target* self = static_cast<Target*>(user_data);
  if (self->dropping) {
    return TRUE;
  }
  if (self->context != context || self->leaving != 0) {
    finish(self, FALSE);
  }

  self->x = x;
  self->y = y;
  self->time = time;
  if (self->context == nullptr) {
    enter(self, context);
  } else if (self->entered) {
    send(self, "moved", fl_value_new_map());
  }
  answer(self);
  return TRUE;
}

static gboolean on_left(gpointer user_data) {
  Target* self = static_cast<Target*>(user_data);
  self->leaving = 0;
  finish(self, FALSE);
  return G_SOURCE_REMOVE;
}

// GTK says a drag left right before it says it dropped, so leaving waits.
static void on_leave(GtkWidget* view, GdkDragContext* context, guint time,
                     gpointer user_data) {
  Target* self = static_cast<Target*>(user_data);
  if (self->context != nullptr && !self->dropping && self->leaving == 0) {
    self->leaving = g_idle_add(on_left, self);
  }
}

static gboolean on_drop(GtkWidget* view, GdkDragContext* context, gint x,
                        gint y, guint time, gpointer user_data) {
  Target* self = static_cast<Target*>(user_data);
  if (self->leaving != 0) {
    g_source_remove(self->leaving);
    self->leaving = 0;
  }
  if (self->context != context) {
    return FALSE;
  }
  self->x = x;
  self->y = y;
  self->time = time;
  if (self->format == GDK_NONE || !self->allowed) {
    end_drop(self, FALSE);
    return TRUE;
  }

  self->dropping = TRUE;
  GdkAtom uris = gdk_atom_intern_static_string(kUriTarget);
  if (!self->previewing || self->format != uris) {
    gtk_drag_get_data(view, context, self->format, time);
  }
  return TRUE;
}

static void on_portal_files(GObject* bus, GAsyncResult* result,
                            gpointer user_data) {
  g_autoptr(GtkWidget) view = GTK_WIDGET(user_data);
  Target* self = static_cast<Target*>(
      g_object_get_data(G_OBJECT(view), "ferret-drag-target"));
  g_autoptr(GVariant) reply =
      g_dbus_connection_call_finish(G_DBUS_CONNECTION(bus), result, nullptr);
  if (self == nullptr || !self->dropping) {
    return;
  }

  if (reply != nullptr) {
    g_autofree const gchar** paths = nullptr;
    g_variant_get(reply, "(^a&s)", &paths);
    if (send_files(self, paths)) {
      end_drop(self, TRUE);
      return;
    }
  }

  // Without a portal that knows the files, the plain list may do.
  self->format = gdk_atom_intern_static_string(kUriTarget);
  if (!offers(self->context, self->format)) {
    end_drop(self, FALSE);
    return;
  }
  gtk_drag_get_data(view, self->context, self->format, self->time);
}

static void ask_portal(Target* self, GtkSelectionData* data) {
  g_autofree gchar* key = g_strndup(
      reinterpret_cast<const gchar*>(gtk_selection_data_get_data(data)),
      static_cast<gsize>(MAX(gtk_selection_data_get_length(data), 0)));
  g_autoptr(GDBusConnection) bus =
      g_bus_get_sync(G_BUS_TYPE_SESSION, nullptr, nullptr);
  if (bus == nullptr || !g_utf8_validate(key, -1, nullptr)) {
    end_drop(self, FALSE);
    return;
  }
  GVariantBuilder options;
  g_variant_builder_init(&options, G_VARIANT_TYPE_VARDICT);
  g_dbus_connection_call(
      bus, "org.freedesktop.portal.Documents",
      "/org/freedesktop/portal/documents",
      "org.freedesktop.portal.FileTransfer", "RetrieveFiles",
      g_variant_new("(sa{sv})", key, &options), G_VARIANT_TYPE("(as)"),
      G_DBUS_CALL_FLAGS_NONE, 5000, nullptr, on_portal_files,
      g_object_ref(self->view));
}

// The address in a browser's own formats: its first line, before the title.
static gchar* link_of(GtkSelectionData* data) {
  const guchar* bytes = gtk_selection_data_get_data(data);
  gint length = gtk_selection_data_get_length(data);
  if (bytes == nullptr || length <= 0) {
    return nullptr;
  }

  g_autofree gchar* text = nullptr;
  if (gtk_selection_data_get_target(data) ==
      gdk_atom_intern_static_string(kMozillaTarget)) {
    text = g_convert(reinterpret_cast<const gchar*>(bytes), length, "UTF-8",
                     "UTF-16LE", nullptr, nullptr, nullptr);
  } else {
    text = g_strndup(reinterpret_cast<const gchar*>(bytes),
                     static_cast<gsize>(length));
  }
  if (text == nullptr || !g_utf8_validate(text, -1, nullptr)) {
    return nullptr;
  }
  return g_strndup(text, strcspn(text, "\r\n"));
}

// A picture dragged as data only, written out so it goes on like a file.
static gboolean send_picture(Target* self, GtkSelectionData* data) {
  gint length = gtk_selection_data_get_length(data);
  if (length <= 0) {
    return FALSE;
  }
  // A folder of its own: one shared under /tmp would belong to whichever
  // user of this computer dropped a picture first.
  g_autofree gchar* folder = g_dir_make_tmp("ferret-drops-XXXXXX", nullptr);
  if (folder == nullptr) {
    return FALSE;
  }
  g_autofree gchar* path = g_build_filename(folder, "Image.png", nullptr);
  if (!g_file_set_contents(
          path,
          reinterpret_cast<const gchar*>(gtk_selection_data_get_data(data)),
          length, nullptr)) {
    g_unlink(path);
    g_rmdir(folder);
    return FALSE;
  }
  const gchar* paths[] = {path, nullptr};
  return send_files(self, paths);
}

static void take(Target* self, GtkSelectionData* data) {
  GdkAtom format = gtk_selection_data_get_target(data);
  if (format == gdk_atom_intern_static_string(kPortalTarget)) {
    ask_portal(self, data);
    return;
  }

  if (format == gdk_atom_intern_static_string(kUriTarget)) {
    g_auto(GStrv) uris = gtk_selection_data_get_uris(data);
    if (uris != nullptr && uris[0] != nullptr && is_web_link(uris[0])) {
      send_text(self, uris[0], TRUE);
      end_drop(self, TRUE);
      return;
    }
    g_auto(GStrv) paths = paths_of(uris);
    end_drop(self, send_files(self, paths));
    return;
  }

  if (format == gdk_atom_intern_static_string(kPngTarget)) {
    end_drop(self, send_picture(self, data));
    return;
  }

  gboolean is_link = strcmp(self->content, "link") == 0;
  g_autofree gchar* text = nullptr;
  if (is_link) {
    text = link_of(data);
  } else {
    text = reinterpret_cast<gchar*>(gtk_selection_data_get_text(data));
  }
  if (text == nullptr || *text == '\0') {
    end_drop(self, FALSE);
    return;
  }
  send_text(self, text, is_link);
  end_drop(self, TRUE);
}

static void on_data(GtkWidget* view, GdkDragContext* context, gint x, gint y,
                    GtkSelectionData* data, guint info, guint time,
                    gpointer user_data) {
  Target* self = static_cast<Target*>(user_data);
  if (self->context != context) {
    return;
  }
  if (self->dropping && gtk_selection_data_get_target(data) == self->format) {
    take(self, data);
    return;
  }
  if (!self->previewing) {
    return;
  }

  self->previewing = FALSE;
  g_auto(GStrv) uris = gtk_selection_data_get_uris(data);
  int count = uris == nullptr ? 0 : static_cast<int>(g_strv_length(uris));
  if (count > 0 && is_web_link(uris[0])) {
    self->content = "link";
    self->format = gdk_atom_intern_static_string(kUriTarget);
    count = 1;
  }
  if (!self->dropping) {
    send_entered(self, count);
  }
}

static void target_free(gpointer data) {
  Target* self = static_cast<Target*>(data);
  if (self->leaving != 0) {
    g_source_remove(self->leaving);
  }
  g_clear_object(&self->context);
  g_object_unref(self->plugin);
  g_free(self);
}

static GtkWidget* find_view(GtkWidget* widget, int64_t id) {
  if (FL_IS_VIEW(widget)) {
    return fl_view_get_id(FL_VIEW(widget)) == id ? widget : nullptr;
  }
  if (!GTK_IS_CONTAINER(widget)) {
    return nullptr;
  }
  g_autoptr(GList) children =
      gtk_container_get_children(GTK_CONTAINER(widget));
  for (GList* item = children; item != nullptr; item = item->next) {
    GtkWidget* found = find_view(GTK_WIDGET(item->data), id);
    if (found != nullptr) {
      return found;
    }
  }
  return nullptr;
}

static GtkWidget* view_of(int64_t id) {
  g_autoptr(GList) windows = gtk_window_list_toplevels();
  for (GList* item = windows; item != nullptr; item = item->next) {
    GtkWidget* found = find_view(GTK_WIDGET(item->data), id);
    if (found != nullptr) {
      return found;
    }
  }
  return nullptr;
}

static void watch(FerretDragPlugin* plugin, int64_t id) {
  GtkWidget* view = view_of(id);
  if (view == nullptr ||
      g_object_get_data(G_OBJECT(view), "ferret-drag-target") != nullptr) {
    return;
  }

  Target* self = g_new0(Target, 1);
  self->plugin = FERRET_DRAG_PLUGIN(g_object_ref(plugin));
  self->view = view;
  g_object_set_data_full(G_OBJECT(view), "ferret-drag-target", self,
                         target_free);
  gtk_drag_dest_set(view, static_cast<GtkDestDefaults>(0), nullptr, 0,
                    static_cast<GdkDragAction>(GDK_ACTION_COPY |
                                               GDK_ACTION_LINK));
  gtk_drag_dest_set_track_motion(view, TRUE);
  g_signal_connect(view, "drag-motion", G_CALLBACK(on_motion), self);
  g_signal_connect(view, "drag-leave", G_CALLBACK(on_leave), self);
  g_signal_connect(view, "drag-drop", G_CALLBACK(on_drop), self);
  g_signal_connect(view, "drag-data-received", G_CALLBACK(on_data), self);
}

// Drags out.

static gboolean on_press(GSignalInvocationHint* hint, guint count,
                         const GValue* values, gpointer user_data) {
  FerretDragPlugin* self = FERRET_DRAG_PLUGIN(user_data);
  auto* event = static_cast<GdkEvent*>(g_value_get_boxed(&values[1]));
  if (event->type == GDK_BUTTON_PRESS && event->button.button == 1) {
    g_clear_pointer(&self->press, gdk_event_free);
    self->press = gdk_event_copy(event);
  }
  return TRUE;
}

static gboolean on_release(GSignalInvocationHint* hint, guint count,
                           const GValue* values, gpointer user_data) {
  FerretDragPlugin* self = FERRET_DRAG_PLUGIN(user_data);
  auto* event = static_cast<GdkEvent*>(g_value_get_boxed(&values[1]));
  if (event->button.button == 1) {
    g_clear_pointer(&self->press, gdk_event_free);
  }
  return TRUE;
}

static void on_fetched(GObject* channel, GAsyncResult* result,
                       gpointer user_data) {
  Source* source = static_cast<Source*>(user_data);
  g_autoptr(FlMethodResponse) response = fl_method_channel_invoke_method_finish(
      FL_METHOD_CHANNEL(channel), result, nullptr);
  FlValue* path = nullptr;
  if (response != nullptr) {
    path = fl_method_response_get_result(response, nullptr);
  }
  if (path != nullptr && fl_value_get_type(path) == FL_VALUE_TYPE_STRING) {
    gchar* uri = g_filename_to_uri(fl_value_get_string(path), nullptr, nullptr);
    if (uri != nullptr) {
      g_ptr_array_add(source->fetched, uri);
    }
  }
  source->answered++;
  source_unref(source);
}

// The app that asked waits for the files, while this one goes on.
static void fetch_promised(Source* source) {
  guint count = g_strv_length(source->promised);
  for (; source->asked < count; source->asked++) {
    g_autoptr(FlValue) arguments = fl_value_new_map();
    fl_value_set_string_take(
        arguments, "id",
        fl_value_new_string(source->promised[source->asked]));
    fl_method_channel_invoke_method(source->channel, "fetch", arguments,
                                    nullptr, on_fetched,
                                    g_rc_box_acquire(source));
  }
  while (source->answered < count) {
    g_main_context_iteration(nullptr, TRUE);
  }
}

static void give(Source* source, GtkSelectionData* data, guint info) {
  GdkAtom format = gtk_selection_data_get_target(data);
  switch (info) {
    case kSourceUris:
      if (source->promised != nullptr) {
        fetch_promised(source);
        g_autoptr(GPtrArray) uris = g_ptr_array_new();
        for (guint index = 0; index < source->fetched->len; index++) {
          g_ptr_array_add(uris, g_ptr_array_index(source->fetched, index));
        }
        g_ptr_array_add(uris, nullptr);
        gtk_selection_data_set_uris(data,
                                    reinterpret_cast<gchar**>(uris->pdata));
        return;
      }
      if (source->uris != nullptr) {
        gtk_selection_data_set_uris(data, source->uris);
        return;
      } else {
        gchar* link[] = {source->text, nullptr};
        gtk_selection_data_set_uris(data, link);
        return;
      }
    case kSourceNetscape: {
      g_autofree gchar* lines =
          g_strdup_printf("%s\n%s", source->text, source->text);
      gtk_selection_data_set(data, format, 8,
                             reinterpret_cast<const guchar*>(lines),
                             static_cast<gint>(strlen(lines)));
      return;
    }
    case kSourceMozilla: {
      g_autofree gchar* lines =
          g_strdup_printf("%s\n%s", source->text, source->text);
      gsize length = 0;
      g_autofree gchar* wide = g_convert(lines, -1, "UTF-16LE", "UTF-8",
                                         nullptr, &length, nullptr);
      if (wide != nullptr) {
        gtk_selection_data_set(data, format, 8,
                               reinterpret_cast<const guchar*>(wide),
                               static_cast<gint>(length));
      }
      return;
    }
    default:
      gtk_selection_data_set_text(data, source->text, -1);
  }
}

static void on_data_wanted(GtkWidget* view, GdkDragContext* context,
                           GtkSelectionData* data, guint info, guint time,
                           gpointer user_data) {
  Source* source = static_cast<Source*>(g_rc_box_acquire(user_data));
  give(source, data, info);
  source_unref(source);
}

static void on_end(GtkWidget* view, GdkDragContext* context,
                   gpointer user_data) {
  Source* source = static_cast<Source*>(user_data);
  Target* target = static_cast<Target*>(
      g_object_get_data(G_OBJECT(view), "ferret-drag-target"));
  FerretDragPlugin* plugin = target->plugin;
  if (plugin->source == source) {
    plugin->source = nullptr;
  }
  g_signal_handlers_disconnect_by_data(view, source);
}

static void show_picture(GdkDragContext* context, FlValue* bytes) {
  if (bytes == nullptr ||
      fl_value_get_type(bytes) != FL_VALUE_TYPE_UINT8_LIST) {
    return;
  }
  g_autoptr(GInputStream) stream = g_memory_input_stream_new_from_data(
      fl_value_get_uint8_list(bytes),
      static_cast<gssize>(fl_value_get_length(bytes)), nullptr);
  g_autoptr(GdkPixbuf) picture = gdk_pixbuf_new_from_stream_at_scale(
      stream, kPictureSide, kPictureSide, TRUE, nullptr, nullptr);
  if (picture != nullptr) {
    gtk_drag_set_icon_pixbuf(context, picture,
                             gdk_pixbuf_get_width(picture) / 2,
                             gdk_pixbuf_get_height(picture) / 2);
  }
}

static void show_text(GdkDragContext* context, const gchar* text) {
  g_autofree gchar* line = g_strndup(text, strcspn(text, "\r\n"));
  GtkWidget* label = gtk_label_new(line);
  gtk_label_set_ellipsize(GTK_LABEL(label), PANGO_ELLIPSIZE_END);
  gtk_label_set_max_width_chars(GTK_LABEL(label), kTextChars);
  g_object_set(label, "margin", 8, nullptr);
  gtk_widget_show(label);
  gtk_drag_set_icon_widget(context, label, 0, 0);
}

static void show_file(GdkDragContext* context, const gchar* name) {
  g_autofree gchar* type = g_content_type_guess(name, nullptr, 0, nullptr);
  g_autoptr(GIcon) icon = g_content_type_get_icon(type);
  gtk_drag_set_icon_gicon(context, icon, 0, 0);
}

static FlValue* lookup(FlValue* map, const char* key, FlValueType type) {
  FlValue* value = fl_value_lookup_string(map, key);
  return value != nullptr && fl_value_get_type(value) == type ? value
                                                              : nullptr;
}

static GStrv uris_from(FlValue* paths) {
  g_autoptr(GStrvBuilder) uris = g_strv_builder_new();
  for (size_t index = 0; index < fl_value_get_length(paths); index++) {
    FlValue* path = fl_value_get_list_value(paths, index);
    g_autofree gchar* uri =
        g_filename_to_uri(fl_value_get_string(path), nullptr, nullptr);
    if (uri != nullptr) {
      g_strv_builder_add(uris, uri);
    }
  }
  return g_strv_builder_end(uris);
}

static GStrv ids_from(FlValue* files) {
  g_autoptr(GStrvBuilder) ids = g_strv_builder_new();
  for (size_t index = 0; index < fl_value_get_length(files); index++) {
    FlValue* id = lookup(fl_value_get_list_value(files, index), "id",
                         FL_VALUE_TYPE_STRING);
    g_strv_builder_add(ids, fl_value_get_string(id));
  }
  return g_strv_builder_end(ids);
}

static GtkTargetList* formats_for(Source* source) {
  GtkTargetList* formats = gtk_target_list_new(nullptr, 0);
  if (source->text == nullptr) {
    gtk_target_list_add_uri_targets(formats, kSourceUris);
    return formats;
  }
  if (source->is_link) {
    gtk_target_list_add_uri_targets(formats, kSourceUris);
    gtk_target_list_add(formats,
                        gdk_atom_intern_static_string(kNetscapeTarget), 0,
                        kSourceNetscape);
    gtk_target_list_add(formats, gdk_atom_intern_static_string(kMozillaTarget),
                        0, kSourceMozilla);
  }
  gtk_target_list_add_text_targets(formats, kSourceText);
  return formats;
}

// Takes [source]. The picture is set by the caller, on what this returns.
static GdkDragContext* start(FerretDragPlugin* self, int64_t view_id,
                             Source* source) {
  source->channel = FL_METHOD_CHANNEL(g_object_ref(self->channel));
  GtkWidget* view = view_of(view_id);
  if (view == nullptr || self->press == nullptr || self->source != nullptr) {
    source_unref(source);
    return nullptr;
  }
  watch(self, view_id);

  g_autoptr(GtkTargetList) formats = formats_for(source);
  g_signal_connect(view, "drag-data-get", G_CALLBACK(on_data_wanted), source);
  g_signal_connect_data(
      view, "drag-end", G_CALLBACK(on_end), source,
      [](gpointer data, GClosure*) {
        source_unref(static_cast<Source*>(data));
      },
      static_cast<GConnectFlags>(0));
  self->source = source;
  GdkDragContext* context = gtk_drag_begin_with_coordinates(
      view, formats, GDK_ACTION_COPY, 1, self->press, -1, -1);
  if (context == nullptr) {
    self->source = nullptr;
    g_signal_handlers_disconnect_by_data(view, source);
    return nullptr;
  }
  // The release goes to the drag from here.
  g_clear_pointer(&self->press, gdk_event_free);
  return context;
}

static gboolean start_files(FerretDragPlugin* self, int64_t view,
                            FlValue* arguments) {
  FlValue* paths = lookup(arguments, "paths", FL_VALUE_TYPE_LIST);
  if (paths == nullptr || fl_value_get_length(paths) == 0) {
    return FALSE;
  }
  Source* source = g_rc_box_new0(Source);
  source->uris = uris_from(paths);
  GdkDragContext* context = start(self, view, source);
  if (context == nullptr) {
    return FALSE;
  }
  show_file(context, fl_value_get_string(fl_value_get_list_value(paths, 0)));
  return TRUE;
}

static gboolean start_promised(FerretDragPlugin* self, int64_t view,
                               FlValue* arguments) {
  FlValue* files = lookup(arguments, "files", FL_VALUE_TYPE_LIST);
  if (files == nullptr || fl_value_get_length(files) == 0) {
    return FALSE;
  }
  Source* source = g_rc_box_new0(Source);
  source->promised = ids_from(files);
  source->fetched = g_ptr_array_new_with_free_func(g_free);
  GdkDragContext* context = start(self, view, source);
  if (context == nullptr) {
    return FALSE;
  }
  FlValue* first = fl_value_get_list_value(files, 0);
  show_file(context, fl_value_get_string(
                         lookup(first, "name", FL_VALUE_TYPE_STRING)));
  show_picture(context, lookup(first, "image", FL_VALUE_TYPE_UINT8_LIST));
  return TRUE;
}

static gboolean start_text(FerretDragPlugin* self, int64_t view,
                           FlValue* arguments) {
  FlValue* text = lookup(arguments, "text", FL_VALUE_TYPE_STRING);
  FlValue* is_link = lookup(arguments, "isLink", FL_VALUE_TYPE_BOOL);
  if (text == nullptr) {
    return FALSE;
  }
  Source* source = g_rc_box_new0(Source);
  source->text = g_strdup(fl_value_get_string(text));
  source->is_link = is_link != nullptr && fl_value_get_bool(is_link);
  GdkDragContext* context = start(self, view, source);
  if (context == nullptr) {
    return FALSE;
  }
  show_text(context, fl_value_get_string(text));
  return TRUE;
}

static void set_allowed(int64_t id, gboolean is_allowed) {
  GtkWidget* view = view_of(id);
  if (view == nullptr) {
    return;
  }
  Target* target = static_cast<Target*>(
      g_object_get_data(G_OBJECT(view), "ferret-drag-target"));
  if (target == nullptr || target->allowed == is_allowed) {
    return;
  }
  target->allowed = is_allowed;
  // The pointer may rest from here on, with no motion to answer.
  if (!target->dropping && target->leaving == 0) {
    answer(target);
  }
}

static void on_call(FlMethodChannel* channel, FlMethodCall* call,
                    gpointer user_data) {
  FerretDragPlugin* self = FERRET_DRAG_PLUGIN(user_data);
  const gchar* method = fl_method_call_get_name(call);
  FlValue* arguments = fl_method_call_get_args(call);
  FlValue* view = lookup(arguments, "view", FL_VALUE_TYPE_INT);
  int64_t id = view == nullptr ? -1 : fl_value_get_int(view);

  g_autoptr(FlValue) result = nullptr;
  if (strcmp(method, "watch") == 0) {
    watch(self, id);
  } else if (strcmp(method, "setDropAllowed") == 0) {
    FlValue* is_allowed = lookup(arguments, "allowed", FL_VALUE_TYPE_BOOL);
    set_allowed(id, is_allowed != nullptr && fl_value_get_bool(is_allowed));
  } else if (strcmp(method, "startFiles") == 0) {
    result = fl_value_new_bool(start_files(self, id, arguments));
  } else if (strcmp(method, "startPromisedFiles") == 0) {
    result = fl_value_new_bool(start_promised(self, id, arguments));
  } else if (strcmp(method, "startText") == 0) {
    result = fl_value_new_bool(start_text(self, id, arguments));
  } else {
    fl_method_call_respond_not_implemented(call, nullptr);
    return;
  }
  fl_method_call_respond_success(call, result, nullptr);
}

static void ferret_drag_plugin_dispose(GObject* object) {
  FerretDragPlugin* self = FERRET_DRAG_PLUGIN(object);
  if (self->press_hook != 0) {
    guint press = g_signal_lookup("button-press-event", GTK_TYPE_WIDGET);
    guint release = g_signal_lookup("button-release-event", GTK_TYPE_WIDGET);
    g_signal_remove_emission_hook(press, self->press_hook);
    g_signal_remove_emission_hook(release, self->release_hook);
    self->press_hook = 0;
  }
  g_clear_pointer(&self->press, gdk_event_free);
  g_clear_object(&self->channel);
  G_OBJECT_CLASS(ferret_drag_plugin_parent_class)->dispose(object);
}

static void ferret_drag_plugin_class_init(FerretDragPluginClass* klass) {
  G_OBJECT_CLASS(klass)->dispose = ferret_drag_plugin_dispose;
}

static void ferret_drag_plugin_init(FerretDragPlugin* self) {}

void ferret_drag_plugin_register_with_registrar(FlPluginRegistrar* registrar) {
  FerretDragPlugin* plugin = FERRET_DRAG_PLUGIN(
      g_object_new(ferret_drag_plugin_get_type(), nullptr));
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  plugin->channel = fl_method_channel_new(
      fl_plugin_registrar_get_messenger(registrar), "io.sofluffy.ferret/drag",
      FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      plugin->channel, on_call, plugin, g_object_unref);

  g_type_ensure(GTK_TYPE_WIDGET);
  g_type_class_unref(g_type_class_ref(GTK_TYPE_WIDGET));
  plugin->press_hook = g_signal_add_emission_hook(
      g_signal_lookup("button-press-event", GTK_TYPE_WIDGET), 0, on_press,
      plugin, nullptr);
  plugin->release_hook = g_signal_add_emission_hook(
      g_signal_lookup("button-release-event", GTK_TYPE_WIDGET), 0, on_release,
      plugin, nullptr);
}
