import 'dart:async';
import 'dart:io';

import 'package:drop/feature/drop_feature.dart';
import 'package:drop/l10n/l10n.dart';
import 'package:drop/models/models.dart';
import 'package:drop/platform/platform.dart';
import 'package:drop/services/services.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_drop/ferret_drop.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:interop_localsend/interop_localsend.dart';

/// What Drop's card and settings show, and what they can do.
class DropViewModel extends ChangeNotifier {
  DropViewModel({
    required this.feature,
    FerretDrop? plugin,
    Future<List<String>> Function()? pickFiles,
    bool? picksCopies,
    Future<String?> Function()? pickFolder,
    Future<String> Function()? describeFolder,
    DateTime Function()? clock,
  }) : _plugin = plugin ?? FerretDrop(),
       _clock = clock ?? DateTime.now,
       _pickFiles = pickFiles ?? _openFiles,
       picksCopies =
           picksCopies ??
           (pickFiles == null && defaultTargetPlatform == .android),
       _pickFolder = pickFolder ?? getDirectoryPath,
       _describeFolder = describeFolder {
    _transfers = feature.transfers;
    _runningIds = _idsOfRunning(_transfers);
    _targets = _readTargets();
    _subscriptions
      ..add(feature.changes.listen(_onTransfers))
      ..add(feature.host.sessionChanges.listen((_) => _onSessions()))
      ..add(
        feature.host.settings.changes
            .where((key) => key.startsWith('${DropFeature.featureId}.'))
            .listen((_) => _onSettings()),
      )
      ..add(feature.localSend.changes.listen((_) => _onLocalSend()))
      ..add(feature.quickShare.changes.listen((_) => _onQuickShare()))
      ..add(feature.guestTargetChanges.listen((_) => _onGuestTargets()));
    _guestTargets = _readGuestTargets();
    _quickShareState = feature.quickShare.receiveState;
    _onLocalSend();
    unawaited(_loadFolder());
  }

  final DropFeature feature;
  final FerretDrop _plugin;
  final Future<List<String>> Function() _pickFiles;

  /// Whether picked files are copies made for sending (Android's picker),
  /// which go once they are sent.
  final bool picksCopies;
  final Future<String?> Function() _pickFolder;
  final Future<String> Function()? _describeFolder;
  final DateTime Function() _clock;
  final List<StreamSubscription<Object?>> _subscriptions = [];

  List<Transfer> _transfers = const [];
  Set<String> _runningIds = const {};
  int _finishedCount = 0;
  List<DropTarget> _targets = const [];
  List<DropTarget> _localSendTargets = const [];
  List<DropTarget> _guestTargets = const [];
  LocalSendReceiveState _receiveState = const LocalSendReceiveState();
  QuickShareReceiveState _quickShareState = const QuickShareReceiveState();
  Timer? _countdown;
  String _receiveFolder = '';
  bool _guestOnce = false;
  DateTime? _guestSince;
  bool _guestHeard = false;

  /// While "Allow once" is open, a Ferret device that isn't paired may
  /// send one file here too.
  GuestWindow? _ferretGuests;

  /// Closes [_ferretGuests] after [guestWindow], whether or not Quick Share
  /// or LocalSend opened with it.
  Timer? _ferretGuestsEnd;

  /// Newest first.
  List<Transfer> get transfers => _transfers;

  /// Offers waiting for an answer here and sends waiting for a PIN, newest
  /// first: the transfers that can't go on without the person.
  List<Transfer> get needingAnswer => [
    for (final transfer in _transfers)
      if (transfer.needsAnswer || needsPin(transfer)) transfer,
  ];

  /// Sends waiting for a PIN, newest first. Offers to answer are lines
  /// under Needs you; a PIN is typed on the card.
  List<Transfer> get needingPin => [
    for (final transfer in _transfers)
      if (needsPin(transfer)) transfer,
  ];

  /// Whether a phone without Ferret may send here right now, or tried to
  /// be allowed and couldn't.
  bool get isOpenToOthers =>
      _receiveState.isStarting ||
      _receiveState.isOn ||
      _receiveState.problem != null ||
      _quickShareState.isStarting ||
      _quickShareState.isOn ||
      _quickShareState.problem != null;

  /// Whether phones without Ferret could be let in, and aren't yet.
  bool get canOpenToOthers =>
      (localSendEnabled || quickShareEnabled) && !isOpenToOthers;

