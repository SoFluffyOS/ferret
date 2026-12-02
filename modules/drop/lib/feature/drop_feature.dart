import 'dart:async';
import 'dart:io' show Platform;

import 'package:core/core.dart';
import 'package:drop/models/models.dart';
import 'package:drop/platform/platform.dart';
import 'package:drop/services/services.dart';
import 'package:engine/engine.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:interop_localsend/interop_localsend.dart';
import 'package:interop_quickshare/interop_quickshare.dart'
    show QuickShareDeviceKind;
import 'package:protobuf/protobuf.dart';
import 'package:protocol/drop.dart';
import 'package:protocol/protocol.dart' hide Platform;
import 'package:transport/transport.dart' show MulticastNeed;

/// Builds the [ReceiveStore] once settings are available.
typedef ReceiveStoreFactory = ReceiveStore Function(SettingsStore settings);

/// The engine side of Drop: files and text between paired devices.
///
/// The Ferret protocol lives in [DropSender] and [DropReceiver]; LocalSend
/// devices are reached through [localSend], and Android phones send in
/// through [quickShare]. All of them report to one [TransferRegistry] and
/// save through one [ReceiveStore].
class DropFeature extends Feature {
  DropFeature({
    ReceiveStoreFactory? store,
    this.chunkSize = DropSender.defaultChunkSize,
    this.ackEvery = DropSender.defaultAckEvery,
    this.localSendOptions = const LocalSendOptions(),
    this.quickShareOptions = const QuickShareOptions(),
    SecretStore? secrets,
    this.sources = const SendSources(),
    this.multicastNeed,
  }) : _storeFactory = store ?? _defaultStore,
       _secrets = secrets;

  static const featureId = 'drop';

  final int chunkSize;
  final int ackEvery;
  final LocalSendOptions localSendOptions;
  final QuickShareOptions quickShareOptions;

  /// Opens files to send, on disk or shared by another app.
  final SendSources sources;

  /// The engine's, so LocalSend's listening counts when Android decides
  /// whether Wi-Fi passes multicast.
  final MulticastNeed? multicastNeed;
  final ReceiveStoreFactory _storeFactory;

  /// Keeps this device's LocalSend certificate. Without it, the device
  /// gets a new LocalSend fingerprint each time the app starts.
  final SecretStore? _secrets;
  final TransferRegistry registry = TransferRegistry();

  /// Sending to and receiving from LocalSend devices.
  late final LocalSendBridge localSend;

  /// Receiving from Android phones through Quick Share.
  late final QuickShareBridge quickShare;

  /// On an iPhone, uploads that go on after Ferret left the screen.
  BackgroundUploadChannel? backgroundUploads;

  late final DropSender _sender;
  late final DropReceiver _receiver;
  late final UploadTickets _tickets;

  @override
  String get id => featureId;

  @override
  List<String> get flags => const [
    'send',
    'receive',
    'resume',
    DropSender.foldersFlag,
    UploadTickets.flag,
  ];

  /// Newest first.
  List<Transfer> get transfers => registry.all;

  /// The whole list after each change.
  Stream<List<Transfer>> get changes => registry.changes;

  /// Each transfer as it changes.
  Stream<Transfer> get updates => registry.updates;

  bool get autoAccept =>
      host.settings.get<bool>(DropSettings.autoAccept) ?? true;

  Future<void> setAutoAccept(bool value) =>
      host.settings.set(DropSettings.autoAccept, value);

  /// Sharing once with Ferret devices that aren't paired, where the
  /// engine offers it.
  GuestHost? get _guests => switch (host) {
    final GuestHost guests => guests,
    _ => null,
  };

  /// The session with [deviceId]: a paired device's, or a guest's.
  Session? _sessionFor(String deviceId) =>
      host.sessionFor(deviceId) ?? _guests?.guestSessionFor(deviceId);

  /// Ferret devices nearby that aren't paired and take one guest's files
  /// right now.
  List<GuestPeer> get guestTargets => _guests?.guestPeers ?? const [];

  /// [guestTargets] each time it changes.
  Stream<List<GuestPeer>> get guestTargetChanges =>
      _guests?.guestPeerChanges ?? const Stream.empty();

  /// Lets one Ferret device that isn't paired send here until the window
  /// is closed. Null where the engine takes no guests.
  GuestWindow? openToGuests() => _guests?.openToGuests();

