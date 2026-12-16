// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class IphoneLocalizationsUk extends IphoneLocalizations {
  IphoneLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Відтворюється на $device';
  }

  @override
  String pausedOn(String device) {
    return 'Призупинено на $device';
  }

  @override
  String get play => 'Відтворити';

  @override
  String get pause => 'Призупинити';

  @override
  String get next => 'Далі';

  @override
  String get previous => 'Назад';

  @override
  String get volumeUp => 'Гучніше';

  @override
  String get volumeDown => 'Тихіше';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return '$device не відповів. Тримайте його біля $_temp0 і спробуйте ще раз.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth вимкнено';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Увімкніть Bluetooth на $_temp0, щоб отримувати тут сповіщення й медіа з iPhone.';
  }

  @override
  String get problemUnauthorizedTitle =>
      'Ferret не може використовувати Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Дозвольте Bluetooth для Ferret у параметрах приватності $_temp0, а потім спробуйте ще раз.';
  }

  @override
  String get problemNoDeviceTitle => 'Виберіть свій iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Створіть пару з $_temp0, а потім виберіть його у Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return '$device не ділиться з $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'На $device: Параметри → Bluetooth, торкніться ⓘ поруч із $_temp0, а потім увімкніть «Ділитися системними сповіщеннями». Його немає в списку? Створіть пару ще раз.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Параметри Bluetooth';

  @override
  String get openFailed =>
      'Не вдалося відкрити параметри Bluetooth. Відкрийте їх у системних параметрах.';

  @override
  String get setUp => 'Налаштувати';

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String get settingsEnable => 'Підʼєднати iPhone';

  @override
  String get settingsEnableBody =>
      'Показує його сповіщення й те, що він відтворює, через Bluetooth. На iPhone нічого встановлювати не потрібно.';

  @override
  String get worksTitle => 'Що працює з iPhone';

  @override
  String get worksBody =>
      'Сповіщення в момент надходження з кнопками «Очистити», «Відповісти» і «Відхилити». Відтворення, пауза, перемикання й гучність для всього, що грає на iPhone.';

  @override
  String get limitsTitle => 'Поки що ні';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Читання й надсилання повідомлень (SMS та iMessage) і відповіді на дзвінки на $_temp0. Apple залишає файли, буфер обміну й Handoff лише для власних пристроїв.';
  }

  @override
  String get macNoteTitle => 'Beta на Mac';

  @override
  String get macNote =>
      'Працює, лише поки сама macOS підʼєднана до iPhone через Bluetooth, і macOS може залишати сповіщення iPhone собі.';

  @override
  String get statusUnsupported =>
      'На цьому компʼютері немає Bluetooth LE, який потрібен для звʼязку з iPhone.';

  @override
  String get statusNotConfigured =>
      'Цій збірці Ferret не дозволено використовувати Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Зʼєднання з $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Зʼєднано з $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device поза зоною досяжності. Ferret підʼєднається знову, коли він повернеться.';
  }

  @override
  String statusFailed(String device) {
    return 'Не вдалося звʼязатися з $device. Невдовзі буде нова спроба.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Недоступно на $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device поза зоною досяжності';
  }

  @override
  String summaryNotShared(String device) {
    return '$device не ділиться';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return '$device не ділиться своїми сповіщеннями. На $device: Параметри → Bluetooth, торкніться ⓘ поруч із $_temp0, а потім увімкніть «Ділитися системними сповіщеннями».';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return '$device не ділиться з $_temp0 тим, що відтворює.';
  }

  @override
  String get setupTitle => 'Створіть пару з iPhone';

  @override
  String get setupStepUnlock =>
      'На iPhone: розблокуйте його й відкрийте Параметри → Bluetooth. Залишайте цей екран відкритим.';

  @override
  String get setupStepPairWindows =>
      'На цьому ПК відкрийте параметри Bluetooth, виберіть «Додати пристрій» → «Bluetooth» і виберіть iPhone. Підтвердьте код на обох пристроях.';

  @override
  String get setupStepPairMac =>
      'Залишайте iPhone в обліковому записі та біля цього Mac з увімкненим Bluetooth, щоб macOS підʼєдналася до нього.';

  @override
  String get setupStepPairLinux =>
      'Тепер цей компʼютер зʼявиться на iPhone в розділі «Інші пристрої». Торкніться його там і підтвердьте код на обох пристроях.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Коли iPhone запитає, дозвольте йому показувати сповіщення на $_temp0.';
  }

  @override
  String get setupStepChoose => 'Виберіть iPhone нижче.';

  @override
  String get devicesTitle => 'Пристрої з парою';

  @override
  String get devicesEmpty => 'iPhone з парою ще не знайдено.';

  @override
  String get devicesRefresh => 'Шукати ще раз';

  @override
  String get deviceUse => 'Вибрати';

  @override
  String get deviceConnected => 'Зʼєднано';

  @override
  String get deviceUnnamed => 'Пристрій без назви';

  @override
  String get forget => 'Вибрати інший iPhone';

  @override
  String get settingsNotifications => 'Показувати сповіщення';

  @override
  String get settingsNotificationsBody =>
      'Лише нові. Те, що вже було на iPhone, там і залишається.';

  @override
  String get settingsMedia => 'Керування медіа';

  @override
  String get settingsMediaBody =>
      'Картка з тим, що відтворює iPhone, і кнопки керування.';

  @override
  String get settingsHidePreviews => 'Приховувати текст сповіщень';

  @override
  String get settingsHidePreviewsBody =>
      'Показується лише назва застосунку, на випадок, коли ваш екран бачать інші.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Нове сповіщення';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Очистити';

  @override
  String get actionAnswer => 'Відповісти';

  @override
  String get actionDecline => 'Відхилити';

  @override
  String get actionCallBack => 'Передзвонити';

  @override
  String get actionAccept => 'Прийняти';

  @override
  String actionFailedTitle(String device) {
    return '$device не відповів';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Це не дійшло до $device. Тримайте його біля $_temp0 і спробуйте ще раз.';
  }
}
