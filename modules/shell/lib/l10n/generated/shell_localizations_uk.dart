// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class ShellLocalizationsUk extends ShellLocalizations {
  ShellLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Ваші пристрої';

  @override
  String get homeNearby => 'Поблизу';

  @override
  String get homePairDevice => 'Додати пристрій';

  @override
  String get deviceConnected => 'Зʼєднано';

  @override
  String get deviceOffline => 'Не зʼєднано';

  @override
  String get deviceReconnecting => 'Повторне зʼєднання…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Зʼєднано · слабке зʼєднання';

  @override
  String get deviceNeedsAttention => 'Зʼєднано, потрібна увага';

  @override
  String get spokenOk => 'Усе гаразд';

  @override
  String get spokenOff => 'Вимкнено';

  @override
  String get spokenWarning => 'Потрібна увага';

  @override
  String get spokenProblem => 'Проблема';

  @override
  String get spokenChecking => 'Перевірка';

  @override
  String get deviceConnectsWhenOpen =>
      'Зʼєднується, коли на ньому відкрито Ferret';

  @override
  String get pairTitle => 'Додати пристрій';

  @override
  String get pairShowCode => 'Створити пару за QR-кодом';

  @override
  String get pairShowCodeShort => 'QR-код';

  @override
  String get pairEnterCode => 'Інші способи';

  @override
  String get pairIphoneBody =>
      'Ваш компʼютер зʼявиться в розділі «Поблизу», поки Ferret відкрито на обох пристроях. Його немає? На компʼютері відкрийте Ferret, натисніть «+», потім «Створити пару за QR-кодом». Скануйте код тут або в застосунку «Камера».';

  @override
  String get pairShowCodeBody =>
      'На телефоні відкрийте Ferret і торкніться «+», потім «Створити пару за QR-кодом».';

  @override
  String get pairCopyLink => 'Копіювати посилання';

  @override
  String get pairLinkCopied => 'Скопійовано';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
    );
    return 'Діє ще $_temp0';
  }

  @override
  String get pairNewCode => 'Новий код';

  @override
  String get pairLinkLabel => 'Вставте посилання';

  @override
  String get pairLinkHint => 'Вставте посилання ferret://pair';

  @override
  String get pairLinkInvalid => 'Це не посилання для створення пари з Ferret.';

  @override
  String get pairAddressLabel => 'Адреса іншого пристрою';

  @override
  String get pairAddressHint => 'напр., 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Переконайтеся, що інший пристрій показує цей самий код, потім торкніться «Створити пару» там.';

  @override
  String get pairWaiting => 'Очікування іншого пристрою…';

  @override
  String pairSuccess(String device) {
    return 'Пару з $device створено';
  }

  @override
  String get pairFailedUnreachable =>
      'Не вдалося звʼязатися з цим пристроєм. Підключіть обидва до однієї мережі Wi-Fi і спробуйте ще раз.';

  @override
  String get pairFailedUnreachableIphone =>
      'Не вдалося звʼязатися з цим компʼютером. Перевірте, що обидва в одній мережі Wi-Fi і що Ferret має дозвіл на локальну мережу в Параметрах.';

  @override
  String get pairFailedRejected => 'На іншому пристрої обрали «Не зараз».';

  @override
  String get pairFailedExpired =>
      'Термін дії цього коду минув. Натисніть «Новий код» на компʼютері й скануйте знову.';

  @override
  String get pairFailedBadProof =>
      'Коди не збіглися, тож пару не створено. Спробуйте ще раз, ближче до іншого пристрою.';

  @override
  String get pairFailedWrongDevice =>
      'Відповів інший пристрій. Створення пари зупинено задля вашої безпеки.';

  @override
  String get pairFailedTimedOut => 'Інший пристрій не відповів.';

  @override
  String pairFailedUpdateHere(String name) {
    return 'На $name новіша версія Ferret. Оновіть Ferret тут і скануйте знову.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return 'Для $name потрібна новіша версія Ferret. Оновіть його там і покажіть код знову.';
  }

  @override
  String get pairFailedProtocol =>
      'Створення пари зупинилося, не завершившись. Спробуйте ще раз.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Код: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Створити пару з $device?';
  }

  @override
  String promptBody(String device) {
    return 'Створюйте пару, лише якщо $device показує такий самий код.';
  }

  @override
  String get promptAccept => 'Створити пару';

  @override
  String get promptReject => 'Не зараз';

  @override
  String deviceIdLine(String id) {
    return 'Ідентифікатор пристрою $id';
  }

  @override
  String get deviceActions => 'Дії';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsThisDevice => 'Цей пристрій';

  @override
  String get settingsPrivacy => 'Приватність';

  @override
  String get settingsPrivacyBody =>
      'Те, чим ви ділитеся, надходить лише на пристрої, з якими ви створили пару, напряму у вашій мережі, з наскрізним шифруванням. Без облікового запису, без хмари, без телеметрії.';

  @override
  String get settingsQuit => 'Вийти з Ferret';

  @override
  String get settingsClose => 'Закрити Ferret';

  @override
  String get settingsCloseTip =>
      'Закриває цей екран. Ferret продовжує працювати у фоні, тож ваші пристрої лишаються зʼєднаними.';

  @override
  String get back => 'Назад';

  @override
  String get cancel => 'Скасувати';

  @override
  String get menuOpen => 'Відкрити Ferret';

  @override
  String get menuOpenWindow => 'Відкрити вікно Ferret';

  @override
  String get homeOpenWindow => 'Відкрити вікно Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Завжди показувати в Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Якщо вимкнено, Ferret є в Dock, лише поки відкрито його вікно.';

  @override
  String get menuPair => 'Додати пристрій…';

  @override
  String get menuSettings => 'Налаштування…';

  @override
  String get menuQuit => 'Вийти з Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Зʼєднано з $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пристрою зʼєднано',
      many: '$count пристроїв зʼєднано',
      few: '$count пристрої зʼєднано',
      one: '$count пристрій зʼєднано',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Немає зʼєднаних пристроїв';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Надсилання на $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Отримання від $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Надсилання';

  @override
  String get menubarTipReceiving => 'Ferret · Отримання';

  @override
  String get menubarTipDone => 'Ferret · Готово';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device хоче створити пару';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device хоче вам щось надіслати';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запиту чекають на вас',
      many: '$count запитів чекають на вас',
      few: '$count запити чекають на вас',
      one: '$count запит чекає на вас',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Призупинено';

  @override
  String get welcomeTitle => 'Ваші пристрої працюють разом';

  @override
  String get welcomePrivacy =>
      'Без облікового запису. Без хмари. Лишається у вашій мережі.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Востаннє в мережі щойно';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
    );
    return 'Востаннє в мережі $_temp0 тому';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours години',
      many: '$hours годин',
      few: '$hours години',
      one: '$hours годину',
    );
    return 'Востаннє в мережі $_temp0 тому';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days днів',
      few: '$days дні',
      one: '$days день',
    );
    return 'Востаннє в мережі $_temp0 тому';
  }

  @override
  String get resume => 'Продовжити';

  @override
  String get pause => 'Призупинити';

  @override
  String get pauseOneHour => 'Призупинити синхронізацію на 1 годину';

  @override
  String get pauseUntilTomorrow => 'Призупинити синхронізацію до завтра';

  @override
  String get pauseUntilResume =>
      'Призупинити синхронізацію, доки я не продовжу';

  @override
  String get doctorTitle => 'Виправити зʼєднання';

  @override
  String doctorIntro(String device) {
    return 'Перевірка, чому $device не зʼєднано.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Цей Mac у мережі Wi-Fi або підключений кабелем',
        'windows': 'Цей ПК у мережі Wi-Fi або підключений кабелем',
        'phone': 'Цей телефон у мережі Wi-Fi',
        'tablet': 'Цей планшет у мережі Wi-Fi',
        'other': 'Цей компʼютер у мережі Wi-Fi або підключений кабелем',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Цей Mac',
        'windows': 'Цей ПК',
        'phone': 'Цей телефон',
        'tablet': 'Цей планшет',
        'other': 'Цей компʼютер',
      },
    );
    return '$_temp0 не в мережі. Підключіться до Wi-Fi або Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Цей Mac',
        'windows': 'Цей ПК',
        'phone': 'Цей телефон',
        'tablet': 'Цей планшет',
        'other': 'Цей компʼютер',
      },
    );
    return '$_temp0 використовує мобільний інтернет, а Ferret потрібен Wi-Fi, щоб знаходити ваші пристрої. Підключіться до тієї самої мережі Wi-Fi, що й вони.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Цей Mac',
        'windows': 'Цей ПК',
        'phone': 'Цей телефон',
        'tablet': 'Цей планшет',
        'other': 'Цей компʼютер',
      },
    );
    return '$_temp0 використовує мобільний інтернет, а Ferret потрібен Wi-Fi, щоб знайти $device. Підключіться до тієї самої мережі Wi-Fi або звʼяжіться з $device через власну VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Цей Mac',
        'windows': 'Цей ПК',
        'phone': 'Цей телефон',
        'tablet': 'Цей планшет',
        'other': 'Цей компʼютер',
      },
    );
    return '$_temp0 використовує мобільний інтернет. Ferret спробує звʼязатися з $device через вашу VPN.';
  }

  @override
  String doctorVpn(String name) {
    return 'Увімкнено VPN ($name). Вона може приховувати пристрої у вашій мережі Wi-Fi. Дозвольте доступ до локальної мережі в застосунку VPN або вимкніть її. На робочому компʼютері зверніться до свого ІТ-відділу.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret використовує порт $port, бо звичайний порт був зайнятий. Це нормально.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'Минулого разу $device і $_temp0 були в одній мережі Wi-Fi';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return '$device востаннє бачили в іншій мережі ($address). Підключіть $device і $_temp0 до однієї мережі Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Стукаємо до $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return 'Отримано відповідь від $device';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device не відповідає.';
  }

  @override
  String get doctorAcceptedRunning => 'Зʼєднання…';

  @override
  String get doctorAcceptedOk => 'Зʼєднано. Усе гаразд.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return 'На $device відповіли, але там більше не знають $_temp0. Можливо, Ferret там скинули або перевстановили. Створіть пару знову.';
  }

  @override
  String get doctorFixTryAgain => 'Спробувати ще раз';

  @override
  String get doctorFixConnectByAddress => 'Зʼєднатися за адресою';

  @override
  String get doctorFixPairAgain => 'Створити пару знову';

  @override
  String get doctorFixCopy => 'Скопіювати подробиці для помічника';

  @override
  String get connectTitle => 'Зʼєднання за адресою';

  @override
  String get connectBody =>
      'На іншому пристрої відкрийте Ferret, потім «Налаштування» та «Додатково». Введіть адресу, яку він показує.';

  @override
  String get stayTitle => 'Залишатися на звʼязку';

  @override
  String get stayBody =>
      'Android зупиняє фонові застосунки, щоб заощадити заряд. Ці кроки допоможуть Ferret залишатися зʼєднаним. Він витрачає близько 1% заряду на день.';

  @override
  String get stayNotifications =>
      'Дозвольте сповіщення Ferret, щоб Android не зупиняв його.';

  @override
  String get stayNotificationsFix => 'Дозволити';

  @override
  String get stayBattery =>
      'Android може зупинити Ferret у фоні. Дозвольте йому працювати далі.';

  @override
  String get stayBatteryFix => 'Виправити';

  @override
  String get stayRestricted =>
      'Для Ferret вибрано використання акумулятора «Обмежено», тому Android зупиняє Ferret щоразу, коли ви виходите із застосунку.';

  @override
  String get stayRestrictedSteps =>
      'Відкрийте «Використання акумулятора застосунком» і виберіть «Необмежено».';

  @override
  String get stayRestrictedFix => 'Виправити';

  @override
  String get stayStepsXiaomi =>
      'Налаштування → Застосунки → Керування застосунками → Ferret: увімкніть «Автозапуск» і виберіть для «Економії заряду» значення «Без обмежень».';

  @override
  String get stayStepsSamsung =>
      'Налаштування → Акумулятор → Обмеження використання у фоні → Програми, що ніколи не сплять: додайте Ferret.';

  @override
  String get stayStepsOneplus =>
      'Налаштування → Застосунки → Ferret → Використання акумулятора: увімкніть «Дозволити активність у фоні». Потім закріпіть Ferret у списку нещодавніх застосунків.';

  @override
  String get stayStepsHuawei =>
      'Налаштування → Акумулятор → Запуск застосунків → Ferret: вимкніть «Керувати автоматично» і залиште всі три перемикачі ввімкненими.';

  @override
  String get stayStepsOppo =>
      'Налаштування → Застосунки → Ferret → Використання акумулятора: увімкніть «Дозволити активність у фоні» та «Дозволити автозапуск».';

  @override
  String get stayStepsVivo =>
      'Налаштування → Акумулятор → Керування споживанням енергії у фоні → Ferret: дозвольте. Також увімкніть автозапуск для Ferret.';

  @override
  String stayMaker(String maker) {
    return 'У вашому телефоні $maker також є власна економія заряду. Дозвольте Ferret там.';
  }

  @override
  String get stayMakerFix => 'Відкрити налаштування';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count разів',
      few: '$count рази',
      one: '$count раз',
    );
    return 'Android сьогодні зупиняв Ferret $_temp0.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Запускати Ferret, коли $device перезапускається? Інакше він зʼєднається, лише коли ви його відкриєте.';
  }

  @override
  String get stayBootYes => 'Так';

  @override
  String get stayBootNotNow => 'Не зараз';

  @override
  String get settingsBackground => 'У фоні';

  @override
  String get settingsKeepRunning => 'Працювати у фоні';

  @override
  String get settingsKeepRunningBody =>
      'Лишається зʼєднаним, коли Ferret закрито. Показує тихе сповіщення.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'планшет',
        'other': 'телефон',
      },
    );
    return 'Запускати, коли $_temp0 вмикається';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надіслати $count файла на…',
      many: 'Надіслати $count файлів на…',
      few: 'Надіслати $count файли на…',
      one: 'Надіслати $count файл на…',
      zero: 'Надіслати файли на…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Перетягніть, щоб надіслати';

  @override
  String get dropTilePick => 'Надіслати сюди';

  @override
  String get dropTileOffline => 'Не в мережі';

  @override
  String get dropAllDevices => 'Усі мої пристрої';

  @override
  String get dropNobody => 'Немає пристрою для надсилання';

  @override
  String get dropNobodyDetail => 'Спершу відкрийте Ferret на іншому пристрої.';

  @override
  String dropSendingTo(String name) {
    return 'Надсилання на $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Надіслано на $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Не вдалося надіслати на $name';
  }

  @override
  String get dropFailedDetail =>
      'Файли не надіслано. Спробуйте ще раз за мить.';

  @override
  String get dropAllDevicesName => 'усі мої пристрої';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count папки',
      many: '$count папок',
      few: '$count папки',
      one: '$count папка',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files і $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Надіслати текст на…';

  @override
  String get dropTitleLink => 'Відкрити посилання на…';

  @override
  String get dropKindText => 'Текст, у його буфер обміну';

  @override
  String get dropKindLink => 'Посилання, відкривається там';

  @override
  String get dropTryAgain => 'Спробувати ще раз';

  @override
  String get dropResume => 'Продовжити';

  @override
  String get dropClose => 'Закрити';

  @override
  String get dropCancel => 'Скасувати';

  @override
  String get dropHide => 'Сховати';

  @override
  String dropSendTo(String name) {
    return 'Надіслати на $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
    );
    return 'Надіслати на всі пристрої ($_temp0)';
  }

  @override
  String dropToSendTo(String name) {
    return 'Перетягніть, щоб надіслати на $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name не в мережі';
  }

  @override
  String get scanTitle => 'Скануйте код';

  @override
  String get scanBody =>
      'На компʼютері відкрийте Ferret і виберіть «Створити пару за QR-кодом». Потім наведіть на нього камеру.';

  @override
  String get scanButton => 'Сканувати код на компʼютері';

  @override
  String get scanButtonShort => 'Сканувати код';

  @override
  String get scanNotFerret =>
      'Це не код Ferret. На компʼютері відкрийте Ferret, натисніть «+», потім «Створити пару за QR-кодом».';

  @override
  String get scanCameraOff =>
      'Ferret не може використовувати камеру. Дозвольте це в налаштуваннях і поверніться сюди.';

  @override
  String get offersTitle => 'Більше можливостей';

  @override
  String get offersSubtitle =>
      'Зручні додатки, які можна ввімкнути. Усе необовʼязково.';

  @override
  String get offersNotNow => 'Не зараз';

  @override
  String get offersNotNowTooltip =>
      'Не зараз. «Більше можливостей» лишається в налаштуваннях.';

  @override
  String get offersAllOn =>
      'Усе тут увімкнено. Нові можливості зʼявлятимуться тут.';

  @override
  String get onboardNameLabel => 'Назва пристрою';

  @override
  String get settingsRename => 'Перейменувати';

  @override
  String get settingsRenameTitle => 'Назвіть цей пристрій';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'На $_temp0 Ferret також використовують інші облікові записи. У кожного свої пристрої.';
  }

  @override
  String get thisDeviceOnlyMe => 'Лише я';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return 'Лише я користуюся $_temp0. Попередній перегляд знову показується, якщо ви не вимкнули його для пристрою, а назва більше не містить облікового запису. Якщо Ferret почує тут інший обліковий запис, він знову вважатиметься спільним.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Слухає порт $port: у іншого облікового запису $usual.';
  }

  @override
  String get privateCoverBody => 'Відкрийте Ferret, щоб побачити.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Приховано на $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Показувати попередній перегляд на $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Сповіщення, повідомлення, абоненти й скопійований текст з $device показуються на цьому екрані. Якщо вимкнено, Ferret лише повідомляє, що щось надійшло. Вони завжди приховані, поки екран заблоковано або попереду інший обліковий запис.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Спершу вимкнено, бо на $_temp0 Ferret використовують інші облікові записи.';
  }

  @override
  String settingsAddress(String address) {
    return 'Адреса: $address';
  }

  @override
  String get settingsAddressHint =>
      'Якщо інший пристрій не може знайти цей: на ньому відкрийте «Додати пристрій», потім «Інші способи» й введіть цю адресу.';

  @override
  String get deviceWhyLong => 'Чому не зʼєднується?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Увімкніть точку доступу на цьому телефоні та підключіться до неї з іншого пристрою.',
        'other': 'Спробуйте точку доступу на телефоні.',
      },
    );
    return 'Схоже, ця мережа Wi-Fi розʼєднує пристрої. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Виправити зʼєднання';

  @override
  String deviceWhatWorks(String device) {
    return 'Що працює з $device';
  }

  @override
  String get deviceDetails => 'Подробиці';

  @override
  String deviceForget(String device) {
    return 'Забути $device';
  }

  @override
  String get deviceForgetShort => 'Забути';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Забути $device?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return '$device і $_temp0 забудуть один одного. Створити пару знову можна будь-коли.';
  }

  @override
  String get doctorTryAgainPrimary => 'Спробувати ще раз';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'Спробуйте так:\n1. На $device відкрийте Ferret.\n2. Підключіть $device і $_temp0 до однієї мережі Wi-Fi.\n3. Гостьові та офісні мережі Wi-Fi часто розʼєднують пристрої. Спробуйте домашню мережу Wi-Fi або точку доступу телефона.';
  }

  @override
  String get nearbyLooking => 'Пошук іншого пристрою…';

  @override
  String get nearbyNone => 'Пристроїв поки не знайдено.';

  @override
  String get nearbyLookAgain => 'Шукати знову';

  @override
  String get nearbyPair => 'Створити пару';

  @override
  String nearbyPairWith(String name) {
    return 'Створити пару з $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Зʼєднання з $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Переконайтеся, що $device показує цей код.';
  }

  @override
  String get nearbyTheyMatch => 'Збігаються';

  @override
  String nearbyTapThere(String device) {
    return 'На $device торкніться «Створити пару».';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Очікування $device…';
  }

  @override
  String get nearbyTryAgain => 'Спробувати ще раз';

  @override
  String nearbyNoAnswer(String device) {
    return 'Немає відповіді від $device.';
  }

  @override
  String nearbyNotNow(String device) {
    return 'На $device обрали «Не зараз».';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Не вдалося звʼязатися з $device. Чи обидва в одній мережі Wi-Fi?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret не може шукати ваші пристрої';

  @override
  String get nearbyBlockedBody =>
      'Системі потрібен ваш дозвіл. Дозвольте Ferret у розділі «Приватність і безпека» → «Локальна мережа».';

  @override
  String get nearbyOpenSettings => 'Відкрити налаштування';

  @override
  String get pairCantSeeSteps =>
      '1. Відкрийте Ferret на іншому пристрої.\n2. Підключіть обидва до однієї мережі Wi-Fi.\n3. Усе одно нічого? «Перевірити мою мережу» підкаже чому.';

  @override
  String promptAlsoOne(String first) {
    return 'Ви також зʼєднаєтеся з $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Ви також зʼєднаєтеся з $first і $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пристроями',
      many: '$count пристроями',
      few: '$count пристроями',
      one: '$count пристроєм',
    );
    return 'Ви також зʼєднаєтеся з $first, $second та ще $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Залишилося $seconds секунди',
      many: 'Залишилося $seconds секунд',
      few: 'Залишилося $seconds секунди',
      one: 'Залишилася $seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device хоче створити пару';
  }

  @override
  String get promptNoticeBody => 'Відкрийте Ferret, щоб порівняти код.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker хоче додати $device до ваших пристроїв';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'Він отримає те, що дозволено $asker тут. «Не зараз» не додасть його на $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Додати';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'Додати $device на $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Не зараз';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'Не додавати $device на $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return '$asker хоче вилучити $device із $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Там його вилучено з усіх ваших пристроїв. «Залишити» залишає його в парі тут.';

  @override
  String get groupRemove => 'Вилучити';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return 'Вилучити $device із $_temp0';
  }

  @override
  String get groupKeep => 'Залишити';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цим Mac',
        'windows': 'цим ПК',
        'phone': 'цим телефоном',
        'tablet': 'цим планшетом',
        'other': 'цим компʼютером',
      },
    );
    return 'Залишити пару $device з $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Відкрийте Ferret, щоб відповісти.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зміни у ваших пристроях чекають на вас',
      many: '$count змін у ваших пристроях чекають на вас',
      few: '$count зміни у ваших пристроях чекають на вас',
      one: '$count зміна у ваших пристроях чекає на вас',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Пару створено через $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device зʼєднано і з вашими іншими пристроями.';
  }

  @override
  String get deviceForgetEverywhere => 'Вилучити з усіх моїх пристроїв';

  @override
  String get deviceForgetEverywhereShort => 'Вилучити всюди';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'phone': 'цьому телефоні',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'Забути лише на $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Забути лише тут';

  @override
  String get settingsSharePairings =>
      'Створити пару один раз для всіх моїх пристроїв';

  @override
  String get settingsSharePairingsBody =>
      'Пристрій, з яким ви створюєте пару тут, приєднується й до ваших інших пристроїв. Коли один із них додає чи вилучає пристрій, Ferret тут спершу питає вас.';

  @override
  String get settingsAlwaysVisible => 'Завжди видимий';

  @override
  String get settingsAlwaysVisibleBody =>
      'Показувати цей пристрій у кожній мережі Wi-Fi. Якщо вимкнено, він показує себе лише там, де раніше зустрічав ваші пристрої, або поки ви додаєте новий. В інших місцях він лише слухає, а ваші пристрої все одно його знаходять.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'Ця мережа Wi-Fi розʼєднує пристрої, тому $_temp0 не може звʼязатися з $device. Мережі в кафе, готелях і гостьові часто так роблять. Підключіть обидва до домашньої мережі Wi-Fi або точки доступу телефона.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret не почув жодного іншого пристрою в цій мережі. Якщо інший пристрій в тій самій мережі Wi-Fi, вона може розʼєднувати пристрої, як це часто роблять мережі в кафе, готелях і гостьові. Підключіть обидва до точки доступу телефона або домашньої мережі.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'phone': 'цьому телефоні',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'На $_temp0 усе виглядає правильно. На $device відкрийте Ferret.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'phone': 'цьому телефоні',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'Перевірка мережі на $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'phone': 'цьому телефоні',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'На $_temp0 усе виглядає правильно. Відкрийте Ferret на іншому пристрої в тій самій мережі Wi-Fi.';
  }

  @override
  String get connectAction => 'Спробувати цю адресу';

  @override
  String get settingsGroupClipboard => 'Буфер обміну';

  @override
  String get settingsGroupFiles => 'Файли';

  @override
  String get settingsGroupContinue => 'Продовження й медіа';

  @override
  String get settingsGroupFromPhone => 'З вашого телефона';

  @override
  String get settingsGroupToComputer => 'На компʼютер';

  @override
  String get settingsGroupControl => 'Керування';

  @override
  String get settingsGroupOtherApps => 'Інші застосунки';

  @override
  String get settingsOn => 'Увімкнено';

  @override
  String get settingsOff => 'Вимкнено';

  @override
  String settingsCountOn(int on, int total) {
    return 'Увімкнено $on з $total';
  }

  @override
  String settingsNamedOn(String names) {
    return 'Увімкнено: $names';
  }

  @override
  String get settingsNeedsAttention => 'Потрібна увага';

  @override
  String get settingsAdvanced => 'Додатково';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageSystem => 'Як у системі';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Меню, значок у смузі меню та сповіщення змінять мову під час наступного запуску Ferret.',
        'other': 'Меню, значок в області сповіщень та сповіщення змінять мову під час наступного запуску Ferret.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Про Ferret · Приватність';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Вільне програмне забезпечення за ліцензією GPL-3.0. Протокол також відкритий, за ліцензією MIT.';

  @override
  String get settingsSponsor => 'Підтримати Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret безплатний. Якщо він заощаджує вам час, ви можете підтримати його розробку на GitHub.';

  @override
  String get settingsDeviceIdLabel => 'Ідентифікатор пристрою';

  @override
  String get settingsAddressLabel => 'Адреса';

  @override
  String get settingsCheckNetwork => 'Перевірити мою мережу';

  @override
  String get settingsNothingHere =>
      'Поки нічого налаштовувати. Спершу створіть пару з пристроєм.';

  @override
  String get settingsShortcutTitle => 'Відкривайте Ferret звідки завгодно';

  @override
  String get settingsClipsShortcutTitle =>
      'Нещодавно скопійоване звідки завгодно';

  @override
  String get settingsClipsShortcutBody =>
      'Натисніть ці клавіші в будь-якому застосунку, щоб побачити останнє скопійоване на будь-якому пристрої.';

  @override
  String get settingsShortcutBody =>
      'Натисніть ці клавіші в будь-якому застосунку, щоб відкрити або закрити меню Ferret.';

  @override
  String get settingsShortcutOff => 'Вимкнено';

  @override
  String get settingsShortcutChange => 'Змінити';

  @override
  String get settingsShortcutTurnOff => 'Вимкнути';

  @override
  String get settingsShortcutTurnOn => 'Увімкнути';

  @override
  String get settingsShortcutRecording =>
      'Натисніть нові клавіші. Esc скасовує.';

  @override
  String get settingsShortcutTaken =>
      'Ці клавіші недоступні в macOS. Спробуйте інші.';

  @override
  String deviceMay(String device) {
    return '$device може';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Що може робити $device';
  }

  @override
  String get deviceMayChange => 'Змінити';

  @override
  String get deviceHow => 'Як?';

  @override
  String get deviceFix => 'Виправити';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Пару створено $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Поки нічого показувати. Тримайте Ferret відкритим на $device.';
  }

  @override
  String get addDontSee => 'Не бачите?';

  @override
  String addShowsAs(String name) {
    return 'Показується як $name';
  }

  @override
  String get qrScanEnough =>
      'Достатньо відсканувати, у Ferret або камерою телефона. Порівнювати код не потрібно.';

  @override
  String get qrWaiting => 'Очікування телефона…';

  @override
  String get otherShowQr => 'Показати QR-код';

  @override
  String get otherLinkTitle => 'За посиланням';

  @override
  String get otherLinkBody =>
      'Скопіюйте посилання цього пристрою й відкрийте його на іншому або вставте тут посилання з іншого.';

  @override
  String get otherAddressTitle => 'За адресою';

  @override
  String get otherAddressBody =>
      'Для мереж, що приховують пристрої один від одного. Адреса є в налаштуваннях Ferret, у розділі «Додатково», на іншому пристрої.';

  @override
  String get otherPairLink => 'Створити пару за посиланням';

  @override
  String get otherPairAddress => 'Створити пару за адресою';

  @override
  String get homeMore => 'Ще';

  @override
  String get homeStatusPaused => 'Призупинено';

  @override
  String deviceAttention(String feature) {
    return 'Зʼєднано · $feature: потрібна увага';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не в мережі: $count',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Показати';

  @override
  String get devicesPin => 'Закріпити вгорі';

  @override
  String get devicesUnpin => 'Відкріпити';

  @override
  String get devicePinned => 'Закріплено';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не в мережі понад 30 днів: $count',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Вилучити…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return 'Вилучити $names із $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Не в мережі понад 30 днів. Ваші інші пристрої їх зберігають, а створити пару знову можна будь-коли.';

  @override
  String get devicesStaleRemove => 'Вилучити';

  @override
  String get deviceRename => 'Перейменувати…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'phone': 'цьому телефоні',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'Назва на $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'Цю назву використовує лише $_temp0. $device зберігає свою.';
  }

  @override
  String get deviceRenameSave => 'Зберегти';

  @override
  String get deviceRenameReset => 'Використати власну назву';

  @override
  String deviceSameName(String name) {
    return 'Інший ваш пристрій також називається $name. Дайте цьому назву, яку впізнаєте.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Називає себе $name';
  }

  @override
  String get activityFilterAll => 'Усі';

  @override
  String get sidebarFind => 'Знайти пристрій';

  @override
  String sidebarNoMatch(String query) {
    return 'Немає пристрою «$query»';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не в мережі: $count',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Установіть Ferret і на іншому пристрої та відкрийте його. Він зʼявиться тут, коли обидва в одній мережі Wi-Fi.';

  @override
  String get emptyBodyIphone =>
      'Установіть Ferret і на компʼютері та відкрийте його. Він зʼявиться тут, коли обидва в одній мережі Wi-Fi.';

  @override
  String get emptyCantSee => 'Не бачите?';

  @override
  String get emptyGetForComputer => 'Отримати Ferret для компʼютера';

  @override
  String get welcomeNearbyBody =>
      'Торкніться «Створити пару» біля іншого пристрою. Це потрібно зробити лише раз.';

  @override
  String get nearbyNotTheOne =>
      'Не той, що потрібен? Відкрийте Ferret на іншому пристрої.';

  @override
  String get activityTitle => 'Активність';

  @override
  String get activitySeeAll => 'Показати все';

  @override
  String get activityDismiss => 'Закрити';

  @override
  String get activityQuickLook => 'Швидкий перегляд';

  @override
  String get needsYouTitle => 'Потрібна ваша дія';

  @override
  String get activityEmpty => 'Поки нічого. Скопіюйте щось або надішліть файл.';

  @override
  String get activityNow => 'щойно';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count год',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дн',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Перетягніть файли на пристрій, щоб надіслати';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Тримайте Ferret відкритим для синхронізації. Інакше $_temp0 її призупиняє.';
  }

  @override
  String get footerNobody =>
      'Зараз немає зʼєднання. Відкрийте Ferret на іншому пристрої в тій самій мережі Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'Призупинено до $time';
  }

  @override
  String get footerPaused => 'Призупинено, доки ви не продовжите';

  @override
  String tipCopyHere(String device) {
    return 'Спробуйте: скопіюйте щось тут, а потім вставте на $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Спробуйте: скопіюйте щось на $device, а потім вставте тут.';
  }

  @override
  String get tipDone => 'Ось і все.';

  @override
  String get tipDrag =>
      'Перетягніть файли на значок Ferret у смузі меню, щоб надіслати їх.';

  @override
  String get tipDismiss => 'Зрозуміло';

  @override
  String get tipPaste =>
      'Набридло запитання про вставлення? Параметри → Ferret → Вставлення з інших застосунків → Дозволити';

  @override
  String get tipPasteOpen => 'Відкрити параметри';

  @override
  String get doctorFirewall =>
      'Брандмауер Windows може блокувати Ferret.\n1. Натисніть «Дозволити через брандмауер», потім «Так», коли Windows запитає.\n2. Спробуйте ще раз.\nАбо натисніть «Відкрити брандмауер Windows», потім «Змінити параметри» й позначте Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Відкрити брандмауер Windows';

  @override
  String get sidebarHide => 'Сховати бічну панель';

  @override
  String get sidebarShow => 'Показати бічну панель';

  @override
  String get activityPaneHide => 'Сховати активність';

  @override
  String get activityPaneShow => 'Показати активність';

  @override
  String get sectionOverview => 'Огляд';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Файл';

  @override
  String get menuView => 'Вигляд';

  @override
  String get menuDevice => 'Пристрій';

  @override
  String get menuWindow => 'Вікно';

  @override
  String get menuSendFiles => 'Надіслати файли…';

  @override
  String get menuSendClipboard => 'Надіслати буфер обміну';

  @override
  String get menuTakePhoto => 'Зробити фото';

  @override
  String menuTakePhotoWith(String device) {
    return 'Зробити фото за допомогою $device';
  }

  @override
  String get menuCloseWindow => 'Закрити вікно';

  @override
  String get menuShowSidebar => 'Показати бічну панель';

  @override
  String get menuHideSidebar => 'Сховати бічну панель';

  @override
  String get menuBack => 'Назад';

  @override
  String get menuNextDevice => 'Наступний пристрій';

  @override
  String get menuPreviousDevice => 'Попередній пристрій';

  @override
  String get menuFixConnection => 'Виправити зʼєднання…';

  @override
  String get activityPaneNow => 'Зараз';

  @override
  String activityPaneRecent(String device) {
    return 'Нещодавно з $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Те, що ви надсилаєте й отримуєте з $device, показується тут.';
  }

  @override
  String get menuShowActivityPane => 'Показати панель активності';

  @override
  String get menuHideActivityPane => 'Сховати панель активності';

  @override
  String get menuForgetDevice => 'Забути цей пристрій…';

  @override
  String get activityOpen => 'Відкрити';

  @override
  String sectionOffline(String device, String time) {
    return '$device не в мережі. Востаннє оновлено $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device не в мережі. Це те, що було тут востаннє.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall увімкнено, і він блокує Ferret, доки ви його не пропустите.\n1. Натисніть «Скопіювати команду».\n2. Вставте її в терміналі й введіть пароль.\n3. Спробуйте ще раз.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Скопіювати команду';

  @override
  String get doctorFirewallAllowed =>
      'Брандмауер Windows пропускає Ferret у приватних мережах. Усе ще не видно? Переконайтеся, що для цієї мережі вибрано «Приватна»: Параметри → Мережа й Інтернет → ваша мережа Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Дозволити через брандмауер';

  @override
  String get traySendClipboard => 'Надіслати буфер обміну на мої пристрої';

  @override
  String get trayStillRunningTitle => 'Ferret досі працює';

  @override
  String get trayStillRunningBody =>
      'Знайдіть його в області сповіщень біля годинника. Вийти можна з його меню.';

  @override
  String get noticeChannelTransfers => 'Передачі';

  @override
  String get noticeChannelIncoming => 'Від ваших пристроїв';

  @override
  String get noticeChannelSuggestions => 'Пропозиції продовжити';

  @override
  String get noticeChannelFind => 'Пошук';

  @override
  String get noticeChannelProblems => 'Проблеми зʼєднання';

  @override
  String get settingsStartAtLoginDenied =>
      'Робочий стіл не дозволив це. Дозвольте Ferret працювати у фоні в системних налаштуваннях і ввімкніть це знову.';

  @override
  String get settingsStartAtLogin => 'Запускати Ferret під час входу';

  @override
  String get settingsStartAtLoginNoTray =>
      'Його вікно відкривається під час входу, бо на цьому робочому столі немає області сповіщень. Ваші пристрої зʼєднуються ще до того, як вони знадобляться.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Відкривається в смузі меню, тож ваші пристрої зʼєднуються ще до того, як вони знадобляться.',
        'other': 'Запускається в області сповіщень, тож ваші пристрої зʼєднуються ще до того, як вони знадобляться.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Довідка';

  @override
  String get menuKeyboardShortcuts => 'Клавіатурні скорочення';

  @override
  String get menuCheckNetwork => 'Перевірити мою мережу…';

  @override
  String get menuSponsor => 'Підтримати Ferret…';

  @override
  String get shortcutsTitle => 'Клавіатурні скорочення';

  @override
  String get shortcutSections => 'Розділи вибраного пристрою';

  @override
  String get shortcutSidebar => 'Показати або сховати список пристроїв';

  @override
  String get shortcutActivityPane => 'Показати або сховати панель активності';

  @override
  String get shortcutsInWindow => 'У вікні';

  @override
  String get shortcutsAnyApp => 'З будь-якого застосунку';

  @override
  String get shortcutRecentClips => 'Нещодавно скопійоване';

  @override
  String accessTitle(String device) {
    return 'Що може використовувати $device';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return '$device звертається до $_temp0 лише через те, що тут увімкнено, напряму у вашій мережі. Вимкніть щось, і воно припиниться одразу, на обох пристроях.';
  }

  @override
  String accessOffline(String device) {
    return '$device не в мережі. Те, що ви змінюєте, застосується, перш ніж він знову зможе щось використовувати.';
  }

  @override
  String get accessSummaryAll => 'Усе ввімкнено';

  @override
  String get accessSummaryNone => 'Усе вимкнено';

  @override
  String accessSummarySome(int off, int total) {
    return 'Вимкнено $off з $total';
  }

  @override
  String get accessTurnAllOff => 'Вимкнути все';

  @override
  String get accessTurnAllOn => 'Знову ввімкнути все';

  @override
  String accessForgetHint(String device) {
    return 'Якщо вимкнути все, пара з $device залишиться. Щоб він узагалі не зʼєднувався, забудьте його внизу його сторінки.';
  }

  @override
  String get accessClipboard => 'Те, що ви копіюєте, в обидва боки';

  @override
  String get accessDrop =>
      'Файли й посилання, які ви надсилаєте, в обидва боки';

  @override
  String get accessNotifications =>
      'Сповіщення телефона, а також відповіді й дії, які ви надсилаєте назад';

  @override
  String get accessMessages =>
      'Повідомлення з телефона й імена контактів, а також повідомлення, які ви надсилаєте з компʼютера';

  @override
  String get accessCalls =>
      'Хто дзвонить, нещодавні дзвінки, відповідь на дзвінки та набір номера';

  @override
  String get accessHandoff =>
      'Сторінка чи річ, на якій ви були, щоб продовжити на іншому пристрої';

  @override
  String get accessMedia =>
      'Що відтворюється, а також відтворення, пауза й пропуск з іншого пристрою';

  @override
  String get accessMirroring =>
      'Показ екрана телефона, щоразу лише після того, як телефон дозволить';

  @override
  String get accessRemoteInput =>
      'Рух вказівника та введення тексту, лише після вашого дозволу';

  @override
  String get accessFind => 'Дзвінок на пристрій, щоб його знайти';

  @override
  String get accessActions =>
      'Сон, перезапуск, вимкнення, гучність і ваші власні дії, кожне лише після вашого дозволу';

  @override
  String menubarTipControlled(String device, String here) {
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
  String menubarTipScreenSeen(String device) {
    return '$device бачить цей екран';
  }

  @override
  String get deviceUpdateThere => 'Потрібна новіша версія Ferret';

  @override
  String get deviceUpdateHere => 'Оновіть Ferret тут, щоб зʼєднатися';

  @override
  String updateThereTitle(String name) {
    return 'Оновіть Ferret на $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'На $name старіша версія Ferret ($version), з якою $_temp0 більше не може спілкуватися. Оновіть її там, де встановлювали, і один раз відкрийте. Вони зʼєднаються знову самі.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'phone': 'цьому телефоні',
        'tablet': 'цьому планшеті',
        'other': 'цьому компʼютері',
      },
    );
    return 'Оновіть Ferret на $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'phone': 'цей телефон',
        'tablet': 'цей планшет',
        'other': 'цей компʼютер',
      },
    );
    return 'На $name новіша версія Ferret, з якою $_temp0 поки не може спілкуватися. Оновіть Ferret тут, і вони зʼєднаються знову самі.';
  }

  @override
  String get updateGet => 'Отримати оновлення';

  @override
  String replaceTitle(String name) {
    return 'Це ваш новий $name?';
  }

  @override
  String replaceBody(String old) {
    return '$old відтоді не бачили. Замініть його, і він зникне з усіх ваших пристроїв, а цей збереже свою назву, закріплення та дозволи.';
  }

  @override
  String get replaceAction => 'Замінити старий';

  @override
  String get replaceKeepBoth => 'Залишити обидва';

  @override
  String whatsNewLine(String version) {
    return 'Оновлено до Ferret $version';
  }

  @override
  String get whatsNewAction => 'Що нового';

  @override
  String get settingsTipsAgain => 'Показати підказки знову';

  @override
  String get settingsTipsAgainDetail =>
      'Короткі підказки вгорі Ferret, як-от про копіювання між пристроями.';

  @override
  String get settingsTipsAgainDone => 'Підказки повернулися, по одній.';

  @override
  String get settingsPrivacyPerDevice =>
      'Щоб вибрати, що може використовувати окремий пристрій, відкрийте його й знайдіть розділ «Що може використовувати».';

  @override
  String get deviceAway => 'Зʼєднано · заблоковано';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return 'Немає спільної мережі Wi-Fi? Увімкніть точку доступу на $phone і підключіться до неї з $_temp0. Ferret працює через неї, а обмін між вашими пристроями не використовує мобільний інтернет.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'іншого пристрою',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return 'Немає спільної мережі Wi-Fi? Увімкніть точку доступу на телефоні та підключіться до неї з $_temp0. Ferret працює через неї, а обмін між вашими пристроями не використовує мобільний інтернет.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Немає спільної мережі Wi-Fi? Увімкніть точку доступу на цьому телефоні та підключіться до неї з $device. Ferret працює через неї, а обмін між вашими пристроями не використовує мобільний інтернет.';
  }

  @override
  String webcamRow(String device) {
    return 'Використати $device як вебкамеру';
  }

  @override
  String webcamTitle(String device) {
    return '$device як вебкамера';
  }

  @override
  String get webcamIntro =>
      'Багато телефонів з Android 14 або новішим можуть самі працювати як USB-вебкамера. Без застосунку, без драйвера.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return '1. Підключіть $device до $_temp0 кабелем USB.\n2. На $device потягніть згори вниз і торкніться сповіщення про USB.\n3. Виберіть «Вебкамера».\n4. У відеозастосунку виберіть телефон як камеру.';
  }

  @override
  String webcamMissing(String device) {
    return 'Немає «Вебкамери» у списку? На $device її ще немає. Вона є на телефонах Pixel, починаючи з Pixel 6.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Немає кабелю? «Використати камеру $device» надсилає зображення через Wi-Fi у вікно Ferret. Відеозастосунки поки не можуть вибрати її звідти.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Акумулятор $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Акумулятор $percent, заряджається';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device: заряд $percent%';
  }

  @override
  String get lowBatteryBody =>
      'Підключіть його до зарядки найближчим часом, щоб він лишався зʼєднаним.';

  @override
  String get settingsLowBattery => 'Сповіщення про низький заряд';

  @override
  String get settingsLowBatteryBody =>
      'Повідомляє один раз, коли заряд одного з ваших пристроїв падає до 15%.';

  @override
  String get vpnRow => 'Доступ поза домом';

  @override
  String vpnTitle(String device) {
    return 'Доступ до $device поза домом';
  }

  @override
  String vpnIntro(String device) {
    return 'Не в одній мережі Wi-Fi? Якщо $device і цей пристрій обоє у вашій власній VPN, як-от Tailscale, ZeroTier чи WireGuard, Ferret може звʼязатися з ним там. Без облікового запису Ferret, без сервера Ferret: VPN ваша.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Також звʼязуватися з $device через мою VPN';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret щоразу спершу пробує вашу локальну мережу. Якщо вимкнено, він ніколи її не залишає.';

  @override
  String get vpnReachAt => 'Адреса';

  @override
  String get vpnReachAtHint => '100.101.102.103 або pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Зберегти адресу';

  @override
  String vpnAddresses(String device, String addresses) {
    return 'Адреси VPN, які передав $device: $addresses. Адреса вище необовʼязкова.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device ще не передав свої адреси VPN. Це станеться наступного разу, коли він зʼєднається, якщо він у VPN. Або введіть його адресу вище.';
  }

  @override
  String get vpnData =>
      'Поза Wi-Fi те, що йде через вашу VPN, використовує мобільний інтернет на кожному кінці, що в ній. Показ екрана використовує найбільше. Якщо обидва в мобільному інтернеті, VPN може ретранслювати дані: вони однаково зашифровані, лише повільніше. Коли ви знову в одній мережі Wi-Fi, Ferret сам переходить на неї.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Використано через вашу VPN відтоді, як зʼєднано: $megabytes МБ';
  }

  @override
  String get vpnSlow => 'Великі файли можуть передаватися довше, ніж удома.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'phone': 'цього телефона',
        'tablet': 'цього планшета',
        'other': 'цього компʼютера',
      },
    );
    return 'Це запитує в $device його адреси VPN. Власні адреси $_temp0 надсилаються лише пристроям, для яких цей перемикач увімкнено.';
  }

  @override
  String get deviceReachedOverVpn => 'Зʼєднано через вашу VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret також пробує $device через вашу VPN. Переконайтеся, що VPN увімкнено на обох пристроях.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Поза домом? Якщо $device також у вашій VPN, Ferret може звʼязатися з ним там.';
  }

  @override
  String get doctorFixReachOverVpn => 'Звʼязатися через VPN';

  @override
  String get iconDropChoose => 'Виберіть пристрій';

  @override
  String get iconDropShelf => 'На полицю';

  @override
  String get iconDropKept => 'На полиці';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надсилання файлів ($count) на $name',
      one: 'Надсилання на $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Скасувати';

  @override
  String get localNetworkTitle => 'Знайдіть свої пристрої';

  @override
  String get localNetworkBody =>
      'Ferret знаходить ваші власні пристрої в цій мережі Wi-Fi і зʼєднується з ними. Android питає, перш ніж це зможе зробити будь-який застосунок, тож Ferret потрібен ваш дозвіл. Нічого не залишає вашу мережу.';

  @override
  String get localNetworkAllow => 'Дозволити';

  @override
  String get localNetworkAllowTooltip =>
      'Дозволити Ferret звʼязуватися з вашими пристроями в цій мережі Wi-Fi';

  @override
  String get localNetworkBlocked =>
      'Android більше не питатиме. У налаштуваннях відкрийте «Дозволи», потім «Пристрої поблизу» й виберіть «Дозволити».';

  @override
  String get localNetworkOpenSettings => 'Відкрити налаштування';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Відкрити сторінку Ferret у налаштуваннях Android';

  @override
  String get doctorLocalNetwork =>
      'Ferret ще не має дозволу в цій мережі Wi-Fi, тому не може знайти ваші пристрої чи звʼязатися з ними. Android питає, перш ніж це зможе зробити будь-який застосунок.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret не має дозволу в цій мережі Wi-Fi, а Android більше не питатиме. У налаштуваннях відкрийте «Дозволи», потім «Пристрої поблизу» й виберіть «Дозволити».';

  @override
  String get doctorLocalNetworkMac =>
      'macOS блокує Ferret у локальній мережі, тому він не може знайти ваші пристрої чи звʼязатися з ними. Відкрийте «Системні параметри», потім «Приватність і безпека», потім «Локальна мережа» й увімкніть Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Дозволити в цій мережі Wi-Fi';

  @override
  String get localNetworkAskTitle =>
      'Знайдіть свої пристрої в цій мережі Wi-Fi';

  @override
  String get localNetworkAskBody =>
      'Ferret шукає ваші пристрої в цій мережі Wi-Fi. iOS питає один раз.';

  @override
  String get localNetworkAskDetail =>
      'Нічого не залишає вашу мережу, а Ferret шукає лише поки відкритий.';

  @override
  String get localNetworkAskContinue => 'Продовжити';

  @override
  String get localNetworkAskNotNow => 'Не зараз';

  @override
  String get localNetworkDeniedTitle => 'Для Ferret вимкнено «Локальну мережу»';

  @override
  String get localNetworkDeniedBody =>
      'Тому Ferret не може знайти ваші пристрої чи звʼязатися з ними. У Параметрах відкрийте Ferret і ввімкніть «Локальну мережу».';

  @override
  String get doctorLocalNetworkIphone =>
      'Для Ferret вимкнено «Локальну мережу», тому він не може знайти ваші пристрої чи звʼязатися з ними. У Параметрах відкрийте Ferret і ввімкніть «Локальну мережу».';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Ваша VPN ($name) пропускає через себе все, навіть те, що призначене для $device просто тут, тому Ferret не може до нього дістатися. У застосунку VPN дозвольте доступ до локальної мережі (часто називається «Дозволити доступ до локальної мережі»). На робочому компʼютері попросіть про це свій ІТ-відділ.';
  }

  @override
  String get doctorFirewallRefused =>
      'Не вдалося додати правила брандмауера Windows. Для цього потрібен адміністратор. На робочому ПК попросіть свій ІТ-відділ дозволити Ferret у приватних мережах: TCP 47640 і 47642–47649, UDP 47641 і 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows вважає цю мережу публічною, тому приховує цей ПК від ваших інших пристроїв. Це добре в кафе. Удома чи на роботі:\n1. Натисніть «Відкрити параметри мережі», потім «Властивості».\n2. Виберіть «Приватна мережа».\n3. Спробуйте ще раз.';

  @override
  String get doctorFirewallBlocked =>
      'Правило брандмауера Windows блокує Ferret. Windows додає його, коли хтось натискає «Скасувати» у відповідь на запитання про доступ до мережі.\n1. Натисніть «Дозволити через брандмауер», потім «Так», коли Windows запитає.\n2. Спробуйте ще раз.';

  @override
  String get doctorFixOpenNetworkSettings => 'Відкрити параметри мережі';

  @override
  String get bootStarting => 'Запуск Ferret…';

  @override
  String get bootFailedTitle => 'Ferret не вдалося запустити';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'linux': 'цей компʼютер',
        'other': 'цей пристрій',
      },
    );
    return 'Щось пішло не так під час підготовки. Спробуйте ще раз. Якщо це повторюється, перезапустіть $_temp0.';
  }

  @override
  String get bootRetry => 'Спробувати ще раз';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Цей Mac',
        'windows': 'Цей ПК',
        'phone': 'Цей телефон',
        'tablet': 'Цей планшет',
        'other': 'Цей компʼютер',
      },
    );
    return '$_temp0 тепер новий пристрій';
  }

  @override
  String movedBody(String names) {
    return 'Ferret перенесли з іншого компʼютера. Щоб ваші пристрої не сплутали їх, створіть пару знову: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Старий уже зник? Тоді кожен пристрій запропонує «Замінити старий» і збереже свої налаштування.';

  @override
  String get movedDismiss => 'Зрозуміло';

  @override
  String get doctorWsl =>
      'Ferret працює всередині WSL. Мережа WSL заважає вашим пристроям знаходити один одного, навіть якщо все інше виглядає правильно. Створіть пару з іншого пристрою або ввімкніть дзеркальну мережу в WSL.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Зʼєднано · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Цей Mac',
        'windows': 'Цей ПК',
        'phone': 'Цей телефон',
        'tablet': 'Цей планшет',
        'other': 'Цей компʼютер',
      },
    );
    return '$_temp0 теж називається $name. Перейменуйте його, щоб їх розрізняти.';
  }

  @override
  String get activityClear => 'Очистити';

  @override
  String get activityUndo => 'Скасувати';

  @override
  String get activityClearHint =>
      'Прибирає все, що вже скінчилося. Поточні дзвінки й передавання лишаються.';

  @override
  String get settingsActivityShow => 'Показувати активність';

  @override
  String get settingsActivityShowBody =>
      'Що нещодавно відбувалося з вашими пристроями, під ними. Якщо вимкнути, видно лише те, що триває, наприклад передавання.';

  @override
  String get lockTitle => 'Ferret заблоковано';

  @override
  String get lockBody => 'Введіть PIN-код Ferret.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Щоб розблокувати, відкрийте Ferret із рядка меню.',
        'other': 'Щоб розблокувати, відкрийте Ferret із області сповіщень.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN-код';

  @override
  String get lockKeypadDelete => 'Видалити';

  @override
  String get lockUnlock => 'Розблокувати';

  @override
  String get lockUnlocking => 'Розблокування…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Неправильний PIN-код. Залишилося $count спроби, потім доведеться зачекати.',
      many:
          'Неправильний PIN-код. Залишилося $count спроб, потім доведеться зачекати.',
      few:
          'Неправильний PIN-код. Залишилося $count спроби, потім доведеться зачекати.',
      one:
          'Неправильний PIN-код. Залишилася $count спроба, потім доведеться зачекати.',
      zero: 'Неправильний PIN-код.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Забагато спроб. Спробуйте ще раз через $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Забагато спроб. Спробуйте ще раз через $seconds секунди.',
      many: 'Забагато спроб. Спробуйте ще раз через $seconds секунд.',
      few: 'Забагато спроб. Спробуйте ще раз через $seconds секунди.',
      one: 'Забагато спроб. Спробуйте ще раз через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Забагато спроб. Спробуйте ще раз через $minutes хвилини.',
      many: 'Забагато спроб. Спробуйте ще раз через $minutes хвилин.',
      few: 'Забагато спроб. Спробуйте ще раз через $minutes хвилини.',
      one: 'Забагато спроб. Спробуйте ще раз через $minutes хвилину.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Заблокувати зараз';

  @override
  String get menuUnlock => 'Розблокувати Ferret';

  @override
  String get lockedNoticeTitle => 'Щось нове';

  @override
  String get lockedNoticeBody => 'Розблокуйте Ferret, щоб побачити.';

  @override
  String get appLockSection => 'Приватність';

  @override
  String get appLockTitle => 'Блокувати Ferret PIN-кодом';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'із вашим телефоном у руках',
        'iOS': 'із вашим пристроєм у руках',
        'other': 'за вашим столом',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Можна надіслати лише буфер обміну самого телефона.',
        'iOS': ' Можна надіслати лише буфер обміну самого пристрою.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'блокуванням екрана телефона',
        'iOS': 'кодом допуску',
        'macOS': 'паролем до Mac',
        'windows': 'входом у Windows',
        'other': 'паролем до компʼютера',
      },
    );
    return 'Ferret запитує власний PIN-код під час запуску й щоразу після блокування, щоб ніхто $_temp0 не міг нічого прочитати чи надіслати.$_temp1 Він не повʼязаний із $_temp2.';
  }

  @override
  String get appLockChange => 'Змінити PIN-код';

  @override
  String get appLockPinSaved => 'PIN-код збережено';

  @override
  String get appLockPinChanged => 'PIN-код змінено';

  @override
  String get appLockHidden => 'Блокувати під час приховання';

  @override
  String get appLockHiddenTooltip =>
      'Як довго Ferret може бути прихованим до блокування';

  @override
  String get appLockNever => 'Ніколи';

  @override
  String get appLockRightAway => 'Одразу';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилини',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилина',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Придумайте PIN-код';

  @override
  String get pinChooseBody => 'Від 4 до 6 цифр, лише для Ferret.';

  @override
  String get pinAgainTitle => 'Введіть PIN-код ще раз';

  @override
  String get pinMismatch => 'PIN-коди не збіглися. Придумайте його ще раз.';

  @override
  String get pinFormat => 'Використайте від 4 до 6 цифр.';

  @override
  String get pinCurrentTitle => 'Введіть поточний PIN-код';

  @override
  String get pinNewTitle => 'Придумайте новий PIN-код';

  @override
  String get pinOffTitle => 'Введіть PIN-код, щоб вимкнути блокування';

  @override
  String get pinNext => 'Далі';

  @override
  String get pinSave => 'Зберегти';

  @override
  String get pinSaveFailed => 'Не вдалося зберегти PIN-код. Спробуйте ще раз.';

  @override
  String get lockForgot => 'Забули PIN-код?';

  @override
  String get lockBroken =>
      'Не вдається прочитати PIN-код Ferret. Натисніть «Забули PIN-код?», щоб почати знову.';

  @override
  String get lockStoreUnavailable =>
      'Ferret зараз не може прочитати ваш PIN-код.';

  @override
  String get lockTryAgain => 'Спробувати ще раз';

  @override
  String get lockStoreError =>
      'Не вдалося перевірити PIN-код. Спробуйте ще раз.';

  @override
  String get forgotStartOverFailed =>
      'Не вдалося почати знову. Спробуйте ще раз.';

  @override
  String get forgotTitle => 'Забути всі пристрої й почати знову';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'цьому телефоні',
        'iOS': 'цьому пристрої',
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Немає поруч телефона чи планшета? Почніть знову. Ferret забуде всі пристрої й очистить повідомлення, сповіщення, історію буфера обміну, «Активність» і полицю на $_temp0. Назва й налаштування залишаться. Потім знову створіть пару зі своїми пристроями.';
  }

  @override
  String get forgotAction => 'Почати знову';

  @override
  String get forgotStarting => 'Починаємо знову…';

  @override
  String get forgotConfirmTitle => 'Забути всі пристрої?';

  @override
  String get forgotConfirmBody =>
      'Пару з усіма пристроями буде розірвано, а повідомлення, сповіщення, історію буфера обміну, «Активність» і полицю тут — очищено. Цю дію не можна скасувати.';

  @override
  String get forgotPageTitle => 'Забули PIN-код?';

  @override
  String get resetApproveBody =>
      'Підтвердьте на телефоні або планшеті, і PIN-код тут буде знято. Ваші пристрої та все, що зберігає Ferret, залишаться.';

  @override
  String get forgotNoApprover =>
      'Відкрийте Ferret на телефоні або планшеті, з яким створено пару, і підтвердьте там.';

  @override
  String resetApproveOn(String device) {
    return 'Підтвердити на $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Перевірте $device і торкніться «Підтвердити».';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Спливає через $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device відхиляє запит.';
  }

  @override
  String resetExpired(String device) {
    return 'Відповідь від $device не надійшла вчасно.';
  }

  @override
  String resetUnreachable(String device) {
    return 'Немає зʼєднання з $device.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Спробуйте ще раз через $time.';
  }

  @override
  String get resetChooseBody =>
      'Ferret розблоковано. Придумайте новий PIN-код або скасуйте, щоб залишити блокування вимкненим.';

  @override
  String get resetLockOff =>
      'Блокування вимкнено відтоді, як PIN-код скинули. Увімкніть його знову в Налаштуваннях.';

  @override
  String resetAskTitle(String device) {
    return 'Скинути PIN-код Ferret на пристрої $device?';
  }

  @override
  String get resetAskBody =>
      'Там кажуть, що забули PIN-код Ferret. Підтверджуйте, лише якщо це ви.';

  @override
  String get resetApprove => 'Підтвердити';

  @override
  String get resetDecline => 'Відхилити';

  @override
  String resetNoticeTitle(String device) {
    return '$device просить скинути PIN-код Ferret';
  }

  @override
  String get resetNoticeBody => 'Відкрийте Ferret, щоб відповісти.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret на пристрої $device розблоковано';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'обличчя або відбитка пальця',
      },
    );
    return 'Розблоковувати за допомогою $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'PIN-код теж завжди працює. Після запуску Ferret спершу один раз попросить PIN-код.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'обличчя або відбиток пальця',
      },
    );
    return 'Використати $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'обличчя або відбиток пальця',
      },
    );
    return 'Введіть PIN-код один раз, і ви знову зможете використовувати $_temp0.';
  }

  @override
  String get biometricReason => 'Розблокувати Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Підтвердьте розблокування Ferret на пристрої $device';
  }

  @override
  String get resetPinTitle =>
      'Введіть PIN-код Ferret цього пристрою, щоб підтвердити';

  @override
  String get resetCannotTitle => 'Спершу налаштуйте блокування';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'планшеті',
        'other': 'телефоні',
      },
    );
    return 'Щоб підтверджувати, на цьому $_temp0 потрібен PIN-код Ferret або власне блокування екрана. Так підтвердити зможете лише ви.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return 'Пристрій $device надто часто просив скинути PIN-код Ferret. Його запити на якийсь час відкладено.';
  }

  @override
  String get appLockHelloPin => 'PIN-код Windows Hello теж підходить.';
}
