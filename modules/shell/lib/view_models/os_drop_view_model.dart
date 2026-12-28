import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/services.dart';
import 'package:shell/view_models/drop_send.dart';

/// Sends [paths] to [deviceId], or to every connected device when it is
/// null. Null back means nobody took them.
typedef SendDroppedFiles = Future<FilesSend?> Function(
  List<String> paths,
  String? deviceId,
);

/// Sends [text] to [deviceId], or to every connected device when it is
/// null: to its clipboard, or opened there when [isLink]. Null back means
/// nobody took it.
typedef SendDroppedText = Future<FilesSend?> Function(
  String text,
  String? deviceId, {
  required bool isLink,
});

/// Files, text or a link dragged from the system (Finder, a browser,
/// Explorer, a file manager) over the app's window or the macOS popover:
/// which device is under the pointer while one is picked, and every drop
/// on its way from there, until it arrived, was cancelled or its failure
/// was read. Files go with Files, text to the device's clipboard, a link
/// opens there. Fed by whichever drag source the platform has.
class OsDropViewModel extends ChangeNotifier {
  OsDropViewModel({
    required List<DeviceDropTarget> Function() devices,
    required SendDroppedFiles send,
    SendDroppedText? sendText,
    SettingsStore? settings,
    DropTargetFinder finder = const RenderTreeDropTargetFinder(),
    void Function(bool allowed)? onAllowedChanged,
    VoidCallback? onFinished,
    VoidCallback? onFailed,
    this.leaveGrace = const Duration(milliseconds: 600),
    this.sentHold = const Duration(milliseconds: 1500),
    this.undoWindow = const Duration(seconds: 3),
  }) : _devices = devices,
       _send = send,
       _sendText = sendText,
       _settings = settings,
       _finder = finder,
       _onAllowedChanged = onAllowedChanged,
       _onFinished = onFinished,
       _onFailed = onFailed;

  final List<DeviceDropTarget> Function() _devices;
  final SendDroppedFiles _send;
  final SendDroppedText? _sendText;
  final SettingsStore? _settings;

  /// Settings key of the device files were last dropped on, where a blind
  /// drop on the menubar icon goes.
  static const lastDeviceKey = 'shell.last_drop_device';
  final DropTargetFinder _finder;
  final void Function(bool allowed)? _onAllowedChanged;
  final VoidCallback? _onFinished;
  final VoidCallback? _onFailed;

  /// How long the targets stay after a drag leaves, since people overshoot.
  final Duration leaveGrace;

  /// How long "Sent" shows before going back to rest.
  final Duration sentHold;

  /// How long a quick drop on the menubar icon waits before it goes, so it
  /// can be undone.
  final Duration undoWindow;

  DropChoosing? _choosing;
  int _fileCount = 0;
  FilesDropTarget? _hovered;
  List<String> _heldPaths = const [];
  DropKind _kind = .files;
  bool _fromApp = false;

  /// Ends choosing a moment after the drag left.
  Timer? _leaveTimer;

  /// Drops on their way, and those that failed, oldest first.
  final List<DropSend> _sends = [];

  /// Whether the person did something in the view since the last drop.
  bool _isInUse = false;
  Timer? _undoTimer;
  DeviceDropTarget? _pendingTarget;

  /// What the view is at: a device being picked comes first, then the
  /// send whose card shows.
  DropPhase get phase => _choosing ?? shownSend?.phase ?? const DropIdle();

  /// The send whose card shows once nothing is dragged: one that failed,
  /// since that needs an answer, or else the latest that isn't hidden.
  DropSend? get shownSend {
    final shown = _sends.where((send) => !send.isHidden);

    return shown.where((send) => send.phase is DropFailed).firstOrNull ??
        shown.lastOrNull;
  }

  /// [shownSend] while its card may show: not over the places a drag can
  /// be dropped. A drag off the shelf keeps the page, and the card on it.
  DropSend? get cardSend => switch (_choosing) {
    _? when !_fromApp => null,
    _ => shownSend,
  };

  /// How many files are dragged, or 0 when the platform doesn't say.
  int get fileCount => _fileCount;

  /// What is dragged.
  DropKind get kind => _kind;

  /// Whether the drag started in Ferret itself, such as an item off the
  /// shelf: the view keeps its page, and only the shelf and device rows
  /// take it, never a pane.
  bool get fromApp => _fromApp;

