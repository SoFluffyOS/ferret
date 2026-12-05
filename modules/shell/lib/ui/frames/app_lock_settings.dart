import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/dialogs/dialogs.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// "Lock Ferret with a PIN" in Settings: the switch, Change PIN, how long
/// Ferret may stay hidden before it locks, and, where the device has one,
/// unlocking with its biometric prompt (off until the owner turns it on).
/// Turning the lock off, or biometrics on, asks for the PIN.
class AppLockSettings extends StatelessWidget {
  const AppLockSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final isEnabled = context.select<AppLock?, bool?>(
      (lock) => lock?.isEnabled,
    );
    final minutes = context.select<AppLock?, int>(
      (lock) => lock?.hiddenMinutes ?? 0,
    );
    final biometricKind = context.select<AppLock?, BiometricKind?>(
      (lock) => lock?.biometricKind,
    );
    final biometricsOn = context.select<AppLock?, bool>(
      (lock) => lock?.biometricsOn ?? false,
    );
    final lock = context.read<AppLock?>();
    if (isEnabled == null || lock == null) {
      return const SizedBox.shrink();
    }

    final l10n = context.shellL10n;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        SectionTitle(l10n.appLockSection),
        // A switch moves as soon as it's tapped; when the PIN or the prompt
        // is cancelled nothing changes, so it's drawn again to move back.
        StatefulBuilder(
          builder: (context, redraw) {
            void settle(Future<void> action) => unawaited(
              action.whenComplete(() {
                if (context.mounted) {
                  redraw(() {});
                }
              }),
            );

            return GroupedCard(
              children: [
                SettingSwitchRow(
                  title: l10n.appLockTitle,
                  body: l10n.appLockBody(ThisComputer.here),
                  value: isEnabled,
                  onChanged: (value) => settle(switch (value) {
                    true => _turnOn(context, lock),
                    false => _turnOff(context, lock),
                  }),
                ),
                if ((isEnabled, biometricKind) case (true, final kind?))
                  SettingSwitchRow(
                    title: l10n.appLockBiometrics(kind.key),
                    body: switch (kind) {
                      .windowsHello => [
                        l10n.appLockBiometricsBody,
                        l10n.appLockHelloPin,
                      ].join('\n'),
                      _ => l10n.appLockBiometricsBody,
                    },
                    value: biometricsOn,
                    onChanged: (value) => settle(switch (value) {
                      true => _biometricsOn(context, lock),
                      false => lock.setBiometrics(on: false),
                    }),
                  ),
                if (isEnabled) ...[
                  GroupedRow(
                    title: l10n.appLockChange,
                    trailing: Icon(
                      LucideIcons.chevronRight,
                      size: Spacing.d16,
                      color: context.palette.mutedText,
                    ),
                    onTap: () => unawaited(_change(context, lock)),
                  ),
                  GroupedRow(
                    title: l10n.appLockHidden,
                    trailing: MenuButton(
                      icon: LucideIcons.timer,
                      tooltip: l10n.appLockHidden,
                      label: _hiddenLabel(l10n, minutes),
                      entries: [
                        for (final choice in AppLock.hiddenChoices)
                          MenuEntry(
                            label: _hiddenLabel(l10n, choice),
                            onSelected: () =>
                                unawaited(lock.setHiddenMinutes(choice)),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  static String _hiddenLabel(ShellLocalizations l10n, int minutes) =>
      switch (minutes) {
        0 => l10n.appLockNever,
        _ => l10n.appLockMinutes(minutes),
      };

  /// Asks for a new PIN twice, again from the start while the two differ.
  /// Null when cancelled.
  /// Right after another device approved removing the PIN: choose a new
  /// one, or cancel and leave the lock off.
  static Future<void> offerNewPin(BuildContext context, AppLock lock) async {
    final l10n = context.shellL10n;
    final pin = await _newPin(
      context,
      title: l10n.pinChooseTitle,
      message: l10n.resetChooseBody,
    );
    if (pin == null) {
      return;
    }

    await lock.setPin(pin);
  }

  static Future<String?> _newPin(
    BuildContext context, {
    required String title,
    String? message,
  }) async {
    final l10n = context.shellL10n;
    String? error;
    while (context.mounted) {
      final first = await PinDialog.show(
        context,
        title: title,
        message: message ?? l10n.pinChooseBody,
        confirmText: l10n.pinNext,
        error: error,
      );
      if (first == null || !context.mounted) {
        return null;
      }

      final second = await PinDialog.show(
        context,
        title: l10n.pinAgainTitle,
        confirmText: l10n.pinSave,
      );
      if (second == null) {
        return null;
      }

      if (second == first) {
        return first;
      }

      error = l10n.pinMismatch;
    }

    return null;
  }

  /// Asks for the PIN until [check] takes it, saying what went wrong each
  /// time. Null when cancelled; the PIN once it was right.
  static Future<String?> _currentPin(
    BuildContext context, {
    required String title,
    required Future<UnlockResult> Function(String pin) check,
  }) async {
    final l10n = context.shellL10n;
    String? error;
    while (context.mounted) {
      final pin = await PinDialog.show(
        context,
        title: title,
        confirmText: l10n.pinNext,
        error: error,
      );
      if (pin == null) {
        return null;
      }

      error = switch (await check(pin)) {
        UnlockDone() => null,
        UnlockWrongPin(:final triesLeft) => l10n.lockWrongPin(triesLeft),
        UnlockWaiting(:final until) => l10n.lockWait(
          LockClock.of(until.difference(DateTime.now())),
        ),
        UnlockUnavailable() => l10n.lockBroken,
      };
      if (error == null) {
        return pin;
      }
    }

    return null;
  }

  Future<void> _turnOn(BuildContext context, AppLock lock) async {
    final pin = await _newPin(
      context,
      title: context.shellL10n.pinChooseTitle,
    );
    if (pin == null) {
      return;
    }

    await lock.setPin(pin);
  }

  Future<void> _turnOff(BuildContext context, AppLock lock) async {
    await _currentPin(
      context,
      title: context.shellL10n.pinOffTitle,
      check: lock.disable,
    );
  }

  /// The PIN first, then the system's prompt once, so it surely works.
  Future<void> _biometricsOn(BuildContext context, AppLock lock) async {
    final l10n = context.shellL10n;
    final pin = await _currentPin(
      context,
      title: l10n.pinCurrentTitle,
      check: lock.checkPin,
    );
    if (pin == null) {
      return;
    }

    final passed = await lock.confirmBiometrics(l10n.biometricReason);
    if (!passed) {
      return;
    }

    await lock.setBiometrics(on: true);
  }

  Future<void> _change(BuildContext context, AppLock lock) async {
    final l10n = context.shellL10n;
    final current = await _currentPin(
      context,
      title: l10n.pinCurrentTitle,
      check: lock.checkPin,
    );
    if (current == null || !context.mounted) {
      return;
    }

    final next = await _newPin(context, title: l10n.pinNewTitle);
    if (next == null) {
      return;
    }

    await lock.changePin(current, next);
  }
}