  /// Lets phones without Ferret find this device for a while, each way
  /// that is turned on.
  Future<void> openToOthers() async {
    if (quickShareEnabled) {
      await receiveFromQuickShare();
    }

    if (localSendEnabled) {
      await receiveFromLocalSend();
    }
  }

  /// Whether "Allow once" would let someone in who can't send here yet: a
  /// Ferret device that isn't paired, or a phone without Ferret.
  bool get canAllowOnce =>
      _ferretGuests == null && (feature.takesGuests || canOpenToOthers);

  /// How long "Allow once" stays open for a Ferret device that isn't
  /// paired, as Quick Share and LocalSend do for phones without Ferret.
  static const guestWindow = Duration(minutes: 10);

  /// Whether this device is open to a guest for one file only, and closes
  /// once it arrives.
  bool get isGuestOnce =>
      _guestOnce && (isOpenToOthers || _ferretGuests != null);

  /// How long a guest window waits for any sign of another device before
  /// suggesting a phone hotspot.
  static const guestQuietAfter = Duration(seconds: 30);

  /// Whether a guest window has heard nothing from any device for
  /// [guestQuietAfter]: no LocalSend app announced or registered and no
  /// offer came. Hotel and guest Wi-Fi often keep devices apart.
  bool get guestSeemsUnseen {
    final since = _guestSince;
    if (!isGuestOnce || _guestHeard || since == null) {
      return false;
    }

    return _clock().difference(since) >= guestQuietAfter;
  }

  /// Lets a guest send one file here: a Ferret device that isn't paired,
  /// and a phone without Ferret through Quick Share and LocalSend where
  /// they are on. Each opens for 10 minutes and closes as soon as a file
  /// from a guest is saved.
  Future<void> receiveFromGuest() async {
    if (!await _mayUseNetwork()) {
      return;
    }

    final opensOthers = canOpenToOthers;
    _guestOnce = true;
    _guestSince = _clock();
    _guestHeard = false;
    _closeFerretGuests();
    if (feature.openToGuests() case final window?) {
      _ferretGuests = window;
      _ferretGuestsEnd = Timer(guestWindow, _onFerretGuestsEnded);
    }

    notifyListeners();
    if (opensOthers) {
      await openToOthers();
    }
  }

  /// Closes "Allow once" before a file came: for Ferret guests, and for
  /// Quick Share and LocalSend unless LocalSend receives always.
  void stopGuestOnce() {
    _guestOnce = false;
    _closeFerretGuests();
    unawaited(stopQuickShare());
    if (!receiveAlways) {
      unawaited(feature.localSend.stopReceiving());
    }

    notifyListeners();
  }

  void _onFerretGuestsEnded() {
    _closeFerretGuests();
    if (!isOpenToOthers) {
      _guestOnce = false;
    }

    notifyListeners();
  }

  bool get hasFinished =>
      _transfers.any((transfer) => !transfer.status.isActive);

  /// What Drop is in the middle of: transfers under way, offers waiting
  /// for an answer, and how many transfers went through so far.
  FeatureBusy get busy {
    final running = [
      for (final transfer in _transfers)
        if (transfer.status.isActive && !transfer.needsAnswer) transfer,
    ];
    final waiting = [
      for (final transfer in _transfers)
        if (transfer.status.isActive && transfer.needsAnswer) transfer,
    ];

    return FeatureBusy(
      progress: _progressOf(running),
      peerName: _sharedName(running),
      isSending: running.firstOrNull?.isOutgoing ?? true,
      waitingCount: waiting.length,
      waitingName: _sharedName(waiting),
      finishedCount: _finishedCount,
    );
  }

  /// Connected paired devices that can receive drops.
  List<DropTarget> get targets => _targets;

  /// LocalSend devices found on the network, when LocalSend is on.
  List<DropTarget> get localSendTargets => _localSendTargets;

  /// Ferret devices nearby that aren't paired and take one guest's files
  /// right now, as "Allow once" there lets them.
  List<DropTarget> get guestTargets => _guestTargets;

  /// Whether Drop works with LocalSend devices at all.
  bool get localSendEnabled => feature.localSend.isEnabled;

  /// Whether the Send button has anywhere to send to, or to look.
  bool get canSend => _targets.isNotEmpty || localSendEnabled;

  bool get isScanning => feature.localSend.isScanning;

