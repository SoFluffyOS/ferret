// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class RemoteInputLocalizationsUk extends RemoteInputLocalizations {
  RemoteInputLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Керування';

  @override
  String get useAsTouchpad => 'Керувати';

  @override
  String get back => 'Назад';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Дозволити $device керувати $_temp0?';
  }

  @override
  String consentBody(String device) {
    return '$device зможе рухати вказівник, клацати та вводити текст тут, доки ви не зупините керування. Ви бачитимете це весь час.';
  }

  @override
  String get allowOnce => 'Дозволити раз';

  @override
  String get allowAlways => 'Завжди дозволяти';

  @override
  String get dontAllow => 'Не дозволяти';

  @override
  String controlledBy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return '$device керує $_temp0';
  }

  @override
  String controlledSince(String time) {
    return 'З $time. Може рухати вказівник і вводити текст.';
  }

  @override
  String get stop => 'Припинити керування';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return '$device керує $_temp0';
  }

  @override
  String get activityStop => 'Припинити';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Керування $_temp0 з $device';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
      many: '$minutes хв',
      few: '$minutes хв',
      one: '$minutes хв',
      zero: 'Менше хвилини',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Натисніть «Припинити керування», щоб повернути $_temp0 собі.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return '$device ще не може керувати $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Дозвольте Ferret у налаштуваннях доступності, потім спробуйте ще раз на $device.';
  }

  @override
  String get openSettings => 'Відкрити налаштування';

  @override
  String get dismiss => 'Закрити';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
      many: '$minutes хв',
      few: '$minutes хв',
      one: '$minutes хв',
      zero: 'менше хвилини',
    );
    return '$time: керування $_temp0 з $device, $_temp1';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Дозволити моїм пристроям керувати $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Телефон стає сенсорною панеллю та клавіатурою, а інший компʼютер надає свої. Кожен із них спершу питає вас.';

  @override
  String get statusReadyQuartz =>
      'Увімкнено. Використовує доступ у розділі «Доступність».';

  @override
  String get statusReadySendInput =>
      'Увімкнено. Програмами, запущеними від імені адміністратора, керувати не можна.';

  @override
  String get statusReadyUinput =>
      'Увімкнено. Використовує віртуальний пристрій введення.';

  @override
  String get statusReadyXdotool =>
      'Увімкнено. Використовує xdotool, який працює лише в X11.';

  @override
  String get statusReadyYdotool => 'Увімкнено. Використовує ydotool.';

  @override
  String get statusNeedsPermission => 'Доступ у розділі «Доступність» вимкнено';

  @override
  String get statusNeedsPermissionBody =>
      'macOS питає, чи можна програмі рухати вказівник або вводити текст. Увімкніть Ferret у списку й поверніться. Перемикач неактивний? На робочому Mac це вирішує ваш ІТ-відділ.';

  @override
  String get allowAccess => 'Дозволити доступ';

  @override
  String get statusNoLinuxBackend => 'Цим компʼютером ще не можна керувати';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret потрібен доступ на запис до /dev/uinput або xdotool (X11) чи ydotool (Wayland). Установіть одне з них через менеджер пакетів і перевірте ще раз.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool установлено, але його служба не запущена';

  @override
  String get statusYdotoolNotRunningBody =>
      'Запустіть службу ydotoold і перевірте ще раз.';

  @override
  String get statusFailed => 'Ще не перевірено';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Ferret ще не знає, чи можна керувати $_temp0. Перевірте ще раз.';
  }

  @override
  String get checkAgain => 'Перевірити ще раз';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Щоб дозволити одному телефону чи компʼютеру керувати $_temp0 без запитів, відкрийте його на головному екрані.';
  }

  @override
  String get settingsHostTitle => 'Вказівник і клавіатура';

  @override
  String get settingsTouchpadTitle => 'Сенсорна панель';

  @override
  String get summaryOn => 'Увімкнено';

  @override
  String get summaryOff => 'Вимкнено';

  @override
  String get summaryNeedsAccess => 'Потрібен доступ';

  @override
  String get summaryUnavailable => 'Поки недоступно';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Керувати $_temp0 без запиту';
  }

  @override
  String get permissionAlwaysDetail =>
      'Ви все одно бачите це весь час, із кнопкою «Припинити керування».';

  @override
  String get permissionAlwaysOff =>
      'Керування вимкнено. Увімкніть його в Налаштуваннях → Керування.';

  @override
  String get settingsHistoryTitle => 'Хто керував';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Ще ніхто не керував $_temp0.';
  }

  @override
  String get clearHistory => 'Очистити історію';

  @override
  String get settingsSpeed => 'Швидкість сенсорної панелі';

  @override
  String get settingsSpeedBody =>
      'Наскільки далеко рухається вказівник за один і той самий рух пальця.';

  @override
  String get settingsNaturalScroll => 'Природне прокручування';

  @override
  String get settingsNaturalScrollBody =>
      'Проведіть двома пальцями вгору, щоб прокрутити вниз, як на екрані телефона.';

  @override
  String requesting(String device) {
    return 'Запит до $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Очікування відповіді від $device';
  }

  @override
  String waitingBody(String device) {
    return 'На $device натисніть «Дозволити раз». Виберіть «Завжди дозволяти», і запит більше не зʼявиться.';
  }

  @override
  String get cancel => 'Скасувати';

  @override
  String get touchpadHint =>
      'Один палець рухає вказівник. Торкніться, щоб клацнути, утримуйте для правого клацання. Два пальці прокручують. Торкніться й проведіть, щоб перетягнути.';

  @override
  String get leftButton => 'Ліве клацання';

  @override
  String get rightButton => 'Праве клацання';

  @override
  String get keyboardHint => 'Вводьте текст тут';

  @override
  String get showKeyboard => 'Клавіатура';

  @override
  String get hideKeyboard => 'Сховати клавіатуру';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Ліворуч';

  @override
  String get keyRight => 'Праворуч';

  @override
  String get keyUp => 'Угору';

  @override
  String get keyDown => 'Униз';

  @override
  String get mediaPrevious => 'Попередня';

  @override
  String get mediaPlayPause => 'Відтворити або призупинити';

  @override
  String get mediaNext => 'Наступна';

  @override
  String get volumeDown => 'Тихіше';

  @override
  String get volumeMute => 'Вимкнути звук';

  @override
  String get volumeUp => 'Гучніше';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return 'На $device відмовлено.';
  }

  @override
  String deniedTimeout(String device) {
    return 'На $device ніхто не відповів.';
  }

  @override
  String deniedBusy(String device) {
    return 'Зараз на $device керує інший пристрій.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            'Спершу $device потрібен доступ у розділі «Доступність». На $device відкрийте Ferret і дозвольте його.',
        'linux':
            'Спершу $device потрібен доступ на запис до /dev/uinput або xdotool чи ydotool. На $device відкрийте Ferret → Налаштування → Керування, щоб побачити, що потрібно.',
        'other':
            'Спершу $device потрібен дозвіл рухати вказівник і вводити текст. На $device відкрийте Ferret → Налаштування → Керування й натисніть «Дозволити доступ».',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device ще не може керуватися. Потрібен доступ на запис до /dev/uinput або xdotool чи ydotool. На $device відкрийте Ferret → Налаштування → Керування, щоб побачити, що саме.',
        'other':
            '$device ще не може керуватися. На $device відкрийте Ferret → Налаштування → Керування, щоб дізнатися чому.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'На $device керування вимкнено. На $device відкрийте Ferret → Налаштування → Керування й увімкніть його.';
  }

  @override
  String deniedVersion(String device) {
    return 'На $device старіша версія Ferret. Оновіть Ferret на $device і спробуйте ще раз.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Керування зупинили на $device.';
  }

  @override
  String get stoppedIdle => 'Зупинено після тривалої бездіяльності.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return '$device більше не дозволяє керувати собою з $_temp0.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device більше не може рухати вказівник чи вводити текст. На $device перевірте доступ у розділі «Доступність».',
        'linux':
            '$device більше не може рухати вказівник чи вводити текст. На $device відкрийте Ferret → Налаштування → Керування й перевірте /dev/uinput, xdotool або ydotool.',
        'other':
            '$device більше не може рухати вказівник чи вводити текст. На $device відкрийте Ferret → Налаштування → Керування, щоб дізнатися чому.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Зʼєднання з $device втрачено.';
  }

  @override
  String unreachable(String device) {
    return '$device не відповів. На $device відкрийте Ferret.';
  }

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String healthAsksFirst(String device) {
    return 'Спершу питає на $device';
  }

  @override
  String healthAlways(String device) {
    return 'Дозволено на $device без запиту';
  }

  @override
  String healthControlling(String device) {
    return 'Триває керування $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'На $device відкрийте Ferret → Налаштування → Керування й натисніть «Дозволити доступ».';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'На $device відкрийте Ferret → Налаштування → Керування, щоб побачити, що потрібно.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'На $device відкрийте Ferret → Налаштування → Керування й увімкніть «Дозволити моїм пристроям керувати $_temp0».';
  }

  @override
  String healthVersion(String device) {
    return 'На $device потрібне оновлення Ferret';
  }

  @override
  String healthVersionHelp(String device) {
    return 'На $device оновіть Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device минулого разу не відповів';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'На $device відкрийте Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Питає перед керуванням $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Може керувати $_temp0 без запиту';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Зараз керує $_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Вимкнено на $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Відкрийте Налаштування → Керування й увімкніть «Дозволити моїм пристроям керувати $_temp0».';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Потрібен доступ у розділі «Доступність» на цьому Mac',
        'windows': 'Потрібен дозвіл на цьому ПК',
        'other': 'Потрібен дозвіл на цьому компʼютері',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Відкрийте Налаштування → Керування й натисніть «Дозволити доступ».';

  @override
  String get healthHostUnavailable => 'Поки не можна керувати';

  @override
  String get healthHostUnavailableHelp =>
      'Відкрийте Налаштування → Керування, щоб побачити, що потрібно.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Потрібен доступ у розділі «Доступність» на $device',
        'linux': 'Потрібні uinput, xdotool або ydotool на $device',
        'other': 'Потрібен дозвіл на $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device не можна керувати';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Вимкнено на $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Дозволити $device заблокувати $_temp0?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device просить заблокувати екран зараз. Виберіть «Завжди дозволяти», і наступного разу він заблокується одразу.';
  }

  @override
  String lockDevice(String device) {
    return 'Заблокувати $device';
  }

  @override
  String get lockShort => 'Заблокувати';

  @override
  String lockAsking(String device) {
    return 'Блокування $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Якщо зʼявиться запит, дайте відповідь на $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device заблоковано';
  }

  @override
  String lockDenied(String device) {
    return 'На $device відмовили в блокуванні';
  }

  @override
  String lockTimedOut(String device) {
    return '$device не відповів';
  }

  @override
  String get lockTimedOutDetail =>
      'Там ніхто не дозволив вчасно, або пристрій не в мережі.';

  @override
  String lockBusy(String device) {
    return '$device питає про інший пристрій';
  }

  @override
  String lockTurnedOff(String device) {
    return 'На $device керування вимкнено';
  }

  @override
  String get lockTurnedOffDetail =>
      'Увімкніть його там у Налаштуваннях → Керування.';

  @override
  String lockFailed(String device) {
    return '$device не вдалося заблокувати';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Блокувати $_temp0 без запиту';
  }

  @override
  String get permissionLockDetail => 'Блокування з телефона без запитання тут.';

  @override
  String presentOn(String device) {
    return 'Презентація на $device';
  }

  @override
  String get presentShort => 'Презентація';

  @override
  String get presentTitle => 'Презентація';

  @override
  String get presentNext => 'Далі';

  @override
  String get presentPrevious => 'Назад';

  @override
  String get presentBlackScreen => 'Чорний екран';

  @override
  String get presentShowSlides => 'Показати слайди';

  @override
  String get presentTimerHint => 'Таймер запускається з першого слайда';

  @override
  String get presentRestartTimer => 'Торкніться часу, щоб почати спочатку';

  @override
  String get presentWorksWith =>
      'Працює з PowerPoint, Keynote, Google Slides і PDF на весь екран, як пульт для презентацій.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Дозволити $device користуватися $_temp0 за допомогою своїх клавіатури й миші?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Коли ви перемкнетеся на $device, його клавіатура й миша рухатимуть вказівник, клацатимуть і вводитимуть текст тут, доки ви не зупините. Ви бачитимете це весь час.';
  }

  @override
  String get settingsScreenTitle => 'Одна клавіатура й миша';

  @override
  String get shortcutScreenNext => 'Клавіатура й миша на наступний компʼютер';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Клавіатура й миша назад на $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Використовувати клавіатуру й мишу $_temp0 на моїх інших компʼютерах';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next надсилає їх на наступний підключений компʼютер, $home повертає назад. Кожен компʼютер питає вас уперше.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ працює як Ctrl на ПК чи комп\'ютері з Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl працює як ⌘ на Mac';

  @override
  String get settingsScreenSwapBody =>
      'Копіювання і вставлення працюють однаково на обох. Уже поміняли Ctrl і ⌘ місцями в налаштуваннях macOS? Вимкніть це.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Увімкнено. $next переходить на $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Увімкнено. Поки немає компʼютера для перемикання: відкрийте Ferret на іншому компʼютері.';

  @override
  String get settingsScreenAccess =>
      'Потрібні «Моніторинг введення» та «Доступність»';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Щоб Ferret міг утримувати клавіші й вказівник $_temp0, поки вони на іншому компʼютері. Якщо це повідомлення лишається після обох дозволів, вийдіть із Ferret і відкрийте його знову.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Інша програма використовує $next або $home, тому ці комбінації не доходять до Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next на наступний компʼютер, $home назад сюди';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return '$next на $_temp0 надсилає клавіатуру й мишу на наступний підключений компʼютер за порядком назв. Натискайте знову, доки не дійдете до $device. $home повертає їх назад. $device питає вас уперше.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Відкрийте Налаштування → Керування й увімкніть «Використовувати клавіатуру й мишу $_temp0 на моїх інших компʼютерах».';
  }

  @override
  String activityScreenAway(String device) {
    return 'Клавіатура й миша на $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home повертає їх назад';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Очікування, поки $device дозволить вашу клавіатуру й мишу';
  }

  @override
  String get screenBringBack => 'Повернути';

  @override
  String get screenNoComputer => 'Немає компʼютера для перемикання';

  @override
  String get screenNoComputerBody =>
      'Спершу підключіть через Ferret Mac, ПК або компʼютер із Linux.';

  @override
  String get screenNeedsAccess => 'Ferret потрібні два дозволи';

  @override
  String get screenNeedsAccessBody =>
      'Дозвольте «Моніторинг введення» та «Доступність» у Системних параметрах → Приватність і безпека, потім натисніть ⌃⌥→ ще раз. Перемикач неактивний? На робочому Mac це вирішує ваш ІТ-відділ.';

  @override
  String get settingsScreenAccessLinux =>
      'Потрібен доступ до клавіатури й миші';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret читає їх із /dev/input, для цього потрібна група input. Виконайте sudo usermod -aG input \$USER у терміналі, потім вийдіть із системи й увійдіть знову.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret не може читати клавіатуру й мишу';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Виконайте sudo usermod -aG input \$USER у терміналі, вийдіть із системи й увійдіть знову, а потім знову натисніть $next.';
  }

  @override
  String get screenSecureInput => 'Відкрито поле пароля';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Завершіть введення або закрийте його, потім натисніть ⌃⌥→ ще раз. Поки воно відкрите, macOS ховає ваш набір від Ferret, тому клавіші лишаються на $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app утримує ваші клавіші';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Вийдіть із $app або закрийте його поле пароля, потім натисніть ⌃⌥→ ще раз. Програма ввімкнула захищене введення macOS, яке ховає ваш набір від Ferret.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Не вдалося утримати клавіатуру й мишу $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Клавіатура й миша знову на $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device не прийняв вашу клавіатуру й мишу';
  }

  @override
  String screenLost(String device) {
    return 'Втрачено $device';
  }

  @override
  String screenStopped(String device) {
    return '$device зупинив це';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Працює в наших тестах, але ще не на достатній кількості справжніх пристроїв';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return 'Керувати $device за допомогою сенсорної панелі й клавіатури';
  }
}
