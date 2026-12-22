// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class MirroringLocalizationsUk extends MirroringLocalizations {
  MirroringLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Екран';

  @override
  String get showScreen => 'Показати екран';

  @override
  String windowTitle(String device) {
    return '$device — Екран';
  }

  @override
  String inWindowTitle(String device) {
    return 'Екран $device відкрито в окремому вікні';
  }

  @override
  String get bringToFront => 'На передній план';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Екран $device на $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device щоразу питає вас, хіба що підключено через кабель, який ви дозволили.';
  }

  @override
  String get stop => 'Зупинити';

  @override
  String get cancel => 'Скасувати';

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String get back => 'Назад';

  @override
  String get dismiss => 'Закрити';

  @override
  String get fullScreen => 'Повноекранний режим';

  @override
  String get exitFullScreen => 'Вийти з повноекранного режиму';

  @override
  String requestingTitle(String device) {
    return 'Запит до $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Дайте відповідь на $device';
  }

  @override
  String waitingBody(String device) {
    return 'На $device виберіть спільний доступ до всього екрана, потім «Почати».';
  }

  @override
  String startingTitle(String device) {
    return 'На $device дозволили';
  }

  @override
  String get startingBody => 'Очікування першого зображення…';

  @override
  String screenOffTitle(String device) {
    return 'Екран $device вимкнено';
  }

  @override
  String screenOffBody(String device) {
    return 'Розбудіть $device, щоб побачити його знову.';
  }

  @override
  String endDeniedTitle(String device) {
    return 'На $device відмовили';
  }

  @override
  String endDeniedBody(String device) {
    return 'Хтось торкнувся «Скасувати» на $device.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'На $device ніхто не відповів';
  }

  @override
  String endTimedOutBody(String device) {
    return 'Запит лишається на $device протягом хвилини. Розбудіть $device і спробуйте ще раз.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device уже показує свій екран';
  }

  @override
  String get endBusyBody =>
      'Телефон показує екран лише одному пристрою одночасно. Спершу зупиніть інший.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device не може показати свій екран';
  }

  @override
  String get endUnsupportedBody =>
      'Для показу екрана потрібен телефон Android із Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Показ екрана вимкнено на $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'На $device відкрийте Ferret → Налаштування → На компʼютер і ввімкніть «Дозволити моїм компʼютерам просити показати цей екран». Потім відкрийте там $_temp0 і перевірте, чи можна запитувати.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device не вдалося показати запит';
  }

  @override
  String endCannotAskBody(String device) {
    return 'На $device відкрийте Ferret або дозвольте його сповіщення. Потім запитайте ще раз.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device потрібна новіша версія Ferret';
  }

  @override
  String endVersionBody(String device) {
    return 'Оновіть Ferret на $device і спробуйте ще раз.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return '$device не може надіслати зображення, яке зможе показати $_temp0';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Оновіть Ferret на $device і на $_temp0, потім спробуйте ще раз.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return 'Немає зʼєднання з $device';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'На $device відкрийте Ferret. Чи в тій самій мережі Wi-Fi, що й $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return 'Немає відповіді від $device';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'На $device відкрийте Ferret. Потім спробуйте ще раз.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Зупинено на $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Хтось торкнувся «Зупинити» на $device.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device припинив показ екрана';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android припиняє показ, коли $device блокується або коли хтось зупиняє його в рядку стану. Розблокуйте $device і покажіть екран знову.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Зʼєднання з $device втрачено';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Перевірте, чи $device увімкнено й чи він у тій самій мережі Wi-Fi, що й $_temp0.';
  }

  @override
  String get endFailedTitle => 'Зображення зупинилося';

  @override
  String endFailedBody(String device) {
    return '$device не вдалося захопити свій екран.';
  }

  @override
  String get endDecoderFailedTitle =>
      'Цей компʼютер не зміг показати зображення';

  @override
  String endDecoderFailedBody(String device) {
    return 'Відео з $device тут не відтворилося.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Цей компʼютер поки не може відтворити відео';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Щоб показати тут $device, встановіть $package і спробуйте ще раз.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Щоб показати тут $device, Windows потрібен Media Feature Pack. Windows 11: Параметри → Система → Додаткові компоненти → Переглянути компоненти. Windows 10: Параметри → Програми → Програми та компоненти → Додаткові компоненти → Додати компонент. Встановіть його, перезапустіть компʼютер і спробуйте ще раз.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps к/с';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Мбіт/с';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пропущено: $count',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Показано екран $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Показ екрана на $device';
  }

  @override
  String sharingBody(String time) {
    return 'Усе на цьому екрані видно там. З $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device хоче бачити цей екран';
  }

  @override
  String get askingBody =>
      'Дайте відповідь на запит Android. Якщо ви його не бачите, торкніться сповіщення від Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return '$device бачив екран $_temp0: $duration, $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Ви дивилися на екран $device: $duration, $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds с',
      one: '1 с',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
      one: '1 хв',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours год',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => 'Торкніться, щоб відповісти';

  @override
  String get noticeAskChannel => 'Запити на показ екрана';

  @override
  String get noticeSharingBody => 'Усе на цьому екрані видно там';

  @override
  String get noticeSharingChannel => 'Показ екрана';

  @override
  String get settingsAllow =>
      'Дозволити моїм компʼютерам просити показати цей екран';

  @override
  String get settingsAllowBody =>
      'Android щоразу питає вас. Нічого не показується, доки ви не дозволите.';

  @override
  String sharingTitleSound(String device) {
    return 'Показ екрана та звуку на $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Усе на цьому екрані видно там, разом зі звуком. З $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Усе на цьому екрані видно там, разом зі звуком';

  @override
  String get settingsSendSound => 'Надсилати й звук';

  @override
  String get settingsSendSoundBody =>
      'Компʼютери, що показують цей екран, також чують те, що він відтворює: музику, відео, ігри. Лише поки екран показується, і ніколи мікрофон. Деякі застосунки блокують це й лишаються без звуку.';

  @override
  String get settingsSendSoundPermission =>
      'Android називає цей дозвіл «Запис аудіо» і відносить його до розділу «Мікрофон». Ferret захоплює лише те, що відтворює телефон.';

  @override
  String get settingsSendSoundDenied =>
      'Android не дозволив це. Щоб змінити, відкрийте Ferret у налаштуваннях застосунків Android, потім Дозволи → Мікрофон.';

  @override
  String get settingsSendSoundUnsupported =>
      'Для надсилання звуку потрібен Android 10 або новіший.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Цей планшет',
        'other': 'Цей телефон',
      },
    );
    return '$_temp0 не може захоплювати свій екран';
  }

  @override
  String get settingsHistoryTitle => 'Історія';

  @override
  String get settingsHistoryEmptyShared => 'Цей екран ще ніхто не бачив.';

  @override
  String get clearHistory => 'Очистити історію';

  @override
  String get settingsPerDevice =>
      'Щоб один компʼютер більше не питав, відкрийте його на головному екрані.';

  @override
  String get summaryOff => 'Вимкнено';

  @override
  String get summaryAsks => 'Питає щоразу';

  @override
  String get summaryCantCapture => 'Не може захоплювати';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Просити показати екран $_temp0';
  }

  @override
  String get permissionAskOff =>
      'Екран вимкнено для всіх компʼютерів. Увімкніть його в Налаштуваннях → На компʼютер.';

  @override
  String healthAsks(String device) {
    return 'Питає на $device щоразу';
  }

  @override
  String get healthTryAgainHelp =>
      'Виберіть «Показати екран», щоб спробувати ще раз.';

  @override
  String healthShareOff(String here) {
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
  String get healthShareOffHelp =>
      'Відкрийте Налаштування → На компʼютер і ввімкніть «Дозволити моїм компʼютерам просити показати цей екран».';

  @override
  String healthShareBlocked(String device) {
    return 'Вимкнено для $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Увімкніть «Просити показати екран $_temp0» для $device нижче на цій сторінці.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Зараз бачить екран $_temp0';
  }

  @override
  String get healthShareAsks => 'Питає вас щоразу';

  @override
  String get healthViewing => 'Показує свій екран тут';

  @override
  String healthTurnedOff(String device) {
    return 'Вимкнено на $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device не може показати свій екран';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device не вдалося показати запит';
  }

  @override
  String healthFailed(String device) {
    return '$device не вдалося захопити свій екран';
  }

  @override
  String get healthDecoderFailed => 'Цей компʼютер не зміг показати зображення';

  @override
  String get healthDecoderMissing =>
      'Цьому компʼютеру спершу потрібен відеодекодер';

  @override
  String get targetCable => 'Кабель';

  @override
  String get targetWireless => 'Налагодження через Wi-Fi';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Установіть на $_temp0 інструменти платформи Android (до них входить adb). Ця сторінка перейде далі сама.';
  }

  @override
  String get setupDownloadToolTitle =>
      'Отримайте допоміжний інструмент Android';

  @override
  String get setupDownloadToolBody =>
      'Ferret один раз завантажує інструменти платформи Android від Google, близько 16 МБ.';

  @override
  String get download => 'Завантажити';

  @override
  String get downloading => 'Завантаження…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Завантаження не завершилося. Перевірте інтернет-зʼєднання $_temp0 і спробуйте ще раз.';
  }

  @override
  String get setupStartToolTitle => 'Запустіть допоміжний інструмент Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Ferret не може запустити adb на $_temp0. Відкрийте Android Studio або виконайте в Терміналі adb start-server. Ця сторінка перейде далі сама.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Ferret потрібен ваш дозвіл на $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Дозвольте Ferret у розділі «Локальна мережа» в налаштуваннях приватності $_temp0.';
  }

  @override
  String get buttonBack => 'Назад';

  @override
  String get buttonHome => 'Головний екран';

  @override
  String get buttonRecents => 'Нещодавні';

  @override
  String get receiverAirplayTitle => 'Показувати тут екрани iPhone і iPad';

  @override
  String get receiverAirplayBody =>
      'Цей компʼютер зʼявляється в розділі «Дублювання екрана» в Центрі керування на iPhone. Перед показом вас спитають.';

  @override
  String get receiverOtherTitle =>
      'Дозволити іншим пристроям надсилати сюди свій екран';

  @override
  String get receiverOtherBody => 'Перед показом вас спитають.';

  @override
  String allowTitle(String device) {
    return '$device хоче показати тут свій екран';
  }

  @override
  String get allow => 'Показати';

  @override
  String get dontAllow => 'Не дозволяти';

  @override
  String get close => 'Закрити';

  @override
  String get showAgain => 'Показати знову';

  @override
  String get askAgain => 'Запитати знову';

  @override
  String askAgainIn(String time) {
    return 'Запитати знову можна через $time.';
  }

  @override
  String get how => 'Як';

  @override
  String get why => 'Чому?';

  @override
  String get wake => 'Розбудити';

  @override
  String get notMine => 'Не мій';

  @override
  String get showIt => 'Показати';

  @override
  String startingCableTitle(String device) {
    return 'Показ $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'Нічого на $device? Відкрийте сповіщення від Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android питає щоразу. Ferret не може цього пропустити і не став би.';

  @override
  String timeLeft(String time) {
    return 'Залишилося $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Повторне зʼєднання з $device…';
  }

  @override
  String lostTitle(String device) {
    return 'Втрачено $device';
  }

  @override
  String lostBody(String device) {
    return 'Показ відновиться, коли $device знову зʼявиться.';
  }

  @override
  String lostCableBody(String device) {
    return 'Підключіть $device знову. Зображення відновиться саме.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Це почнеться саме, коли $device зʼєднається.';
  }

  @override
  String get orDivider => 'або';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Підключіть $device до $_temp0';
  }

  @override
  String get plugInBody => 'На ньому також можна клацати й вводити текст.';

  @override
  String get buttonRotate => 'Повернути';

  @override
  String get buttonKeyboard => 'Клавіатура';

  @override
  String get buttonScreenshot => 'Знімок екрана';

  @override
  String screenshotSaved(String folder) {
    return 'Збережено в $folder';
  }

  @override
  String get screenshotFailed => 'Не вдалося зберегти знімок екрана.';

  @override
  String get showInFinder => 'Показати у Finder';

  @override
  String get showInFolder => 'Показати в папці';

  @override
  String get buttonNotifications => 'Панель сповіщень';

  @override
  String get buttonVolumeUp => 'Гучніше';

  @override
  String get buttonVolumeDown => 'Тихіше';

  @override
  String get buttonPower => 'Живлення';

  @override
  String get more => 'Ще';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'правий клік';

  @override
  String get keyMiddleClick => 'середній клік';

  @override
  String get viewOnly => 'Лише перегляд';

  @override
  String viewOnlyBody(String device) {
    return '$device надсилає зображення, а не керування. Щоб клацати й вводити текст, підключіть його кабелем.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'iPhone або iPad надсилає зображення, а не керування.';

  @override
  String get controlWithCable => 'Керувати через кабель';

  @override
  String get viewOnlyToast => 'Лише перегляд.';

  @override
  String get keepToolbar => 'Завжди показувати панель інструментів';

  @override
  String get phoneScreenOff => 'Екран телефона вимкнено';

  @override
  String get soundTitle => 'Звук';

  @override
  String get soundDetailHere => 'Тут';

  @override
  String get soundDetailThere => 'На телефоні';

  @override
  String get soundDetailNone => 'Немає';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'На $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'На $device';
  }

  @override
  String get soundVolume => 'Гучність';

  @override
  String soundMovesNote(String device) {
    return '$device замовкає, поки його звук відтворюється тут.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device також продовжує відтворювати звук: зробіть його тихішим, щоб чути лише тут. Застосунки, які блокують захоплення, як-от деякі відеододатки, лишаються без звуку.';
  }

  @override
  String soundNextTime(String device) {
    return 'На $device потрібно дозволити ще раз, тож звук почнеться наступного разу.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device не надсилає свій звук. На телефоні відкрийте Ferret, потім Налаштування → Екран і ввімкніть «Надсилати й звук».';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device не може надсилати свій звук. Для цього потрібен Android 11 або новіший і розблокований екран на початку показу.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device не може надсилати свій звук. Для цього потрібен Android 10 або новіший і остання версія Ferret.';
  }

  @override
  String soundFailed(String device) {
    return '$device не вдалося захопити свій звук. Зупиніть показ і покажіть екран знову.';
  }

  @override
  String get soundNoOutput =>
      'Цей компʼютер не зміг відтворити звук. Перевірте його вихід звуку.';

  @override
  String get soundAirplay =>
      'Звуку через AirPlay тут поки немає. Він лишається на iPhone.';

  @override
  String get soundWaiting => 'Очікування звуку…';

  @override
  String get qualityGood => 'Добра';

  @override
  String get qualitySlow => 'Повільна';

  @override
  String get qualityPoor => 'Погана';

  @override
  String get pictureTitle => 'Зображення';

  @override
  String pictureTooltip(String quality) {
    return 'Зображення: $quality';
  }

  @override
  String get presetAuto => 'Авто';

  @override
  String get presetAutoBody => 'Ferret підлаштовується';

  @override
  String get presetSharp => 'Чітке';

  @override
  String get presetSharpBody => 'Повний розмір';

  @override
  String get presetFast => 'Швидке';

  @override
  String get presetFastBody => 'Менше, плавне';

  @override
  String get presetRestarts => 'Зміна перезапускає зображення.';

  @override
  String presetNextTime(String device) {
    return 'На $device потрібно дозволити зміну ще раз, тож вона застосується наступного разу.';
  }

  @override
  String get presetAirplay => 'Якість обирає iPhone.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Поки що просте зображення на $_temp0 (близько 10 кадрів на секунду).';
  }

  @override
  String get details => 'Докладніше';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Кабель';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Показ через кабель замість цього.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Через кабель $device не питає щоразу. Робіть так лише зі своїм телефоном.';
  }

  @override
  String noticeSlow(String device) {
    return 'Повільне зʼєднання з $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Повільне зʼєднання з $device. Підійдіть ближче до Wi-Fi або підключіть кабель.';
  }

  @override
  String get useFast => 'Вибрати «Швидке»';

  @override
  String get textFieldHint =>
      'Введіть або вставте текст, потім натисніть Enter';

  @override
  String get send => 'Надіслати';

  @override
  String replaceTitle(String current, String next) {
    return 'Припинити показ $current і показати $next?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Показати $device';
  }

  @override
  String leaveTitle(String device) {
    return 'Припинити показ $device?';
  }

  @override
  String get leaveBody =>
      'Якщо піти з цієї сторінки, показ зупиниться на обох пристроях.';

  @override
  String get keepShowing => 'Продовжити показ';

  @override
  String setupTitle(String device) {
    return 'Показати $device через кабель';
  }

  @override
  String get setupSubtitle => 'Застосунок на телефоні не потрібен.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Підключіть телефон до $_temp0';
  }

  @override
  String get stepDebugging => 'Увімкніть налагодження через USB';

  @override
  String get stepDebuggingOn => 'На телефоні:';

  @override
  String get stepDebugging1 => 'Налаштування → Про телефон';

  @override
  String get stepDebugging2 => 'Торкніться «Номер збірки» 7 разів';

  @override
  String get stepDebugging3 =>
      'Налаштування → Система → Параметри розробника → Налагодження через USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi та інші';

  @override
  String get brandsBody =>
      'Samsung: «Номер збірки» знаходиться в розділі «Про телефон» → «Відомості про програмне забезпечення».\nXiaomi: торкніться версії ОС замість «Номер збірки», а також увімкніть налагодження через USB (налаштування безпеки), інакше клацання не працюватимуть.\nБудь-який інший телефон: знайдіть «Номер збірки» в налаштуваннях.';

  @override
  String get stepAllow => 'Торкніться «Дозволити» на телефоні';

  @override
  String stepAllowNamed(String device) {
    return 'На $device: торкніться «Дозволити». Позначте «Завжди дозволяти з цього компʼютера».';
  }

  @override
  String get setupWaiting => 'Очікування телефона…';

  @override
  String get setupCables => 'Багато кабелів лише заряджають. Спробуйте інший.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Після дозволу $_temp0 зможе бачити телефон і керувати ним без запиту. Робіть так лише зі своїм телефоном.';
  }

  @override
  String get setupUnsupported =>
      'Цей компʼютер не може показувати телефон через кабель.';

  @override
  String airplayOn(String device) {
    return 'На $device:';
  }

  @override
  String get airplayStep1 =>
      'Відкрийте Центр керування (проведіть вниз від правого верхнього кута)';

  @override
  String get airplayStep2 => 'Торкніться «Дублювання екрана»';

  @override
  String airplayStep3(String computer) {
    return 'Виберіть «$computer»';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Очікування… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Лише перегляд. Без звуку. Beta: оновлення iOS може це зламати.';

  @override
  String get airplayMacTitle => 'Mac уже це вміє';

  @override
  String airplayMacBody(String device) {
    return 'На $device виберіть цей Mac у розділі «Дублювання екрана» або скористайтеся «Дублюванням iPhone».';
  }

  @override
  String get useFerretAnyway => 'Усе одно використати Ferret';

  @override
  String airplayConnecting(String device) {
    return '$device підключається';
  }

  @override
  String get airplayConnectingBody =>
      'Це імʼя, яким пристрій називає себе сам. Дозволяйте, лише якщо він ваш.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Нікому не вдалося вибрати $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret очікував дві хвилини, потім зупинився.';

  @override
  String get listenAgain => 'Очікувати знову';

  @override
  String viewingDetail(String time, String way) {
    return 'З $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Запит до $device…';
  }

  @override
  String get lookForCableTitle => 'Шукати телефони, підключені кабелем';

  @override
  String get lookForCableBody =>
      'Показує будь-який телефон Android, підключений із увімкненим налагодженням через USB.';

  @override
  String get summaryCable => 'Шукає кабель';

  @override
  String sharingReconnecting(String device) {
    return '$device відключився. Зачекайте, поки він повернеться.';
  }

  @override
  String get endStoppedHereTitle => 'Зупинено';

  @override
  String endStoppedHereBody(String device) {
    return '$device більше не показує свій екран.';
  }

  @override
  String get allowNoticeBody => 'Дозволяйте, лише якщо він ваш.';

  @override
  String get controlAsk => 'Керувати';

  @override
  String get controlAsking => 'Запит…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютеру',
      },
    );
    return 'На $device торкніться «Раз» або «Завжди», щоб дозволити $_temp0 клацати й вводити текст там.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Тепер на $device можна клацати й вводити текст.';
  }

  @override
  String noticeControlDenied(String device) {
    return 'На $device відмовили в керуванні. Дивитися все одно можна.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'На $device ніхто не відповів. Натисніть «Керувати», щоб запитати знову.';
  }

  @override
  String noticeControlStopped(String device) {
    return 'На $device керування припинили. Дивитися все одно можна.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Щоб клацати й вводити текст через Wi-Fi, увімкніть керування Ferret на $device: відкрийте там Ferret, потім Налаштування → На компʼютер.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Дозволити $computer керувати $phone, поки показується його екран?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Дозволити $computer керувати $phone?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Поки показується цей екран, $computer може торкатися, проводити пальцем і вводити текст тут, доки ви не зупините.';
  }

  @override
  String get controlAlways => 'Завжди';

  @override
  String get controlOnce => 'Раз';

  @override
  String get controlNo => 'Ні';

  @override
  String controlledTitle(String computer) {
    return 'Керує $computer';
  }

  @override
  String get controlledBody =>
      'Може торкатися й вводити текст тут, поки показується цей екран.';

  @override
  String get controlStop => 'Припинити керування';

  @override
  String get controlStopSharing => 'Припинити показ';

  @override
  String get noticeControlChannel => 'Керування з компʼютера';

  @override
  String get settingsControlTitle => 'Керування з компʼютера';

  @override
  String get settingsControlPowerUps =>
      'Компʼютер, який показує цей екран, може торкатися й вводити текст тут через «Розширені можливості». Він спершу питає вас.';

  @override
  String get settingsControlService =>
      'Керування Ferret увімкнено. Компʼютер, який показує цей екран, може торкатися й вводити текст тут після того, як спитає вас.';

  @override
  String get settingsControlOff =>
      'Щоб компʼютер, який показує цей екран, міг торкатися й вводити текст тут, увімкніть керування Ferret у налаштуваннях доступності Android.';

  @override
  String get settingsControlTurnOn => 'Увімкнути керування Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Увімкнути керування…';

  @override
  String get settingsControlOpen => 'Налаштування доступності';

  @override
  String get settingsControlOpenShort => 'Відкрити налаштування';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count компʼютера керують',
      many: '$count компʼютерів керують',
      few: '$count компʼютери керують',
      one: '$count компʼютер керує',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цим планшетом',
        'other': 'цим телефоном',
      },
    );
    return '$_temp0 $_temp1 без запиту.';
  }

  @override
  String get settingsControlAskAgain => 'Питати щоразу';

  @override
  String get controlDisclosureTitle => 'Увімкнути керування Ferret?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'Керування Ferret — це служба доступності Android. З нею підключений вами компʼютер може торкатися, проводити пальцем, натискати «Назад» і «Головний екран» та вводити текст на $_temp0.\n\nВона діє лише поки ви показуєте цей екран цьому компʼютеру й дозволили керування. Сповіщення повідомляє про це весь час, із кнопкою «Припинити».\n\nЩоб вводити текст, вона читає поле, у яке ви пишете. Нічого іншого не читає, нічого не зберігає й нікуди не надсилає.';
  }

  @override
  String get controlDisclosureSteps =>
      'Далі в розділі «Доступність» торкніться «Керування Ferret» і ввімкніть його.';

  @override
  String get controlDisclosureOpen => 'Відкрити налаштування';

  @override
  String get notNow => 'Не зараз';

  @override
  String useCamera(String device) {
    return 'Використати камеру $device';
  }

  @override
  String get useCameraShort => 'Камера';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Камера';
  }

  @override
  String get cameraSavePicture => 'Зберегти зображення';

  @override
  String get cameraSwitch => 'Перемкнути камеру';

  @override
  String get cameraUseAgain => 'Використати знову';

  @override
  String get cameraPictureNote => '720p, 30 кадрів на секунду, як вебкамера.';

  @override
  String cameraWaitingBody(String device) {
    return 'На $device торкніться «Раз» або «Завжди», щоб увімкнути камеру.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Нічого на $device? Відкрийте там Ferret.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Хтось торкнувся «Ні» на $device.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device зайнято';
  }

  @override
  String get cameraBusyBody =>
      'Його екран або камеру вже використовує інший пристрій. Спершу зупиніть його.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device не може показати свою камеру';
  }

  @override
  String get cameraUnsupportedBody =>
      'Для використання камери телефона потрібен телефон Android з останньою версією Ferret.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'Камеру вимкнено на $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'На $device відкрийте Ferret → Налаштування → На компʼютер і ввімкніть «Дозволити моїм компʼютерам просити використати цю камеру». Потім відкрийте там $_temp0 і перевірте, чи можна запитувати.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device не вдалося ввімкнути камеру';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'На $device відкрийте Ferret і дозвольте камеру. Потім запитайте ще раз.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'Камеру $device вимкнено.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return 'На $device вимкнули камеру';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android закрив камеру, або її зайняв інший застосунок. Використайте її знову, коли $device буде готовий.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device не вдалося запустити камеру.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Використання камери $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Ви використовували камеру $device: $duration, $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return '$device використовував камеру $_temp0: $duration, $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Припинити використання камери $device?';
  }

  @override
  String get cameraLeaveBody =>
      'Якщо піти з цієї сторінки, камеру буде вимкнено.';

  @override
  String get cameraKeep => 'Лишити ввімкненою';

  @override
  String cameraAskTitle(String computer) {
    return '$computer хоче використати вашу камеру';
  }

  @override
  String get cameraAskBody =>
      'Він бачитиме через камеру й чутиме мікрофон, доки ви не зупините.';

  @override
  String cameraOnTitle(String computer) {
    return 'Камеру ввімкнено для $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цей планшет',
        'other': 'цей телефон',
      },
    );
    return 'Він бачить і чує через $_temp0. З $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Він бачить через камеру $_temp0. Мікрофон вимкнено. З $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цей планшет',
        'other': 'цей телефон',
      },
    );
    return 'Він бачить і чує через $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Він бачить через камеру $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Камера для компʼютера';

  @override
  String get settingsCameraTitle => 'Камера для компʼютера';

  @override
  String get settingsCameraAllow =>
      'Дозволити моїм компʼютерам просити використати цю камеру';

  @override
  String get settingsCameraAllowBody =>
      'Ви відповідаєте «Раз», «Завжди» або «Ні». Поки камера ввімкнена, висить сповіщення з кнопкою «Припинити».';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count компʼютера використовують цю камеру без запиту.',
      many: '$count компʼютерів використовують цю камеру без запиту.',
      few: '$count компʼютери використовують цю камеру без запиту.',
      one: '$count компʼютер використовує цю камеру без запиту.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Просити використати камеру $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'Камеру вимкнено для всіх компʼютерів. Увімкніть її в Налаштуваннях → На компʼютер.';

  @override
  String get cameraTitle => 'Камера';

  @override
  String displayUse(String device) {
    return 'Використати $device як дисплей';
  }

  @override
  String displayStopUsing(String device) {
    return 'Припинити використання $device як дисплея';
  }

  @override
  String get displayUseShort => 'Як дисплей';

  @override
  String get displayStopShort => 'Зупинити дисплей';

  @override
  String displayAskingTitle(String device) {
    return 'Запит до $device стати дисплеєм…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Хтось на $device має дозволити це там.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Створення дисплея для $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return '$device — дисплей для $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'З $time · Розташуйте його в Системних параметрах → Дисплеї';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': 'На $device відмовили використати його як дисплей',
        'timedOut': 'На $device ніхто не відповів',
        'busy': '$device уже є дисплеєм іншого компʼютера',
        'unsupported':
            '$device поки не може бути дисплеєм. Оновіть там Ferret.',
        'notConnected': 'Немає зʼєднання з $device',
        'noAnswer': 'Немає відповіді від $device',
        'cannotExtend': 'На цьому Mac не можна створити додатковий дисплей. Потрібна macOS 12.3 або новіша.',
        'needsScreenRecording':
            'Дозвольте Ferret «Запис екрана», щоб використовувати $device як дисплей',
        'stoppedHere': 'Використання $device як дисплея припинено',
        'stoppedThere': '$device більше не є дисплеєм',
        'lostConnection': 'Зʼєднання з $device втрачено, тому дисплей зник',
        'systemEnded': 'Дисплей на $device завершено системою macOS',
        'other': 'Дисплей на $device перестав працювати',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Системні параметри → Приватність і безпека → Запис екрана. Увімкніть Ferret, потім вийдіть із нього й відкрийте знову. Перемикач неактивний? На робочому Mac це вирішує ваш ІТ-відділ.';

  @override
  String get displayOpenSettings => 'Відкрити параметри';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'android': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return '$device хоче використати $_temp0 як дисплей';
  }

  @override
  String get displayAllowBody =>
      'Ваші миша й клавіатура працюватимуть на його робочому столі. Дозволяйте, лише якщо він ваш.';

  @override
  String get displayAllow => 'Дозволити';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Цей Mac',
        'windows': 'Цей ПК',
        'android': 'Цей телефон',
        'tablet': 'Цей планшет',
        'other': 'Цей компʼютер',
      },
    );
    return '$_temp0 працює як дисплей для $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'З $time · Esc виходить із повноекранного режиму';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Дисплей';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Зʼєднання з $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device створює дисплей розміром із цей екран.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Дисплей $device';
  }

  @override
  String get displayEscHint => 'Esc виходить із повноекранного режиму';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'android': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device: використання $_temp0 як дисплея припинено',
        'stoppedHere': 'Роботу як дисплея для $device припинено',
        'lostConnection': 'Втрачено $device',
        'noAnswer': '$device не надіслав свій дисплей',
        'denied': '$device забрав свою пропозицію',
        'other': 'Дисплей $device перестав працювати',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device поки не приймає ваші клацання: дозвольте там Ferret у розділі «Доступність».';
  }

  @override
  String get displayAllowBodyTouch =>
      'Ваші пальці працюватимуть як його миша. Дозволяйте, лише якщо він ваш.';

  @override
  String displayShowingSince(String time) {
    return 'З $time';
  }

  @override
  String get displayTouchHint =>
      'Торкніться, щоб клацнути · Утримуйте для правого клацання · Два пальці прокручують';

  @override
  String displayHandleLabel(String device) {
    return 'Показати панель дисплея $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'Припинити роботу як дисплея для $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'Його вікна на цьому екрані повернуться на $device.';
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
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Цей планшет',
        'other': 'Цей телефон',
      },
    );
    return '$_temp0 — дисплей $device';
  }

  @override
  String get displayingBody =>
      'Торкніться, щоб побачити його знову. Він зупиняється сам через 10 хвилин у фоні.';

  @override
  String get desktop => 'Робочий стіл';

  @override
  String get openAppShort => 'Відкрити застосунок';

  @override
  String openAppOn(String device) {
    return 'Відкрити застосунок з $device у вікні';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Робочий стіл';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key виходить із повноекранного режиму';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Пошук застосунків на $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Відкриті на $device';
  }

  @override
  String get appKeepOnTop => 'Поверх інших вікон';

  @override
  String appMoveToPhone(String device) {
    return 'Перенести на $device';
  }

  @override
  String get appOpenOwnWindow => 'Відкрити в окремому вікні';

  @override
  String get appMoveToDesktop => 'Перенести на Робочий стіл';

  @override
  String get desktopFavourites => 'Вибране';

  @override
  String get desktopRecent => 'Нещодавні';

  @override
  String get desktopAllApps => 'Усі застосунки';

  @override
  String desktopNoResults(String query) {
    return 'Немає застосунків за запитом «$query»';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Налаштування';

  @override
  String get desktopSettingsApp => 'Налаштування Робочого столу';

  @override
  String get desktopWallpaperTracks => 'Сліди';

  @override
  String get desktopWallpaperPaws => 'Лапки';

  @override
  String get desktopWallpaperRelay => 'Естафета';

  @override
  String get desktopWallpaperOled => 'Чорний (OLED)';

  @override
  String get desktopPhoneApps => 'Застосунки телефона';

  @override
  String get desktopAppSize => 'Розмір застосунків';

  @override
  String get desktopAppSizeKeywords =>
      'масштаб збільшити зменшити більше менше текст';

  @override
  String get desktopAppSizeNote =>
      'Застосунки, які ви відкриєте відтепер, матимуть новий розмір.';

  @override
  String get desktopPictures => 'Зображення';

  @override
  String get desktopAddFavourite => 'Додати до вибраного';

  @override
  String get desktopRemoveFavourite => 'Прибрати з вибраного';

  @override
  String desktopLoading(String device) {
    return 'Дивимося застосунки на $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Підключіть $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Робочий стіл відкриває застосунки телефона через adb: USB-кабель з налагодженням по USB або бездротове налагодження в тій самій мережі Wi-Fi.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Для робочого столу потрібен Android 10 або новіший';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return 'На $device Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Застосунків не знайдено';

  @override
  String desktopNoAppsBody(String device) {
    return 'Розблокуйте $device і спробуйте ще раз.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device не може надсилати більше застосунків одночасно';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Закрийте одне з його вікон, щоб відкрити $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app знову на $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret не вдалося вивести застосунок на передній план. Відкрийте його з нещодавніх застосунків телефона.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Застосунки $device — у Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Натисніть застосунок, щоб відкрити його у вікні, або натисніть $keys, щоб знайти будь-який.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Натисніть застосунок, щоб відкрити його у вікні, або знайдіть будь-який за допомогою лупи.';

  @override
  String appOpening(String app) {
    return 'Відкриваємо $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'Переносимо $app з $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app залишився на $device';
  }

  @override
  String get appStayedBody =>
      'Деякі застосунки відкриваються лише на екрані самого телефона. Розділений екран? Вийдіть із нього й спробуйте ще раз.';

  @override
  String appLockedTitle(String device) {
    return 'Розблокуйте $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app відкриється тут, щойно пристрій розблоковано.';
  }

  @override
  String get endPhoneLockedBody => 'Розблокуйте його й спробуйте ще раз.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device не зміг надіслати $app';
  }

  @override
  String get appFailedBody => 'Спробуйте ще раз або перезапустіть телефон.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device більше не підключено';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Підключіть його знову й заново відкрийте $app.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Не вдалося переглянути застосунки на $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Відпустіть, щоб надіслати на $device';
  }

  @override
  String get dropHoverAdb =>
      'Застосунки (.apk) встановляться. Інші файли потраплять у папку «Завантаження».';

  @override
  String get dropHoverFerret =>
      'Файли потраплять туди, куди Ferret зберігає отримане. Щоб встановлювати застосунки, підключіть кабель або ввімкніть «Налагодження через Wi-Fi».';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Копіювання $file на $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Копіювання файлів ($count) на $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Надсилання $file на $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надсилання файлів ($count) на $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Копіювання $app на $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Встановлення $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Встановлення $app, $index з $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Встановлення $app… Перевірте $device, можливо, там треба відповісти на запитання.';
  }

  @override
  String appInstalled(String app) {
    return 'Застосунок $app встановлено.';
  }

  @override
  String appUpdated(String app) {
    return 'Застосунок $app оновлено.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Встановлено $count застосунку.',
      many: 'Встановлено $count застосунків.',
      few: 'Встановлено $count застосунки.',
      one: 'Встановлено $count застосунок.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: 'Встановлено $installed застосунку',
      many: 'Встановлено $installed застосунків',
      few: 'Встановлено $installed застосунки',
      one: 'Встановлено $installed застосунок',
    );
    return '$_temp0, не встановлено: $failed.';
  }

  @override
  String appNewerThere(String device, String app) {
    return 'На $device є новіша версія $app. Її дані можуть не працювати з цією старішою.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return 'На $device лишається новіша версія $app. Android дозволяє повернутися до старішої версії лише тестовим збіркам.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return 'Застосунок $app на $device від когось іншого. Щоб встановити цей, спершу видаліть його там. Це видалить його дані, тож спершу зробіть резервну копію.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Недостатньо місця на $device для $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app не підходить для $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return 'Для $app потрібна новіша версія Android.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device блокує встановлення з компʼютера.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Не вдалося встановити $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'Відповідь Android: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file лежить у папці «Завантаження» на $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Файли ($count) лежать у папці «Завантаження» на $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret поки не вміє встановлювати файли .$extension. Файл лежить у папці «Завантаження» на $device.';
  }

  @override
  String get foldersNotYet => 'Папки поки не можна надсилати.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Не вдалося надіслати $file на $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося надіслати файли ($count) на $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file на $device. Щоб встановити його звідси, підключіть кабель або ввімкніть «Налагодження через Wi-Fi».';
  }

  @override
  String filesSent(String file, String device) {
    return 'Надіслано на $device: $file.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Файли ($count) надіслано на $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Усе одно спробувати';

  @override
  String get openApp => 'Відкрити';

  @override
  String get showDetails => 'Докладніше';

  @override
  String get showFailed => 'Показати';

  @override
  String get sendFile => 'Надіслати файл…';

  @override
  String closeAppTitle(String app) {
    return 'Закрити $app?';
  }

  @override
  String closeAppBody(String device) {
    return 'Застосунок закриється і на $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Закрити $app';
  }

  @override
  String get dontAskAgain => 'Більше не питати';

  @override
  String get forceStop => 'Примусово зупинити';

  @override
  String forceStopTitle(String app) {
    return 'Примусово зупинити $app?';
  }

  @override
  String forceStopBody(String device) {
    return 'Усе, що він робить на $device, зупиниться, навіть у фоні. Незбережене може зникнути.';
  }

  @override
  String get desktopAskBeforeClosing => 'Питати перед закриттям застосунку';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'закрити вийти зупинити підтвердити вікно';

  @override
  String get desktopOpenInWindow => 'Відкрити у вікні';
}
