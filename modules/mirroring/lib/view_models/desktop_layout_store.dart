import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:mirroring/models/models.dart';

/// Where a phone's desktop keeps its windows' places, between one time it
/// is open and the next: in Ferret's settings, by phone.
class DesktopLayoutStore implements LayoutStore {
  DesktopLayoutStore(this._settings, this.deviceId);

  final MirroringSettings _settings;
  final String deviceId;

  @override
  String? read() => _settings.desktopLayout(deviceId);

  @override
  void write(String layout) =>
      unawaited(_settings.setDesktopLayout(deviceId, layout));
}