  LocalSendReceiveState get receiveState => _receiveState;

  bool get receiveAlways => feature.localSend.receiveAlways;

  /// Whole seconds left in the receive window, or null when it is off or
  /// stays on. Changes every second while the window is open.
  int? get receiveSecondsLeft => switch (_receiveState.remaining(_clock())) {
    final left? => (left.inMilliseconds / 1000).ceil(),
    null => null,
  };

  /// Whether Drop offers to be found by Quick Share on phones.
  bool get quickShareEnabled => feature.quickShare.isEnabled;

  /// Whether this platform can be found by Quick Share at all.
  bool get quickShareSupported => feature.quickShare.isSupported;

  QuickShareReceiveState get quickShareState => _quickShareState;

  /// Whole seconds this device stays visible to Quick Share, or null
  /// when it isn't. Changes every second while it is.
  int? get quickShareSecondsLeft =>
      switch (_quickShareState.remaining(_clock())) {
        final left? => (left.inMilliseconds / 1000).ceil(),
        null => null,
      };

  bool get autoAccept => feature.autoAccept;

  /// The receive folder's full path, or "Download/Ferret" on Android.
  String get receiveFolder => _receiveFolder;

  /// The receive folder as people read it, such as "Downloads › Ferret".
  String get receiveFolderLabel => FolderLabel.of(
    _receiveFolder,
    home: Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'],
  );

  /// Where received files go, as people find them: a folder like
  /// "Downloads › Ferret", or on an iPhone Ferret's folder in the Files
  /// app, where the app's own path would mean nothing.
  String receiveFolderText(DropLocalizations l10n) =>
      switch (defaultTargetPlatform) {
        .iOS => l10n.folderFilesApp,
        _ => receiveFolderLabel,
      };

  bool get canChangeFolder => ReceiveFolders.canChange;

  bool get usesFolderName => ReceiveFolders.usesFolderName;

  String get folderName => ReceiveFolders.folderName(feature.host.settings);

  /// Whether someone picked a folder other than the default.
  bool get hasCustomFolder => switch (feature.host.settings.get<String>(
    DropSettings.receiveFolder,
  )) {
    final folder? => folder.trim().isNotEmpty,
    null => false,
  };

  bool canRetry(Transfer transfer) => feature.canRetry(transfer);

  /// Whether that goes on from what already arrived.
  bool canResume(Transfer transfer) => feature.canResume(transfer);

  /// Whether the link to the transfer's device is slow right now, which
  /// is why its bytes crawl.
  bool isWeak(Transfer transfer) =>
      feature.host.sessionFor(transfer.deviceId)?.isWeak ?? false;

  /// The transfers with [deviceId] that stopped and can be tried again,
  /// paused ones too.
  List<Transfer> retryableWith(String deviceId) => [
    for (final transfer in _transfers)
      if (transfer.deviceId == deviceId &&
          transfer.status == .failed &&
          canRetry(transfer))
        transfer,
  ];

  /// Tries every stopped transfer with [deviceId] again, oldest first, so
  /// they go in the order they were sent.
  Future<void> retryAllWith(String deviceId) async {
    for (final transfer in retryableWith(deviceId).reversed) {
      await retry(transfer);
    }
  }

  Future<void> setAutoAccept(bool value) async {
    await feature.setAutoAccept(value);
    notifyListeners();
  }

  /// Asks for files, then sends them to [deviceId]. Returns null when
  /// nothing was picked or nothing could be sent.
  Future<Transfer?> pickAndSend(String deviceId) async {
    final paths = await _pickFiles();
    if (paths.isEmpty) {
      return null;
    }

    return feature.sendFiles(deviceId, paths, temporary: picksCopies);
  }

  /// Asks for files to send. Empty when nothing was picked.
  Future<List<String>> pickFiles() => _pickFiles();

  /// Whether this platform's picker can choose a folder to send: the
  /// desktops. Phones share folders from their file manager instead.
  bool get canPickFolder => switch (defaultTargetPlatform) {
    .macOS || .windows || .linux => true,
    _ => false,
  };

  /// Asks for a folder to send. Null when none was picked.
  Future<String?> pickFolder() => _pickFolder();

  /// Asks for a folder, then sends it with everything inside to
  /// [deviceId]. Returns null when nothing was picked or sent.
  Future<Transfer?> pickFolderAndSend(String deviceId) async {
    final folder = await _pickFolder();
    if (folder == null) {
      return null;
    }

    return feature.sendFiles(deviceId, [folder]);
  }

