import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Asks for a Ferret PIN: digits only, hidden as they are typed. Returns
/// it once it has 4 to 6 digits, or null when cancelled. [error] says what
/// went wrong the time before, such as PINs that didn't match. Until
/// [waitUntil] it counts down the wait after too many wrong PINs, and OK
/// waits too. Phones and tablets type on a [PinKeypad].
/// [routeSettings] name the dialog's route, to close it from outside.
abstract final class PinDialog {
  /// What a screen reader says, once, when a wait of [wait] starts: whole
  /// seconds under a minute, else minutes rounded up.
  static String spokenWait(ShellLocalizations l10n, Duration wait) {
    final seconds = (wait.inMilliseconds / 1000).ceil();
    if (seconds < 60) {
      return l10n.lockWaitSeconds(seconds);
    }

    return l10n.lockWaitMinutes((seconds / 60).ceil());
  }

  static Future<String?> show(
    BuildContext context, {
    required String title,
    String? message,
    required String confirmText,
    String? error,
    DateTime? waitUntil,
    RouteSettings? routeSettings,
  }) {
    final fluffyTheme = context.fluffyTheme;
    final l10n = context.shellL10n;

    return showGeneralDialog<String>(
      context: context,
      routeSettings: routeSettings,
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
          waitUntil: waitUntil,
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
    required this.waitUntil,
  });

  final String title;
  final String? message;
  final String confirmText;
  final String? error;
  final DateTime? waitUntil;

  @override
  State<_PinDialogCard> createState() => _PinDialogCardState();
}

class _PinDialogCardState extends State<_PinDialogCard> {
  final TextEditingController _pin = .new();
  final FocusNode _focus = FocusNode(debugLabel: 'PinDialog');
  late String? _error = widget.error;
  late final Duration _waitAtStart = _waitLeft;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    if (_waitLeft > Duration.zero) {
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focus.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _pin.dispose();
    _focus.dispose();
    super.dispose();
  }

  Duration get _waitLeft => switch (widget.waitUntil) {
    final until? => until.difference(DateTime.now()),
    null => Duration.zero,
  };

  bool get _isWaiting => _waitLeft > Duration.zero;

  void _tick() {
    if (!_isWaiting) {
      _ticker?.cancel();
      _ticker = null;
      _error = null;
    }
    setState(() {});
  }

  void _confirm() {
    if (_isWaiting) {
      return;
    }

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
    final usesKeypad = PinKeypad.isUsed(context);
    final error = switch (_isWaiting) {
      true => l10n.lockWait(LockClock.of(_waitLeft)),
      false => _error,
    };

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): _confirm,
        const SingleActivator(LogicalKeyboardKey.numpadEnter): _confirm,
        const SingleActivator(LogicalKeyboardKey.escape): _cancel,
      },
      // On a landscape phone the system keyboard takes most of the height:
      // the card sits above it and scrolls, so OK stays in reach.
      child: Padding(
        padding: .only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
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
                        usesKeypad: usesKeypad,
                        onSubmitted: _confirm,
                      ),
                    ),
                    if (error case final error?) ...[
                      Spacing.v8,
                      // While a wait ticks down, a screen reader hears it once.
                      Semantics(
                        liveRegion: true,
                        label: switch (_isWaiting) {
                          true => PinDialog.spokenWait(l10n, _waitAtStart),
                          false => error,
                        },
                        child: ExcludeSemantics(
                          child: Text(
                            error,
                            style: typography.base2.copyWith(
                              color: palette.danger,
                            ),
                          ),
                        ),
                      ),
                    ],
                    if (usesKeypad) ...[
                      Spacing.v16,
                      PinKeypad(
                        controller: _pin,
                        deleteLabel: l10n.lockKeypadDelete,
                      ),
                    ],
                  ],
                ),
                actions: [
                  Row(
                    children: [
                      Expanded(
                        child: Button(
                          variant: .ghost,
                          tooltip: l10n.cancel,
                          label: l10n.cancel,
                          titleExpand: .shrink,
                          mainAxisSize: .max,
                          onPressed: _cancel,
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
                          enable: !_isWaiting,
                          onPressed: _confirm,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
