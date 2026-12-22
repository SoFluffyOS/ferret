import 'dart:async';
import 'dart:ui';

import 'package:ferret_system/ferret_system.dart';

/// Tells Flutter which of Ferret's windows has the keyboard on Linux. Its
/// own Linux side doesn't, unlike on Windows and the Mac: every window
/// shares one focus tree, so keys would go on to the window that had them
/// before.
class ViewFocus {
  ViewFocus({required DesktopWindow desktop, PlatformDispatcher? dispatcher})
    : _desktop = desktop,
      _dispatcher = dispatcher ?? PlatformDispatcher.instance;

  final DesktopWindow _desktop;
  final PlatformDispatcher _dispatcher;
  StreamSubscription<ViewFocusEvent>? _changes;

  void start() => _changes = _desktop.viewFocus.listen(
    (event) => _dispatcher.onViewFocusChange?.call(event),
  );

  void dispose() => unawaited(_changes?.cancel());
}
