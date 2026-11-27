/// A paired device, as Android's home screen widgets show it: a name and
/// a state, nothing it sent.
typedef HomeWidgetDevice = ({
  String id,
  String name,
  bool isConnected,
  bool isComputer,
  DateTime? seenAt,
});
