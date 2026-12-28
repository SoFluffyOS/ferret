import 'dart:math';

import 'package:drop/l10n/generated/drop_localizations.dart';
import 'package:drop/models/models.dart';
import 'package:drop/services/localsend/localsend.dart' show LocalSendIds;
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show StringCharacters;
import 'package:interop_localsend/interop_localsend.dart' show Fingerprints;
import 'package:intl/intl.dart';

/// Plain-word descriptions of a transfer, shared by the home card and the
/// notices.
class TransferTexts {
  const TransferTexts(this.l10n);

  final DropLocalizations l10n;

  static const _kilo = 1024;
  static const _namesShown = 3;
  static const _nameLength = 28;
  static const _nameEnd = 10;

  String title(Transfer transfer) {
    if (transfer.isText) {
      return preview(transfer.text ?? '');
    }

    if (transfer.folderName case final folder?) {
      return folder;
    }

    return l10n.transferFiles(transfer.files.length, transfer.files.first.name);
  }

  /// How much arrived: the bytes, and for a folder the files as well, as
  /// in "120 of 340 files · 1.2 GB" before "of 3.4 GB".
  String done(Transfer transfer) {
    final bytes = size(transfer.bytesDone);
    if (!transfer.isFolder) {
      return bytes;
    }

    return l10n.folderProgressDone(
      l10n.folderFilesDone(transfer.filesDone, transfer.files.length),
      bytes,
    );
  }

  /// What a sent folder left out, such as links, as a line under it.
  List<String> folderDetails(Transfer transfer) => [
    if (transfer.isFolder && transfer.skipped > 0)
      l10n.folderSkipped(transfer.skipped),
  ];

  /// The first line of [text], shortened.
  String preview(String text) {
    final firstLine = text.trim().split('\n').first;
    if (firstLine.isEmpty) {
      return l10n.transferText;
    }

    if (firstLine.length <= 80) {
      return firstLine;
    }

    return '${firstLine.substring(0, 80)}…';
  }

  String status(Transfer transfer) {
    final device = transfer.deviceName;
    return switch (transfer.status) {
      .waiting => switch (transfer.isOutgoing) {
        true => l10n.statusWaitingOutgoing(device),
        false => l10n.statusWaitingIncoming(device),
      },
      .transferring => switch (transfer.isOutgoing) {
        true => l10n.statusSending(
          device,
          done(transfer),
          size(transfer.totalBytes),
        ),
        false => l10n.statusReceiving(
          device,
          done(transfer),
          size(transfer.totalBytes),
        ),
      },
      .verifying => l10n.statusVerifying,
      .done => switch ((transfer.isOutgoing, transfer.isText)) {
        (true, _) => l10n.statusSent(device),
        (false, true) => l10n.statusTextReceived(device),
        (false, false) => l10n.statusReceived(device),
      },
      .failed => failure(transfer),
      .cancelled => switch (transfer.failure) {
        TransferFailure.cancelledByPeer => l10n.failureCancelledByPeer(device),
        TransferFailure.declined => declined(transfer),
        _ => l10n.statusCancelled,
      },
    };
  }

  /// How far a transfer under way is, without the device its line already
  /// names: "26 MB of 42 MB · 1 min left", the time once the speed is
  /// known. Waiting and checking say so in a few words. Over a slow link
  /// ([isWeak]) it says why it crawls, first, where a short line keeps it.
  String progress(Transfer transfer, {bool isWeak = false}) {
    return switch (transfer.status) {
      .waiting => switch (transfer.isOutgoing) {
        true => l10n.activityWaiting,
        false => status(transfer),
      },
      .transferring => _weak(
        switch (transfer.eta) {
          final left? => l10n.activityProgressEta(
            done(transfer),
            size(transfer.totalBytes),
            eta(left),
          ),
          _ => l10n.activityProgress(
            done(transfer),
            size(transfer.totalBytes),
          ),
        },
        isWeak: isWeak,
      ),
      _ => status(transfer),
    };
  }

  String _weak(String line, {required bool isWeak}) => switch (isWeak) {
    true => l10n.progressWeak(line),
    false => line,
  };

  /// "Show in Finder" on a Mac, where people know Finder by name, "Show in
  /// folder" elsewhere.
  String revealLabel({TargetPlatform? platform}) =>
      switch (platform ?? defaultTargetPlatform) {
        .macOS => l10n.actionRevealFinder,
        _ => l10n.actionReveal,
      };

