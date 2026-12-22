#ifndef RUNNER_APP_LIFECYCLE_H_
#define RUNNER_APP_LIFECYCLE_H_

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>

// Tells Flutter whether any of Ferret's windows shows. Flutter's own report
// only follows `main_window`: closed to the tray, it would call the whole app
// hidden and stop drawing the popover and the phones' windows too.
typedef struct _AppLifecycle AppLifecycle;

AppLifecycle* app_lifecycle_new(GtkWindow* main_window,
                                FlBinaryMessenger* messenger);

// The window that hides instead of closing, besides the main one. It counts
// from here until it is first shown and hidden, so Flutter draws its first
// frame.
void app_lifecycle_set_popover(AppLifecycle* self, GtkWindow* popover);

// A window showed or hid.
void app_lifecycle_update(AppLifecycle* self);

void app_lifecycle_free(AppLifecycle* self);

#endif  // RUNNER_APP_LIFECYCLE_H_
