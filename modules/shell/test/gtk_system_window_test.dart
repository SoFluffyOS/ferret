import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/gtk_system_window.dart';

void main() {
  test('Wayland is where GTK draws on it, not where an X11 app runs in it', () {
    const wayland = {'WAYLAND_DISPLAY': 'wayland-0'};

    expect(GtkSystemWindow.isOnWayland(environment: wayland), isTrue);
    expect(
      GtkSystemWindow.isOnWayland(
        environment: {...wayland, 'GDK_BACKEND': 'x11'},
      ),
      isFalse,
    );
    expect(
      GtkSystemWindow.isOnWayland(environment: const {'DISPLAY': ':0'}),
      isFalse,
    );
  });
}