  /// The target under the pointer, highlighted while dragging.
  FilesDropTarget? get hovered => _hovered;

  /// Whether something is dragged over the view, or held there after a
  /// drop to pick where it goes.
  bool get isChoosing => _choosing != null;

  bool get _isDragging => _choosing?.held == false;

  bool get _isHeld => _choosing?.held ?? false;

  void enter(
    Offset position, {
    int fileCount = 0,
    DropKind kind = .files,
    bool fromApp = false,
  }) {
    _leaveTimer?.cancel();
    if (cardSend case final send? when send.phase is DropFailed) {
      send.isRead = true;
    }

    if (!_isDragging) {
      _heldPaths = const [];
      _fileCount = fileCount;
      _kind = kind;
      _fromApp = fromApp;
    }

    _choosing = const DropChoosing();
    _locate(position);
    _reportAllowed();
    notifyListeners();
  }

  /// Notifies only when the target under the pointer changes, so a drag
  /// doesn't rebuild the app on every move.
  void move(Offset position) {
    if (!isChoosing) {
      enter(position);
      return;
    }

    final changed = _locate(position);
    if (!changed) {
      return;
    }

    _reportAllowed();
    notifyListeners();
  }

  /// The drag left: the targets stay for [leaveGrace], then go.
  void exit() {
    if (!_isDragging) {
      return;
    }

    _setHovered(null);
    notifyListeners();
    _leaveTimer?.cancel();
    _leaveTimer = Timer(leaveGrace, stopChoosing);
  }

  /// Dropped at [position]: sent to the target there, if it takes files.
  Future<void> drop(List<String> paths, Offset position) async {
    _locate(position);
    final target = _hovered;
    if (target case ReceiverDropTarget(:final receiver)) {
      stopChoosing();
      if (paths.isNotEmpty) {
        await receiver.takeFiles(paths);
      }

      return;
    }

    if (paths.isEmpty || target == null || !target.acceptsDrop) {
      stopChoosing();
      return;
    }

    _endChoosing();
    await _start(_filesTo(target, paths));
  }

  /// Text, or a link when [isLink], dropped at [position]: sent to the
  /// target there. A lone web address dropped as text counts as a link.
  Future<void> dropText(
    String text,
    Offset position, {
    required bool isLink,
  }) async {
    _locate(position);
    final target = _hovered;
    if (target case ReceiverDropTarget(:final receiver)) {
      stopChoosing();
      if (text.trim().isNotEmpty) {
        await receiver.takeText(
          text,
          isLink: DropKind.ofText(text, isLink: isLink) == .link,
        );
      }

      return;
    }

    if (text.trim().isEmpty ||
        _sendText == null ||
        target == null ||
        !target.acceptsDrop) {
      stopChoosing();
      return;
    }

    _endChoosing();
    await _start(
      .text(
        target: _resolved(target),
        text: text,
        kind: DropKind.ofText(text, isLink: isLink),
      ),
    );
  }

  /// Where a quick drop on the menubar icon goes now: the only connected
  /// device, or with several the one files were last dropped on while it
  /// is connected. Null when Ferret would have to guess.
  DeviceDropTarget? get blindTarget =>
      blindTargetOf(_devices(), _settings?.get<String>(lastDeviceKey));

  static DeviceDropTarget? blindTargetOf(
    List<DeviceDropTarget> devices,
    String? lastId,
  ) {
    final connected = [
      for (final device in devices)
        if (device.isConnected) device,
    ];

    return switch (connected) {
      [final only] => only,
      _ => connected.where((device) => device.deviceId == lastId).firstOrNull,
    };
  }

  /// The device a quick drop on the icon is about to go to, while it can
  /// still be undone.
  DeviceDropTarget? get pendingTarget => _pendingTarget;

