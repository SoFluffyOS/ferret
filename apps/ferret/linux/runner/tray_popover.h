#ifndef RUNNER_TRAY_POPOVER_H_
#define RUNNER_TRAY_POPOVER_H_

#include <gtk/gtk.h>

// The small window a click on the tray icon opens: placed by the icon, above
// other windows, and closed by a click elsewhere. Flutter makes the window
// and draws in it; this only places, shows and hides it.
typedef struct _TrayPopover TrayPopover;

typedef void (*TrayPopoverVisible)(gboolean visible, gpointer user_data);

// Whether an app may put a window by the tray here: on X11, and on Wayland
// where the compositor has layer-shell and its GTK library is installed.
// GNOME has none.
gboolean tray_popover_is_supported();

TrayPopover* tray_popover_new(TrayPopoverVisible on_visible,
                              gpointer user_data);

// Takes over `window`, not shown yet, to show `width` by `height`.
gboolean tray_popover_adopt(TrayPopover* self, GtkWindow* window, int width,
                            int height);

// Hides the popover and gives its window back.
void tray_popover_release(TrayPopover* self);

GtkWindow* tray_popover_window(TrayPopover* self);

// Where the panel says the icon was clicked. Only Wayland needs it; many
// panels say 0, 0 there.
void tray_popover_set_anchor(TrayPopover* self, int x, int y);

void tray_popover_on_icon_clicked(TrayPopover* self);

void tray_popover_hide(TrayPopover* self);

// Keeps the popover open while something else takes the focus for a moment.
void tray_popover_set_held_open(TrayPopover* self, gboolean held_open);

void tray_popover_free(TrayPopover* self);

#endif  // RUNNER_TRAY_POPOVER_H_
