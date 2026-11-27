/// A clip that arrived from another device, as the Recent clips widget
/// shows it. [preview] is one line of it; never a private clip or a
/// one-time code.
typedef HomeWidgetClip = ({
  String id,
  String preview,
  String deviceName,
  DateTime at,
});
