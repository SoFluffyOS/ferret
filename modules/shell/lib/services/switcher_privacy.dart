import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Tells the phone app (`MainActivity.kt`, `PrivacyCover.swift`) over
/// [channel] whether Ferret has a PIN: while it does, the app switcher
/// shows no picture of Ferret. Says it again each time Ferret comes back,
/// since on Android the activity that listens may not exist yet when Dart
/// starts.
class SwitcherPrivacy {
  SwitcherPrivacy({
    required Listenable changes,
    required bool Function() isOn,
    MethodChannel? channel,
  }) : _changes = changes,
       _isOn = isOn,
       _channel = channel ?? SwitcherPrivacy.channel;

  static const channel = MethodChannel('io.sofluffy.ferret/privacy');

  final Listenable _changes;
  final bool Function() _isOn;
  final MethodChannel _channel;
  AppLifecycleListener? _lifecycle;
  bool? _told;

  void start() {
    _changes.addListener(_tell);
    _lifecycle = AppLifecycleListener(onResume: _tell, onShow: _tell);
    _tell();
  }

  void dispose() {
    _changes.removeListener(_tell);
    _lifecycle?.dispose();
    _lifecycle = null;
  }

  void _tell() {
    final isOn = _isOn();
    if (isOn == _told) {
      return;
    }

    _told = isOn;
    unawaited(_send(isOn));
  }

  Future<void> _send(bool isOn) async {
    try {
      await _channel.invokeMethod<void>('setPrivate', {'private': isOn});
    } on MissingPluginException {
      _told = null;
    } on PlatformException catch (error) {
      _told = null;
      printWarning('The app switcher cover could not be set', error);
    }
  }
}
