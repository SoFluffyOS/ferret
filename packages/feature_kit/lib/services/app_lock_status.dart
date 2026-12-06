import 'package:flutter/foundation.dart';

/// Whether Ferret is locked behind its PIN right now. While it is, every
/// view shows only the lock screen, and features hold what someone at the
/// screen could start, see or answer until the owner unlocks it. Fires
/// whenever it locks or unlocks.
abstract interface class AppLockStatus implements Listenable {
  bool get isLocked;
}
