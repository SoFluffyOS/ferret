import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Ferret Desktop's Settings among the phone's apps, as a tile like
/// theirs.
class DesktopSettingsIcon extends StatelessWidget {
  const DesktopSettingsIcon({super.key, required this.size});

  /// The slate grey of a settings app.
  static const color = Color(0xff59657d);

  final double size;

  @override
  Widget build(BuildContext context) =>
      AppTile(LucideIcons.settings, color, size: size);
}
