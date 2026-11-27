import 'package:ferret_system/src/home_screen/home_widget_clip.dart';
import 'package:ferret_system/src/home_screen/home_widget_device.dart';
import 'package:flutter/foundation.dart';

/// What Android's home screen widgets show: the paired devices, the
/// computer the Your computer widget is about, and the last clips that
/// arrived.
@immutable
class HomeWidgetSnapshot {
  const HomeWidgetSnapshot({
    this.devices = const [],
    this.clips = const [],
    this.computerId,
  });

  static const empty = HomeWidgetSnapshot();

  final List<HomeWidgetDevice> devices;

  /// Newest first.
  final List<HomeWidgetClip> clips;

  /// One of [devices], or null when no computer is paired.
  final String? computerId;

  @override
  bool operator ==(Object other) =>
      other is HomeWidgetSnapshot &&
      other.computerId == computerId &&
      listEquals(other.devices, devices) &&
      listEquals(other.clips, clips);

  @override
  int get hashCode =>
      Object.hash(computerId, Object.hashAll(devices), Object.hashAll(clips));
}
