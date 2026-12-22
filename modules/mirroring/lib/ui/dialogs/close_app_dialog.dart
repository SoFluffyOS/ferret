import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Asks, in Ferret Desktop's look, whether to close [app] on [device]:
/// Close or Cancel, and Don't ask again. Enter closes, Esc cancels.
class CloseAppDialog extends StatefulWidget {
  const CloseAppDialog({super.key, required this.app, required this.device});

  final String app;
  final String device;

  /// Shows the question over [context]'s desktop. Closing it any other
  /// way keeps the app.
  static Future<CloseAppAnswer> show(
    BuildContext context, {
    required String app,
    required String device,
  }) async {
    final answer = await DialogCard.show<CloseAppAnswer>(
      context,
      barrierLabel: context.mirroringL10n.cancel,
      builder: (context) => CloseAppDialog(app: app, device: device),
    );

    return answer ?? .keep;
  }

  @override
  State<CloseAppDialog> createState() => _CloseAppDialogState();
}

class _CloseAppDialogState extends State<CloseAppDialog> {
  bool _stopAsking = false;

  void _answer(CloseAppAnswer answer) => Navigator.pop(context, answer);

  void _close() => _answer(switch (_stopAsking) {
    true => .closeAndStopAsking,
    false => .close,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): _close,
        const SingleActivator(LogicalKeyboardKey.numpadEnter): _close,
        const SingleActivator(LogicalKeyboardKey.escape): () => _answer(.keep),
      },
      child: Focus(
        autofocus: true,
        child: DesktopDialog(
          title: l10n.closeAppTitle(widget.app),
          actions: DialogActions(
            cancel: DialogActions.button(
              label: l10n.cancel,
              onPressed: () => _answer(.keep),
            ),
            primary: DialogActions.button(
              label: l10n.close,
              isPrimary: true,
              onPressed: _close,
            ),
          ),
          child: Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Text(l10n.closeAppBody(widget.device)),
              Spacing.v12,
              CheckBoxListTile(
                style: .compact,
                value: _stopAsking,
                title: l10n.dontAskAgain,
                onChanged: (stopAsking) =>
                    setState(() => _stopAsking = stopAsking),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
