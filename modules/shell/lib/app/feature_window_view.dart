import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/app_localizations.dart';
import 'package:shell/app/ferret_theme.dart';
import 'package:shell/app/shell_scope.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/ui/frames/app_lock_frame.dart';
import 'package:shell/ui/frames/feature_window_drop_zone.dart';

/// What a feature draws in a window of its own, under the app's theme and
/// strings, with a navigator and a size of its own. It has no device list
/// and no pages of the app: the window is the feature's.
class FeatureWindowView extends StatelessWidget {
  const FeatureWindowView({super.key, required this.window, this.shown});

  final FeatureWindow window;

  /// False while the window is minimized; null where Ferret can't tell.
  final ValueListenable<bool>? shown;

  @override
  Widget build(BuildContext context) {
    final features = ShellScope.of(context).features;
    final menubar = context.read<FerretMenubar?>();

    return WidgetsApp(
      title: window.title,
      color: const Color(0xFFE8833A),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: appLocalizationsDelegates(features),
      supportedLocales: ShellLocalizations.supportedLocales,
      locale: chosenLocale(context),
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, _, _) => builder(context),
      ),
      home: switch (shown) {
        final shown? => FeatureWindowShown(
          shown: shown,
          child: Builder(builder: window.builder),
        ),
        null => Builder(builder: window.builder),
      },
      builder: (context, child) {
        final content = AppLockFrame(child: child ?? const SizedBox.shrink());

        return FerretTheme(
          child: ScreenSizeScope(
            child: switch (menubar) {
              final menubar? => FeatureWindowDropZone(
                menubar: menubar,
                child: content,
              ),
              null => content,
            },
          ),
        );
      },
    );
  }
}
