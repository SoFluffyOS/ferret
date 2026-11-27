/// Why a file can't go to a paired device over its LocalSend upload, which
/// an iPhone hands to the system to finish in the background.
enum UploadTicketRefusal {
  /// The device isn't connected over Ferret right now.
  notConnected,

  /// The device's Ferret doesn't hand out upload tickets yet.
  unsupported,

  /// None of the paths is a file that can be read.
  nothingToSend,

  /// Someone on the receiving device said no.
  declined,

  /// Nobody on the receiving device answered in time.
  timedOut,

  /// The request was malformed, such as a file without a name.
  invalid,

  /// The receiving device can't write to its receive folder.
  storage,

  /// The receiving device is busy with another LocalSend session.
  busy,

  /// The devices aren't on the same local network, where LocalSend's
  /// upload listens.
  notLocal,

  /// Asking failed, such as the session closing on the way.
  failed,
}
