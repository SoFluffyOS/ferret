import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:drop/models/models.dart';
import 'package:drop/services/drop_receiver.dart';
import 'package:drop/services/localsend/localsend_bridge.dart';
import 'package:drop/services/outgoing_files.dart';
import 'package:drop/services/send_sources.dart';
import 'package:engine/engine.dart';
import 'package:fixnum/fixnum.dart';
import 'package:interop_localsend/interop_localsend.dart';
import 'package:protocol/drop.dart';

/// Upload tickets: a paired phone asks over its encrypted Ferret session
/// to upload files over the computer's LocalSend HTTPS server, and gets
/// the port, the certificate to pin, the session and a token per file. No
/// LocalSend device on the network can get or guess those, so the
/// computer takes these uploads without its LocalSend prompt.
///
/// Tickets don't follow the LocalSend switch in Drop's settings: that one
/// is about LocalSend apps on other people's devices, and a ticket only
/// ever goes to one of the user's own paired devices, over Ferret.
class UploadTickets {
  UploadTickets({
    required this.featureId,
    required this.localSend,
    required this.deviceName,
    required this.autoAccept,
    this.sources = const SendSources(),
    this.freeBytes,
  });

  /// Announced in drop's FeatureSupport by devices that hand out tickets.
  static const flag = 'upload_ticket';

  /// How long the phone waits for an answer, which may need someone on
  /// the computer to say yes first.
  static const answerTimeout = Duration(minutes: 2, seconds: 15);

  /// The biggest file a ticket takes. A bigger size is a lie, and could
  /// make the free space check overflow.
  static const maxFileBytes = 1 << 40;

  static const _maxBytes = (1 << 63) - 1;

  final String featureId;
  final LocalSendBridge Function() localSend;
  final String Function(String deviceId) deviceName;
  final bool Function() autoAccept;
  final SendSources sources;

  /// The bytes free where received files go, or null when unknown. A
  /// ticket for files that don't fit is refused up front, as a Ferret
  /// offer is, instead of failing halfway through the upload.
  final Future<int?> Function()? freeBytes;

  /// On the phone: asks the computer on [session] to take the files at
  /// [paths]. Folders go as their files, without the folder.
  Future<UploadTicketAnswer> request(
    Session session,
    List<String> paths,
  ) async {
    final flags = session.remoteFeature(featureId)?.flags ?? const [];
    if (!flags.contains(flag)) {
      return (upload: null, refusal: UploadTicketRefusal.unsupported);
    }

    final host = session.remoteHost;
    if (host == null || host.isEmpty) {
      return (upload: null, refusal: UploadTicketRefusal.notLocal);
    }

    final outgoing = await OutgoingFiles.fromPaths(paths, sources: sources);
    if (outgoing.isEmpty) {
      return (upload: null, refusal: UploadTicketRefusal.nothingToSend);
    }

    final files = outgoing.files;
    final request = UploadTicketRequest(
      files: [
        for (final file in files)
          FileInfo(
            name: file.name,
            size: Int64(file.size),
            mime: file.mime,
            modifiedMs: switch (file.modified) {
              final modified? => Int64(modified.millisecondsSinceEpoch),
              null => null,
            },
          ),
      ],
    );

    final UploadTicket ticket;
    try {
      ticket = await session.call(
        featureId,
        request,
        UploadTicket.new,
        timeout: answerTimeout,
      );
    } on Object catch (error) {
      printWarning('Upload ticket request failed: ${error.runtimeType}');
      return (upload: null, refusal: UploadTicketRefusal.failed);
    }

    if (!ticket.accepted) {
      return (upload: null, refusal: _refusalOf(ticket.reason));
    }

    if (ticket.files.length != files.length || ticket.port == 0) {
      return (upload: null, refusal: UploadTicketRefusal.failed);
    }

    final upload = BackgroundUpload(
      deviceId: session.remoteDeviceId,
      deviceName: deviceName(session.remoteDeviceId),
      host: host,
      port: ticket.port,
      fingerprint: ticket.certificateSha256.toLowerCase(),
      sessionId: ticket.sessionId,
      files: [
        for (final (index, file) in files.indexed)
          BackgroundUploadFile(
            path: file.path,
            name: file.name,
            size: file.size,
            fileId: ticket.files[index].fileId,
            token: ticket.files[index].token,
          ),
      ],
    );
    return (upload: upload, refusal: null);
  }