  /// Whether [transfer] is a folder that stopped because the other device
  /// can't take folders, so its files can go on their own.
  bool canSendLoose(Transfer transfer) =>
      transfer.isOutgoing &&
      transfer.status == .failed &&
      transfer.failure == .foldersUnsupported;

  /// Whether this device turned [transfer] down because it didn't fit,
  /// and has a place to make room: Android's storage settings, or the
  /// receive folder on a computer.
  bool canMakeRoom(Transfer transfer) =>
      !transfer.isOutgoing &&
      transfer.status == .failed &&
      transfer.failure == .outOfSpace &&
      switch (defaultTargetPlatform) {
        .android || .macOS || .windows || .linux => true,
        _ => false,
      };

  /// Opens the place to make room after files didn't fit here.
  Future<void> makeRoom() async {
    if (defaultTargetPlatform == .android) {
      await FreeSpace.openStorageSettings();
      return;
    }

    await _plugin.reveal(_receiveFolder);
  }

  /// Sends a folder's files on their own, in place of [transfer].
  Future<Transfer?> sendLoose(Transfer transfer) =>
      feature.sendLoose(transfer.id);

  /// Whether the LocalSend device [target] left the network.
  bool isGone(DropTarget target) =>
      feature.localSend.peerFor(target.deviceId) == null;

  Future<Transfer?> sendFiles(
    String deviceId,
    List<String> paths, {
    bool temporary = false,
    bool Function()? mayGo,
  }) => feature.sendFiles(
    deviceId,
    paths,
    temporary: temporary,
    mayGo: mayGo,
  );

  /// Sends [text], or returns null when [deviceId] is a LocalSend device
  /// that left the network.
  Transfer? sendText(String deviceId, String text) {
    if (LocalSendIds.isLocalSend(deviceId)) {
      return feature.localSend.sendText(deviceId, text);
    }

    return feature.sendText(deviceId, text);
  }

  /// Sends [text] once to a Ferret device that isn't paired.
  Future<Transfer> sendTextToGuest(String deviceId, String text) =>
      feature.sendTextToGuest(deviceId, text);

  /// Looks for LocalSend devices on the network. While Ferret still has to
  /// say why it needs the local network, only a search the person asked
  /// for ([ask]) goes ahead, after saying why: looking is what makes iOS
  /// ask.
  Future<void> scan({bool ask = false}) async {
    if (needsLocalNetworkAsk?.call() ?? false) {
      if (!ask || !await _mayUseNetwork()) {
        return;
      }
    }

    await feature.localSend.scan();
  }

  /// Lets LocalSend devices send here for the next 10 minutes.
  Future<void> receiveFromLocalSend() async {
    if (!await _mayUseNetwork()) {
      return;
    }

    await feature.localSend.receiveForAWhile();
  }

  /// Says why Ferret needs the local network before iOS asks, where that
  /// is still needed, such as an iPhone that hasn't looked for devices
  /// yet. Set by the app; true when it may go ahead.
  Future<bool> Function()? askLocalNetwork;

  /// Whether Ferret still has to say why before it uses the local
  /// network. Set by the app.
  bool Function()? needsLocalNetworkAsk;

  Future<bool> _mayUseNetwork() async => await askLocalNetwork?.call() ?? true;

  /// Stops receiving from LocalSend, also when it was set to stay on.
  Future<void> stopReceiving() async {
    if (receiveAlways) {
      await feature.localSend.setReceiveAlways(false);
      return;
    }

    await feature.localSend.stopReceiving();
  }

  Future<void> setReceiveAlways(bool value) async {
    if (value && !await _mayUseNetwork()) {
      return;
    }

    await feature.localSend.setReceiveAlways(value);
  }

  Future<void> setLocalSendEnabled(bool value) =>
      feature.localSend.setEnabled(value);

  /// Makes this device show up in Quick Share on phones for the next 10
  /// minutes.
  Future<void> receiveFromQuickShare() => feature.quickShare.receiveForAWhile();

  /// Hides this device from Quick Share now.
  Future<void> stopQuickShare() => feature.quickShare.stopReceiving();

  Future<void> setQuickShareEnabled(bool value) =>
      feature.quickShare.setEnabled(value);