  /// Where to make room after files didn't fit: Open Settings on Android,
  /// Show in Finder (or folder) on a computer.
  String makeRoomLabel({TargetPlatform? platform}) =>
      switch (platform ?? defaultTargetPlatform) {
        .android => l10n.actionStorageSettings,
        final other => revealLabel(platform: other),
      };

  /// Speed and time left while bytes move, or null. Over a slow link
  /// ([isWeak]) it says so.
  String? speed(Transfer transfer, {bool isWeak = false}) {
    if (transfer.status != .transferring || transfer.bytesPerSecond <= 0) {
      return null;
    }

    final perSecond = size(transfer.bytesPerSecond.round());
    if (transfer.eta case final left?) {
      return _weak(l10n.statusSpeedEta(perSecond, eta(left)), isWeak: isWeak);
    }

    return _weak(l10n.statusSpeed(perSecond), isWeak: isWeak);
  }

  /// Why it stopped, how far it got and the file it stopped at: "120 of
  /// 340 files · IMG_1120.jpg: Pixel 7 couldn't save the file."
  String failure(Transfer transfer) {
    if (transfer.isPaused) {
      return paused(transfer);
    }

    final reason = _reason(transfer);
    return [
      ?_arrived(transfer),
      switch (transfer.stoppedAt) {
        final file? when transfer.files.length > 1 => l10n.failureAt(
          shortName(file.name),
          reason,
        ),
        _ => reason,
      },
    ].join(' · ');
  }

  /// [name] cut in the middle when it is long, so its start and its
  /// extension stay readable: "Holiday in Da…rt 2.mov".
  static String shortName(String name) {
    final letters = name.characters;
    if (letters.length <= _nameLength) {
      return name;
    }

    final start = letters.take(_nameLength - _nameEnd - 1);
    return '$start…${letters.takeLast(_nameEnd)}';
  }

  /// What a stopped transfer keeps for when it goes on, or null when it
  /// would start over.
  String? _arrived(Transfer transfer) {
    if (transfer.isText || transfer.isUnpaired || !transfer.hasKeptProgress) {
      return null;
    }

    if (transfer.files.length > 1) {
      return l10n.folderFilesDone(transfer.filesDone, transfer.files.length);
    }

    return l10n.activityProgress(
      size(transfer.bytesDone),
      size(transfer.totalBytes),
    );
  }

  String _reason(Transfer transfer) {
    final device = transfer.deviceName;
    return switch (transfer.failure) {
      TransferFailure.declined => declined(transfer),
      TransferFailure.timedOut => l10n.failureTimedOut(device),
      TransferFailure.disconnected => switch (transfer.isOutgoing) {
        true => l10n.failureDisconnectedSending(device),
        false => l10n.failureDisconnected(device),
      },
      TransferFailure.notConnected => l10n.failureNotConnected(device),
      TransferFailure.unsupported => l10n.failureUnsupported(device),
      TransferFailure.foldersUnsupported => l10n.failureFoldersUnsupported(
        device,
      ),
      TransferFailure.storage => switch (transfer.isOutgoing) {
        true => l10n.failureStorageSending(device),
        false => l10n.failureStorage,
      },
      TransferFailure.outOfSpace => outOfSpace(transfer),
      TransferFailure.checksum => l10n.failureChecksum,
      TransferFailure.sourceChanged => l10n.failureSourceChanged,
      TransferFailure.cancelledByPeer => l10n.failureCancelledByPeer(device),
      TransferFailure.unknownTransfer => l10n.failureUnknownTransfer(device),
      TransferFailure.pinRequired => l10n.failurePinRequired(device),
      TransferFailure.tooManyAttempts => l10n.failureTooManyAttempts(device),
      TransferFailure.busy => l10n.failureBusy(device),
      TransferFailure.unreachable => switch (LocalSendIds.isLocalSend(
        transfer.deviceId,
      )) {
        true => l10n.failureUnreachable(device),
        false => l10n.failureNotConnected(device),
      },
      TransferFailure.untrusted => l10n.failureUntrusted(device),
      TransferFailure.connectionLost => l10n.failureConnectionLost(device),
      TransferFailure.protocol || null => switch (transfer.isQuickShare) {
        true => l10n.failureQuickShare(device),
        false => l10n.failureProtocol(device),
      },
    };
  }

