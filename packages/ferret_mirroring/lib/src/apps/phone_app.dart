import 'dart:typed_data';

/// An app on a phone that has a launcher icon, as the phone lists it.
class PhoneApp {
  const PhoneApp({
    required this.packageName,
    required this.label,
    this.icon,
    this.system = false,
  });

  /// Android's package name, such as `com.android.chrome`: what opens it.
  final String packageName;

  /// The name under its icon on the phone, such as "Chrome".
  final String label;

  /// A small PNG of its icon. Null when it came over adb only, which has
  /// no icons.
  final Uint8List? icon;

  /// Came with the phone, rather than installed by its owner.
  final bool system;

  @override
  bool operator ==(Object other) =>
      other is PhoneApp &&
      other.packageName == packageName &&
      other.label == label &&
      other.system == system;

  @override
  int get hashCode => Object.hash(packageName, label, system);
}
