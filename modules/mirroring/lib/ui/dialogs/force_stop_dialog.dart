import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Asks, in Ferret Desktop's look, whether to force stop [app] on
/// [device]: it always asks, as what the app does in the background stops
/// too. Enter stops it, Esc cancels.
class ForceStopDialog extends StatelessWidget {
  const ForceStopDialog({super.key, required this.app, required this.device});

  final String app;
  final String device;

  /// Shows the question over [context]'s desktop. True to force stop.
  static Future<bool> show(
    BuildContext context, {
    required String app,
    required String device,
  }) async {
    final answer = await DialogCard.show<bool>(
      context,
      barrierLabel: context.mirroringL10n.cancel,
      builder: (context) => ForceStopDialog(app: app, device: device),
    );

    return answer ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    void answer(bool stop) => Navigator.pop(context, stop);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): () => answer(true),
        const SingleActivator(LogicalKeyboardKey.numpadEnter): () =>
            answer(true),
        const SingleActivator(LogicalKeyboardKey.escape): () => answer(false),
      },
      child: Focus(
        autofocus: true,
        child: DesktopDialog(
          title: l10n.forceStopTitle(app),
          actions: DialogActions(
            cancel: DialogActions.button(
              label: l10n.cancel,
              onPressed: () => answer(false),
            ),
            primary: DialogActions.button(
              label: l10n.forceStop,
              isPrimary: true,
              isDestructive: true,
              onPressed: () => answer(true),
            ),
          ),
          child: Text(l10n.forceStopBody(device)),
        ),
      ),
    );
  }
}
