import 'dart:async';

import 'package:shell/services/services.dart';

/// The system's prompt, answered by the test.
class FakeBiometrics implements BiometricUnlock {
  FakeBiometrics({this.kind = BiometricKind.touchId, this.secured = true});

  BiometricKind? kind;
  bool secured;
  bool passes = true;
  int prompts = 0;
  bool? lastWithPasscode;

  /// When set, the prompt stays up until this completes.
  Completer<bool>? answer;

  @override
  Future<BiometricKind?> available() async => kind;

  @override
  Future<bool> isSecured() async => secured;

  @override
  Future<bool> authenticate(String reason, {bool passcode = false}) async {
    prompts++;
    lastWithPasscode = passcode;
    if (answer case final pending?) {
      return pending.future;
    }

    return passes;
  }
}
