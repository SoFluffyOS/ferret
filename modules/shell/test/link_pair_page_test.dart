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

  void relock() {
    _locked = true;
    notifyListeners();
  }
}

class _SlowGate extends ChangeNotifier implements LocalNetworkGate {
  final answer = Completer<bool>();

  @override
  bool get needsAsk => true;

  @override
  Future<bool> ask(BuildContext context) => answer.future;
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

  testWidgets('a pairing link still pairs after Ferret locked again while '
      'the local network question was up', (tester) async {
    final engine = _PairingEngine();
    final lock = _Lock()..unlock();
    final gate = _SlowGate();
    final link = PairingCodes.offerUri(
      PairingOffer(secret: List.filled(PairingCodes.secretLength, 7)),
    ).toString();
    await tester.pumpWidget(
      ShellScope(
        features: const [],
        featureContext:
            FeatureContext(
                engine: engine,
                navigatorKey: GlobalKey<NavigatorState>(),
                notifier: _FakeNotifier(),
              )
              ..appLock = lock
              ..localNetwork = gate,
        child: testApp(LinkPairPage(link: link)),
      ),
    );
    await tester.pump();

    lock.relock();
    gate.answer.complete(true);
    await tester.pump();
    await tester.pump();
    expect(engine.offers, isEmpty);

    lock.unlock();
    await tester.pump();
    await tester.pump();

    expect(engine.offers, hasLength(1));
  });
}
