import 'dart:async';
import 'dart:io';

import 'package:ferret_updates/src/update_installer.dart';
import 'package:flutter/services.dart';

/// Hands a downloaded APK to Android's PackageInstaller (a session), which
/// shows its own prompt and installs it only when it is signed with the
/// same key as the Ferret already on the phone.
///
/// Android first asks the person to let Ferret install apps ("Install
/// unknown apps"); [install] says so with [InstallOutcome.needsPermission]
/// and [openPermissionSettings] opens that switch.
class AndroidUpdateInstaller implements UpdateInstaller {
  const AndroidUpdateInstaller();

  static const _channel = MethodChannel('io.sofluffy.ferret_updates');

  /// PackageInstaller's statuses that [results] tells apart.
  static const _statusSuccess = 0;
  static const _statusAborted = 3;

  static final _results = StreamController<SystemInstallResult>.broadcast(
    onListen: () => _channel.setMethodCallHandler(_onCall),
  );

  /// How each install handed to Android ended: installed (Android restarts
  /// Ferret, so this rarely arrives), cancelled in Android's prompt, or
  /// refused, such as an APK signed with another key.
  static Stream<SystemInstallResult> get results => _results.stream;

  static Future<void> _onCall(MethodCall call) async {
    if (call.method != 'installStatus') {
      return;
    }

    final status = switch (call.arguments) {
      {'status': final int value} => value,
      _ => -1,
    };
    _results.add(switch (status) {
      _statusSuccess => .installed,
      _statusAborted => .cancelled,
      _ => .failed,
    });
  }

  /// Opens Ferret's page in the Play Store app, or on the web without it.
  static Future<void> openStore() async {
    try {
      await _channel.invokeMethod<void>('openStore');
    } on MissingPluginException {
      return;
    }
  }

  /// The package that installed Ferret, such as `com.android.vending`, or
  /// null for a file opened by hand or `adb`.
  static Future<String?> installerPackage() async {
    try {
      return await _channel.invokeMethod<String>('installerPackage');
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  /// Whether Android lets Ferret install apps right now.
  Future<bool> canInstall() async {
    try {
      return await _channel.invokeMethod<bool>('canInstall') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Opens Android's "Install unknown apps" switch for Ferret.
  Future<void> openPermissionSettings() =>
      _channel.invokeMethod<void>('openPermissionSettings');

  @override
  Future<InstallOutcome> install(File file) async {
    if (!await canInstall()) {
      return .needsPermission;
    }

    await _channel.invokeMethod<void>('install', {'path': file.path});
    return .handedToSystem;
  }
}
