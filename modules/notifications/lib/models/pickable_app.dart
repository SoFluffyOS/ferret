import 'dart:typed_data';

/// An app with a launcher icon, which the person can pick for mirroring.
class PickableApp {
  const PickableApp({
    required this.packageName,
    required this.name,
    this.icon,
    this.lastPostedMs,
  });

  final String packageName;
  final String name;

  /// A small PNG of its icon.
  final Uint8List? icon;

  /// When its newest notification still showing was posted, or null when
  /// it has none.
  final int? lastPostedMs;
}