  bool _isGuestTarget(String deviceId) =>
      host.sessionFor(deviceId) == null &&
      guestTargets.any((peer) => peer.deviceId == deviceId);

  /// Connected devices that can receive drops.
  List<Session> get targets => [
    for (final session in host.sessions)
      if (session.supports(featureId)) session,
  ];

  @override
  Future<void> onStart() async {
    final store = _storeFactory(host.settings);
    localSend = LocalSendBridge(
      registry: registry,
      store: store,
      settings: host.settings,
      describeSelf: _describeSelf,
      secrets: _secrets,
      options: localSendOptions,
      sources: sources,
      multicastNeed: multicastNeed,
    );
    unawaited(localSend.start());
    if (localSendOptions.pausesInBackground) {
      _lifecycle = AppLifecycleListener(
        onHide: () => unawaited(localSend.suspend()),
        onShow: () => unawaited(localSend.resume()),
      );
    }

    quickShare = QuickShareBridge(
      registry: registry,
      store: store,
      settings: host.settings,
      describeSelf: _describeSelfForQuickShare,
      options: quickShareOptions,
    );
    _sender = DropSender(
      featureId: featureId,
      registry: registry,
      sessionFor: _sessionFor,
      deviceName: _deviceName,
      chunkSize: chunkSize,
      ackEvery: ackEvery,
      sources: sources,
    );
    _receiver = DropReceiver(
      featureId: featureId,
      registry: registry,
      store: store,
      sessionFor: _sessionFor,
      deviceName: _deviceName,
      autoAccept: () => autoAccept,
    );
    _tickets = UploadTickets(
      featureId: featureId,
      localSend: () => localSend,
      deviceName: _deviceName,
      autoAccept: () => autoAccept,
      sources: sources,
      freeBytes: store.freeBytes,
    );
    if (Platform.isIOS) {
      backgroundUploads = BackgroundUploadChannel(
        requestUploadTicket,
        cancel: cancelUploadTicket,
      )..attach();
    }
  }

  /// Stops and resumes receiving from LocalSend as Ferret leaves and comes
  /// back to the front, where [LocalSendOptions.pausesInBackground].
  AppLifecycleListener? _lifecycle;

  @override
  Future<void> stop() async {
    backgroundUploads?.detach();
    backgroundUploads = null;
    _lifecycle?.dispose();
    _lifecycle = null;
    await localSend.dispose();
    await quickShare.dispose();
    await _receiver.dispose();
  }

  /// Sends the files at [paths] to [deviceId]. A folder sends its whole
  /// tree; missing files are skipped. Returns null when nothing is left to
  /// send. [temporary] files are deleted once the transfer ends, and
  /// shared `content://` URIs let go.
  Future<Transfer?> sendFiles(
    String deviceId,
    List<String> paths, {
    bool temporary = false,
  }) async {
    final outgoing = await OutgoingFiles.fromPaths(paths, sources: sources);
    if (outgoing.isEmpty) {
      return null;
    }

    if (LocalSendIds.isLocalSend(deviceId)) {
      return localSend.sendFiles(
        deviceId,
        outgoing.files,
        temporary: temporary,
      );
    }

    final guest = await _reachGuest(deviceId);
    final transfer = _sender.sendFiles(
      deviceId,
      outgoing.files,
      temporary: temporary,
      skipped: outgoing.skipped,
    );
    if (guest != null) {
      _closeAfter(transfer, guest);
    }

    return transfer;
  }

  /// Opens a guest session first when [deviceId] is a Ferret device that
  /// isn't paired and takes guests. Null for a paired device, or when the
  /// guest session couldn't open; the transfer then says it isn't
  /// connected.
  Future<Session?> _reachGuest(String deviceId) async {
    final guests = _guests;
    if (guests == null || !_isGuestTarget(deviceId)) {
      return null;
    }

    try {
      return await guests.visitAsGuest(deviceId);
    } on GuestFailure catch (failure) {
      printWarning('Could not share with $deviceId as a guest', failure);
      return null;
    }
  }

  /// A guest shares once: its session ends with the transfer.
  void _closeAfter(Transfer transfer, Session session) {
    late final StreamSubscription<Transfer> watch;
    watch = registry.updates
        .where((update) => update.id == transfer.id && !update.status.isActive)
        .listen((_) {
          unawaited(watch.cancel());
          unawaited(session.close());
        });
  }

