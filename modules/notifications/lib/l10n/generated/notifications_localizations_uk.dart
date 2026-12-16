// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class NotificationsLocalizationsUk extends NotificationsLocalizations {
  NotificationsLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Сповіщення';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Показує сповіщення $_temp0 на вашому компʼютері. Надходять сповіщення від усіх застосунків, а непотрібні можна вимкнути.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Бачте сповіщення $_temp0 на компʼютері.';
  }

  @override
  String get explainerDetail =>
      'Лише нові сповіщення. Вони йдуть прямо на ваш компʼютер, а не через інтернет.';

  @override
  String get turnOn => 'Увімкнути';

  @override
  String get turnOff => 'Вимкнути';

  @override
  String get accessOn => 'Доступ до сповіщень увімкнено';

  @override
  String get accessOff => 'Доступ до сповіщень вимкнено';

  @override
  String get accessStillOff =>
      'Досі вимкнено. Увімкніть Ferret на екрані «Доступ до сповіщень» і поверніться.';

  @override
  String get accessHowTo =>
      'На наступному екрані ввімкніть Ferret і поверніться сюди.';

  @override
  String get openAccessSettings => 'Відкрити доступ до сповіщень';

  @override
  String get openAccessShort => 'Відкрити налаштування';

  @override
  String get openSettingsFailed =>
      'Не вдалося відкрити налаштування. Відкрийте самостійно Налаштування → Сповіщення → Доступ до сповіщень.';

  @override
  String get restrictedTitle => 'Android заблокував це налаштування';

  @override
  String get restrictedBody =>
      'Android блокує його для застосунків, установлених не з магазину. Дозвольте один раз:';

  @override
  String get restrictedStepOne => 'Відкрийте «Про застосунок».';

  @override
  String get restrictedStepTwo =>
      'Торкніться ⋮ у верхньому куті, потім «Дозволити обмежені налаштування».';

  @override
  String get restrictedStepThree =>
      'Поверніться й знову відкрийте доступ до сповіщень.';

  @override
  String get openAppInfo => 'Відкрити «Про застосунок»';

  @override
  String get skipWhileUsing => 'Призупиняти, поки я користуюся телефоном';

  @override
  String get skipWhileUsingDetail =>
      'Коли екран увімкнено й розблоковано, ви вже бачите їх там.';

  @override
  String get chooseApps => 'Вибрати застосунки';

  @override
  String get appsAll => 'Усі застосунки';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усі застосунки, крім $count',
      one: 'Усі застосунки, крім одного',
      zero: 'Усі застосунки',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count застосунку',
      many: '$count застосунків',
      few: '$count застосунки',
      one: '$count застосунок',
      zero: 'Застосунки не вибрано',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Усі застосунки';

  @override
  String get filterAllDetail =>
      'Сповіщення від усіх застосунків надходять на ваш компʼютер.';

  @override
  String get filterAllExcept => 'Усі застосунки, крім…';

  @override
  String get filterAllExceptDetail =>
      'Вимкніть кілька надто галасливих застосунків.';

  @override
  String get filterOnly => 'Лише ці застосунки…';

  @override
  String get filterOnlyDetail => 'Виберіть кілька потрібних застосунків.';

  @override
  String get filterBuiltIn =>
      'Власні сповіщення Ferret, елементи керування музикою, а також беззвучні й постійні сповіщення завжди залишаються на телефоні.';

  @override
  String get appPickerMuteHint =>
      'Вимкніть застосунки, сповіщення яких не потрібні на компʼютері.';

  @override
  String get appPickerOnlyHint =>
      'Увімкніть застосунки, сповіщення яких потрібні на компʼютері.';

  @override
  String get appPickerApps => 'Застосунки, спершу нещодавні';

  @override
  String get selectAll => 'Вибрати все';

  @override
  String get selectNone => 'Скасувати вибір';

  @override
  String get appPickerTitle => 'Вибрати застосунки';

  @override
  String get appPickerSearch => 'Пошук застосунків';

  @override
  String get appPickerLoading => 'Отримання застосунків…';

  @override
  String get appPickerEmpty => 'Жоден застосунок не збігається.';

  @override
  String appPickerFailed(String device) {
    return 'Не вдалося отримати застосунки з $device. Перевірте, чи є зʼєднання.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Не вдалося зберегти цю зміну на $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цей планшет',
        'other': 'цей телефон',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String get back => 'Назад';

  @override
  String get noPhone =>
      'Підʼєднайте телефон Android, щоб бачити його сповіщення тут.';

  @override
  String phoneMirroring(String apps) {
    return 'Увімкнено · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Вимкнено на $device';
  }

  @override
  String get phoneAccessOff => 'Android вимкнув доступ для Ferret';

  @override
  String get phoneChecking => 'Перевірка…';

  @override
  String phoneUnreachable(String device) {
    return '$device не відповів';
  }

  @override
  String get homeEmpty =>
      'Сповіщень поки що немає. Нові з вашого телефона зʼявляться тут.';

  @override
  String homeEmptyFrom(String device) {
    return 'Сповіщень поки що немає. Нові з $device зʼявляться тут.';
  }

  @override
  String get clearAll => 'Очистити все';

  @override
  String get reply => 'Відповісти';

  @override
  String get dismiss => 'Закрити';

  @override
  String get offline => 'не в мережі';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сповіщення за вашої відсутності',
      many: '$count сповіщень за вашої відсутності',
      few: '$count сповіщення за вашої відсутності',
      one: '$count сповіщення за вашої відсутності',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сповіщення за вашої відсутності',
      many: '$count сповіщень за вашої відсутності',
      few: '$count сповіщення за вашої відсутності',
      one: '$count сповіщення за вашої відсутності',
    );
    return '$_temp0, від: $apps';
  }

  @override
  String get replyFailedTitle => 'Відповідь не надіслано';

  @override
  String replyFailedBody(String device) {
    return '$device не в мережі, або сповіщення зникло. Відповідайте на $device.';
  }

  @override
  String get setUp => 'Налаштувати';

  @override
  String get fix => 'Виправити';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'Доступ до сповіщень вимкнено на $_temp0, тому ваш компʼютер не отримує сповіщень.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Увімкніть «Сповіщення» на $device, щоб бачити його сповіщення тут.';
  }

  @override
  String homeOffline(String device) {
    return '$device не в мережі. Сповіщення зʼявляться тут, коли він повернеться.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android вимкнув доступ для Ferret на $device. На $device відкрийте Ferret і торкніться «Виправити».';
  }

  @override
  String homeUnreachable(String device) {
    return '$device не відповів. На $device відкрийте Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Увімкніть «Сповіщення» на $device';
  }

  @override
  String howBody(String device) {
    return 'На $device: Ferret → Більше можливостей → Сповіщення. Ferret запитає доступ до сповіщень, після чого сповіщення від усіх застосунків зʼявлятимуться тут.';
  }

  @override
  String get how => 'Як?';

  @override
  String get ok => 'Зрозуміло';

  @override
  String get settingsNeedsAccess => 'Потрібен доступ';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Потрібен доступ на $device';
  }

  @override
  String get settingsPerPhone =>
      'Надходять сповіщення від усіх застосунків, доки ви цього не зміните. Щоб вимкнути застосунки або припинити показ телефона тут, відкрийте телефон на головній сторінці.';

  @override
  String get permissionShow => 'Показувати його сповіщення тут';

  @override
  String get permissionHold => 'Затримувати їх, поки ним користуються';

  @override
  String get actionChooseApps => 'Вибрати застосунки для сповіщень';

  @override
  String get actionChooseAppsShort => 'Вибрати застосунки';

  @override
  String get healthHiddenHere => 'Тут вимкнено';

  @override
  String get healthHiddenHelp =>
      'Увімкніть «Показувати його сповіщення тут» нижче.';

  @override
  String healthAccessHelp(String device) {
    return 'На $device відкрийте Ferret і торкніться «Виправити».';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'Вимкнено на $_temp0';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'На $_temp0: Налаштування → На компʼютер → Сповіщення.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сповіщення від $device',
      many: '$count сповіщень від $device',
      few: '$count сповіщення від $device',
      one: '$count сповіщення від $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Нове сповіщення від $device';
  }

  @override
  String get hideCodes => 'Приховувати одноразові коди';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'Коди для входу, від банків і доставки залишаються на $_temp0. Компʼютери показують застосунок і «Код приховано».';
  }

  @override
  String get codeHidden => 'Код приховано. Відкрийте його на телефоні.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Ще від $apps і ще $others застосунків.',
      many: 'Ще від $apps і ще $others застосунків.',
      few: 'Ще від $apps і ще $others застосунків.',
      one: 'Ще від $apps і ще $others застосунку.',
      zero: 'Ще від $apps.',
    );
    return '$_temp0 У Ferret вони не турбують.';
  }

  @override
  String get replyHint => 'Ваша відповідь';

  @override
  String get replySent => 'Надіслано';
}
