import 'package:feature_kit/feature_ui/files_send_progress.dart';

/// Something dropped that a feature took to send: how it goes, and the way
/// to stop it. Whoever stops listening to [progress] only stops watching;
/// the send goes on until it is done or [cancel] stops it.
class FilesSend {
  const FilesSend(this.progress, {this.cancel, this.retry});

  /// A send that is over already, such as text that needed no time.
  FilesSend.over(FilesSendProgress outcome)
    : progress = Stream.value(outcome),
      cancel = null,
      retry = null;

  /// How sending goes, ending with sent, failed or cancelled.
  final Stream<FilesSendProgress> progress;

  /// Stops the send on every device it goes to, also while its files are
  /// still being read. Null when it can't be stopped, so nobody is offered
  /// a Cancel that does nothing.
  final Future<void> Function()? cancel;

  /// Once it failed: goes on with what didn't arrive, as a new send to
  /// follow. Null when only the whole thing can be sent again.
  final FilesSend Function()? retry;
}