  /// Files dropped on the menubar icon without waiting for the popover,
  /// as [mode] says. Sent to [blindTarget] after [undoWindow], unless
  /// [undoIconDrop] comes first; with no target the targets show so
  /// people pick one rather than Ferret guessing. [keeper] keeps them for
  /// [IconDrop.shelf].
  Future<IconDropOutcome> dropOnIcon(
    List<String> paths, {
    IconDrop mode = .sendToLast,
    DropReceiver? keeper,
  }) async {
    if (paths.isEmpty) {
      return const IconDropRefused();
    }

    if ((mode, keeper) case (.shelf, final keeper?)) {
      final kept = await keeper.takeFiles(paths);
      return switch (kept) {
        true => const IconDropKept(),
        false => const IconDropRefused(),
      };
    }

    final target = blindTarget;
    if (mode == .ask || target == null) {
      hold(paths);
      return const IconDropHeld();
    }

    undoIconDrop();
    _pendingTarget = target;
    _undoTimer = Timer(undoWindow, () {
      _pendingTarget = null;
      unawaited(_start(_filesTo(target, paths)));
    });
    notifyListeners();
    return IconDropPending(target, paths.length);
  }

  /// Text or a link dropped on the icon: a blind send would be a guess,
  /// so it stays on the shelf ([keeper]) when there is one.
  Future<IconDropOutcome> dropTextOnIcon(
    String text, {
    required bool isLink,
    DropReceiver? keeper,
  }) async {
    if (keeper == null || text.trim().isEmpty) {
      return const IconDropRefused();
    }

    final kept = await keeper.takeText(
      text,
      isLink: DropKind.ofText(text, isLink: isLink) == .link,
    );
    return switch (kept) {
      true => const IconDropKept(),
      false => const IconDropRefused(),
    };
  }

  /// Stops a quick drop that hasn't gone yet. False when there was none.
  bool undoIconDrop() {
    final timer = _undoTimer;
    _undoTimer = null;
    if (timer == null || !timer.isActive) {
      return false;
    }

    timer.cancel();
    _pendingTarget = null;
    notifyListeners();
    return true;
  }

  /// Shows the targets for [paths] already dropped, to pick one by tapping.
  void hold(List<String> paths) {
    _leaveTimer?.cancel();
    _heldPaths = paths;
    _kind = .files;
    _fromApp = false;
    _fileCount = paths.length;
    _setHovered(null);
    _choosing = const DropChoosing(held: true);
    notifyListeners();
  }

  /// A target tapped while files are held.
  Future<void> pick(FilesDropTarget target) async {
    if (!_isHeld || !target.acceptsDrop) {
      return;
    }

    final send = _filesTo(target, _heldPaths);
    _endChoosing();
    await _start(send);
  }

  /// Nothing is picked any more: the drag left, or people changed their
  /// mind. Drops already on their way keep going.
  void stopChoosing() {
    if (!_endChoosing()) {
      return;
    }

    _onAllowedChanged?.call(true);
    notifyListeners();
  }

  /// Puts the card away while its files keep going.
  void hideSend() {
    final send = shownSend;
    if (send == null || send.phase is! DropSending) {
      return;
    }

    send.isHidden = true;
    notifyListeners();
  }

  /// Really stops what the card shows, on every device it goes to.
  Future<void> cancelSend() async {
    final send = shownSend;
    if (send == null || !send.canCancel) {
      return;
    }

    _remove(send);
    notifyListeners();
    await send.handle?.cancel?.call();
  }

  /// Takes the card of a failed send away.
  void closeFailed() {
    final send = shownSend;
    if (send == null || send.phase is! DropFailed) {
      return;
    }

    _remove(send);
    notifyListeners();
  }

  Future<void> retry() async {
    final send = shownSend;
    if (send == null || send.phase is! DropFailed) {
      return;
    }

    _remove(send);
    await _start(send.again());
  }

  /// Lets go of the drops still going or failed, for another view to
  /// [takeOver] when this one closes. Nothing they report meanwhile is
  /// lost.
  List<DropSend> release() {
    final released = [
      for (final send in _sends)
        if (send.phase is! DropSent) send,
    ];
    for (final send in released) {
      send.progress?.pause();
      _sends.remove(send);
    }

    return released;
  }

  /// Goes on with drops another view [release]d, older than its own.
  void takeOver(List<DropSend> released) {
    _sends.insertAll(0, released);
    for (final send in released) {
      unawaited(_follow(send));
    }

    notifyListeners();
  }

  /// The person clicked, scrolled or typed in the view: it is theirs now,
  /// so a send that arrives no longer closes it.
  void noteUse() {
    _isInUse = true;
  }

  static DropSend _filesTo(FilesDropTarget dropped, List<String> paths) =>
      .files(
        target: _resolved(dropped),
        paths: paths,
        folderCount: paths.where(FileSystemEntity.isDirectorySync).length,
      );

