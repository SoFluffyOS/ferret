import 'package:mirroring/services/services.dart';

/// Where a phone's app windows open while its desktop shows, in place of
/// windows of their own: [DesktopViewModel] hands each app's session to
/// it, and asks it to bring a window forward or close it.
abstract interface class DesktopHost {
  /// Shows [session] in a window with Ferret's window id [id]. False when
  /// no window could open.
  Future<bool> openWindow(String id, AppWindowSession session);

  /// Brings the window [id] forward.
  Future<void> bringToFront(String id);

  /// Closes the window [id]: its app goes back to the phone.
  Future<void> close(String id);
}
