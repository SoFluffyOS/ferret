import 'dart:async';

import 'package:core/core.dart';
import 'package:drop/feature/drop_feature.dart';
import 'package:drop/l10n/l10n.dart';
import 'package:drop/models/models.dart';
import 'package:feature_kit/feature_kit.dart';

/// Files dropped on Ferret, on their way to one or several devices: one
/// transfer for each, followed and cancelled as one send.
class DroppedFiles {
  DroppedFiles({
    required this.feature,
    required this.deviceIds,
    required this.paths,
    required this.temporary,
    required this.l10n,
    required this.mayGo,
  });

  final DropFeature feature;
  final List<String> deviceIds;
  final List<String> paths;

  /// Whether the files are deleted once they were sent.
  final bool temporary;
  final DropLocalizations l10n;

  /// Asked again once a folder's files were read: false, such as Ferret
  /// locked meanwhile, and nothing is offered.
  final bool Function() mayGo;

  StreamController<FilesSendProgress> _progress = StreamController();

  /// The transfer to each of [deviceIds], by its place there, once offered.
  final Map<int, String> _transferIds = {};
  StreamSubscription<Transfer>? _updates;

  /// Every device was offered the files, or had nothing to be offered.
  bool _isOffered = false;
  bool _isCancelled = false;

  /// Starts reading and offering the files. Call it once.
  FilesSend send() => _follow(_offer);

  /// Goes on once it failed. A transfer that can be picked up again goes on
  /// itself, from where it stopped: a new one next to it would send the
  /// files twice, as a paused one resumes when its device is back.
  FilesSend _retry() {
    _progress = StreamController();
    _isOffered = false;
    _isCancelled = false;
    return _follow(_offerAgain);
  }

  FilesSend _follow(Future<void> Function() offer) {
    _updates = feature.updates
        .where((transfer) => _transferIds.containsValue(transfer.id))
        .listen((_) => _report());
    // Whoever stops listening lets go of the transfers' updates too.
    _progress.onCancel = _updates?.cancel;
    unawaited(offer());
    return FilesSend(_progress.stream, cancel: _cancel, retry: _retry);
  }

  Future<void> _offer() async {
    for (var place = 0; place < deviceIds.length; place++) {
      await _offerAt(place);
      if (_isCancelled) {
        return;
      }
    }

    _isOffered = true;
    _report();
  }

  Future<void> _offerAgain() async {
    for (var place = 0; place < deviceIds.length; place++) {
      await _retryAt(place);
      if (_isCancelled) {
        return;
      }
    }

    _isOffered = true;
    _report();
  }

  Future<void> _offerAt(int place) async {
    final transfer = await _offerTo(deviceIds[place]);
    if (transfer == null) {
      return;
    }

    _transferIds[place] = transfer.id;
    if (_isCancelled) {
      await feature.cancel(transfer.id);
      return;
    }

    _report();
  }

  /// Leaves alone what arrived, is on its way, or was stopped here.
  Future<void> _retryAt(int place) async {
    final transfer = feature.registry[_transferIds[place] ?? ''];
    if (transfer == null) {
      await _offerAt(place);
      return;
    }

    if (!_isBroken(transfer) || _isStoppedHere(transfer) || !mayGo()) {
      return;
    }

    if (feature.canRetry(transfer)) {
      await feature.retry(transfer.id);
      return;
    }

    await _offerAt(place);
  }

  /// Null when nothing could be offered. One device's trouble keeps the
  /// files from no other.
  Future<Transfer?> _offerTo(String deviceId) async {
    try {
      return await feature.sendFiles(
        deviceId,
        paths,
        temporary: temporary,
        mayGo: () => !_isCancelled && mayGo(),
      );
    } on Object catch (error) {
      printWarning('Offering dropped files failed', error.runtimeType);
      return null;
    }
  }

  Future<void> _cancel() async {
    if (_isCancelled) {
      return;
    }

    _isCancelled = true;
    _finish(const FilesSendCancelled());

    await Future.wait([
      for (final id in _transferIds.values)
        if (feature.registry[id]?.status case final status?
            when status != .done && status != .cancelled)
          feature.cancel(id),
    ]);
  }

  void _report() {
    if (_progress.isClosed) {
      return;
    }

    final progress = _summary();
    if (progress is FilesSending) {
      _progress.add(progress);
      return;
    }

    _finish(progress);
  }

  void _finish(FilesSendProgress outcome) {
    if (_progress.isClosed) {
      return;
    }

    _progress.add(outcome);
    unawaited(_updates?.cancel());
    unawaited(_progress.close());
  }

  /// One summary of several transfers, once all are offered: failed as
  /// soon as one fails, sent once all are done, otherwise how far they got
  /// together. One the person stopped in Activity counts no more, and with
  /// all of them stopped the send was cancelled.
  FilesSendProgress _summary() {
    final transfers = [
      for (final id in _transferIds.values) ?feature.registry[id],
    ];
    final wanted = [
      for (final transfer in transfers)
        if (!_isStoppedHere(transfer)) transfer,
    ];
    if (!_isOffered) {
      return FilesSending(_progressOf(wanted) / deviceIds.length);
    }

    if (_transferIds.isEmpty) {
      return FilesSendFailed(l10n.noticeNothingBody);
    }

    if (wanted.isEmpty && transfers.isNotEmpty) {
      return const FilesSendCancelled();
    }

    final broken = [
      for (final transfer in wanted)
        if (_isBroken(transfer)) transfer,
    ];
    if (broken.isNotEmpty) {
      return FilesSendFailed(
        TransferTexts(l10n).failure(broken.first),
        canResume: broken.every(feature.canResume),
      );
    }

    if (wanted.every((transfer) => transfer.status == .done)) {
      return FilesSent(
        names: [
          for (final transfer in wanted)
            for (final file in transfer.files) file.name,
        ],
      );
    }

    return FilesSending(_progressOf(wanted) / wanted.length);
  }

  static double _progressOf(List<Transfer> transfers) =>
      transfers.fold(0, (sum, transfer) => sum + transfer.progress);

  static bool _isBroken(Transfer transfer) =>
      transfer.status == .failed || transfer.status == .cancelled;

  static bool _isStoppedHere(Transfer transfer) =>
      transfer.status == .cancelled && transfer.failure != .cancelledByPeer;
}
