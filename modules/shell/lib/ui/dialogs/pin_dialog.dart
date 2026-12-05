import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Asks for a Ferret PIN: digits only, hidden as they are typed. Returns
/// it once it has 4 to 6 digits, or null when cancelled. [error] says what
/// went wrong the time before, such as PINs that didn't match.
abstract final class PinDialog {
  static Future<String?> show(
    BuildContext context, {
    required String title,
    String? message,
    required String confirmText,
    String? error,
  }) {
    final fluffyTheme = context.fluffyTheme;
    final l10n = context.shellL10n;

    return showGeneralDialog<String>(
      context: context,
      barrierDismissible: false,
      barrierLabel: l10n.cancel,
      barrierColor: FluffyColors.barrier,
      transitionDuration: FluffyDurations.dialogTransition,
      transitionBuilder: (context, animation, _, child) =>
          FluffyDialogTransition(animation: animation, child: child),
      pageBuilder: (context, _, _) => FluffyTheme(
        data: fluffyTheme,
        child: _PinDialogCard(
          title: title,
          message: message,
          confirmText: confirmText,
          error: error,
        ),
      ),
    );
  }
}

class _PinDialogCard extends StatefulWidget {
  const _PinDialogCard({
    required this.title,
    required this.message,
    required this.confirmText,
    required this.error,
  });

  final String title;
  final String? message;
  final String confirmText;
  final String? error;

  @override
  State<_PinDialogCard> createState() => _PinDialogCardState();
}

class _PinDialogCardState extends State<_PinDialogCard> {
  final TextEditingController _pin = .new();
  final FocusNode _focus = FocusNode(debugLabel: 'PinDialog');
  late String? _error = widget.error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focus.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _pin.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _confirm() {
    final pin = _pin.text;
    if (!AppLock.isValidPin(pin)) {
      setState(() => _error = context.shellL10n.pinFormat);
      return;
    }

    Navigator.of(context).pop(pin);
  }

  void _cancel() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final l10n = context.shellL10n;
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): _confirm,
        const SingleActivator(LogicalKeyboardKey.numpadEnter): _confirm,
        const SingleActivator(LogicalKeyboardKey.escape): _cancel,
      },
      child: FerretDialogCard(
        title: Text(widget.title),
        content: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            if (widget.message case final message?) ...[
              Text(message),
              Spacing.v12,
            ],
            MergeSemantics(
              child: PinField(
                controller: _pin,
                focusNode: _focus,
                label: l10n.lockPinLabel,
                onSubmitted: _confirm,
              ),
            ),
            if (_error case final error?) ...[
              Spacing.v8,
              Semantics(
                liveRegion: true,
                child: Text(
                  error,
                  style: typography.base2.copyWith(color: palette.danger),
                ),
              ),
            ],
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: GhostFill(
                  child: Button(
                    variant: .ghost,
                    tooltip: l10n.cancel,
                    label: l10n.cancel,
                    titleExpand: .shrink,
                    mainAxisSize: .max,
                    onPressed: _cancel,
                  ),
                ),
              ),
              Spacing.h8,
              Expanded(
                child: Button(
                  variant: .primary,
                  tooltip: widget.confirmText,
                  label: widget.confirmText,
                  titleExpand: .shrink,
                  mainAxisSize: .max,
                  onPressed: _confirm,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
