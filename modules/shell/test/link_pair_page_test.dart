import 'dart:async';

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/protocol.dart';
import 'package:shell/shell.dart';

import 'test_app.dart';

class _FakeEngine implements FerretEngine {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PairingEngine implements FerretEngine {
  final offers = <PairingOffer>[];

  @override
  Future<PairingOutcome> pairWithOffer(PairingOffer offer) {
    offers.add(offer);
    return Completer<PairingOutcome>().future;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Lock extends ChangeNotifier implements AppLockStatus {
  bool _locked = true;

  @override
  bool get isLocked => _locked;

  void unlock() {
    _locked = false;
    notifyListeners();
  }
}

class _FakeNotifier implements LocalNotifier {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('a pairing link cut short says so and offers the scanner', (
    tester,
  ) async {
    await tester.pumpWidget(
      ShellScope(
        features: const [],
        featureContext: FeatureContext(
          engine: _FakeEngine(),
          navigatorKey: GlobalKey<NavigatorState>(),
          notifier: _FakeNotifier(),
        ),
        child: testApp(const LinkPairPage(link: 'ferret://pair')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining("That's not a Ferret code."), findsOneWidget);
    expect(find.text('Scan the code'), findsOneWidget);
  });

  testWidgets('a pairing link waits while Ferret is locked', (tester) async {
    final engine = _PairingEngine();
    final lock = _Lock();
    final link = PairingCodes.offerUri(
      PairingOffer(secret: List.filled(PairingCodes.secretLength, 7)),
    ).toString();
    await tester.pumpWidget(
      ShellScope(
        features: const [],
        featureContext: FeatureContext(
          engine: engine,
          navigatorKey: GlobalKey<NavigatorState>(),
          notifier: _FakeNotifier(),
        )..appLock = lock,
        child: testApp(LinkPairPage(link: link)),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(engine.offers, isEmpty);

    lock.unlock();
    await tester.pump();
    await tester.pump();

    expect(engine.offers, hasLength(1));
  });
}