  bool needsPin(Transfer transfer) => feature.needsPin(transfer);

  Future<void> retryWithPin(Transfer transfer, String pin) =>
      feature.retryWithPin(transfer.id, pin.trim());

  Future<void> cancel(Transfer transfer) => feature.cancel(transfer.id);

  Future<void> retry(Transfer transfer) => feature.retry(transfer.id);

  void accept(Transfer transfer) => feature.answer(transfer.id, accept: true);

  void decline(Transfer transfer) => feature.answer(transfer.id, accept: false);

  void dismiss(Transfer transfer) => feature.dismiss(transfer.id);

  void clearFinished() => feature.clearFinished();

  /// Opens a single received file or a received folder, or shows several
  /// files in their folder.
  Future<void> open(Transfer transfer) async {
    if (transfer.folderLocation case final folder?) {
      await _plugin.open(folder);
      return;
    }

    if (transfer.files case [final file]) {
      if (file.location case final location?) {
        await _plugin.open(location, mimeType: file.mime);
      }

      return;
    }

    await reveal(transfer);
  }

  Future<void> reveal(Transfer transfer) async {
    if (transfer.folderLocation case final folder?) {
      await _plugin.reveal(folder);
      return;
    }

    for (final file in transfer.files) {
      if (file.location case final location?) {
        await _plugin.reveal(location);
        return;
      }
    }
  }

  Future<void> copy(Transfer transfer) => copyText(transfer.text ?? '');

  Future<void> copyText(String text) =>
      Clipboard.setData(ClipboardData(text: text));

  /// Asks for a new receive folder on desktop.
  Future<void> pickReceiveFolder() async {
    final folder = await _pickFolder();
    if (folder == null) {
      return;
    }

    await feature.host.settings.set(DropSettings.receiveFolder, folder);
  }

  /// Sets the folder name inside Downloads, on Android.
  Future<void> setFolderName(String name) =>
      feature.host.settings.set(DropSettings.receiveFolder, name.trim());

  Future<void> resetReceiveFolder() =>
      feature.host.settings.set(DropSettings.receiveFolder, null);

  @override
  void dispose() {
    _countdown?.cancel();
    _closeFerretGuests();
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }

