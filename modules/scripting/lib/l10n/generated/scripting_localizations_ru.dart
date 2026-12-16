// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class ScriptingLocalizationsRu extends ScriptingLocalizations {
  ScriptingLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Скрипты';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Уведомление от скрипта на $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Разрешить скриптам на $device показывать здесь уведомления';
  }

  @override
  String get permissionDetail =>
      'Для ferret-cli notify. Выключено, пока вы не включите.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Скрипты на $_temp0 могут следить за тем, что делает Ferret, через ferret-cli watch и реагировать на это с помощью хуков: исполняемых файлов, названных по событию, например device.connected, в папке ниже.';
  }

  @override
  String get hooksFolder => 'Папка хуков';

  @override
  String get hooksNone => 'Хуков пока нет.';

  @override
  String hooksActive(String events) {
    return 'Хуки, которые запускаются: $events';
  }

  @override
  String get hooksPrivacy =>
      'Хуки никогда не получают скопированный текст и текст уведомлений, а также имена, пока просмотр с этого устройства выключен.';

  @override
  String get copyPath => 'Копировать путь';

  @override
  String get checkAgain => 'Проверить снова';

  @override
  String failureTitle(String source) {
    return '$source: не получилось';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret не удалось связаться с $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device сейчас не подключено.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Подключённого устройства с названием «$device» нет.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Названию «$device» подходит несколько устройств. Укажите больше букв из названия.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device пока не принимает здесь уведомления от скриптов.';
  }

  @override
  String failureUnknownAction(String device) {
    return 'На $device нет действия с таким названием.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'На $device ничего не играет.';
  }

  @override
  String failureLockOff(String device) {
    return '$device не разрешает этому телефону блокировать себя.';
  }

  @override
  String get failurePaused => 'Ferret приостановлен.';

  @override
  String failureBusy(String device) {
    return '$device занято. Повторите чуть позже.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device так не умеет.';
  }

  @override
  String get failureOther => 'Не получилось. Проверьте настройки действия.';
}
