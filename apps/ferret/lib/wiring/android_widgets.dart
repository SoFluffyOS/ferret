import 'dart:async';
import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret/wiring/latest_sender.dart';
import 'package:ferret_system/ferret_system.dart';

/// Feeds Android's home screen widgets: Your computer (the first paired
/// computer and its state) and Recent clips (the last clips that arrived,
/// one line each). Clipboard and the system package never import each
/// other, so the app joins them here; which clips may show is the
/// clipboard's call ([ClipboardFeature.widgetClips]).
///
/// No clip goes out, and none can be copied from the widget, while Ferret
/// is paused or locked behind its PIN.
class AndroidWidgets {
  AndroidWidgets._(this._engine, this._clipboard, this._system, this._lock)
    : _sender = LatestSender(_system.updateHomeWidgets);

  final FerretEngine _engine;
  final ClipboardFeature? _clipboard;
  final FerretSystem _system;
  final AppLockStatus? _lock;
  final LatestSender<HomeWidgetSnapshot> _sender;
  final List<StreamSubscription<Object?>> _subscriptions = [];
  final Map<String, DateTime> _leftAt = {};
  HomeWidgetSnapshot? _shared;

  /// Starts sharing on Android, or returns null elsewhere.
  static AndroidWidgets? attach(FerretEngine engine, {AppLockStatus? lock}) {
    if (!Platform.isAndroid) {
      return null;
    }

    final widgets = AndroidWidgets._(
      engine,
      engine.feature<ClipboardFeature>(),
      FerretSystem(),
      lock,
    );
    widgets._start();
    return widgets;
  }

  /// What the widgets show: the paired [devices], and [clips] only while
  /// [showsClips].
  static HomeWidgetSnapshot snapshotOf({
    required List<HomeWidgetDevice> devices,
    required List<HomeWidgetClip> clips,
    bool isRunning = true,
    bool isLocked = false,
  }) => HomeWidgetSnapshot(
    devices: devices,
    clips: switch (showsClips(isRunning: isRunning, isLocked: isLocked)) {
      true => clips,
      false => const [],
    },
    computerId: computerOf(devices)?.id,
  );

  /// Whether Recent clips may show and copy clips: only while Ferret
  /// [isRunning], not paused, and isn't locked.
  static bool showsClips({required bool isRunning, required bool isLocked}) =>
      isRunning && !isLocked;

  /// The computer Your computer shows: a connected one first, then the one
  /// seen last. Null when no computer is paired.
  static HomeWidgetDevice? computerOf(List<HomeWidgetDevice> devices) {
    final computers = devices.where((device) => device.isComputer).toList();
    if (computers.isEmpty) {
      return null;
    }

    final connected = computers.where((device) => device.isConnected);
    if (connected.firstOrNull case final device?) {
      return device;
    }

    computers.sort((first, second) {
      final firstSeen = first.seenAt?.millisecondsSinceEpoch ?? 0;
      final secondSeen = second.seenAt?.millisecondsSinceEpoch ?? 0;
      return secondSeen.compareTo(firstSeen);
    });
    return computers.first;
  }

  /// When a device was last there: [lastSeen] is when it connected, so a
  /// device that left since counts from when it left.
  static DateTime? seenAt({DateTime? lastSeen, DateTime? leftAt}) {
    if (leftAt == null) {
      return lastSeen;
    }

    if (lastSeen == null || leftAt.isAfter(lastSeen)) {
      return leftAt;
    }

    return lastSeen;
  }

  Future<void> dispose() async {
    _system.clipCopier = null;
    _lock?.removeListener(_share);
    _sender.dispose();
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }

    _subscriptions.clear();
  }

  void _start() {
    _system.clipCopier = _copy;
    _lock?.addListener(_share);
    _subscriptions.add(_engine.deviceChanges.listen((_) => _share()));
    if (_clipboard case final clipboard?) {
      _subscriptions.add(clipboard.changes.listen((_) => _share()));
    }

    _share();
  }

  Future<ClipCopyResult> _copy(String id) async {
    final clipboard = _clipboard;
    if (clipboard == null ||
        !showsClips(isRunning: _engine.isRunning, isLocked: _isLocked)) {
      return .gone;
    }

    return clipboard.copyWidgetClip(id);
  }

  void _share() {
    final snapshot = snapshotOf(
      devices: _devices(),
      clips: _clipboard?.widgetClips ?? const [],
      isRunning: _engine.isRunning,
      isLocked: _isLocked,
    );

    _shared = snapshot;
    _sender.send(snapshot);
  }

  bool get _isLocked => _lock?.isLocked ?? false;

  /// Notes when a device that was connected left, for "Seen 5 min ago".
  /// Android writes down the last contact of a connected one itself.
  List<HomeWidgetDevice> _devices() {
    final now = DateTime.now();
    final connected = {
      for (final status in _engine.devices)
        if (status.isConnected) status.device.id,
    };
    for (final device in _shared?.devices ?? const <HomeWidgetDevice>[]) {
      if (device.isConnected && !connected.contains(device.id)) {
        _leftAt[device.id] = now;
      }
    }

    return [
      for (final status in _engine.devices)
        (
          id: status.device.id,
          name: _engine.displayNameOf(status.device.id),
          isConnected: status.isConnected,
          isComputer: status.device.isComputer,
          seenAt: seenAt(
            lastSeen: status.device.lastSeen,
            leftAt: _leftAt[status.device.id],
          ),
        ),
    ];
  }
}
