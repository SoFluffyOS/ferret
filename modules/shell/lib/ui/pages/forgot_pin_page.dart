import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/feature/feature.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/services.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Behind "Forgot PIN?" on the lock screen. First choice: approve on one
/// of the owner's phones or tablets ([reset]), which keeps every pairing
/// and all history and runs [onApproved].
/// Without one around, forget every device and start over
/// ([onStartOver]), once confirmed.
///
/// Pops with what the lock screen should say when the approval didn't
/// come. Cancelling the question stays here.
class ForgotPinPage extends StatefulWidget {
  const ForgotPinPage({
    super.key,
    required this.approvers,
    required this.changes,
    required this.onStartOver,
    required this.onApproved,
    this.reset,
  });

  final PinResetFeature? reset;

  /// The devices that could approve right now, in the order to offer
  /// them; see [PinResetFeature.approversAmong].
  final List<PinResetApprover> Function() approvers;

  /// Fires when [approvers] may have changed.
  final Stream<void> changes;
  final Future<void> Function() onStartOver;
  final Future<void> Function() onApproved;

  @override
  State<ForgotPinPage> createState() => _ForgotPinPageState();
}

class _ForgotPinPageState extends State<ForgotPinPage> {
  final List<StreamSubscription<Object?>> _subscriptions = [];
  bool _isStarting = false;
  bool _hasFailed = false;
  String? _waitingOn;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _subscriptions.add(widget.changes.listen((_) => _redraw()));
  }

  /// Going back while a device is asked takes the question away there.
  @override
  void dispose() {
    _ticker?.cancel();
    if (_waitingOn != null) {
      widget.reset?.cancel();
    }

    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }

    super.dispose();
  }

  void _redraw() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _ask(PinResetApprover approver) async {
    final reset = widget.reset;
    if (reset == null) {
      return;
    }

    setState(() => _waitingOn = approver.name);
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _redraw());
    final outcome = await reset.request(approver.id);
    _ticker?.cancel();
    _ticker = null;
    if (!mounted) {
      return;
    }

    setState(() => _waitingOn = null);
    if (outcome == .approved) {
      await _approved();
      return;
    }

    if (outcome == .cancelled) {
      return;
    }

    final l10n = context.shellL10n;
    final notice = switch (outcome) {
      .declined => l10n.resetDeclined(approver.name),
      .expired => l10n.resetExpired(approver.name),
      .unreachable => l10n.resetUnreachable(approver.name),
      .coolingDown => l10n.resetCoolingDown(LockClock.of(reset.coolingLeft)),
      .approved || .cancelled || .busy => null,
    };
    Navigator.of(context).pop(notice);
  }

  /// A PIN that couldn't be removed keeps Ferret locked: back on the lock
  /// screen, which says so, and Forgot PIN? is there to try again.
  Future<void> _approved() async {
    try {
      await widget.onApproved();
    } on Object catch (error) {
      printWarning('Removing the PIN after an approval failed', error);
      if (mounted) {
        Navigator.of(context).pop(context.shellL10n.lockStoreError);
      }
    }
  }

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

    setState(() {
      _isStarting = true;
      _hasFailed = false;
    });
    try {
      await widget.onStartOver();
    } on Object catch (error) {
      printWarning('Starting over failed', error);
      if (mounted) {
        setState(() {
          _isStarting = false;
          _hasFailed = true;
        });
      }
    }
  }

  /// "Expires in 1:52" under the question, outside the live region so a
  /// screen reader isn't told every second.
  Widget _expiresIn(ShellLocalizations l10n, TextStyle style) {
    final until = widget.reset?.waitingUntil;
    if (until == null) {
      return const SizedBox.shrink();
    }

    final left = until.difference(DateTime.now());
    if (left <= Duration.zero) {
      return const SizedBox.shrink();
    }

    return ExcludeSemantics(
      child: Text(l10n.resetExpiresIn(LockClock.of(left)), style: style),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.shellL10n;
    final typography = context.fluffyTheme.typography;
    final muted = typography.body2.copyWith(color: context.palette.mutedText);
    final small = typography.base2.copyWith(color: context.palette.mutedText);
    final waitingOn = _waitingOn;
    final approvers = switch (widget.reset) {
      null => const <PinResetApprover>[],
      _ => widget.approvers(),
    };

    return FerretPage(
      title: l10n.forgotPageTitle,
      backLabel: l10n.back,
      width: .narrow,
      children: [
        if (waitingOn != null) ...[
          Semantics(
            liveRegion: true,
            child: Text(l10n.resetWaiting(waitingOn), style: muted),
          ),
          Spacing.v8,
          _expiresIn(l10n, small),
          Spacing.v16,
          GhostButton(
            label: l10n.cancel,
            tooltip: l10n.cancel,
            onPressed: () => widget.reset?.cancel(),
          ),
        ],
        if (waitingOn == null && approvers.isNotEmpty) ...[
          Text(l10n.resetApproveBody, style: muted),
          Spacing.v16,
          for (final (index, approver) in approvers.indexed) ...[
            if (index > 0) Spacing.v8,
            Button(
              variant: switch (index) {
                0 => .primary,
                _ => .ghost,
              },
              label: l10n.resetApproveOn(approver.name),
              tooltip: l10n.resetApproveOn(approver.name),
              onPressed: () => unawaited(_ask(approver)),
            ),
          ],
          Spacing.v32,
        ],
        if (waitingOn == null && approvers.isEmpty && widget.reset != null) ...[
          Text(l10n.forgotNoApprover, style: small),
          Spacing.v24,
        ],
        if (waitingOn == null) ...[
          // Not a SectionTitle: that one is inset to sit over a card's
          // rows, and here the text under it starts at the page's edge.
          Semantics(
            header: true,
            child: Text(
              l10n.forgotTitle,
              style: typography.base1.copyWith(
                color: context.palette.text,
                fontWeight: .w600,
              ),
            ),
          ),
          Spacing.v8,
          Text(l10n.forgotBody(ThisComputer.here), style: muted),
          Spacing.v16,
          Button(
            variant: switch (approvers.isEmpty) {
              true => .primary,
              false => .ghost,
            },
            label: l10n.forgotAction,
            tooltip: l10n.forgotTitle,
            enable: !_isStarting,
            onPressed: () => unawaited(_startOver()),
          ),
          if (_hasFailed) ...[
            Spacing.v12,
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.forgotStartOverFailed,
                textAlign: .center,
                style: small.copyWith(color: context.palette.danger),
              ),
            ),
          ],
          if (_isStarting) ...[
            Spacing.v12,
            Semantics(
              liveRegion: true,
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  FluffySpinner(size: Spacing.d16),
                  Spacing.h8,
                  Text(l10n.forgotStarting, style: small),
                ],
              ),
            ),
          ],
        ],
      ],
    );
  }
}