  /// On the computer: answers [request] from the paired device on
  /// [session]. The upload must come from the address that session comes
  /// from.
  Future<UploadTicket> issue(
    Session session,
    UploadTicketRequest request,
  ) async {
    final address = InternetAddress.tryParse(session.remoteHost ?? '');
    if (address == null) {
      return UploadTicket(reason: .DECLINE_REASON_NOT_LOCAL);
    }

    final files = [
      for (final (index, file) in request.files.indexed)
        LocalSendFile(
          id: '$index',
          fileName: file.name,
          size: file.size.toInt(),
          fileType: switch (file.mime.isEmpty) {
            true => LocalSendFile.defaultType,
            false => file.mime,
          },
          sha256: _hexOf(file.sha256),
          modified: switch (file.modifiedMs.toInt()) {
            final millis when millis > 0 => .fromMillisecondsSinceEpoch(millis),
            _ => null,
          },
        ),
    ];
    final malformed = files.any(
      (file) =>
          file.fileName.trim().isEmpty ||
          file.size < 0 ||
          file.size > maxFileBytes,
    );
    if (malformed) {
      return UploadTicket(reason: .DECLINE_REASON_INVALID);
    }

    if (await _shortOfSpace(files)) {
      return UploadTicket(reason: .DECLINE_REASON_STORAGE);
    }

    final admitted = await localSend().admitPaired(
      deviceId: session.remoteDeviceId,
      deviceName: deviceName(session.remoteDeviceId),
      address: address,
      files: files,
      ask: !autoAccept(),
    );
    final ticket = admitted.ticket;
    if (ticket == null) {
      return UploadTicket(reason: _reasonOf(admitted.refusal));
    }

    if (session.isClosed) {
      await localSend().cancelTicket(
        ticket.session.sessionId,
        deviceId: session.remoteDeviceId,
      );
      return UploadTicket(reason: .DECLINE_REASON_UNSPECIFIED);
    }

    return UploadTicket(
      accepted: true,
      port: ticket.port,
      certificateSha256: ticket.fingerprint.toLowerCase(),
      sessionId: ticket.session.sessionId,
      files: [
        for (final file in files)
          UploadSlot(
            fileId: file.id,
            token: ticket.session.files[file.id] ?? '',
          ),
      ],
    );
  }

  /// On the phone: tells the computer on [session] that the upload
  /// session [sessionId] it issued won't be used, so it stops waiting for
  /// it.
  Future<void> cancel(Session session, String sessionId) async {
    try {
      await session.send(featureId, UploadTicketCancel(sessionId: sessionId));
    } on Object catch (error) {
      printWarning('Cancelling an upload ticket failed: ${error.runtimeType}');
    }
  }

  /// On the computer: the device on [session] won't use the ticket it got.
  Future<void> onCancel(Session session, UploadTicketCancel cancel) =>
      localSend().cancelTicket(
        cancel.sessionId,
        deviceId: session.remoteDeviceId,
      );

  Future<bool> _shortOfSpace(List<LocalSendFile> files) async {
    final read = freeBytes;
    if (read == null) {
      return false;
    }

    final int? free;
    try {
      free = await read();
    } on Object catch (error) {
      printDebug('Drop could not read the free space: ${error.runtimeType}');
      return false;
    }

    if (free == null) {
      return false;
    }

    final needed = files.fold<int>(
      DropReceiver.spaceMargin,
      (total, file) => _addCapped(total, file.size),
    );
    return free < needed;
  }

  static int _addCapped(int total, int size) =>
      switch (total > _maxBytes - size) {
        true => _maxBytes,
        false => total + size,
      };

  static String? _hexOf(List<int> digest) {
    if (digest.length != 32) {
      return null;
    }

    return [
      for (final byte in digest) byte.toRadixString(16).padLeft(2, '0'),
    ].join();
  }

  static DeclineReason _reasonOf(UploadTicketRefusal? refusal) =>
      switch (refusal) {
        .declined => .DECLINE_REASON_DECLINED,
        .timedOut => .DECLINE_REASON_TIMEOUT,
        .invalid => .DECLINE_REASON_INVALID,
        .storage => .DECLINE_REASON_STORAGE,
        .busy => .DECLINE_REASON_BUSY,
        .notLocal => .DECLINE_REASON_NOT_LOCAL,
        _ => .DECLINE_REASON_UNSPECIFIED,
      };

  static UploadTicketRefusal _refusalOf(DeclineReason reason) =>
      switch (reason) {
        .DECLINE_REASON_DECLINED => .declined,
        .DECLINE_REASON_TIMEOUT => .timedOut,
        .DECLINE_REASON_INVALID => .invalid,
        .DECLINE_REASON_STORAGE => .storage,
        .DECLINE_REASON_BUSY => .busy,
        .DECLINE_REASON_NOT_LOCAL => .notLocal,
        _ => .failed,
      };
}
