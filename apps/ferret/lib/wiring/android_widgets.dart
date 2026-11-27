import 'dart:async';
import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_system/ferret_system.dart';

/// Feeds Android's home screen widgets: Your computer (the first paired
/// computer and its state) and Recent clips (the last clips that arrived,
/// one line each). Clipboard and the system package never import each
/// other, so the app joins them here.
///
/// Private clips and one-time codes never reach the widgets, and neither
/// does anything copied on this phone.
class AndroidWidgets {
  AndroidWidgets._(this._engine, this._clipboard, this._system);

  /// How many clips the Recent clips widget gets.
  static const clipLimit = 5;

  /// How many characters of a clip the widget gets: one line's worth.
  static const previewLength = 80;

  static const _computerForms = {
    'FORM_FACTOR_LAPTOP',
    'FORM_FACTOR_DESKTOP',
    'FORM_FACTOR_SERVER',
  };

  final FerretEngine _engine;
  final ClipboardFeature? _clipboard;
  final FerretSystem _system;
  final List<StreamSubscription<Object?>> _subscriptions = [];
  HomeWidgetSnapshot? _shared;

  /// Starts sharing on Android, or returns null elsewhere.
  static AndroidWidgets? attach(FerretEngine engine) {
    if (!Platform.isAndroid) {
      return null;
    }

    final widgets = AndroidWidgets._(
      engine,
      engine.feature<ClipboardFeature>(),
      FerretSystem(),
    );
    widgets._start();
    return widgets;
  }

  /// What the widgets show, from the paired [devices] and the clipboard's
  /// [history] (newest first).
  static HomeWidgetSnapshot snapshotOf({
    required List<HomeWidgetDevice> devices,
    required List<ClipEntry> history,
  }) => HomeWidgetSnapshot(
    devices: devices,
    clips: clipsOf(history),
    computerId: computerOf(devices)?.id,
  );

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

  /// The newest clips the widget may show, at most [clipLimit].
  static List<HomeWidgetClip> clipsOf(List<ClipEntry> history) => [
    for (final entry in history.where(shows).take(clipLimit))
      (
        id: entry.id,
        preview: previewOf(entry.item.text),
        deviceName: entry.deviceNames.firstOrNull ?? '',
        at: entry.at,
      ),
  ];

  /// Whether [entry] may show in a widget: text that arrived from another
  /// device and was put on the clipboard as it is, and is neither private
  /// nor a one-time code.
  static bool shows(ClipEntry entry) {
    if (entry.direction != .received || entry.skip != .none) {
      return false;
    }

    if (!entry.hasContent || entry.isSensitive || entry.isImage) {
      return false;
    }

    final text = entry.item.text;
    return text.trim().isNotEmpty && !OneTimeCode.isIn(text);
  }

  /// The clip with [id] in [history], when a widget may show it.
  static ClipEntry? clipFor(List<ClipEntry> history, String id) =>
      history.where((entry) => entry.id == id && shows(entry)).firstOrNull;

  /// [text] on one line: its first line that isn't blank, with runs of
  /// spaces made one, cut at [previewLength].
  static String previewOf(String text) {
    final line = text
        .split('\n')
        .map((line) => line.trim().replaceAll(RegExp(r'\s+'), ' '))
        .firstWhere((line) => line.isNotEmpty, orElse: () => '');
    if (line.length <= previewLength) {
      return line;
    }

    return '${line.substring(0, previewLength - 1)}…';
  }

  Future<void> dispose() async {
    _system.clipCopier = null;
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }

    _subscriptions.clear();
  }

  void _start() {
    _system.clipCopier = _copy;
    _subscriptions.add(_engine.deviceChanges.listen((_) => _share()));
    if (_clipboard case final clipboard?) {
      _subscriptions.add(clipboard.changes.listen((_) => _share()));
    }

    _share();
  }

  Future<bool> _copy(String id) async {
    final clipboard = _clipboard;
    if (clipboard == null) {
      return false;
    }

    final entry = clipFor(clipboard.history, id);
    if (entry == null) {
      return false;
    }

    return clipboard.copyToClipboard(entry);
  }

  void _share() {
    final snapshot = snapshotOf(
      devices: _devices(),
      history: _clipboard?.history ?? const [],
    );
    if (snapshot == _shared) {
      return;
    }

    _shared = snapshot;
    unawaited(_system.updateHomeWidgets(snapshot).catchError((_) {}));
  }

  /// A connected device counts as seen when it connected, so the widget
  /// still knows when it was last there after Ferret stopped.
  List<HomeWidgetDevice> _devices() {
    final now = DateTime.now();
    final connectedAt = {
      for (final device in _shared?.devices ?? const <HomeWidgetDevice>[])
        if (device.isConnected) device.id: device.seenAt,
    };

    return [
      for (final status in _engine.devices)
        (
          id: status.device.id,
          name: _engine.displayNameOf(status.device.id),
          isConnected: status.isConnected,
          isComputer: _computerForms.contains(status.device.formFactor.name),
          seenAt: switch (status.isConnected) {
            true => connectedAt[status.device.id] ?? now,
            false => status.device.lastSeen,
          },
        ),
    ];
  }
}