  /// Asks the paired computer [deviceId] to take the files at [paths] over
  /// its LocalSend HTTPS upload, so an iPhone can hand the upload to the
  /// system and let it finish after Ferret left the screen. The computer
  /// accepts as it does a Ferret transfer, and lists the transfer itself;
  /// this device only gets what the upload needs.
  Future<UploadTicketAnswer> requestUploadTicket(
    String deviceId,
    List<String> paths,
  ) async {
    final session = host.sessionFor(deviceId);
    if (session == null) {
      return (upload: null, refusal: UploadTicketRefusal.notConnected);
    }

    return _tickets.request(session, paths);
  }

  /// Tells the computer [deviceId] that the upload ticket [sessionId] it
  /// gave won't be used, such as when iOS would not start the upload.
  Future<void> cancelUploadTicket(String deviceId, String sessionId) async {
    final session = host.sessionFor(deviceId);
    if (session == null) {
      return;
    }

    await _tickets.cancel(session, sessionId);
  }

  /// Sends the files of the folder transfer [id] on their own, without
  /// their folders, for a device too old to take folders, and drops the
  /// stopped one from the list.
  Future<Transfer?> sendLoose(String id) async {
    final transfer = registry[id];
    if (transfer == null || !transfer.isOutgoing || transfer.isLocalSend) {
      return null;
    }

    final files = [
      for (final file in transfer.files)
        if (file.location case final path?) ?await sources.describe(path),
    ];
    if (files.isEmpty) {
      return null;
    }

    if (_sender.owns(id)) {
      await _sender.cancel(id);
    }

    registry.remove(id);
    return _sender.sendFiles(transfer.deviceId, files);
  }

  /// Sends [text] to the paired device [deviceId]. Text for a LocalSend
  /// device goes through [localSend].
  Transfer sendText(String deviceId, String text) =>
      _sender.sendText(deviceId, text);

  /// Sends [text] once to [deviceId], a Ferret device that isn't paired
  /// and takes guests, such as a link or what was on the clipboard. It
  /// waits for a yes there like files do.
  Future<Transfer> sendTextToGuest(String deviceId, String text) async {
    final guest = await _reachGuest(deviceId);
    final transfer = _sender.sendText(deviceId, text);
    if (guest != null) {
      _closeAfter(transfer, guest);
    }

    return transfer;
  }

  Future<void> cancel(String id) async {
    if (localSend.owns(id)) {
      await localSend.cancel(id);
      return;
    }

    if (quickShare.owns(id)) {
      await quickShare.cancel(id);
      return;
    }

    if (_sender.owns(id)) {
      await _sender.cancel(id);
      return;
    }

    await _receiver.cancel(id);
  }

  /// Whether Retry can pick [transfer] up again from this device.
  bool canRetry(Transfer transfer) {
    // A guest session ends with its transfer, so there is nothing to
    // pick up again.
    if (!transfer.canRetry ||
        transfer.failure == .pinRequired ||
        transfer.isGuest) {
      return false;
    }

    if (transfer.isLocalSend) {
      return localSend.sender.owns(transfer.id);
    }

    return switch (transfer.isOutgoing) {
      true => _sender.owns(transfer.id),
      false => _receiver.ownsJob(transfer.id),
    };
  }

  Future<void> retry(String id) async {
    if (localSend.sender.owns(id)) {
      await localSend.sender.retry(id);
      return;
    }

    if (_sender.owns(id)) {
      await _sender.retry(id);
      return;
    }

    await _receiver.retry(id);
  }

  /// Whether [transfer] stopped because the LocalSend receiver wants a
  /// PIN, and can be sent again with one.
  bool needsPin(Transfer transfer) =>
      transfer.status == .failed &&
      transfer.failure == .pinRequired &&
      localSend.sender.owns(transfer.id);

  /// Offers a LocalSend transfer again with the receiver's [pin].
  Future<void> retryWithPin(String id, String pin) =>
      localSend.sender.retry(id, pin: pin);

  /// Accepts or declines an offer waiting for this device's answer.
  void answer(String id, {required bool accept}) {
    if (localSend.receiver.owns(id)) {
      localSend.receiver.answer(id, accept: accept);
      return;
    }

    if (quickShare.owns(id)) {
      quickShare.receiver.answer(id, accept: accept);
      return;
    }

    _receiver.answer(id, accept: accept);
  }

