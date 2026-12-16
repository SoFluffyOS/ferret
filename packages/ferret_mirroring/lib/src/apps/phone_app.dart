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

  /// The most bytes an Android package name may have.
  static const maxPackageNameLength = 255;

  static final RegExp _packageName = RegExp(
    r'^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+$',
  );

  /// Whether [name] is an Android package name and nothing else, such as
  /// `com.android.chrome`: never a label or a command, whoever sent it.
  static bool isPackageName(String name) =>
      name.length <= maxPackageNameLength && _packageName.hasMatch(name);

  @override
  bool operator ==(Object other) =>
      other is PhoneApp &&
      other.packageName == packageName &&
      other.label == label &&
      other.system == system;

  @override
  int get hashCode => Object.hash(packageName, label, system);
}
