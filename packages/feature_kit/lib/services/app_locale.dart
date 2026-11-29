import 'dart:ui';

import 'package:flutter/widgets.dart';

/// The language Ferret shows: the one picked in Settings → Advanced, or the
/// system's when nothing was picked.
///
/// Widgets get their strings from `Localizations`; notices, the tray and
/// health lines are built outside any widget and ask [pick] instead, so both
/// follow the same choice.
abstract final class AppLocale {
  /// The language picked in Settings, or null to follow the system.
  static final ValueNotifier<Locale?> chosen = ValueNotifier(null);

  /// The language wanted right now, before matching it to what a module
  /// has strings for.
  static Locale get wanted =>
      chosen.value ?? PlatformDispatcher.instance.locale;

  /// The languages the app has strings for, English first. The app says
  /// so once at start.
  static List<Locale> supported = const [Locale('en')];

  /// The language Ferret's strings are in right now: [wanted] when the app
  /// has it, else English. For text put together outside any module's
  /// strings, such as the comma between names.
  static Locale get shown => pick(supported);

  /// The first of [supported] in the [wanted] language and script, else in
  /// its language, else the first one (English). Chinese in Taiwan, Hong
  /// Kong or Macau wants Traditional characters (`zh-Hant`) even when the
  /// system only names the region.
  static Locale pick(List<Locale> supported) {
    final want = wanted;
    final script = want.scriptCode ?? _impliedScript(want);
    for (final locale in supported) {
      if (locale.languageCode == want.languageCode &&
          locale.scriptCode != null &&
          locale.scriptCode == script) {
        return locale;
      }
    }

    for (final locale in supported) {
      if (locale.languageCode == want.languageCode &&
          locale.scriptCode == null) {
        return locale;
      }
    }

    return supported.first;
  }

  static const _traditionalRegions = {'TW', 'HK', 'MO'};

  static String? _impliedScript(Locale locale) {
    if (locale.languageCode != 'zh') {
      return null;
    }
    if (_traditionalRegions.contains(locale.countryCode)) {
      return 'Hant';
    }

    return 'Hans';
  }

  /// Parses a stored language tag such as `vi`, `pt-BR` or `zh-Hant`; null
  /// or empty means "follow the system".
  static Locale? parse(String? tag) {
    if (tag == null || tag.isEmpty) {
      return null;
    }

    final parts = tag.split(RegExp('[-_]'));
    String? script;
    String? country;
    for (final part in parts.skip(1)) {
      if (part.length == 4) {
        script = part;
        continue;
      }

      country = part;
    }

    return Locale.fromSubtags(
      languageCode: parts.first,
      scriptCode: script,
      countryCode: country,
    );
  }

  /// Delegates put ahead of every module's own, so a test can swap the
  /// strings (a pseudo-locale) without touching the app's wiring.
  static List<LocalizationsDelegate<Object?>> debugLeadingDelegates = const [];
}
