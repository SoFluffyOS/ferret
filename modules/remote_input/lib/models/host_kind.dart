import 'package:flutter/foundation.dart';
import 'package:protocol/protocol.dart' show Platform;

/// What kind of computer is controlled, for the names of its modifier keys.
enum HostKind {
  mac,
  windows,
  linux;

  /// The computer this app runs on.
  static HostKind get here => switch (defaultTargetPlatform) {
    .macOS => mac,
    .windows => windows,
    _ => linux,
  };

  /// The keys that send this computer's keyboard and mouse to the next
  /// one.
  String get nextKeys => switch (this) {
    mac => '⌃⌥→',
    windows || linux => 'Ctrl+Alt+→',
  };

  /// The keys that bring them back.
  String get homeKeys => switch (this) {
    mac => '⌃⌥⎋',
    windows || linux => 'Ctrl+Alt+Esc',
  };

  /// The kind of computer [platform] is, or null when it isn't one Ferret
  /// controls, such as a phone or a device that never said.
  static HostKind? of(Platform? platform) => switch (platform) {
    .PLATFORM_MACOS => mac,
    .PLATFORM_WINDOWS => windows,
    .PLATFORM_LINUX => linux,
    _ => null,
  };
}