    super.dispose();
  }

  void _onTransfers(List<Transfer> transfers) {
    for (final transfer in transfers) {
      final wasRunning = _runningIds.contains(transfer.id);
      if (wasRunning && transfer.status == .done) {
        _finishedCount++;
        _closeAfterGuest(transfer);
      }
    }

    _runningIds = _idsOfRunning(transfers);
    _transfers = transfers;
    _noteGuestContact();
    notifyListeners();
  }

  void _closeAfterGuest(Transfer transfer) {
    final fromGuest = transfer.isUnpaired && !transfer.isOutgoing;
    if (!_guestOnce || !fromGuest) {
      return;
    }

    stopGuestOnce();
  }

  Set<String> _idsOfRunning(List<Transfer> transfers) => {
    for (final transfer in transfers)
      if (transfer.status.isActive) transfer.id,
  };

  /// Bytes done over bytes to move, across [running]; null when none run.
  double? _progressOf(List<Transfer> running) {
    if (running.isEmpty) {
      return null;
    }

    final total = running.fold(0, (sum, transfer) => sum + transfer.totalBytes);
    if (total <= 0) {
      return 0;
    }

    final done = running.fold(0, (sum, transfer) => sum + transfer.bytesDone);
    return (done / total).clamp(0, 1).toDouble();
  }

  /// The one device [transfers] are with, or empty when they are with
  /// several.
  String _sharedName(List<Transfer> transfers) {
    final names = {for (final transfer in transfers) transfer.deviceName};
    if (names.length != 1) {
      return '';
    }

    return names.first;
  }

  void _onSessions() {
    _targets = _readTargets();
    notifyListeners();
  }

  void _onLocalSend() {
    final wasOpen = isOpenToOthers;
    _receiveState = feature.localSend.receiveState;
    _localSendTargets = _readLocalSendTargets();
    _noteGuestContact();
    _endGuestOnceWhenClosed(wasOpen);
    _restartCountdown();
    notifyListeners();
  }

  void _onQuickShare() {
    final wasOpen = isOpenToOthers;
    _quickShareState = feature.quickShare.receiveState;
    _endGuestOnceWhenClosed(wasOpen);
    _restartCountdown();
    notifyListeners();
  }

  /// Any LocalSend app heard, or any offer from a device without Ferret,
  /// since the guest window opened shows this network lets devices meet.
  void _noteGuestContact() {
    final since = _guestSince;
    if (!_guestOnce || _guestHeard || since == null) {
      return;
    }

    final heardPeer =
        localSendEnabled &&
        feature.localSend.peers.any((peer) => !peer.lastSeen.isBefore(since));
    final offered = _transfers.any(
      (transfer) =>
          transfer.isUnpaired &&
          !transfer.isOutgoing &&
          !transfer.startedAt.isBefore(since),
    );
    _guestHeard = heardPeer || offered;
  }

  /// A guest window that ran out or was stopped before a file came must
  /// not make the next, usual window close after one file.
  void _endGuestOnceWhenClosed(bool wasOpen) {
    if (wasOpen && !isOpenToOthers) {
      _guestOnce = false;
      _closeFerretGuests();
    }
  }

  void _closeFerretGuests() {
    _ferretGuestsEnd?.cancel();
    _ferretGuestsEnd = null;
    _ferretGuests?.close();
    _ferretGuests = null;
  }

  /// Ticks every second while a receive window is counting down.
  void _restartCountdown() {
    _countdown?.cancel();
    _countdown = null;
    final now = _clock();
    final counting =
        _receiveState.remaining(now) != null ||
        _quickShareState.remaining(now) != null;
    if (!counting) {
      return;
    }

    _countdown = .periodic(
      const Duration(seconds: 1),
      (_) => notifyListeners(),
    );
  }

  List<DropTarget> _readLocalSendTargets() {
    if (!localSendEnabled) {
      return const [];
    }

    return [
      for (final peer in feature.localSend.peers)
        DropTarget(
          deviceId: LocalSendIds.deviceId(peer.fingerprint),
          name: peer.info.alias,
          formFactor: switch (peer.info.deviceType) {
            LocalSendDeviceType.mobile => .FORM_FACTOR_PHONE,
            LocalSendDeviceType.server => .FORM_FACTOR_SERVER,
            LocalSendDeviceType.desktop => .FORM_FACTOR_DESKTOP,
            LocalSendDeviceType.web ||
            LocalSendDeviceType.headless => .FORM_FACTOR_UNSPECIFIED,
          },
          platform: switch (peer.info.deviceType) {
            LocalSendDeviceType.web => .PLATFORM_BROWSER,
            LocalSendDeviceType.headless => .PLATFORM_CLI,
            _ => .PLATFORM_UNSPECIFIED,
          },
          isLocalSend: true,
          detail: peer.info.deviceModel ?? '',
        ),
    ];
  }

  void _onGuestTargets() {
    _guestTargets = _readGuestTargets();
    notifyListeners();
  }

  List<DropTarget> _readGuestTargets() => [
    for (final peer in feature.guestTargets)
      DropTarget(
        deviceId: peer.deviceId,
        name: peer.name,
        formFactor: peer.formFactor,
        platform: peer.platform,
        isGuest: true,
      ),
  ];

  void _onSettings() {
    notifyListeners();
    unawaited(_loadFolder());
  }

  Future<void> _loadFolder() async {
    final describe = _describeFolder ?? _describe;
    final folder = await describe();
    if (folder == _receiveFolder) {
      return;
    }

    _receiveFolder = folder;
    notifyListeners();
  }

  Future<String> _describe() async {
    final settings = feature.host.settings;
    if (Platform.isAndroid && await _plugin.canSaveToDownloads()) {
      return 'Download/${ReceiveFolders.folderName(settings)}';
    }

    return ReceiveFolders.path(settings);
  }

  List<DropTarget> _readTargets() => [
    for (final session in feature.targets)
      DropTarget(
        deviceId: session.remoteDeviceId,
        name: feature.host.displayNameOf(session.remoteDeviceId),
        formFactor:
            session.remoteDevice?.formFactor ?? .FORM_FACTOR_UNSPECIFIED,
        platform: session.remoteDevice?.platform ?? .PLATFORM_UNSPECIFIED,
      ),
  ];

  static Future<List<String>> _openFiles() async {
    if (defaultTargetPlatform == .android) {
      return FilePicks.open();
    }

    final files = await openFiles();
    return [for (final file in files) file.path];
  }
}
