/// How sending dropped files is going, for the shell's drop state.
sealed class FilesSendProgress {
  const FilesSendProgress();
}

/// Bytes are moving: [fraction] goes from 0 to 1.
final class FilesSending extends FilesSendProgress {
  const FilesSending(this.fraction);

  final double fraction;
}

/// Every file arrived.
final class FilesSent extends FilesSendProgress {
  const FilesSent({this.names});

  /// The files that arrived, by name, when the sender knows them: what was
  /// asked for, less anything it couldn't send, such as a file gone since.
  final List<String>? names;
}

/// Sending stopped; [reason] says why in plain words.
final class FilesSendFailed extends FilesSendProgress {
  const FilesSendFailed(this.reason, {this.canResume = false});

  final String reason;

  /// Whether trying again goes on from what already arrived.
  final bool canResume;
}

/// Someone at this device stopped it, here or in Activity: over, and
/// nothing went wrong.
final class FilesSendCancelled extends FilesSendProgress {
  const FilesSendCancelled();
}
