/// Whether a phone notification goes to the computer, and if not, why.
enum ForwardDecision {
  forward,

  /// Mirroring is off on this device.
  disabled,

  /// A group summary, empty, or quiet without being live status.
  noise,

  /// The person muted the app, or picked only other apps.
  appNotAllowed,

  /// The person is using the phone right now and sees it there.
  deviceInUse,
}
