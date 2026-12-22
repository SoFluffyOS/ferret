import 'dart:async';
import 'dart:ui';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/tray_popover_scope.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/dialogs/dialogs.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// The line under the PIN: what [text] shows, what a screen reader says
/// ([spoken], which stays the same while a wait ticks down), its colour,
/// and whether a spinner goes before it.
typedef _Status = ({
  String text,
  String spoken,
  Color color,
  bool isBusy,
});

/// What every view shows while Ferret is locked: the logo, "Ferret is
/// locked", the PIN and Unlock. Nothing about the devices or what they
/// sent. [compact] leaves out the PIN, for a view too small to type in,
/// such as the floating shelf, and says where to unlock instead. "Forgot
/// PIN?" under Unlock runs [onForgot]. Phones and tablets type the PIN on
/// a [PinKeypad] rather than the system keyboard.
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

class _LockScreenPageState extends State<LockScreenPage>
    with WidgetsBindingObserver {
  final TextEditingController _pin = .new();
  final FocusNode _focus = FocusNode(debugLabel: 'LockScreen');
  late final AppLifecycleListener _lifecycle;
  Timer? _ticker;
  int? _triesLeft;
  String? _notice;
  bool _showsFormat = false;
  bool _storeFailed = false;
  bool _isChecking = false;
  bool _isPrompting = false;
  bool _isRetrying = false;
  bool _promptWaitsForFront = false;

  /// The wait as it was when it started, which is what a screen reader
  /// hears, once.
  Duration? _waitAtStart;

  @override
  void initState() {
    super.initState();
    _pin.addListener(_onTyped);
    widget.lock.addListener(_redraw);
    _lifecycle = AppLifecycleListener(onResume: _onResume);
    WidgetsBinding.instance.addObserver(this);
    _keepTicking();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      if (!_isOtherViewOpen) {
        _focus.requestFocus();
      }

      _offerBiometrics();
    });
  }

  @override
  void didUpdateWidget(LockScreenPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lock != widget.lock) {
      oldWidget.lock.removeListener(_redraw);
      widget.lock.addListener(_redraw);
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _lifecycle.dispose();
    widget.lock.removeListener(_redraw);
    _pin.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// A wait may start without this page, after Try again read it or from
  /// another view, so the countdown starts here too.
  void _redraw() {
    if (!mounted) {
      return;
    }

    setState(() {
      if (_ticker == null && _isWaiting) {
        _keepTicking();
      }
    });
    if (_promptWaitsForFront && !widget.lock.isHidden && _isInFront) {
      _promptWaitsForFront = false;
      _offerBiometrics();
    }
  }

  void _onTyped() => setState(() {
    _showsFormat = false;
    _storeFailed = false;
  });

  bool get _isBusy => _isChecking || _isPrompting || _isRetrying;

  bool get _isWaiting => widget.lock.waitLeft > Duration.zero;

  /// Back in front: the system's prompt when it waited for that, else the
  /// PIN field, with the keyboard up where one is used.
  void _onResume() {
    if (_promptWaitsForFront) {
      _promptWaitsForFront = false;
      _offerBiometrics();
    }

    if (context.read<TrayPopover?>() == null) {
      _focusPin();
    }
  }

  /// Next to a tray popover, every view's lock screen hears that Ferret is
  /// back, so only the one whose view got the keyboard takes it: a field
  /// that asks for it brings its window forward, which closes the popover.
  @override
  void didChangeViewFocus(ViewFocusEvent event) {
    if (event.state != .focused || context.read<TrayPopover?>() == null) {
      return;
    }

    if (event.viewId == View.of(context).viewId) {
      _focusPin(hasKeyboard: true);
    }
  }

  /// Whether the keyboard belongs to the tray popover while this is
  /// Ferret's window, or the other way round.
  bool get _isOtherViewOpen {
    final popover = context.read<TrayPopover?>();
    if (popover == null) {
      return false;
    }

    final isInPopover = TrayPopoverScope.maybeOf(context) != null;
    return popover.isShown != isInPopover;
  }

  /// [hasKeyboard] when this view just got the keyboard, which may come
  /// before the popover says it opened or closed.
  void _focusPin({bool hasKeyboard = false}) {
    if (!mounted || widget.compact || _isPrompting) {
      return;
    }

    if (!hasKeyboard && _isOtherViewOpen) {
      return;
    }

    final isCurrent = ModalRoute.of(context)?.isCurrent ?? true;
    if (!isCurrent) {
      return;
    }

    if (!_focus.hasFocus) {
      _focus.requestFocus();
      return;
    }

    if (!PinKeypad.isUsed(context)) {
      unawaited(SystemChannels.textInput.invokeMethod<void>('TextInput.show'));
    }
  }

  /// Redraws once a second while a wait counts down.
  void _keepTicking() {
    _ticker?.cancel();
    final left = widget.lock.waitLeft;
    if (left <= Duration.zero) {
      _waitAtStart = null;
      return;
    }

    _waitAtStart = left;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_isWaiting) {
        _ticker?.cancel();
        _ticker = null;
        _triesLeft = null;
        _waitAtStart = null;
        _focusPin();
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
      _storeFailed = false;
      _notice = notice;
    });
  }

  /// The system's prompt, once per lock. Android shows it only over an
  /// activity in front, so there it waits until Ferret comes to the front
  /// instead of using up the lock's one offer. A Mac's hidden popover
  /// waits for it to show the same way.
  void _offerBiometrics() {
    if (widget.compact || !widget.lock.canUseBiometrics) {
      return;
    }

    if (!_isInFront || widget.lock.isHidden) {
      _promptWaitsForFront = true;
      return;
    }

    if (widget.lock.claimAutoPrompt()) {
      unawaited(_useBiometrics());
    }
  }

  /// Android shows the system's prompt only over an activity in front.
  bool get _isInFront {
    if (defaultTargetPlatform != .android) {
      return true;
    }

    return switch (WidgetsBinding.instance.lifecycleState) {
      null || AppLifecycleState.resumed => true,
      _ => false,
    };
  }

  /// The system's prompt. A failure or Cancel only leaves the PIN field.
  Future<void> _useBiometrics() async {
    if (_isBusy) {
      return;
    }

    setState(() => _isPrompting = true);
    await widget.lock.unlockWithBiometrics(context.shellL10n.biometricReason);
    if (!mounted) {
      return;
    }

    setState(() => _isPrompting = false);
    _focusPin();
  }

  Future<void> _retryLoad() async {
    if (_isBusy) {
      return;
    }

    setState(() => _isRetrying = true);
    await widget.lock.retryLoad();
    if (!mounted) {
      return;
    }

    setState(() => _isRetrying = false);
    _focusPin();
  }

  bool get _mayTry => !_isBusy && !widget.lock.isUnreadable && !_isWaiting;

  Future<void> _unlock() async {
    if (!_mayTry || _pin.text.isEmpty) {
      return;
    }

    final pin = _pin.text;
    if (!AppLock.isValidPin(pin)) {
      setState(() => _showsFormat = true);
      return;
    }

    setState(() {
      _triesLeft = null;
      _notice = null;
      _isChecking = true;
    });
    final result = await widget.lock.unlock(pin);
    if (!mounted) {
      return;
    }

    _isChecking = false;
    _pin.clear();
    switch (result) {
      case UnlockDone():
        return;
      case UnlockWrongPin(:final triesLeft):
        setState(() => _triesLeft = triesLeft);
        _focusPin();
      case UnlockWaiting():
        setState(_keepTicking);
      case UnlockStoreError():
        setState(() => _storeFailed = true);
        _focusPin();
      case UnlockUnavailable():
        setState(() {});
    }
  }

  _Status? _status(ShellLocalizations l10n) {
    final palette = context.palette;
    final lock = widget.lock;
    _Status says(String text, Color color, {bool isBusy = false}) =>
        (text: text, spoken: text, color: color, isBusy: isBusy);

    if (lock.isUnreadable) {
      return says(l10n.lockBroken, palette.danger);
    }

    if (_isChecking) {
      return says(l10n.lockUnlocking, palette.mutedText, isBusy: true);
    }

    final wait = lock.waitLeft;
    if (wait > Duration.zero) {
      return (
        text: l10n.lockWait(LockClock.of(wait)),
        spoken: PinDialog.spokenWait(l10n, _waitAtStart ?? wait),
        color: palette.danger,
        isBusy: false,
      );
    }

    if (_storeFailed) {
      return says(l10n.lockStoreError, palette.danger);
    }

    if (lock.isStoreUnavailable) {
      return says(l10n.lockStoreUnavailable, palette.mutedText);
    }

    if (_showsFormat) {
      return says(l10n.pinFormat, palette.danger);
    }

    if (_triesLeft case final left?) {
      return says(l10n.lockWrongPin(left), palette.danger);
    }

    if (_notice case final notice?) {
      return says(notice, palette.mutedText);
    }

    return null;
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
        enable: !_isBusy,
        mainAxisSize: .max,
        titleExpand: .shrink,
        onPressed: () => unawaited(_useBiometrics()),
      ),
    ];
  }

  Widget _statusLine(_Status? status) {
    final typography = context.fluffyTheme.typography;
    final text = Text(
      status?.text ?? '',
      textAlign: .center,
      style: typography.base2.copyWith(color: status?.color),
    );

    return Semantics(
      liveRegion: true,
      label: status?.spoken ?? '',
      child: ExcludeSemantics(
        child: switch (status?.isBusy ?? false) {
          true => Row(
            mainAxisAlignment: .center,
            children: [
              FluffySpinner(size: Spacing.d16),
              Spacing.h8,
              Flexible(child: text),
            ],
          ),
          false => text,
        },
      ),
    );
  }

  List<Widget> _pinArea(ShellLocalizations l10n, _Status? status) {
    final lock = widget.lock;
    final usesKeypad = PinKeypad.isUsed(context);
    final mayType = !lock.isUnreadable && !_isWaiting && !_isChecking;

    return [
      MergeSemantics(
        child: PinField(
          controller: _pin,
          focusNode: _focus,
          label: l10n.lockPinLabel,
          enabled: mayType,
          usesKeypad: usesKeypad,
          onSubmitted: () => unawaited(_unlock()),
        ),
      ),
      Spacing.v8,
      _statusLine(status),
      if (lock.isStoreUnavailable) ...[
        Spacing.v8,
        GhostButton(
          label: l10n.lockTryAgain,
          tooltip: l10n.lockTryAgain,
          enable: !_isBusy,
          mainAxisSize: .max,
          titleExpand: .shrink,
          onPressed: () => unawaited(_retryLoad()),
        ),
      ],
      if (usesKeypad) ...[
        Spacing.v16,
        PinKeypad(
          controller: _pin,
          deleteLabel: l10n.lockKeypadDelete,
          enabled: mayType,
        ),
      ],
      Spacing.v16,
      Button(
        variant: .primary,
        label: l10n.lockUnlock,
        tooltip: l10n.lockUnlock,
        enable: _mayTry && _pin.text.isNotEmpty,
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
    ];
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;
    final l10n = context.shellL10n;
    final isSmall = context.screenSize == .small;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final muted = typography.base1.copyWith(color: palette.mutedText);

    return ColoredBox(
      color: palette.background,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(
              Spacing.d24,
            ).add(EdgeInsets.only(bottom: keyboard)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: PaneWidths.narrowContent,
              ),
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .stretch,
                children: [
                  Center(
                    child: FerretLogo(
                      size: switch (isSmall) {
                        true => Spacing.d48,
                        false => Spacing.d64,
                      },
                    ),
                  ),
                  switch (isSmall) {
                    true => Spacing.v8,
                    false => Spacing.v16,
                  },
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.lockTitle,
                      textAlign: .center,
                      style: typography.title2.copyWith(color: palette.text),
                    ),
                  ),
                  Spacing.v8,
                  if (widget.compact)
                    Text(
                      l10n.lockCompactHint(ThisComputer.here),
                      textAlign: .center,
                      style: muted,
                    ),
                  if (!widget.compact) ...[
                    Text(l10n.lockBody, textAlign: .center, style: muted),
                    switch (isSmall) {
                      true => Spacing.v16,
                      false => Spacing.v24,
                    },
                    ..._pinArea(l10n, _status(l10n)),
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
