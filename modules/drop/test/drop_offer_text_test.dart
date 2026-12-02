import 'package:drop/drop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = lookupDropLocalizations(const Locale('en'));

  String titleWith({required bool quickShare, required bool localSend}) =>
      DropFeatureUi.guestOfferText(
        l10n,
        quickShare: quickShare,
        localSend: localSend,
      ).$1;

  test('the one-file offer names only the apps that are on', () {
    expect(
      titleWith(quickShare: true, localSend: true),
      'Receive a file with Quick Share or LocalSend',
    );
    expect(
      titleWith(quickShare: true, localSend: false),
      'Receive a file with Quick Share',
    );
    expect(
      titleWith(quickShare: false, localSend: true),
      'Receive a file with LocalSend',
    );
    // Neither opens, as with both off: only a Ferret guest gets in.
    expect(
      titleWith(quickShare: false, localSend: false),
      'Receive a file with Ferret',
    );
  });
}
