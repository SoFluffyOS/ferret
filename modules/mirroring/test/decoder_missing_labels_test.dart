import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/mirroring.dart';

void main() {
  final english = lookupMirroringLocalizations(const Locale('en'));

  test('a computer without a decoder names the package to install', () {
    expect(
      english.endTitle(.decoderMissing, 'iPhone'),
      'This computer can\'t play the video yet',
    );
    expect(
      english.endBody(.decoderMissing, 'iPhone', package: 'gstreamer1.0-libav'),
      'To show iPhone here, install gstreamer1.0-libav, then try again.',
    );
  });

  test('without a package to name, Windows\' Media Feature Pack brings it', () {
    expect(
      english.endBody(.decoderMissing, 'iPhone'),
      contains('Media Feature Pack'),
    );
  });

  test('a camera says the same', () {
    expect(
      english.cameraEndBody(.decoderMissing, 'Pixel', package: 'gst-libav'),
      english.endBody(.decoderMissing, 'Pixel', package: 'gst-libav'),
    );
  });

  test('every language keeps the package and the device', () {
    for (final locale in MirroringLocalizations.supportedLocales) {
      final l10n = lookupMirroringLocalizations(locale);

      expect(
        l10n.endBody(.decoderMissing, 'iPhone', package: 'gst-libav'),
        allOf(contains('gst-libav'), contains('iPhone')),
        reason: '$locale',
      );
      expect(
        l10n.endBody(.decoderMissing, 'iPhone'),
        allOf(contains('Media Feature Pack'), contains('iPhone')),
        reason: '$locale',
      );
    }
  });
}