  static FilesDropTarget _resolved(FilesDropTarget dropped) =>
      switch (dropped) {
        PaneDropTarget(:final target) => target,
        _ => dropped,
      };

  /// Sends [send], next to those already on their way. A failure that was
  /// read makes way for it; one nobody saw yet stays to be answered.
  Future<void> _start(DropSend send) async {
    _sends
        .where((other) => other.phase is DropFailed && other.isRead)
        .toList()
        .forEach(_remove);

    _isInUse = false;
    _sends.add(send);
    notifyListeners();

    if ((send.kind, send.deviceId) case (.files, final deviceId?)) {
      unawaited(_settings?.set(lastDeviceKey, deviceId));
    }

    send.sending ??= _dispatch(send);
    await _follow(send);
  }

  /// Follows [send] from here on, also when another view did before.
  Future<void> _follow(DropSend send) async {
    final handle = await send.sending;
    if (!_sends.contains(send)) {
      return;
    }

    if (handle == null) {
      _fail(send, '');
      return;
    }

    final following = send.progress ?? handle.progress.listen(null);
    following
      ..onData((progress) => _onProgress(send, progress))
      ..onError((Object error) {
        printWarning('Following a dropped send failed', error.runtimeType);
        _fail(send, '');
      });
    if (following.isPaused) {
      following.resume();
    }

    send
      ..handle = handle
      ..progress = following;
    notifyListeners();
  }

  Future<FilesSend?> _dispatch(DropSend send) async {
    final sendText = _sendText;

    return switch ((send.kind, sendText)) {
      (.files, _) => _send(send.paths, send.deviceId),
      (.text || .link, final sendText?) => sendText(
        send.text,
        send.deviceId,
        isLink: send.kind == .link,
      ),
      (.text || .link, null) => null,
    };
  }

  void _onProgress(DropSend send, FilesSendProgress progress) {
    switch (progress) {
      case FilesSending(:final fraction):
        send.phase = DropSending(fraction);
        if (!send.isHidden) {
          notifyListeners();
        }
      case FilesSent() when send.isHidden:
        _remove(send);
      case FilesSent():
        send
          ..phase = const DropSent()
          ..sentTimer = Timer(sentHold, () => _finish(send));
        notifyListeners();
      case FilesSendFailed(:final reason, :final canResume):
        _fail(send, reason, canResume: canResume);
      case FilesSendCancelled():
        _remove(send);
        notifyListeners();
    }
  }

  /// "Sent" was up long enough. The view closes only when nothing else
  /// goes on in it.
  void _finish(DropSend send) {
    _remove(send);
    notifyListeners();
    if (phase is DropIdle && !_isInUse) {
      _onFinished?.call();
    }
  }

  void _fail(DropSend send, String reason, {bool canResume = false}) {
    send
      ..phase = DropFailed(reason, canResume: canResume)
      ..isHidden = false;
    notifyListeners();
    _onFailed?.call();
  }

  void _remove(DropSend send) {
    send.unwatch();
    _sends.remove(send);
  }

  /// False when nothing was being picked.
  bool _endChoosing() {
    _leaveTimer?.cancel();
    if (!isChoosing) {
      return false;
    }

    _choosing = null;
    _fileCount = 0;
    _kind = .files;
    _fromApp = false;
    _heldPaths = const [];
    _setHovered(null);
    return true;
  }

  bool _locate(Offset position) {
    final found = _finder.find(position);
    final target = switch (found) {
      PaneDropTarget() when _fromApp => null,
      _ => found,
    };
    final changed = target != _hovered;
    _setHovered(target);
    return changed;
  }

  /// Tells a feature's receiver when the drag comes over it or leaves.
  void _setHovered(FilesDropTarget? target) {
    final before = _hovered;
    _hovered = target;
    if (before == target) {
      return;
    }

    if (before case ReceiverDropTarget(:final receiver)) {
      receiver.hover(over: false);
    }

    if (target case ReceiverDropTarget(:final receiver)) {
      receiver.hover(over: true);
    }
  }

  void _reportAllowed() {
    _onAllowedChanged?.call(_hovered?.acceptsDrop ?? false);
  }

  @override
  void dispose() {
    _undoTimer?.cancel();
    _leaveTimer?.cancel();
    for (final send in _sends) {
      send.unwatch();
    }
    _sends.clear();
    super.dispose();
  }
}