  /// Who said no: the other device for a send, this one for an offer it
  /// turned down.
  String declined(Transfer transfer) => switch (transfer.isOutgoing) {
    true => l10n.failureDeclined(transfer.deviceName),
    false => l10n.statusDeclined,
  };

  /// Files the receiving device turned down because they don't fit:
  /// what they need against what was free there.
  String outOfSpace(Transfer transfer) {
    final needed = size(transfer.totalBytes - transfer.bytesDone);
    final free = size(transfer.freeBytes ?? 0);
    return switch (transfer.isOutgoing) {
      true => l10n.failureOutOfSpaceSending(transfer.deviceName, needed, free),
      false => l10n.failureOutOfSpace(title(transfer), needed, free),
    };
  }

  /// A transfer that stopped because the device went away: how far it got,
  /// and that it goes on by itself.
  String paused(Transfer transfer) {
    final device = transfer.deviceName;
    if (transfer.bytesDone <= 0 || transfer.isText) {
      return l10n.statusWaitingForDevice(device);
    }

    return l10n.statusPaused(
      done(transfer),
      size(transfer.totalBytes),
      device,
    );
  }

  /// What to know before accepting an offer from a device that isn't
  /// paired: for LocalSend what the device says it is and its
  /// fingerprint, for Quick Share the PIN and for a Ferret guest the code
  /// to compare with the other screen, then the files and their size.
  /// While this device waits for a Ferret device that isn't paired to say
  /// yes, the code to check there. Empty for paired devices.
  List<String> offerDetails(Transfer transfer) {
    if (transfer.isOutgoing) {
      return switch ((transfer.guestCode, transfer.status)) {
        (final code?, TransferStatus.waiting) => [
          l10n.guestSendingCode(transfer.deviceName, spacedCode(code)),
        ],
        _ => const [],
      };
    }

    if (!transfer.isUnpaired || !transfer.needsAnswer) {
      return const [];
    }

    final names = [
      for (final file in transfer.files.take(_namesShown)) file.name,
    ];
    final more = transfer.files.length - names.length;
    return [
      if (transfer.localSend case final origin?) ...[
        switch (origin.deviceModel.isEmpty) {
          true => origin.address,
          false => l10n.offerFrom(origin.deviceModel, origin.address),
        },
        l10n.offerFingerprint(Fingerprints.short(origin.fingerprint)),
      ],
      if (transfer.quickShare case final origin?) ...[
        l10n.offerPin(origin.pin, transfer.deviceName),
        origin.address,
      ],
      if (transfer.guestCode case final code?)
        l10n.offerCode(spacedCode(code), transfer.deviceName),
      if (more > 0) l10n.offerFilesMore(_list(names), more),
      if (more <= 0 && names.length > 1) l10n.offerFiles(_list(names)),
      if (transfer.files.isNotEmpty)
        l10n.offerTotal(transfer.files.length, size(transfer.totalBytes)),
      l10n.offerWarning(transfer.deviceName),
    ];
  }

  String _list(List<String> names) =>
      ListText.join(names, localeName: l10n.localeName);

  /// Time left in a receive window, as `9:41`.
  String countdown(Duration left) {
    final seconds = (left.inMilliseconds / 1000).ceil();
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  String size(int bytes) {
    final format = NumberFormat('0.#', l10n.localeName);
    if (bytes < _kilo) {
      return l10n.sizeBytes('$bytes');
    }

    if (bytes < _kilo * _kilo) {
      return l10n.sizeKilobytes(format.format(bytes / _kilo));
    }

    if (bytes < _kilo * _kilo * _kilo) {
      return l10n.sizeMegabytes(format.format(bytes / (_kilo * _kilo)));
    }

    return l10n.sizeGigabytes(format.format(bytes / (_kilo * _kilo * _kilo)));
  }

  String eta(Duration left) {
    final seconds = max(1, (left.inMilliseconds / 1000).ceil());
    if (seconds < 60) {
      return l10n.etaSeconds(seconds);
    }

    if (seconds < 3600) {
      return l10n.etaMinutes((seconds / 60).ceil());
    }

    return l10n.etaHours(left.inHours, left.inMinutes % 60);
  }

  /// Six digits as two groups of three, "482 913", easier to compare.
  static String spacedCode(String code) {
    if (code.length != 6) {
      return code;
    }

    return '${code.substring(0, 3)} ${code.substring(3)}';
  }
}
