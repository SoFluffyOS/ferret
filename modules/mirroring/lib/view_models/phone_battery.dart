import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';
import 'package:protocol/protocol.dart';

/// The phone's battery, as the desktop's dock shows it: what the phone
/// last said, and nothing while it is away.
class PhoneBattery extends ChangeNotifier implements SystemStatus {
  /// [presence] reads what the phone last said about itself, null while
  /// it is away; [changes] says when that may have changed.
  PhoneBattery({required Stream<Object?> changes, required this.presence}) {
    _battery = _read();
    _changes = changes.listen((_) {
      final battery = _read();
      if (battery == _battery) {
        return;
      }

      _battery = battery;
      notifyListeners();
    });
  }

  final Presence? Function() presence;
  late final StreamSubscription<Object?> _changes;
  BatteryStatus? _battery;

  @override
  BatteryStatus? get battery => _battery;

  @override
  void dispose() {
    unawaited(_changes.cancel());
    super.dispose();
  }

  BatteryStatus? _read() {
    final presence = this.presence();
    if (presence == null) {
      return null;
    }

    // An older Ferret that doesn't say sends no percent.
    final percent = presence.batteryPercent;
    if (percent < 0 || percent > 100) {
      return null;
    }

    return (
      level: percent,
      power: switch (presence.charging) {
        true => PowerSource.charger,
        false => PowerSource.battery,
      },
    );
  }
}
