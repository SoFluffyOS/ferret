import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// What every view shows while Ferret is locked: the logo, "Ferret is
/// locked", the PIN and Unlock. Nothing about the devices or what they
/// sent. [compact] leaves out the PIN, for a view too small to type in,
/// such as the floating shelf. "Forgot PIN?" under Unlock runs [onForgot].
class LockScreenPage extends StatefulWidget {
  const LockScreenPage({
    super.key,
    required this.lock,
    this.compact = false,
    this.onForgot,
  });

  final AppLock lock;
  final bool compact;

  /// The way back in for someone who forgot the PIN, which may say why it
  /// didn't open Ferret. Null shows no link.
  final Future<String?> Function()? onForgot;

  @override
  State<LockScreenPage> createState() => _LockScreenPageState();
}

class _LockScreenPageState extends State<LockScreenPage> {
  final TextEditingController _pin = .new();
  final FocusNode _focus = FocusNode(debugLabel: 'LockScreen');
  Timer? _ticker;
  int? _triesLeft;
  String? _notice;
  bool _isUnlocking = false;
  AppLifecycleListener? _lifecycle;

  @override
  void initState() {
    super.initState();
    _pin.addListener(_onTyped);
    _keepTicking();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      _focus.requestFocus();
      _offerBiometrics();
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _lifecycle?.dispose();
    _pin.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onTyped() => setState(() {});

  /// Redraws once a second while a wait counts down.
  void _keepTicking() {
    _ticker?.cancel();
    if (widget.lock.waitLeft <= Duration.zero) {
      return;
    }

    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (widget.lock.waitLeft <= Duration.zero) {
        _ticker?.cancel();
        _ticker = null;
        _triesLeft = null;
        _focus.requestFocus();
      }
      setState(() {});
    });
  }

  Future<void> _forgot(Future<String?> Function() onForgot) async {
    final notice = await onForgot();
    if (!mounted) {
      return;
    }

    setState(() {
      _triesLeft = null;
      _notice = notice;
    });
  }

  /// The system's prompt, once per lock. Android shows it only over an
  /// activity in front, so there it waits until Ferret comes to the front
  /// instead of using up the lock's one offer.
  void _offerBiometrics() {
    if (widget.compact || !widget.lock.canUseBiometrics) {
      return;
    }

    final inFront = switch (WidgetsBinding.instance.lifecycleState) {
      null || AppLifecycleState.resumed => true,
      _ => false,
    };
    if (defaultTargetPlatform == .android && !inFront) {
      _lifecycle ??= AppLifecycleListener(onResume: _offerBiometrics);
      return;
    }

    if (widget.lock.claimAutoPrompt()) {
      unawaited(_useBiometrics());
    }
  }

  /// The system's prompt. A failure or Cancel only leaves the PIN field.
  Future<void> _useBiometrics() async {
    if (_isUnlocking) {
      return;
    }

    setState(() => _isUnlocking = true);
    await widget.lock.unlockWithBiometrics(context.shellL10n.biometricReason);
    if (!mounted) {
      return;
    }

    setState(() => _isUnlocking = false);
    _focus.requestFocus();
  }

  bool get _canUnlock =>
      AppLock.isValidPin(_pin.text) &&
      !_isUnlocking &&
      !widget.lock.isUnreadable &&
      widget.lock.waitLeft <= Duration.zero;

  Future<void> _unlock() async {
    if (!_canUnlock) {
      return;
    }

    final pin = _pin.text;
    setState(() {
      _triesLeft = null;
      _isUnlocking = true;
    });
    final result = await widget.lock.unlock(pin);
    if (!mounted) {
      return;
    }

    _isUnlocking = false;
    _pin.clear();
    switch (result) {
      case UnlockDone():
        return;
      case UnlockWrongPin(:final triesLeft):
        setState(() => _triesLeft = triesLeft);
        _focus.requestFocus();
      case UnlockWaiting():
        setState(() {});
        _keepTicking();
      case UnlockUnavailable():
        setState(() {});
    }
  }

  String? _status(ShellLocalizations l10n) {
    if (widget.lock.isUnreadable) {
      return l10n.lockBroken;
    }

    final wait = widget.lock.waitLeft;
    if (wait > Duration.zero) {
      return l10n.lockWait(LockClock.of(wait));
    }

    return switch (_triesLeft) {
      final left? => l10n.lockWrongPin(left),
      null => _notice,
    };
  }

  /// Use Touch ID (and the like) once it may unlock, or why it may not yet.
  List<Widget> _biometricsRow(ShellLocalizations l10n) {
    final lock = widget.lock;
    final kind = lock.biometricKind;
    if (kind == null || !lock.biometricsOn || lock.isUnreadable) {
      return const [];
    }

    if (!lock.canUseBiometrics) {
      return [
        Spacing.v12,
        Text(
          l10n.lockBiometricsAfterStart(kind.key),
          textAlign: .center,
          style: context.fluffyTheme.typography.base2.copyWith(
            color: context.palette.mutedText,
          ),
        ),
      ];
    }

    return [
      Spacing.v8,
      GhostButton(
        label: l10n.lockUseBiometrics(kind.key),
        tooltip: l10n.lockUseBiometrics(kind.key),
        enable: !_isUnlocking,
        mainAxisSize: .max,
        titleExpand: .shrink,
        onPressed: () => unawaited(_useBiometrics()),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;
    final l10n = context.shellL10n;
    final status = _status(l10n);
    final isWaiting =
        widget.lock.waitLeft > Duration.zero || widget.lock.isUnreadable;

    return ColoredBox(
      color: palette.background,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Spacing.d24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: PaneWidths.narrowContent,
              ),
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .stretch,
                children: [
                  Center(child: FerretLogo(size: Spacing.d64)),
                  Spacing.v16,
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.lockTitle,
                      textAlign: .center,
                      style: typography.title2.copyWith(color: palette.text),
                    ),
                  ),
                  if (!widget.compact) ...[
                    Spacing.v8,
                    Text(
                      l10n.lockBody,
                      textAlign: .center,
                      style: typography.base1.copyWith(
                        color: palette.mutedText,
                      ),
                    ),
                    Spacing.v24,
                    MergeSemantics(
                      child: PinField(
                        controller: _pin,
                        focusNode: _focus,
                        label: l10n.lockPinLabel,
                        enabled: !isWaiting,
                        onSubmitted: () => unawaited(_unlock()),
                      ),
                    ),
                    Spacing.v8,
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        status ?? '',
                        textAlign: .center,
                        style: typography.base2.copyWith(
                          color: palette.danger,
                        ),
                      ),
                    ),
                    Spacing.v16,
                    Button(
                      variant: .primary,
                      label: l10n.lockUnlock,
                      tooltip: l10n.lockUnlock,
                      enable: _canUnlock,
                      titleExpand: .shrink,
                      mainAxisSize: .max,
                      onPressed: () => unawaited(_unlock()),
                    ),
                    ..._biometricsRow(l10n),
                    if (widget.onForgot case final onForgot?) ...[
                      Spacing.v16,
                      TextLink(
                        label: l10n.lockForgot,
                        onTap: () => unawaited(_forgot(onForgot)),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
