// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class MediaLocalizationsRu extends MediaLocalizations {
  MediaLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Медиа';

  @override
  String nowPlayingOn(String device) {
    return 'Сейчас играет на $device';
  }

  @override
  String pausedOn(String device) {
    return 'Пауза на $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app на $device';
  }

  @override
  String get settingsPauseOnCall => 'Пауза во время звонков';

  @override
  String get settingsPauseOnCallBody =>
      'Ставит на паузу то, что играет на этом устройстве, пока звонит телефон или идёт разговор, а потом продолжает.';

  @override
  String get play => 'Воспроизвести';

  @override
  String get pause => 'Пауза';

  @override
  String get next => 'Далее';

  @override
  String get previous => 'Назад';

  @override
  String get continueHere => 'Продолжить здесь';

  @override
  String get continueOpening => 'Открываем…';

  @override
  String get continueFromStart => 'Откроется с начала';

  @override
  String continueNoLink(String app) {
    return 'Это нельзя открыть здесь. $app не поделилось ссылкой.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Ни одно приложение здесь не смогло это открыть. На $device воспроизведение продолжается.';
  }

  @override
  String playerGone(String device) {
    return 'Этот плеер закрыт на $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return 'Нет ответа от $device. На $device откройте Ferret и повторите.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device больше не делится медиа. На $device: Настройки → Продолжение и медиа → Делиться моими медиа.';
  }

  @override
  String get commandUnsupported => 'Этот плеер так не умеет.';

  @override
  String commandFailed(String device) {
    return 'Плеер на $device не отвечает. Повторите.';
  }

  @override
  String get tryAgain => 'Повторить';

  @override
  String get settingsShare => 'Делиться моими медиа';

  @override
  String get settingsShareBody =>
      'Ваши другие устройства видят, что играет здесь, и могут этим управлять.';

  @override
  String get settingsShowRemote => 'Показывать медиа с других устройств';

  @override
  String get settingsShowRemoteBody =>
      'То, что играет на ваших других устройствах, с кнопками управления и «Продолжить здесь».';

  @override
  String get summaryShowsAndShares => 'Показывает и делится';

  @override
  String get summaryShows => 'Показывает, что играет на устройствах';

  @override
  String get summaryShares => 'Делится тем, что играет здесь';

  @override
  String get summaryOff => 'Выкл.';

  @override
  String healthUnsupported(String name) {
    return 'Нужно обновить Ferret на $name';
  }

  @override
  String get healthShowsTheirs => 'Делится тем, что играет.';

  @override
  String get healthNothingPlaying => 'Сейчас ничего не играет';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'этом Mac',
        'android': 'этом телефоне',
        'ios': 'этом iPhone',
        'windows': 'этом компьютере',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return '$name видит, что играет на $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'этом Mac',
        'android': 'этом телефоне',
        'ios': 'этом iPhone',
        'windows': 'этом компьютере',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Делится тем, что играет. $name видит, что играет на $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'этом Mac',
        'android': 'этом телефоне',
        'ios': 'этом iPhone',
        'windows': 'этом компьютере',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Ferret не видит, что играет на $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'этом Mac',
        'android': 'этом телефоне',
        'ios': 'этом iPhone',
        'windows': 'этом компьютере',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Выключено на $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'этого Mac',
        'android': 'этого телефона',
        'ios': 'этого iPhone',
        'windows': 'этого компьютера',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return 'Не передаётся с $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Настройки → Продолжение и медиа → Показывать медиа с других устройств';

  @override
  String get healthShareHelp =>
      'Настройки → Продолжение и медиа → Делиться моими медиа';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'Чтобы видеть, что играет на $_temp0, Ferret нужен доступ к уведомлениям. Он читает здесь только элементы управления медиа.';
  }

  @override
  String get accessMacos =>
      'macOS один раз спросит, можно ли Ferret управлять Музыкой и Spotify.';

  @override
  String get accessDenied =>
      'Ferret пока не может управлять Музыкой и Spotify. Разрешите это в Системных настройках → Конфиденциальность и безопасность → Автоматизация.';

  @override
  String get accessAllow => 'Разрешить доступ';

  @override
  String get accessOpenSettings => 'Открыть настройки';

  @override
  String get accessCheckAgain => 'Проверить снова';

  @override
  String get limitMacos =>
      'На Mac Ferret видит Музыку и Spotify. macOS не позволяет приложениям видеть другие плееры.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0 не позволяет приложениям видеть, что играет в других приложениях. Но вы по-прежнему видите медиа на других устройствах и управляете ими.';
  }

  @override
  String get limitWindows =>
      'Ferret видит плееры, которые показываются в элементах управления мультимедиа Windows. Громкость остаётся на этом компьютере.';

  @override
  String get limitLinux =>
      'Ferret видит плееры с поддержкой MPRIS, а её поддерживает большинство плееров в Linux.';

  @override
  String get back => 'Назад';

  @override
  String get nowPlayingShort => 'Сейчас играет';

  @override
  String controlMediaOn(String device) {
    return 'Управлять тем, что играет на $device';
  }
}
