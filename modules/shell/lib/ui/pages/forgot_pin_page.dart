import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Behind "Forgot PIN?" on the lock screen: without the PIN the only way
/// back in is to forget every device and start over, which [onStartOver]
/// does once confirmed.
class ForgotPinPage extends StatefulWidget {
  const ForgotPinPage({super.key, required this.onStartOver});

  final Future<void> Function() onStartOver;

  @override
  State<ForgotPinPage> createState() => _ForgotPinPageState();
}

class _ForgotPinPageState extends State<ForgotPinPage> {
  bool _isStarting = false;

  Future<void> _startOver() async {
    final l10n = context.shellL10n;
    final answer = await FerretConfirmDialog.show(
      context,
      title: l10n.forgotConfirmTitle,
      message: l10n.forgotConfirmBody,
      negativeText: l10n.cancel,
      positiveText: l10n.forgotAction,
      barrierLabel: l10n.cancel,
    );
    if (answer != .positive || !mounted) {
      return;
    }

    setState(() => _isStarting = true);
    await widget.onStartOver();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.shellL10n;

    return FerretPage(
      title: l10n.forgotTitle,
      backLabel: l10n.back,
      width: .narrow,
      children: [
        Text(
          l10n.forgotBody(ThisComputer.here),
          style: context.fluffyTheme.typography.body2.copyWith(
            color: context.palette.mutedText,
          ),
        ),
        Spacing.v24,
        Button(
          variant: .primary,
          label: l10n.forgotAction,
          tooltip: l10n.forgotTitle,
          enable: !_isStarting,
          onPressed: () => unawaited(_startOver()),
        ),
      ],
    );
  }
}