  /// Removes a finished transfer from the list.
  void dismiss(String id) {
    if (registry[id]?.status.isActive ?? true) {
      return;
    }

    registry.remove(id);
  }

  void clearFinished() => registry.clearFinished();

  @override
  void onSessionOpened(Session session) {
    _receiver.onSessionOpened(session);
    _sender.onSessionOpened(session);
  }

  @override
  void onSessionClosed(Session session) => _receiver.onSessionClosed(session);

  @override
  Future<GeneratedMessage?> onEnvelope(
    Session session,
    Envelope envelope,
  ) async {
    if (payloadOf(envelope, Chunk.new) case final chunk?) {
      final received = await _receiver.onChunk(session, chunk);
      if (received == null && envelope.expectsReply) {
        await session
            .replyError(envelope, .ERROR_CODE_CANCELLED)
            .catchError((Object _) {});
      }

      return received;
    }

    if (payloadOf(envelope, TransferOffer.new) case final offer?) {
      return _receiver.onOffer(session, offer);
    }

    if (payloadOf(envelope, FileComplete.new) case final complete?) {
      return _receiver.onFileComplete(session, complete);
    }

    if (payloadOf(envelope, TransferComplete.new) case final complete?) {
      await _receiver.onTransferComplete(session, complete);
      return null;
    }

    // A guest brings files to accept here, nothing else.
    if (session.isGuest &&
        (envelope.type == UploadTicketRequest().payloadType ||
            envelope.type == UploadTicketCancel().payloadType)) {
      printDebug('Drop ignored an upload ticket from a guest');
      return null;
    }

    if (payloadOf(envelope, UploadTicketRequest.new) case final request?) {
      return _tickets.issue(session, request);
    }

    if (payloadOf(envelope, UploadTicketCancel.new) case final cancel?) {
      await _tickets.onCancel(session, cancel);
      return null;
    }

    if (payloadOf(envelope, ResumeRequest.new) case final request?) {
      await _sender.onResumeRequest(session, request);
      return null;
    }

    if (payloadOf(envelope, Cancel.new) case final cancel?) {
      await _sender.onCancel(session, cancel);
      await _receiver.onCancel(session, cancel);
      return null;
    }

    printDebug('Drop ignored ${envelope.type}');
    return null;
  }

  String _deviceName(String deviceId) {
    final guest = _guests?.guestSessionFor(deviceId)?.remoteDevice?.name;
    if (guest != null &&
        guest.isNotEmpty &&
        host.trustStore[deviceId] == null) {
      return guest;
    }

    return host.displayNameOf(deviceId);
  }

  ({String alias, String model, LocalSendDeviceType type}) _describeSelf() {
    final device = host.localDevice;
    return (
      alias: device.name,
      model: switch (device.platform) {
        .PLATFORM_ANDROID => 'Android',
        .PLATFORM_IOS => 'iOS',
        .PLATFORM_MACOS => 'macOS',
        .PLATFORM_LINUX => 'Linux',
        .PLATFORM_WINDOWS => 'Windows',
        _ => 'Ferret',
      },
      type: switch (device.formFactor) {
        .FORM_FACTOR_PHONE || .FORM_FACTOR_TABLET => .mobile,
        .FORM_FACTOR_SERVER => .server,
        .FORM_FACTOR_LAPTOP || .FORM_FACTOR_DESKTOP => .desktop,
        _ => switch (device.platform) {
          .PLATFORM_ANDROID || .PLATFORM_IOS => .mobile,
          .PLATFORM_CLI => .headless,
          _ => .desktop,
        },
      },
    );
  }

  ({String name, QuickShareDeviceKind kind}) _describeSelfForQuickShare() {
    final device = host.localDevice;
    return (
      name: device.name,
      kind: switch (device.formFactor) {
        .FORM_FACTOR_PHONE => .phone,
        .FORM_FACTOR_TABLET => .tablet,
        .FORM_FACTOR_LAPTOP || .FORM_FACTOR_DESKTOP => .laptop,
        _ => switch (device.platform) {
          .PLATFORM_ANDROID || .PLATFORM_IOS => .phone,
          .PLATFORM_MACOS || .PLATFORM_LINUX || .PLATFORM_WINDOWS => .laptop,
          _ => .unknown,
        },
      },
    );
  }

  static ReceiveStore _defaultStore(SettingsStore settings) =>
      FolderReceiveStore(() => ReceiveFolders.path(settings));
}
