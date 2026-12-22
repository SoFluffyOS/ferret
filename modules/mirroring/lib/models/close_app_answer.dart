/// What the person answered when asked whether to close a phone's app.
enum CloseAppAnswer {
  /// Leave it open.
  keep,

  /// Close it.
  close,

  /// Close it, and close the next ones without asking.
  closeAndStopAsking,
}
