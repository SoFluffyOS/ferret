import 'dart:ui';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const supported = [Locale('en'), Locale('vi')];

  tearDown(() => AppLocale.chosen.value = null);

  test('a language picked in Settings wins over the system', () {
    AppLocale.chosen.value = const Locale('vi');

    expect(AppLocale.pick(supported), const Locale('vi'));
  });

  test('a language Ferret has no strings for falls back to English', () {
    AppLocale.chosen.value = const Locale('ar');

    expect(AppLocale.pick(supported), const Locale('en'));
  });

  test('a regional tag still finds its language', () {
    AppLocale.chosen.value = const Locale('vi', 'VN');

    expect(AppLocale.pick(supported), const Locale('vi'));
  });

  test('stored tags parse, and empty follows the system', () {
    expect(AppLocale.parse('vi'), const Locale('vi'));
    expect(AppLocale.parse('pt-BR'), const Locale('pt', 'BR'));
    expect(
      AppLocale.parse('zh-Hant'),
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    );
    expect(
      AppLocale.parse('zh-Hant-TW'),
      const Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'TW',
      ),
    );
    expect(AppLocale.parse(''), isNull);
    expect(AppLocale.parse(null), isNull);
  });

  group('Chinese', () {
    const chinese = [
      Locale('en'),
      Locale('zh'),
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    ];
    const traditional = Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hant',
    );

    test('Taiwan and Hong Kong get Traditional characters', () {
      AppLocale.chosen.value = const Locale('zh', 'TW');
      expect(AppLocale.pick(chinese), traditional);

      AppLocale.chosen.value = const Locale('zh', 'HK');
      expect(AppLocale.pick(chinese), traditional);
    });

    test('a Traditional script tag gets Traditional characters', () {
      AppLocale.chosen.value = const Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'SG',
      );

      expect(AppLocale.pick(chinese), traditional);
    });

    test('mainland China and plain Chinese get Simplified', () {
      AppLocale.chosen.value = const Locale('zh', 'CN');
      expect(AppLocale.pick(chinese), const Locale('zh'));

      AppLocale.chosen.value = const Locale('zh');
      expect(AppLocale.pick(chinese), const Locale('zh'));
    });
  });
}
