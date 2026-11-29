// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class CallsLocalizationsUk extends CallsLocalizations {
  CallsLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Дзвінки';

  @override
  String get back => 'Назад';

  @override
  String get unknownCaller => 'Невідомий абонент';

  @override
  String incomingOn(String device) {
    return 'Вхідний дзвінок на $device';
  }

  @override
  String callingOn(String device) {
    return 'Дзвінок з $device';
  }

  @override
  String onCallOn(String device) {
    return 'Розмова на $device';
  }

  @override
  String onHoldOn(String device) {
    return 'Утримання на $device';
  }

  @override
  String get answer => 'Відповісти';

  @override
  String get decline => 'Відхилити';

  @override
  String get hangUp => 'Завершити';

  @override
  String activityRinging(String caller, String device) {
    return '$caller дзвонить на $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'Розмова з $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Дзвінок до $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'Утримання дзвінка від $caller';
  }

  @override
  String get silence => 'Без звуку';

  @override
  String get silenced => 'Дзвінок вимкнено';

  @override
  String audioStays(String device) {
    return 'Поки що звук залишається на $device. Розмовляйте на $device або в його гарнітурі.';
  }

  @override
  String get outcomeNoCall => 'Цей дзвінок уже завершено.';

  @override
  String outcomeDisabled(String device) {
    return 'Дзвінки вимкнено на $device. На $device: Ferret → Більше можливостей → Дзвінки.';
  }

  @override
  String outcomePermission(String device) {
    return '$device ще не дозволив цього. На $device: Ferret → Налаштування → На компʼютер, а потім дозвольте це в розділі «Дзвінки».';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'Версія Android на $device цього не підтримує.';
  }

  @override
  String get outcomeInvalidNumber => 'Це не схоже на номер телефону.';

  @override
  String outcomeFailed(String device) {
    return '$device не зміг це зробити. Спробуйте на $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device не відповів. Перевірте, чи є зʼєднання.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Вхідний дзвінок · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Дзвінок на $device';
  }

  @override
  String get noticeMissedTitle => 'Пропущений дзвінок';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Подзвонити…';

  @override
  String dialerTitle(String device) {
    return 'Дзвінок з $device';
  }

  @override
  String get numberLabel => 'Номер телефону';

  @override
  String get numberHint => 'Введіть номер, на який потрібно подзвонити';

  @override
  String get call => 'Подзвонити';

  @override
  String callStarted(String device) {
    return '$device дзвонить. Поки що звук залишається на $device.';
  }

  @override
  String get dialSection => 'Новий дзвінок';

  @override
  String get recentCalls => 'Нещодавні дзвінки';

  @override
  String get recentEmpty => 'Нещодавніх дзвінків немає.';

  @override
  String get recentLoading => 'Завантаження нещодавніх дзвінків…';

  @override
  String logUnreachable(String device) {
    return '$device не відповів. Перевірте, чи є зʼєднання.';
  }

  @override
  String logPermission(String device) {
    return '$device не дозволяє Ferret читати нещодавні дзвінки. На $device: Ferret → Налаштування → На компʼютер, а потім дозвольте «Журнали дзвінків» у розділі «Дзвінки».';
  }

  @override
  String logDisabled(String device) {
    return 'Дзвінки вимкнено на $device. На $device: Ferret → Більше можливостей → Дзвінки.';
  }

  @override
  String get retry => 'Спробувати ще раз';

  @override
  String get typeIncoming => 'Вхідні';

  @override
  String get typeOutgoing => 'Вихідні';

  @override
  String get typeMissed => 'Пропущені';

  @override
  String get typeRejected => 'Відхилені';

  @override
  String get privateNumber => 'Приватний номер';

  @override
  String get explainer => 'Бачте, хто дзвонить, і відповідайте з компʼютера.';

  @override
  String get explainerDetail =>
      'Android запитає дозволи для «Телефон», «Журнали дзвінків» і «Контакти». Дзвінки надходять лише на ваші власні пристрої, з якими створено пару. Поки що звук залишається на цьому телефоні.';

  @override
  String get turnOn => 'Увімкнути';

  @override
  String get turnOff => 'Вимкнути';

  @override
  String get setUp => 'Налаштувати';

  @override
  String get fix => 'Виправити';

  @override
  String get phoneHomePaused =>
      'Дзвінки ввімкнено, але Ferret ще не бачить дзвінків цього телефона.';

  @override
  String get permissionOff => 'Ferret ще не бачить дзвінків';

  @override
  String get permissionStillOff =>
      'Досі вимкнено. Android більше не запитуватиме, тож дозвольте це в налаштуваннях застосунку.';

  @override
  String get permissionHowTo =>
      'Дозвольте «Телефон», щоб Ferret повідомляв компʼютер про вхідний дзвінок.';

  @override
  String get permissionHowToSettings =>
      'У налаштуваннях застосунку відкрийте «Дозволи», потім «Телефон», потім «Дозволити». Так само зробіть для «Журнали дзвінків» і «Контакти».';

  @override
  String get allow => 'Дозволити доступ';

  @override
  String get allowRest => 'Дозволити решту';

  @override
  String get openSettings => 'Відкрити налаштування застосунку';

  @override
  String get openSettingsFailed =>
      'Не вдалося відкрити налаштування. Відкрийте налаштування Android, потім «Застосунки», потім Ferret, потім «Дозволи».';

  @override
  String get ready => 'Ваші компʼютери бачать дзвінки цього телефона';

  @override
  String get capNumbers => 'Хто дзвонить, і нещодавні дзвінки';

  @override
  String get capContacts => 'Імена й фото';

  @override
  String get capAnswer => 'Відповісти, відхилити й завершити';

  @override
  String get capDial => 'Дзвінки з компʼютера';

  @override
  String get audioOnPhone =>
      'Поки що звук дзвінка залишається на цьому телефоні.';

  @override
  String get showIncoming => 'Показувати вхідні дзвінки';

  @override
  String get showIncomingDetail =>
      'Сповіщення з кнопками «Відповісти» і «Відхилити», коли дзвонить телефон.';

  @override
  String get settingsAudio =>
      'Поки що звук дзвінка залишається на телефоні. Ferret відповідає на дзвінок, а розмовляєте ви на телефоні або в його гарнітурі.';

  @override
  String healthNoAnswer(String device) {
    return '$device не відповів';
  }

  @override
  String healthOff(String device) {
    return 'Вимкнено на $device';
  }

  @override
  String get healthNeedsPermission => 'Android вимкнув доступ для Ferret';

  @override
  String healthLimited(String device) {
    return 'Показує дзвінки. Відповідайте на $device';
  }

  @override
  String get healthOk => 'Відповісти й відхилити';

  @override
  String get healthChecking => 'Перевірка…';

  @override
  String healthOffHelp(String device) {
    return 'На $device: Ferret → Більше можливостей → Дзвінки.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'На $device відкрийте Ferret і торкніться «Виправити».';
  }

  @override
  String get healthLocalOffHelp =>
      'На цьому телефоні: Налаштування → На компʼютер → Дзвінки.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'На $device відкрийте Ferret. Наступний дзвінок зʼявиться там.';
  }

  @override
  String get settingsNeedsAccess => 'Потрібен доступ';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Потрібен доступ на $device';
  }

  @override
  String get healthLocalOff => 'Вимкнено на цьому телефоні';

  @override
  String get healthLocalNeedsPermission => 'Android вимкнув доступ для Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'Останній дзвінок не дійшов до $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device бачить дзвінки цього телефона';
  }

  @override
  String get callBack => 'Передзвонити';
}
