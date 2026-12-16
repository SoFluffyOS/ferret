// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class MediaLocalizationsUk extends MediaLocalizations {
  MediaLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Медіа';

  @override
  String nowPlayingOn(String device) {
    return 'Відтворюється на $device';
  }

  @override
  String pausedOn(String device) {
    return 'Призупинено на $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app на $device';
  }

  @override
  String get settingsPauseOnCall => 'Призупиняти під час дзвінків';

  @override
  String get settingsPauseOnCallBody =>
      'Призупиняє відтворення на цьому пристрої, поки лунає або триває дзвінок, і відновлює після нього.';

  @override
  String get play => 'Відтворити';

  @override
  String get pause => 'Призупинити';

  @override
  String get next => 'Далі';

  @override
  String get previous => 'Назад';

  @override
  String get continueHere => 'Продовжити тут';

  @override
  String get continueOpening => 'Відкриття…';

  @override
  String get continueFromStart => 'Відкриється з початку';

  @override
  String continueNoLink(String app) {
    return 'Це не можна відкрити тут. $app не надав посилання на це.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Жоден застосунок тут не зміг це відкрити. Відтворення триває на $device.';
  }

  @override
  String playerGone(String device) {
    return 'Цей програвач закрито на $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device не відповів. На $device відкрийте Ferret і спробуйте ще раз.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device припинив ділитися медіа. На $device: Налаштування → Продовження й медіа → Ділитися моїми медіа.';
  }

  @override
  String get commandUnsupported => 'Цей програвач не вміє цього.';

  @override
  String commandFailed(String device) {
    return 'Програвач на $device не відповів. Спробуйте ще раз.';
  }

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String get settingsShare => 'Ділитися моїми медіа';

  @override
  String get settingsShareBody =>
      'Ваші інші пристрої бачать, що відтворюється тут, і можуть цим керувати.';

  @override
  String get settingsShowRemote => 'Показувати медіа з інших пристроїв';

  @override
  String get settingsShowRemoteBody =>
      'Те, що відтворюється на ваших інших пристроях, з кнопками керування та «Продовжити тут».';

  @override
  String get summaryShowsAndShares =>
      'Показує й ділиться тим, що відтворюється';

  @override
  String get summaryShows => 'Показує те, що відтворюють ваші пристрої';

  @override
  String get summaryShares => 'Ділиться тим, що відтворюється тут';

  @override
  String get summaryOff => 'Вимкнено';

  @override
  String healthUnsupported(String name) {
    return 'Потрібне оновлення Ferret на $name';
  }

  @override
  String get healthShowsTheirs => 'Ділиться тим, що відтворюється.';

  @override
  String get healthNothingPlaying => 'Зараз нічого не відтворюється';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'цьому Mac',
        'android': 'цьому телефоні',
        'ios': 'цьому iPhone',
        'windows': 'цьому ПК',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return '$name бачить, що відтворюється на $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'цьому Mac',
        'android': 'цьому телефоні',
        'ios': 'цьому iPhone',
        'windows': 'цьому ПК',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'Ділиться тим, що відтворюється. $name бачить, що відтворюється на $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'цьому Mac',
        'android': 'цьому телефоні',
        'ios': 'цьому iPhone',
        'windows': 'цьому ПК',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'Ferret не бачить, що відтворюється на $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'цьому Mac',
        'android': 'цьому телефоні',
        'ios': 'цьому iPhone',
        'windows': 'цьому ПК',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'Вимкнено на $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'цього Mac',
        'android': 'цього телефона',
        'ios': 'цього iPhone',
        'windows': 'цього ПК',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return 'Немає спільного доступу з $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Налаштування → Продовження й медіа → Показувати медіа з інших пристроїв';

  @override
  String get healthShareHelp =>
      'Налаштування → Продовження й медіа → Ділитися моїми медіа';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'Ferret потрібен доступ до сповіщень, щоб бачити, що відтворюється на $_temp0. Тут він читає лише елементи керування медіа.';
  }

  @override
  String get accessMacos =>
      'macOS один раз запитає, чи дозволити Ferret керувати Музикою й Spotify.';

  @override
  String get accessDenied =>
      'Ferret поки що не може керувати Музикою чи Spotify. Дозвольте це в Системних параметрах → Приватність і безпека → Автоматизація.';

  @override
  String get accessAllow => 'Дозволити доступ';

  @override
  String get accessOpenSettings => 'Відкрити параметри';

  @override
  String get accessCheckAgain => 'Перевірити ще раз';

  @override
  String get limitMacos =>
      'На Mac Ferret бачить Музику й Spotify. macOS не дозволяє застосункам бачити інші програвачі.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0 не дозволяє застосункам бачити, що відтворюють інші застосунки. Але ви все одно можете бачити медіа на інших пристроях і керувати ними.';
  }

  @override
  String get limitWindows =>
      'Ferret бачить програвачі, які показуються в елементах керування медіа Windows. Гучність залишається на цьому ПК.';

  @override
  String get limitLinux =>
      'Ferret бачить програвачі, що підтримують MPRIS, а таких більшість у Linux.';

  @override
  String get back => 'Назад';

  @override
  String get nowPlayingShort => 'Зараз грає';

  @override
  String controlMediaOn(String device) {
    return 'Керувати тим, що відтворюється на $device';
  }
}
