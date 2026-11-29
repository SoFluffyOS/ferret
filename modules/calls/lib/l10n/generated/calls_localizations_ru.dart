// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class CallsLocalizationsRu extends CallsLocalizations {
  CallsLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Звонки';

  @override
  String get back => 'Назад';

  @override
  String get unknownCaller => 'Неизвестный номер';

  @override
  String incomingOn(String device) {
    return 'Входящий звонок на $device';
  }

  @override
  String callingOn(String device) {
    return 'Звонок с $device';
  }

  @override
  String onCallOn(String device) {
    return 'Разговор на $device';
  }

  @override
  String onHoldOn(String device) {
    return 'Звонок на удержании на $device';
  }

  @override
  String get answer => 'Ответить';

  @override
  String get decline => 'Отклонить';

  @override
  String get hangUp => 'Завершить';

  @override
  String activityRinging(String caller, String device) {
    return '$caller звонит на $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'Разговор: $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Звонок: $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'На удержании: $caller';
  }

  @override
  String get silence => 'Без звука';

  @override
  String get silenced => 'Звонок отключён';

  @override
  String audioStays(String device) {
    return 'Звук пока остаётся на $device. Говорите по $device или через его гарнитуру.';
  }

  @override
  String get outcomeNoCall => 'Этот звонок уже завершён.';

  @override
  String outcomeDisabled(String device) {
    return 'Звонки выключены на $device. На $device: Ferret → Больше возможностей → Звонки.';
  }

  @override
  String outcomePermission(String device) {
    return 'На $device это пока не разрешено. На $device: Ferret → Настройки → На компьютер, затем разрешите доступ в разделе «Звонки».';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'Версия Android на $device этого не умеет.';
  }

  @override
  String get outcomeInvalidNumber => 'Это не похоже на номер телефона.';

  @override
  String outcomeFailed(String device) {
    return 'На $device не получилось. Попробуйте прямо на $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device не отвечает. Проверьте подключение.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Входящий звонок · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Звонок на $device';
  }

  @override
  String get noticeMissedTitle => 'Пропущенный звонок';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Позвонить…';

  @override
  String dialerTitle(String device) {
    return 'Звонок с $device';
  }

  @override
  String get numberLabel => 'Номер телефона';

  @override
  String get numberHint => 'Введите номер';

  @override
  String get call => 'Позвонить';

  @override
  String callStarted(String device) {
    return '$device звонит. Звук пока остаётся на $device.';
  }

  @override
  String get dialSection => 'Новый звонок';

  @override
  String get recentCalls => 'Недавние звонки';

  @override
  String get recentEmpty => 'Недавних звонков нет.';

  @override
  String get recentLoading => 'Загрузка недавних звонков…';

  @override
  String logUnreachable(String device) {
    return '$device не отвечает. Проверьте подключение.';
  }

  @override
  String logPermission(String device) {
    return '$device не даёт Ferret читать недавние звонки. На $device: Ferret → Настройки → На компьютер, затем разрешите «Журнал звонков» в разделе «Звонки».';
  }

  @override
  String logDisabled(String device) {
    return 'Звонки выключены на $device. На $device: Ferret → Больше возможностей → Звонки.';
  }

  @override
  String get retry => 'Повторить';

  @override
  String get typeIncoming => 'Входящий';

  @override
  String get typeOutgoing => 'Исходящий';

  @override
  String get typeMissed => 'Пропущенный';

  @override
  String get typeRejected => 'Отклонённый';

  @override
  String get privateNumber => 'Скрытый номер';

  @override
  String get explainer => 'Смотрите, кто звонит, и отвечайте с компьютера.';

  @override
  String get explainerDetail =>
      'Android запросит доступ к телефону, журналу звонков и контактам. Звонки передаются только вашим подключённым устройствам. Звук пока остаётся на этом телефоне.';

  @override
  String get turnOn => 'Включить';

  @override
  String get turnOff => 'Выключить';

  @override
  String get setUp => 'Настроить';

  @override
  String get fix => 'Исправить';

  @override
  String get phoneHomePaused =>
      'Звонки включены, но Ferret пока не видит звонки этого телефона.';

  @override
  String get permissionOff => 'Ferret пока не видит звонки';

  @override
  String get permissionStillOff =>
      'Всё ещё выключено. Android больше не спросит, поэтому разрешите доступ в настройках приложения.';

  @override
  String get permissionHowTo =>
      'Разрешите доступ к телефону, чтобы Ferret сообщал компьютеру о входящем звонке.';

  @override
  String get permissionHowToSettings =>
      'В настройках приложения откройте «Разрешения», затем «Телефон» и выберите «Разрешить». То же сделайте для журнала звонков и контактов.';

  @override
  String get allow => 'Разрешить доступ';

  @override
  String get allowRest => 'Разрешить остальное';

  @override
  String get openSettings => 'Открыть настройки приложения';

  @override
  String get openSettingsFailed =>
      'Не удалось открыть настройки. Откройте настройки Android, затем «Приложения», Ferret и «Разрешения».';

  @override
  String get ready => 'Ваши компьютеры видят звонки этого телефона';

  @override
  String get capNumbers => 'Кто звонит и недавние звонки';

  @override
  String get capContacts => 'Имена и фото';

  @override
  String get capAnswer => 'Ответ, отклонение и завершение звонка';

  @override
  String get capDial => 'Звонки с компьютера';

  @override
  String get audioOnPhone => 'Звук звонка пока остаётся на этом телефоне.';

  @override
  String get showIncoming => 'Показывать входящие звонки';

  @override
  String get showIncomingDetail =>
      'Уведомление с кнопками «Ответить» и «Отклонить», когда телефон звонит.';

  @override
  String get settingsAudio =>
      'Звук звонка пока остаётся на телефоне. Ferret отвечает на звонок, а говорите вы по телефону или через его гарнитуру.';

  @override
  String healthNoAnswer(String device) {
    return '$device не отвечает';
  }

  @override
  String healthOff(String device) {
    return 'Выключено на $device';
  }

  @override
  String get healthNeedsPermission => 'Android отключил доступ Ferret';

  @override
  String healthLimited(String device) {
    return 'Показывает звонки. Отвечайте на $device';
  }

  @override
  String get healthOk => 'Ответ и отклонение';

  @override
  String get healthChecking => 'Проверка…';

  @override
  String healthOffHelp(String device) {
    return 'На $device: Ferret → Больше возможностей → Звонки.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'На $device откройте Ferret и нажмите «Исправить».';
  }

  @override
  String get healthLocalOffHelp =>
      'На этом телефоне: Настройки → На компьютер → Звонки.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'На $device откройте Ferret. Следующий звонок появится там.';
  }

  @override
  String get settingsNeedsAccess => 'Нужен доступ';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Нужен доступ на $device';
  }

  @override
  String get healthLocalOff => 'Выключено на этом телефоне';

  @override
  String get healthLocalNeedsPermission => 'Android отключил доступ Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'Последний звонок не дошёл до $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device видит звонки этого телефона';
  }

  @override
  String get callBack => 'Перезвонить';
}
