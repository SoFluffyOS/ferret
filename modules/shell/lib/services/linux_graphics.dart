import 'dart:ffi';

import 'package:core/core.dart';

/// Lets go of the graphics context Flutter leaves on GTK's thread when it
/// opens another window on Linux, as it does itself for the first one.
///
/// On X11, GTK draws with a context of its own, and the system ends an app
/// that takes one while Flutter's is still there. That happened when Ferret
/// started hidden, with no window drawn before.
abstract final class LinuxGraphics {
  static void release() {
    try {
      final egl = DynamicLibrary.open('libEGL.so.1');
      final display = egl
          .lookupFunction<Pointer<Void> Function(), Pointer<Void> Function()>(
            'eglGetCurrentDisplay',
          )();
      if (display == nullptr) {
        return;
      }

      egl.lookupFunction<
        Uint32 Function(
          Pointer<Void>,
          Pointer<Void>,
          Pointer<Void>,
          Pointer<Void>,
        ),
        int Function(
          Pointer<Void>,
          Pointer<Void>,
          Pointer<Void>,
          Pointer<Void>,
        )
      >('eglMakeCurrent')(display, nullptr, nullptr, nullptr);
    } on ArgumentError catch (error) {
      printWarning('Letting go of the graphics context failed', error);
    }
  }
}
