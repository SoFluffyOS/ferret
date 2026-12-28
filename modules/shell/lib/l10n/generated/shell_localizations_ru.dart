// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class ShellLocalizationsRu extends ShellLocalizations {
  ShellLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Ваши устройства';

  @override
  String get homeNearby => 'Рядом';

  @override
  String get homePairDevice => 'Добавить устройство';

  @override
  String get deviceConnected => 'Подключено';

  @override
  String get deviceOffline => 'Не подключено';

  @override
  String get deviceReconnecting => 'Повторное подключение…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Подключено · слабый сигнал';

  @override
  String get deviceNeedsAttention => 'Подключено, нужно внимание';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Выключено';

  @override
  String get spokenWarning => 'Нужно внимание';

  @override
  String get spokenProblem => 'Проблема';

  @override
  String get spokenChecking => 'Проверка';

  @override
  String get deviceConnectsWhenOpen =>
      'Подключается, когда на нём открыт Ferret';

  @override
  String get pairTitle => 'Добавить устройство';

  @override
  String get pairShowCode => 'Подключить по QR-коду';

  @override
  String get pairShowCodeShort => 'По QR-коду';

  @override
  String get pairEnterCode => 'Другие способы';

  @override
  String get pairIphoneBody =>
      'Ваш компьютер появится в разделе «Рядом», когда Ferret открыт на обоих устройствах. Его нет? Откройте Ferret на компьютере, нажмите «+», затем «Подключить по QR-коду». Отсканируйте код здесь или в приложении «Камера».';

  @override
  String get pairShowCodeBody =>
      'Откройте Ferret на телефоне, нажмите «+», затем «Подключить по QR-коду».';

  @override
  String get pairCopyLink => 'Скопировать ссылку';

  @override
  String get pairLinkCopied => 'Скопировано';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин',
    );
    return 'Истекает через $_temp0';
  }

  @override
  String get pairNewCode => 'Новый код';

  @override
  String get pairLinkLabel => 'Вставьте ссылку';

  @override
  String get pairLinkHint => 'Вставьте ссылку ferret://pair';

  @override
  String get pairLinkInvalid => 'Это не ссылка для подключения Ferret.';

  @override
  String get pairAddressLabel => 'Адрес другого устройства';

  @override
  String get pairAddressHint => 'например, 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Убедитесь, что на другом устройстве показан такой же код, и нажмите «Подключить» там.';

  @override
  String get pairWaiting => 'Ждём другое устройство…';

  @override
  String pairSuccess(String device) {
    return 'Сопряжено: $device';
  }

  @override
  String get pairFailedUnreachable =>
      'Не удалось связаться с этим устройством. Подключите оба к одной сети Wi-Fi и повторите попытку.';

  @override
  String get pairFailedUnreachableIphone =>
      'Не удалось связаться с этим компьютером. Убедитесь, что оба в одной сети Wi-Fi и что Ferret разрешён доступ к локальной сети в настройках.';

  @override
  String get pairFailedRejected => 'Другое устройство ответило «Не сейчас».';

  @override
  String get pairFailedExpired =>
      'Срок действия кода истёк. Нажмите «Новый код» на компьютере и отсканируйте снова.';

  @override
  String get pairFailedBadProof =>
      'Коды не совпали, поэтому ничего не подключено. Повторите попытку рядом с другим устройством.';

  @override
  String get pairFailedWrongDevice =>
      'Ответило другое устройство. Подключение остановлено ради вашей безопасности.';

  @override
  String get pairFailedTimedOut => 'Другое устройство не ответило.';

  @override
  String pairFailedUpdateHere(String name) {
    return 'Ferret на $name новее. Обновите Ferret здесь и отсканируйте код снова.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return 'Для $name нужна более новая версия Ferret. Обновите её там и покажите код снова.';
  }

  @override
  String get pairFailedProtocol => 'Подключение прервалось. Повторите попытку.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Код: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Подключить к $device?';
  }

  @override
  String promptBody(String device) {
    return 'Подключайте, только если на $device показан такой же код.';
  }

  @override
  String get promptAccept => 'Подключить';

  @override
  String get promptReject => 'Не сейчас';

  @override
  String deviceIdLine(String id) {
    return 'ID устройства: $id';
  }

  @override
  String get deviceActions => 'Действия';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsThisDevice => 'Это устройство';

  @override
  String get settingsPrivacy => 'Конфиденциальность';

  @override
  String get settingsPrivacyBody =>
      'Всё, чем вы делитесь, попадает только на сопряжённые устройства: напрямую по вашей сети и со сквозным шифрованием. Без аккаунта, без облака, без телеметрии.';

  @override
  String get settingsQuit => 'Завершить Ferret';

  @override
  String get settingsClose => 'Закрыть Ferret';

  @override
  String get settingsCloseTip =>
      'Закрывает этот экран. Ferret продолжит работать в фоне, поэтому устройства останутся на связи.';

  @override
  String get back => 'Назад';

  @override
  String get cancel => 'Отмена';

  @override
  String get menuOpen => 'Открыть Ferret';

  @override
  String get menuOpenWindow => 'Открыть окно Ferret';

  @override
  String get homeOpenWindow => 'Открыть окно Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Всегда показывать в Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Если выключено, Ferret есть в Dock, только пока открыто его окно.';

  @override
  String get menuPair => 'Добавить устройство…';

  @override
  String get menuSettings => 'Настройки…';

  @override
  String get menuQuit => 'Завершить Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Подключено: $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count устройства',
      many: '$count устройств',
      few: '$count устройства',
      one: '$count устройство',
    );
    return 'Ferret · Подключено: $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Нет подключённых устройств';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Отправка на $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Получение от $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Отправка';

  @override
  String get menubarTipReceiving => 'Ferret · Получение';

  @override
  String get menubarTipDone => 'Ferret · Готово';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device хочет подключиться';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device хочет что-то отправить вам';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запроса',
      many: '$count запросов',
      few: '$count запроса',
      one: '$count запрос',
    );
    return 'Ferret · Ждут вашего ответа: $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Приостановлено';

  @override
  String get welcomeTitle => 'Ваши устройства работают вместе';

  @override
  String get welcomePrivacy => 'Без аккаунта. Без облака. Только в вашей сети.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Последняя активность: только что';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин',
    );
    return 'Последняя активность: $_temp0 назад';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    return 'Последняя активность: $_temp0 назад';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return 'Последняя активность: $_temp0 назад';
  }

  @override
  String get resume => 'Продолжить';

  @override
  String get pause => 'Приостановить';

  @override
  String get pauseOneHour => 'Приостановить синхронизацию на 1 час';

  @override
  String get pauseUntilTomorrow => 'Приостановить синхронизацию до завтра';

  @override
  String get pauseUntilResume =>
      'Приостановить синхронизацию, пока я не продолжу';

  @override
  String get doctorTitle => 'Исправить подключение';

  @override
  String doctorIntro(String device) {
    return 'Выясняем, почему $device не подключается.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Этот Mac подключён к Wi-Fi или Ethernet',
        'windows': 'Этот компьютер подключён к Wi-Fi или Ethernet',
        'phone': 'Этот телефон подключён к Wi-Fi',
        'tablet': 'Этот планшет подключён к Wi-Fi',
        'other': 'Этот компьютер подключён к Wi-Fi или Ethernet',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Этот Mac',
        'windows': 'Этот компьютер',
        'phone': 'Этот телефон',
        'tablet': 'Этот планшет',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 не подключён к сети. Подключитесь к Wi-Fi или Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Этот Mac',
        'windows': 'Этот компьютер',
        'phone': 'Этот телефон',
        'tablet': 'Этот планшет',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 использует мобильный интернет, а Ferret нужен Wi-Fi, чтобы найти ваши устройства. Подключитесь к той же сети Wi-Fi, что и они.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Этот Mac',
        'windows': 'Этот компьютер',
        'phone': 'Этот телефон',
        'tablet': 'Этот планшет',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 использует мобильный интернет, а Ferret нужен Wi-Fi, чтобы найти $device. Подключитесь к той же сети Wi-Fi или свяжитесь с $device через свой VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Этот Mac',
        'windows': 'Этот компьютер',
        'phone': 'Этот телефон',
        'tablet': 'Этот планшет',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 использует мобильный интернет. Ferret попробует связаться с $device через ваш VPN.';
  }

  @override
  String doctorVpn(String name) {
    return 'Включён VPN ($name). Он может скрывать устройства в вашей сети Wi-Fi. Разрешите доступ к локальной сети в приложении VPN или выключите его. На рабочем компьютере обратитесь в IT-отдел.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret использует порт $port, потому что обычный порт занят. Это нормально.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'В прошлый раз $device и $_temp0 были в одной сети Wi-Fi';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'Последний раз $device видели в другой сети ($address). Подключите $device и $_temp0 к одной сети Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Проверяем связь с $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return 'Ответ от $device получен';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device не отвечает.';
  }

  @override
  String get doctorAcceptedRunning => 'Подключение…';

  @override
  String get doctorAcceptedOk => 'Подключено. Всё в порядке.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'phone': 'этого телефона',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return '$device отвечает, но больше не знает $_temp0. Возможно, на нём сбросили данные или переустановили Ferret. Подключите их заново.';
  }

  @override
  String get doctorFixTryAgain => 'Повторить';

  @override
  String get doctorFixConnectByAddress => 'Подключиться по адресу';

  @override
  String get doctorFixPairAgain => 'Подключить заново';

  @override
  String get doctorFixCopy => 'Скопировать данные для помощи';

  @override
  String get connectTitle => 'Подключение по адресу';

  @override
  String get connectBody =>
      'На другом устройстве откройте Ferret, затем «Настройки» и «Дополнительно». Введите показанный там адрес.';

  @override
  String get stayTitle => 'Не терять связь';

  @override
  String get stayBody =>
      'Android останавливает фоновые приложения, чтобы экономить заряд. Эти шаги помогут Ferret оставаться на связи. Он расходует около 1% заряда в сутки.';

  @override
  String get stayNotifications =>
      'Разрешите уведомление Ferret, чтобы Android не останавливал его.';

  @override
  String get stayNotificationsFix => 'Разрешить';

  @override
  String get stayBattery =>
      'Android может останавливать Ferret в фоне. Разрешите ему работать.';

  @override
  String get stayBatteryFix => 'Исправить';

  @override
  String get stayRestricted =>
      'Для Ferret выбрано ограничение расхода заряда, поэтому Android останавливает его, когда вы выходите из приложения.';

  @override
  String get stayRestrictedSteps =>
      'Откройте «Расход заряда приложением» и выберите «Без ограничений».';

  @override
  String get stayRestrictedFix => 'Исправить';

  @override
  String get stayStepsXiaomi =>
      'Настройки → Приложения → Все приложения → Ferret: включите «Автозапуск» и выберите для экономии заряда «Нет ограничений».';

  @override
  String get stayStepsSamsung =>
      'Настройки → Аккумулятор → Ограничения работы в фоне → Приложения, которые никогда не спят: добавьте Ferret.';

  @override
  String get stayStepsOneplus =>
      'Настройки → Приложения → Ferret → Расход заряда: включите «Разрешить фоновую активность». Затем закрепите Ferret в списке недавних приложений.';

  @override
  String get stayStepsHuawei =>
      'Настройки → Аккумулятор → Запуск приложений → Ferret: выключите «Управлять автоматически» и оставьте включёнными все три переключателя.';

  @override
  String get stayStepsOppo =>
      'Настройки → Приложения → Ferret → Расход заряда: включите «Разрешить фоновую активность» и «Разрешить автозапуск».';

  @override
  String get stayStepsVivo =>
      'Настройки → Аккумулятор → Управление фоновым энергопотреблением → Ferret: разрешите. Также включите автозапуск для Ferret.';

  @override
  String stayMaker(String maker) {
    return 'На вашем телефоне $maker есть и собственная экономия заряда. Разрешите Ferret и там.';
  }

  @override
  String get stayMakerFix => 'Открыть настройки';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count раз',
      few: '$count раза',
      one: '$count раз',
    );
    return 'Сегодня Android останавливал Ferret: $_temp0.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Запускать Ferret при перезапуске $device? Иначе он подключится, только когда вы его откроете.';
  }

  @override
  String get stayBootYes => 'Да';

  @override
  String get stayBootNotNow => 'Не сейчас';

  @override
  String get settingsBackground => 'Фоновый режим';

  @override
  String get settingsKeepRunning => 'Работать в фоне';

  @override
  String get settingsKeepRunningBody =>
      'Остаётся на связи, когда Ferret закрыт. Показывает тихое уведомление.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'планшета',
        'other': 'телефона',
      },
    );
    return 'Запускать при включении $_temp0';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить $count файла…',
      many: 'Отправить $count файлов…',
      few: 'Отправить $count файла…',
      one: 'Отправить $count файл…',
      zero: 'Отправить файлы…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Отпустите, чтобы отправить';

  @override
  String get dropTilePick => 'Отправить сюда';

  @override
  String get dropTileOffline => 'Не в сети';

  @override
  String get dropAllDevices => 'Все мои устройства';

  @override
  String get dropNobody => 'Нет устройств для отправки';

  @override
  String get dropNobodyDetail =>
      'Сначала откройте Ferret на другом устройстве.';

  @override
  String dropSendingTo(String name) {
    return 'Отправка на $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Отправлено на $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Не удалось отправить на $name';
  }

  @override
  String get dropFailedDetail => 'Файлы не отправлены. Повторите через минуту.';

  @override
  String get dropAllDevicesName => 'все мои устройства';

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
    return '$files и $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Отправить текст…';

  @override
  String get dropTitleLink => 'Открыть ссылку на…';

  @override
  String get dropKindText => 'Текст, в буфер обмена';

  @override
  String get dropKindLink => 'Ссылка, откроется там';

  @override
  String get dropTryAgain => 'Повторить';

  @override
  String get dropResume => 'Продолжить';

  @override
  String get dropClose => 'Закрыть';

  @override
  String get dropCancel => 'Отмена';

  @override
  String get dropHide => 'Скрыть';

  @override
  String dropSendTo(String name) {
    return 'Отправить на $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count устройства',
      many: '$count устройств',
      few: '$count устройства',
      one: '$count устройство',
    );
    return 'Отправить на все $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Отпустите, чтобы отправить на $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name не в сети';
  }

  @override
  String get scanTitle => 'Отсканируйте код';

  @override
  String get scanBody =>
      'Откройте Ferret на компьютере и выберите «Подключить по QR-коду». Затем наведите камеру на код.';

  @override
  String get scanButton => 'Отсканировать код на компьютере';

  @override
  String get scanButtonShort => 'Сканировать код';

  @override
  String get scanNotFerret =>
      'Это не код Ferret. Откройте Ferret на компьютере, нажмите «+», затем «Подключить по QR-коду».';

  @override
  String get scanCameraOff =>
      'Ferret не может использовать камеру. Разрешите доступ в настройках и вернитесь сюда.';

  @override
  String get offersTitle => 'Больше возможностей';

  @override
  String get offersSubtitle =>
      'Дополнения, которые можно включить. Всё необязательно.';

  @override
  String get offersNotNow => 'Не сейчас';

  @override
  String get offersNotNowTooltip =>
      'Не сейчас. «Больше возможностей» останется в настройках.';

  @override
  String get offersAllOn =>
      'Здесь всё включено. Новые дополнения появятся тут.';

  @override
  String get onboardNameLabel => 'Имя устройства';

  @override
  String get settingsRename => 'Переименовать';

  @override
  String get settingsRenameTitle => 'Имя этого устройства';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Другие учётные записи на $_temp0 тоже используют Ferret. У каждой свои устройства.';
  }

  @override
  String get thisDeviceOnlyMe => 'Только я';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Этим Mac',
        'windows': 'Этим компьютером',
        'other': 'Этим компьютером',
      },
    );
    return '$_temp0 пользуюсь только я. Предпросмотр снова включится, если вы не выключали его для устройства, а в имени пропадёт название учётной записи. Если Ferret услышит здесь другую учётную запись, устройство снова будет считаться общим.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Используется порт $port: порт $usual занят другой учётной записью.';
  }

  @override
  String get privateCoverBody => 'Откройте Ferret, чтобы посмотреть.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Скрыто на $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Показывать предпросмотр на $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Уведомления, сообщения, звонящие и скопированный текст с $device показываются на этом экране. Если выключено, Ferret лишь сообщает, что что-то пришло. Всё скрыто, пока экран заблокирован или открыта другая учётная запись.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Сначала выключено, потому что на $_temp0 Ferret используют и другие учётные записи.';
  }

  @override
  String settingsAddress(String address) {
    return 'Адрес: $address';
  }

  @override
  String get settingsAddressHint =>
      'Если другое устройство не находит это: откройте на нём «Добавить устройство», затем «Другие способы» и введите этот адрес.';

  @override
  String get deviceWhyLong => 'Почему нет подключения?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Включите точку доступа на этом телефоне и подключитесь к ней с другого устройства.',
        'other': 'Попробуйте точку доступа на телефоне.',
      },
    );
    return 'Похоже, эта сеть Wi-Fi не даёт устройствам видеть друг друга. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Исправить подключение';

  @override
  String deviceWhatWorks(String device) {
    return 'Что работает с $device';
  }

  @override
  String get deviceDetails => 'Подробности';

  @override
  String deviceForget(String device) {
    return 'Забыть $device';
  }

  @override
  String get deviceForgetShort => 'Забыть';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Забыть $device?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return '$device и $_temp0 забудут друг друга. Вы сможете подключить их снова в любой момент.';
  }

  @override
  String get doctorTryAgainPrimary => 'Повторить';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'Попробуйте так:\n1. Откройте Ferret на $device.\n2. Подключите $device и $_temp0 к одной сети Wi-Fi.\n3. Гостевые и офисные сети Wi-Fi часто не дают устройствам видеть друг друга. Попробуйте домашнюю сеть или точку доступа на телефоне.';
  }

  @override
  String get nearbyLooking => 'Ищем ваше другое устройство…';

  @override
  String get nearbyNone => 'Устройства пока не найдены.';

  @override
  String get nearbyLookAgain => 'Искать снова';

  @override
  String get nearbyPair => 'Подключить';

  @override
  String nearbyPairWith(String name) {
    return 'Подключить к $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Подключение к $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Убедитесь, что на $device показан этот код.';
  }

  @override
  String get nearbyTheyMatch => 'Совпадают';

  @override
  String nearbyTapThere(String device) {
    return 'На $device нажмите «Подключить».';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Ждём $device…';
  }

  @override
  String get nearbyTryAgain => 'Повторить';

  @override
  String nearbyNoAnswer(String device) {
    return 'Нет ответа от $device.';
  }

  @override
  String nearbyNotNow(String device) {
    return 'Ответ от $device: «Не сейчас».';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Не удалось связаться с $device. Оба устройства в одной сети Wi-Fi?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret не может искать ваши устройства';

  @override
  String get nearbyBlockedBody =>
      'Системе нужно ваше разрешение. Разрешите Ferret в разделе «Конфиденциальность и безопасность» → «Локальная сеть».';

  @override
  String get nearbyOpenSettings => 'Открыть настройки';

  @override
  String get pairCantSeeSteps =>
      '1. Откройте Ferret на другом устройстве.\n2. Подключите оба к одной сети Wi-Fi.\n3. Всё равно пусто? «Проверить мою сеть» подскажет, в чём дело.';

  @override
  String promptAlsoOne(String first) {
    return 'Вы также будете подключены к $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Вы также будете подключены к $first и $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count устройствам',
      many: '$count устройствам',
      few: '$count устройствам',
      one: '$count устройству',
    );
    return 'Вы также будете подключены к $first, $second и ещё $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Осталось $seconds секунды',
      many: 'Осталось $seconds секунд',
      few: 'Осталось $seconds секунды',
      one: 'Осталась $seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device хочет подключиться';
  }

  @override
  String get promptNoticeBody => 'Откройте Ferret, чтобы сравнить коды.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker хочет добавить $device в ваши устройства';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Оно получит те же права, что у $asker. Если выбрать «Не сейчас», оно не появится на $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Добавить';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'Добавить $device на $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Не сейчас';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'Не добавлять $device на $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'phone': 'этого телефона',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return '$asker хочет удалить $device с $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Там оно удалено со всех ваших устройств. «Оставить» сохранит его подключённым здесь.';

  @override
  String get groupRemove => 'Удалить';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'phone': 'этого телефона',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return 'Удалить $device с $_temp0';
  }

  @override
  String get groupKeep => 'Оставить';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этому Mac',
        'windows': 'этому компьютеру',
        'phone': 'этому телефону',
        'tablet': 'этому планшету',
        'other': 'этому компьютеру',
      },
    );
    return 'Оставить $device подключённым к $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Откройте Ferret, чтобы ответить.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изменения в ваших устройствах ждут ответа',
      many: '$count изменений в ваших устройствах ждут ответа',
      few: '$count изменения в ваших устройствах ждут ответа',
      one: '$count изменение в ваших устройствах ждёт ответа',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Сопряжено через $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return 'Устройство $device подключено и к другим вашим устройствам.';
  }

  @override
  String get deviceForgetEverywhere => 'Удалить со всех моих устройств';

  @override
  String get deviceForgetEverywhereShort => 'Удалить везде';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Забыть только на $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Забыть только здесь';

  @override
  String get settingsSharePairings =>
      'Подключать один раз для всех моих устройств';

  @override
  String get settingsSharePairingsBody =>
      'Подключённое здесь устройство присоединяется и к другим вашим устройствам. Когда на одном из них добавляют или удаляют устройство, Ferret здесь сначала спросит вас.';

  @override
  String get settingsAlwaysVisible => 'Всегда виден';

  @override
  String get settingsAlwaysVisibleBody =>
      'Показывать это устройство в любой сети Wi-Fi. Если выключено, оно видно только там, где уже встречалось с вашими устройствами, или пока вы добавляете новое. В других местах оно лишь слушает, а ваши устройства всё равно его находят.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'Эта сеть Wi-Fi не даёт устройствам видеть друг друга, поэтому $_temp0 не может связаться с $device. Так часто бывает в кафе, отелях и гостевых сетях. Подключите оба к домашней сети Wi-Fi или к точке доступа на телефоне.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret не слышит других устройств в этой сети. Если другое устройство в той же сети Wi-Fi, возможно, сеть не даёт устройствам видеть друг друга, как это часто бывает в кафе, отелях и гостевых сетях. Подключите оба к точке доступа на телефоне или к домашней сети.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'На $_temp0 всё в порядке. Откройте Ferret на $device.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Проверяем сеть на $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'На $_temp0 всё в порядке. Откройте Ferret на другом устройстве, подключённом к той же сети Wi-Fi.';
  }

  @override
  String get connectAction => 'Попробовать этот адрес';

  @override
  String get settingsGroupClipboard => 'Буфер обмена';

  @override
  String get settingsGroupFiles => 'Файлы';

  @override
  String get settingsGroupContinue => 'Продолжение и медиа';

  @override
  String get settingsGroupFromPhone => 'С телефона';

  @override
  String get settingsGroupToComputer => 'На компьютер';

  @override
  String get settingsGroupControl => 'Управление';

  @override
  String get settingsGroupOtherApps => 'Другие приложения';

  @override
  String get settingsOn => 'Вкл.';

  @override
  String get settingsOff => 'Выкл.';

  @override
  String settingsCountOn(int on, int total) {
    return 'Включено: $on из $total';
  }

  @override
  String settingsNamedOn(String names) {
    return 'Включено: $names';
  }

  @override
  String get settingsNeedsAttention => 'Нужно внимание';

  @override
  String get settingsAdvanced => 'Дополнительно';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Как в системе';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Меню, значок в строке меню и уведомления сменят язык при следующем запуске Ferret.',
        'other': 'Меню, значок в области уведомлений и уведомления сменят язык при следующем запуске Ferret.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'О программе · Конфиденциальность';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Свободное ПО под лицензией GPL-3.0. Протокол тоже открыт, под лицензией MIT.';

  @override
  String get settingsSponsor => 'Поддержать Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret бесплатный. Если он экономит ваше время, можете поддержать его разработку на GitHub.';

  @override
  String get settingsDeviceIdLabel => 'ID устройства';

  @override
  String get settingsAddressLabel => 'Адрес';

  @override
  String get settingsCheckNetwork => 'Проверить мою сеть';

  @override
  String get settingsNothingHere =>
      'Пока нечего настраивать. Сначала подключите устройство.';

  @override
  String get settingsShortcutTitle => 'Открывать Ferret из любого места';

  @override
  String get settingsClipsShortcutTitle => 'Недавние фрагменты из любого места';

  @override
  String get settingsClipsShortcutBody =>
      'Нажмите эти клавиши в любом приложении, чтобы увидеть последнее скопированное на любом устройстве.';

  @override
  String get settingsShortcutBody =>
      'Нажмите эти клавиши в любом приложении, чтобы открыть или закрыть меню Ferret.';

  @override
  String get settingsShortcutOff => 'Выкл.';

  @override
  String get settingsShortcutChange => 'Изменить';

  @override
  String get settingsShortcutTurnOff => 'Выключить';

  @override
  String get settingsShortcutTurnOn => 'Включить';

  @override
  String get settingsShortcutRecording =>
      'Нажмите новые клавиши. Esc — отмена.';

  @override
  String get settingsShortcutTaken =>
      'Это сочетание клавиш не подошло. Попробуйте другое.';

  @override
  String deviceMay(String device) {
    return '$device может';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Что может $device';
  }

  @override
  String get deviceMayChange => 'Изменить';

  @override
  String get deviceHow => 'Как?';

  @override
  String get deviceFix => 'Исправить';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action: $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Сопряжено: $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Пока нечего показывать. Не закрывайте Ferret на $device.';
  }

  @override
  String get addDontSee => 'Не видите его?';

  @override
  String addShowsAs(String name) {
    return 'Отображается как $name';
  }

  @override
  String get qrScanEnough =>
      'Достаточно отсканировать код в Ferret или камерой телефона. Сравнивать коды не нужно.';

  @override
  String get qrWaiting => 'Ждём ваш телефон…';

  @override
  String get otherShowQr => 'Показать QR-код';

  @override
  String get otherLinkTitle => 'По ссылке';

  @override
  String get otherLinkBody =>
      'Скопируйте ссылку этого устройства и откройте её на другом или вставьте сюда ссылку с другого.';

  @override
  String get otherAddressTitle => 'По адресу';

  @override
  String get otherAddressBody =>
      'Для сетей, где устройства не видят друг друга. Адрес указан в настройках Ferret, в разделе «Дополнительно», на другом устройстве.';

  @override
  String get otherPairLink => 'Подключить по ссылке';

  @override
  String get otherPairAddress => 'Подключить по адресу';

  @override
  String get homeMore => 'Ещё';

  @override
  String get homeStatusPaused => 'Приостановлено';

  @override
  String deviceAttention(String feature) {
    return 'Подключено · $feature: нужно внимание';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
    );
    return 'Не в сети: $_temp0';
  }

  @override
  String get devicesShow => 'Показать';

  @override
  String get devicesPin => 'Закрепить сверху';

  @override
  String get devicesUnpin => 'Открепить';

  @override
  String get devicePinned => 'Закреплено';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
    );
    return 'Не появлялись в сети 30 дней: $_temp0';
  }

  @override
  String get devicesStaleReview => 'Удалить…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'phone': 'этого телефона',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return 'Удалить $names с $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Не появлялись в сети 30 дней. На других ваших устройствах они останутся, и вы сможете подключить их снова в любой момент.';

  @override
  String get devicesStaleRemove => 'Удалить';

  @override
  String get deviceRename => 'Переименовать…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Имя на $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Это имя используется только на $_temp0. У $device остаётся своё.';
  }

  @override
  String get deviceRenameSave => 'Сохранить';

  @override
  String get deviceRenameReset => 'Использовать собственное имя';

  @override
  String deviceSameName(String name) {
    return 'Другое ваше устройство тоже называется $name. Дайте этому имя, которое легко узнать.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Называет себя $name';
  }

  @override
  String get activityFilterAll => 'Все';

  @override
  String get sidebarFind => 'Найти устройство';

  @override
  String sidebarNoMatch(String query) {
    return 'Нет устройства «$query»';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
    );
    return 'Не в сети: $_temp0';
  }

  @override
  String get emptyBody =>
      'Установите Ferret и на другом устройстве и откройте его. Оно появится здесь, когда оба будут в одной сети Wi-Fi.';

  @override
  String get emptyBodyIphone =>
      'Установите Ferret и на компьютере и откройте его. Он появится здесь, когда оба устройства будут в одной сети Wi-Fi.';

  @override
  String get emptyCantSee => 'Не появляется?';

  @override
  String get emptyGetForComputer => 'Скачать Ferret для компьютера';

  @override
  String get welcomeNearbyBody =>
      'Нажмите «Подключить» рядом с другим устройством. Это нужно сделать один раз.';

  @override
  String get nearbyNotTheOne =>
      'Нет нужного? Откройте Ferret на другом устройстве.';

  @override
  String get activityTitle => 'Активность';

  @override
  String get activitySeeAll => 'Показать все';

  @override
  String get activityDismiss => 'Закрыть';

  @override
  String get activityQuickLook => 'Быстрый просмотр';

  @override
  String get needsYouTitle => 'Нужно ваше решение';

  @override
  String get activityEmpty =>
      'Пока ничего. Скопируйте что-нибудь или отправьте файл.';

  @override
  String get activityNow => 'сейчас';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ч',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дн.',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Перетащите файлы на устройство, чтобы отправить';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Не закрывайте Ferret, чтобы синхронизация работала. Иначе $_temp0 её приостановит.';
  }

  @override
  String get footerNobody =>
      'Сейчас нет подключения. Откройте Ferret на другом устройстве, подключённом к той же сети Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'Приостановлено до $time';
  }

  @override
  String get footerPaused => 'Приостановлено, пока вы не продолжите';

  @override
  String tipCopyHere(String device) {
    return 'Попробуйте: скопируйте что-нибудь здесь и вставьте на $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Попробуйте: скопируйте что-нибудь на $device и вставьте здесь.';
  }

  @override
  String get tipDone => 'Вот и всё.';

  @override
  String get tipDrag =>
      'Перетащите файлы на значок Ferret в строке меню, чтобы отправить их.';

  @override
  String get tipDismiss => 'Понятно';

  @override
  String get tipPaste =>
      'Надоел вопрос о вставке? Настройки → Ferret → Вставка из других приложений → Разрешить';

  @override
  String get tipPasteOpen => 'Открыть настройки';

  @override
  String get doctorFirewall =>
      'Брандмауэр Windows может блокировать Ferret.\n1. Нажмите «Разрешить через брандмауэр», затем «Да», когда Windows спросит.\n2. Повторите попытку.\nИли нажмите «Открыть брандмауэр Windows», затем «Изменить параметры» и отметьте Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Открыть брандмауэр Windows';

  @override
  String get sidebarHide => 'Скрыть боковое меню';

  @override
  String get sidebarShow => 'Показать боковое меню';

  @override
  String get activityPaneHide => 'Скрыть активность';

  @override
  String get activityPaneShow => 'Показать активность';

  @override
  String get sectionOverview => 'Обзор';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Файл';

  @override
  String get menuView => 'Вид';

  @override
  String get menuDevice => 'Устройство';

  @override
  String get menuWindow => 'Окно';

  @override
  String get menuSendFiles => 'Отправить файлы…';

  @override
  String get menuSendClipboard => 'Отправить буфер обмена';

  @override
  String get menuTakePhoto => 'Сделать фото';

  @override
  String menuTakePhotoWith(String device) {
    return 'Сделать фото на $device';
  }

  @override
  String get menuCloseWindow => 'Закрыть окно';

  @override
  String get menuShowSidebar => 'Показать боковое меню';

  @override
  String get menuHideSidebar => 'Скрыть боковое меню';

  @override
  String get menuBack => 'Назад';

  @override
  String get menuNextDevice => 'Следующее устройство';

  @override
  String get menuPreviousDevice => 'Предыдущее устройство';

  @override
  String get menuFixConnection => 'Исправить подключение…';

  @override
  String get activityPaneNow => 'Сейчас';

  @override
  String activityPaneRecent(String device) {
    return 'Недавнее с $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Здесь появится то, что вы отправляете и получаете с $device.';
  }

  @override
  String get menuShowActivityPane => 'Показать панель активности';

  @override
  String get menuHideActivityPane => 'Скрыть панель активности';

  @override
  String get menuForgetDevice => 'Забыть это устройство…';

  @override
  String get activityOpen => 'Открыть';

  @override
  String sectionOffline(String device, String time) {
    return '$device не в сети. Обновлено: $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device не в сети. Показано то, что было здесь в последний раз.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return 'Включён $firewall: он блокирует Ferret, пока вы его не пропустите.\n1. Нажмите «Скопировать команду».\n2. Вставьте её в терминал и введите пароль.\n3. Повторите попытку.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Скопировать команду';

  @override
  String get doctorFirewallAllowed =>
      'Брандмауэр Windows пропускает Ferret в частных сетях. Всё равно не видно? Убедитесь, что для этой сети выбран профиль «Частная сеть»: Параметры → Сеть и Интернет → ваша сеть Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Разрешить через брандмауэр';

  @override
  String get traySendClipboard => 'Отправить буфер обмена на мои устройства';

  @override
  String get trayStillRunningTitle => 'Ferret всё ещё работает';

  @override
  String get trayStillRunningBody =>
      'Он в области уведомлений, рядом с часами. Завершить его можно из его меню.';

  @override
  String get noticeChannelTransfers => 'Передача файлов';

  @override
  String get noticeChannelIncoming => 'От ваших устройств';

  @override
  String get noticeChannelSuggestions => 'Предложения продолжить';

  @override
  String get noticeChannelFind => 'Поиск';

  @override
  String get noticeChannelProblems => 'Проблемы с подключением';

  @override
  String get settingsStartAtLoginDenied =>
      'Рабочий стол отказал. Разрешите Ferret работать в фоне в системных настройках и включите это снова.';

  @override
  String get settingsStartAtLogin => 'Запускать Ferret при входе';

  @override
  String get settingsStartAtLoginNoTray =>
      'При входе откроется окно Ferret, потому что на этом рабочем столе нет области уведомлений. Устройства подключатся заранее.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Ferret запустится в строке меню, и устройства подключатся заранее.',
        'other': 'Ferret запустится в области уведомлений, и устройства подключатся заранее.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Справка';

  @override
  String get menuKeyboardShortcuts => 'Сочетания клавиш';

  @override
  String get menuCheckNetwork => 'Проверить мою сеть…';

  @override
  String get menuSponsor => 'Поддержать Ferret…';

  @override
  String get shortcutsTitle => 'Сочетания клавиш';

  @override
  String get shortcutSections => 'Разделы выбранного устройства';

  @override
  String get shortcutSidebar => 'Показать или скрыть список устройств';

  @override
  String get shortcutActivityPane => 'Показать или скрыть панель активности';

  @override
  String get shortcutsInWindow => 'В окне';

  @override
  String get shortcutsAnyApp => 'Из любого приложения';

  @override
  String get shortcutRecentClips => 'Недавние фрагменты';

  @override
  String accessTitle(String device) {
    return 'Что может использовать $device';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этому Mac',
        'windows': 'этому компьютеру',
        'phone': 'этому телефону',
        'tablet': 'этому планшету',
        'other': 'этому компьютеру',
      },
    );
    return '$device получает доступ к $_temp0 только через то, что здесь включено, напрямую по вашей сети. Выключите что-то, и доступ сразу пропадёт на обоих устройствах.';
  }

  @override
  String accessOffline(String device) {
    return '$device не в сети. Ваши изменения применятся до того, как устройство снова сможет что-либо использовать.';
  }

  @override
  String get accessSummaryAll => 'Всё включено';

  @override
  String get accessSummaryNone => 'Всё выключено';

  @override
  String accessSummarySome(int off, int total) {
    return 'Выключено: $off из $total';
  }

  @override
  String get accessTurnAllOff => 'Выключить всё';

  @override
  String get accessTurnAllOn => 'Включить всё обратно';

  @override
  String accessForgetHint(String device) {
    return 'Если выключить всё, $device останется подключённым. Чтобы он совсем не подключался, забудьте его внизу страницы устройства.';
  }

  @override
  String get accessClipboard => 'Что вы копируете, в обе стороны';

  @override
  String get accessDrop =>
      'Файлы и ссылки, которые вы отправляете, в обе стороны';

  @override
  String get accessNotifications =>
      'Уведомления телефона, а также ответы и действия, которые вы отправляете обратно';

  @override
  String get accessMessages =>
      'Сообщения и имена контактов на телефоне, а также сообщения, которые вы отправляете с компьютера';

  @override
  String get accessCalls =>
      'Кто звонит, недавние звонки, ответы на звонки и звонки с компьютера';

  @override
  String get accessHandoff =>
      'Страница или то, чем вы занимались, чтобы продолжить на другом устройстве';

  @override
  String get accessMedia =>
      'Что сейчас играет, а также воспроизведение, пауза и переключение с другого устройства';

  @override
  String get accessMirroring =>
      'Показ экрана телефона, каждый раз только после согласия телефона';

  @override
  String get accessRemoteInput =>
      'Управление указателем и ввод текста, только после вашего разрешения';

  @override
  String get accessFind => 'Звуковой сигнал на устройстве, чтобы его найти';

  @override
  String get accessActions =>
      'Сон, перезапуск, выключение, громкость и ваши действия, каждое только после вашего разрешения';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return '$device управляет $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device видит этот экран';
  }

  @override
  String get deviceUpdateThere => 'Нужна более новая версия Ferret';

  @override
  String get deviceUpdateHere => 'Обновите Ferret здесь, чтобы подключиться';

  @override
  String updateThereTitle(String name) {
    return 'Обновите Ferret на $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'На $name старая версия Ferret ($version), с которой $_temp0 больше не может работать. Обновите её там, где вы её устанавливали, и один раз откройте. Устройства снова подключатся сами.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'phone': 'этом телефоне',
        'tablet': 'этом планшете',
        'other': 'этом компьютере',
      },
    );
    return 'Обновите Ferret на $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'phone': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return 'На $name более новая версия Ferret, с которой $_temp0 пока не может работать. Обновите Ferret здесь, и устройства снова подключатся сами.';
  }

  @override
  String get updateGet => 'Получить обновление';

  @override
  String replaceTitle(String name) {
    return 'Это ваше новое устройство $name?';
  }

  @override
  String replaceBody(String old) {
    return 'Устройство $old с тех пор не появлялось в сети. Если заменить его, оно пропадёт со всех ваших устройств, а это сохранит имя, закрепление и разрешения.';
  }

  @override
  String get replaceAction => 'Заменить старое';

  @override
  String get replaceKeepBoth => 'Оставить оба';

  @override
  String whatsNewLine(String version) {
    return 'Обновлено до Ferret $version';
  }

  @override
  String get whatsNewAction => 'Что нового';

  @override
  String get settingsTipsAgain => 'Показать подсказки снова';

  @override
  String get settingsTipsAgainDetail =>
      'Короткие подсказки вверху Ferret, например как копировать между устройствами.';

  @override
  String get settingsTipsAgainDone => 'Подсказки вернулись, по одной.';

  @override
  String get settingsPrivacyPerDevice =>
      'Чтобы выбрать, что может использовать одно устройство, откройте его и найдите раздел «Что оно может использовать».';

  @override
  String get deviceAway => 'Подключено · заблокировано';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'phone': 'этого телефона',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return 'Нет общей сети Wi-Fi? Включите точку доступа на $phone и подключитесь к ней с $_temp0. Ferret работает через неё, а то, что передаётся между устройствами, не расходует мобильный интернет.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'phone': 'другого устройства',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return 'Нет общей сети Wi-Fi? Включите точку доступа на телефоне и подключитесь к ней с $_temp0. Ferret работает через неё, а то, что передаётся между устройствами, не расходует мобильный интернет.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Нет общей сети Wi-Fi? Включите точку доступа на этом телефоне и подключитесь к ней с $device. Ferret работает через неё, а то, что передаётся между устройствами, не расходует мобильный интернет.';
  }

  @override
  String webcamRow(String device) {
    return 'Использовать $device как веб-камеру';
  }

  @override
  String webcamTitle(String device) {
    return '$device как веб-камера';
  }

  @override
  String get webcamIntro =>
      'Многие телефоны Android с Android 14 и новее сами могут работать как USB-веб-камера. Без приложений и драйверов.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этому Mac',
        'windows': 'этому компьютеру',
        'phone': 'этому телефону',
        'tablet': 'этому планшету',
        'other': 'этому компьютеру',
      },
    );
    return '1. Подключите $device к $_temp0 кабелем USB.\n2. На $device потяните шторку вниз и нажмите уведомление о USB.\n3. Выберите «Веб-камера».\n4. В приложении для видеосвязи выберите телефон в качестве камеры.';
  }

  @override
  String webcamMissing(String device) {
    return 'Нет пункта «Веб-камера»? На $device его пока нет. Он есть на телефонах Pixel начиная с Pixel 6.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Нет кабеля? Действие «Использовать камеру $device» передаёт видео по Wi-Fi в окно Ferret. Пока видеоприложения не могут выбрать её оттуда.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Заряд: $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Заряд: $percent, идёт зарядка';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device: заряд $percent%';
  }

  @override
  String get lowBatteryBody => 'Поставьте на зарядку, чтобы не пропала связь.';

  @override
  String get settingsLowBattery => 'Уведомление о низком заряде';

  @override
  String get settingsLowBatteryBody =>
      'Сообщает один раз, когда заряд одного из ваших устройств падает до 15%.';

  @override
  String get vpnRow => 'Доступ вне дома';

  @override
  String vpnTitle(String device) {
    return 'Доступ к $device вне дома';
  }

  @override
  String vpnIntro(String device) {
    return 'Нет общей сети Wi-Fi? Если $device и это устройство подключены к вашему собственному VPN, например Tailscale, ZeroTier или WireGuard, Ferret сможет связаться с ним через VPN. Без аккаунта Ferret и без сервера Ferret: VPN ваш.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Также связываться с $device через VPN';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret всегда сначала пробует локальную сеть. Если выключено, он никогда из неё не выходит.';

  @override
  String get vpnReachAt => 'Адрес для связи';

  @override
  String get vpnReachAtHint => '100.101.102.103 или pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Сохранить адрес';

  @override
  String vpnAddresses(String device, String addresses) {
    return 'Адреса VPN устройства $device: $addresses. Адрес выше указывать необязательно.';
  }

  @override
  String vpnNoAddresses(String device) {
    return 'Адреса VPN устройства $device пока неизвестны. Они появятся при следующем подключении, если оно в VPN. Или введите адрес выше.';
  }

  @override
  String get vpnData =>
      'Вне Wi-Fi то, что идёт через VPN, расходует мобильный интернет на каждом конце, где он используется. Больше всего его расходует показ экрана. Если оба устройства в мобильной сети, VPN может передавать данные через ретранслятор: они по-прежнему зашифрованы, просто медленнее. Когда вы снова окажетесь в одной сети Wi-Fi, Ferret переключится на неё сам.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Передано через VPN с момента подключения: $megabytes МБ';
  }

  @override
  String get vpnSlow => 'Большие файлы могут передаваться дольше, чем дома.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'phone': 'этого телефона',
        'tablet': 'этого планшета',
        'other': 'этого компьютера',
      },
    );
    return 'Это запрашивает у $device его адреса VPN. Собственные адреса $_temp0 получают только устройства, у которых включён этот переключатель.';
  }

  @override
  String get deviceReachedOverVpn => 'Подключено через VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret также пробует связаться с $device через ваш VPN. Убедитесь, что VPN включён на обоих устройствах.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Вы не дома? Если $device тоже в вашем VPN, Ferret сможет связаться с ним там.';
  }

  @override
  String get doctorFixReachOverVpn => 'Подключиться через VPN';

  @override
  String get iconDropChoose => 'Выберите устройство';

  @override
  String get iconDropShelf => 'Положить на полку';

  @override
  String get iconDropKept => 'На полке';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправка $count файла на $name',
      many: 'Отправка $count файлов на $name',
      few: 'Отправка $count файлов на $name',
      one: 'Отправка $count файла на $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Отменить';

  @override
  String get localNetworkTitle => 'Поиск устройств';

  @override
  String get localNetworkBody =>
      'Ferret находит ваши устройства в этой сети Wi-Fi и связывается с ними. Android спрашивает разрешение у каждого приложения, поэтому Ferret нужно ваше согласие. Ничего не покидает вашу сеть.';

  @override
  String get localNetworkAllow => 'Разрешить';

  @override
  String get localNetworkAllowTooltip =>
      'Разрешить Ferret связываться с вашими устройствами в этой сети Wi-Fi';

  @override
  String get localNetworkBlocked =>
      'Android больше не будет спрашивать. В настройках откройте «Разрешения», затем «Устройства поблизости» и выберите «Разрешить».';

  @override
  String get localNetworkOpenSettings => 'Открыть настройки';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Открыть страницу Ferret в настройках Android';

  @override
  String get doctorLocalNetwork =>
      'Ferret пока не разрешён доступ к этой сети Wi-Fi, поэтому он не может находить ваши устройства и связываться с ними. Android спрашивает разрешение у каждого приложения.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret не разрешён доступ к этой сети Wi-Fi, и Android больше не будет спрашивать. В настройках откройте «Разрешения», затем «Устройства поблизости» и выберите «Разрешить».';

  @override
  String get doctorLocalNetworkMac =>
      'macOS блокирует Ferret в локальной сети, поэтому он не может находить ваши устройства и связываться с ними. Откройте «Системные настройки», затем «Конфиденциальность и безопасность», затем «Локальная сеть» и включите Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Разрешить в этой сети Wi-Fi';

  @override
  String get localNetworkAskTitle => 'Поиск устройств в этой сети Wi-Fi';

  @override
  String get localNetworkAskBody =>
      'Ferret ищет ваши устройства в этой сети Wi-Fi. iOS спросит об этом один раз.';

  @override
  String get localNetworkAskDetail =>
      'Ничего не покидает вашу сеть, и Ferret ищет, только пока открыт.';

  @override
  String get localNetworkAskContinue => 'Продолжить';

  @override
  String get localNetworkAskNotNow => 'Не сейчас';

  @override
  String get localNetworkDeniedTitle => 'Для Ferret выключена «Локальная сеть»';

  @override
  String get localNetworkDeniedBody =>
      'Поэтому Ferret не может находить ваши устройства и связываться с ними. В настройках откройте Ferret и включите «Локальная сеть».';

  @override
  String get doctorLocalNetworkIphone =>
      'Для Ferret выключена «Локальная сеть», поэтому он не может находить ваши устройства и связываться с ними. В настройках откройте Ferret и включите «Локальная сеть».';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Ваш VPN ($name) пропускает через себя весь трафик, даже предназначенный для $device прямо здесь, поэтому Ferret не может с ним связаться. В приложении VPN разрешите доступ к локальной сети (часто это «Разрешить доступ к локальной сети»). На рабочем компьютере попросите об этом IT-отдел.';
  }

  @override
  String get doctorFirewallRefused =>
      'Не удалось добавить правила брандмауэра Windows. Для этого нужны права администратора. На рабочем компьютере попросите IT-отдел разрешить Ferret в частных сетях: TCP 47640 и 47642–47649, UDP 47641 и 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows считает эту сеть общедоступной и скрывает этот компьютер от ваших устройств. В кафе это хорошо. Дома или на работе:\n1. Нажмите «Открыть параметры сети», затем «Свойства».\n2. Выберите «Частная сеть».\n3. Повторите попытку.';

  @override
  String get doctorFirewallBlocked =>
      'Правило брандмауэра Windows блокирует Ferret. Windows добавляет его, когда в ответ на вопрос о доступе к сети нажимают «Отмена».\n1. Нажмите «Разрешить через брандмауэр», затем «Да», когда Windows спросит.\n2. Повторите попытку.';

  @override
  String get doctorFixOpenNetworkSettings => 'Открыть параметры сети';

  @override
  String get bootStarting => 'Запуск Ferret…';

  @override
  String get bootFailedTitle => 'Ferret не удалось запустить';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'linux': 'этот компьютер',
        'other': 'это устройство',
      },
    );
    return 'Что-то пошло не так при подготовке. Повторите попытку. Если не помогает, перезагрузите $_temp0.';
  }

  @override
  String get bootRetry => 'Повторить';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Этот Mac',
        'windows': 'Этот компьютер',
        'phone': 'Этот телефон',
        'tablet': 'Этот планшет',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 — теперь новое устройство';
  }

  @override
  String movedBody(String names) {
    return 'Ferret перенесли с другого компьютера. Чтобы устройства не путались, подключите их заново: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Старого уже нет? Тогда каждое устройство предложит «Заменить старое» и сохранит настройки.';

  @override
  String get movedDismiss => 'Понятно';

  @override
  String get doctorWsl =>
      'Ferret работает внутри WSL. Сеть WSL не даёт вашим устройствам найти друг друга, даже когда всё остальное в порядке. Подключайтесь с другого устройства или включите зеркальный сетевой режим в WSL.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Подключено · $feature: $reason';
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
        'mac': 'Этот Mac',
        'windows': 'Этот компьютер',
        'phone': 'Этот телефон',
        'tablet': 'Этот планшет',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 тоже называется $name. Переименуйте его, чтобы их различать.';
  }

  @override
  String get activityClear => 'Очистить';

  @override
  String get activityUndo => 'Отменить';

  @override
  String get activityClearHint =>
      'Убирает всё, что уже закончилось. Идущие звонки и передачи остаются.';

  @override
  String get settingsActivityShow => 'Показывать активность';

  @override
  String get settingsActivityShowBody =>
      'Что недавно происходило с вашими устройствами, под ними. Если выключить, видно только то, что идёт сейчас, например передача.';

  @override
  String get lockTitle => 'Ferret заблокирован';

  @override
  String get lockBody => 'Введите PIN-код Ferret.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Чтобы разблокировать, откройте Ferret из строки меню.',
        'other':
            'Чтобы разблокировать, откройте Ferret из области уведомлений.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN-код';

  @override
  String get lockKeypadDelete => 'Удалить';

  @override
  String get lockUnlock => 'Разблокировать';

  @override
  String get lockUnlocking => 'Разблокировка…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Неверный PIN-код. Осталось $count попытки, затем придётся подождать.',
      many:
          'Неверный PIN-код. Осталось $count попыток, затем придётся подождать.',
      few:
          'Неверный PIN-код. Осталось $count попытки, затем придётся подождать.',
      one:
          'Неверный PIN-код. Осталась $count попытка, затем придётся подождать.',
      zero: 'Неверный PIN-код.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Слишком много попыток. Повторите через $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Слишком много попыток. Повторите через $seconds секунды.',
      many: 'Слишком много попыток. Повторите через $seconds секунд.',
      few: 'Слишком много попыток. Повторите через $seconds секунды.',
      one: 'Слишком много попыток. Повторите через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Слишком много попыток. Повторите через $minutes минуты.',
      many: 'Слишком много попыток. Повторите через $minutes минут.',
      few: 'Слишком много попыток. Повторите через $minutes минуты.',
      one: 'Слишком много попыток. Повторите через $minutes минуту.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Заблокировать сейчас';

  @override
  String get menuUnlock => 'Разблокировать Ferret';

  @override
  String get lockedNoticeTitle => 'Что-то новое';

  @override
  String get lockedNoticeBody => 'Разблокируйте Ferret, чтобы посмотреть.';

  @override
  String get appLockSection => 'Конфиденциальность';

  @override
  String get appLockTitle => 'Блокировать Ferret PIN-кодом';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'с вашим телефоном в руках',
        'iOS': 'с вашим устройством в руках',
        'other': 'за вашим столом',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Можно отправить только буфер обмена самого телефона.',
        'iOS': ' Можно отправить только буфер обмена самого устройства.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'блокировкой экрана телефона',
        'iOS': 'код-паролем',
        'macOS': 'паролем от Mac',
        'windows': 'входом в Windows',
        'other': 'паролем от компьютера',
      },
    );
    return 'Ferret запрашивает свой PIN-код при запуске и каждый раз после блокировки, чтобы никто $_temp0 не мог ничего прочитать или отправить.$_temp1 Он не связан с $_temp2.';
  }

  @override
  String get appLockChange => 'Изменить PIN-код';

  @override
  String get appLockPinSaved => 'PIN-код сохранён';

  @override
  String get appLockPinChanged => 'PIN-код изменён';

  @override
  String get appLockHidden => 'Блокировать при скрытии';

  @override
  String get appLockHiddenTooltip =>
      'Как долго Ferret может оставаться скрытым до блокировки';

  @override
  String get appLockNever => 'Никогда';

  @override
  String get appLockRightAway => 'Сразу';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Придумайте PIN-код';

  @override
  String get pinChooseBody => 'От 4 до 6 цифр, только для Ferret.';

  @override
  String get pinAgainTitle => 'Введите PIN-код ещё раз';

  @override
  String get pinMismatch => 'PIN-коды не совпали. Придумайте его ещё раз.';

  @override
  String get pinFormat => 'Используйте от 4 до 6 цифр.';

  @override
  String get pinCurrentTitle => 'Введите текущий PIN-код';

  @override
  String get pinNewTitle => 'Придумайте новый PIN-код';

  @override
  String get pinOffTitle => 'Введите PIN-код, чтобы отключить блокировку';

  @override
  String get pinNext => 'Далее';

  @override
  String get pinSave => 'Сохранить';

  @override
  String get pinSaveFailed =>
      'Не удалось сохранить PIN-код. Повторите попытку.';

  @override
  String get lockForgot => 'Забыли PIN-код?';

  @override
  String get lockBroken =>
      'Не удаётся прочитать PIN-код Ferret. Нажмите «Забыли PIN-код?», чтобы начать заново.';

  @override
  String get lockStoreUnavailable =>
      'Ferret сейчас не может прочитать ваш PIN-код.';

  @override
  String get lockTryAgain => 'Повторить';

  @override
  String get lockStoreError =>
      'Не удалось проверить PIN-код. Повторите попытку.';

  @override
  String get forgotStartOverFailed =>
      'Не удалось начать заново. Повторите попытку.';

  @override
  String get forgotTitle => 'Забыть все устройства и начать заново';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'этом телефоне',
        'iOS': 'этом устройстве',
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Нет рядом телефона или планшета? Начните заново. Ferret забудет все устройства и удалит сообщения, уведомления, историю буфера обмена, «Активность» и полку на $_temp0. Имя и настройки сохранятся. Затем снова подключите свои устройства.';
  }

  @override
  String get forgotAction => 'Начать заново';

  @override
  String get forgotStarting => 'Начинаем заново…';

  @override
  String get forgotConfirmTitle => 'Забыть все устройства?';

  @override
  String get forgotConfirmBody =>
      'Все устройства будут отвязаны, а сообщения, уведомления, история буфера обмена, «Активность» и полка здесь — удалены. Это нельзя отменить.';

  @override
  String get forgotPageTitle => 'Забыли PIN-код?';

  @override
  String get resetApproveBody =>
      'Подтвердите на телефоне или планшете, и PIN-код здесь будет снят. Ваши устройства и всё, что хранит Ferret, останутся.';

  @override
  String get forgotNoApprover =>
      'Откройте Ferret на связанном телефоне или планшете и подтвердите там.';

  @override
  String resetApproveOn(String device) {
    return 'Подтвердить на $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Проверьте $device и нажмите «Подтвердить».';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Истекает через $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device отклоняет запрос.';
  }

  @override
  String resetExpired(String device) {
    return 'Ответ от $device не пришёл вовремя.';
  }

  @override
  String resetUnreachable(String device) {
    return 'Нет подключения к $device.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Повторите через $time.';
  }

  @override
  String get resetChooseBody =>
      'Ferret разблокирован. Придумайте новый PIN-код или отмените, чтобы оставить блокировку выключенной.';

  @override
  String get resetLockOff =>
      'Блокировка выключена с тех пор, как PIN-код был сброшен. Включите её снова в Настройках.';

  @override
  String resetAskTitle(String device) {
    return 'Сбросить PIN-код Ferret на устройстве $device?';
  }

  @override
  String get resetAskBody =>
      'Там говорят, что забыли PIN-код Ferret. Подтверждайте, только если это вы.';

  @override
  String get resetApprove => 'Подтвердить';

  @override
  String get resetDecline => 'Отклонить';

  @override
  String resetNoticeTitle(String device) {
    return '$device просит сбросить PIN-код Ferret';
  }

  @override
  String get resetNoticeBody => 'Откройте Ferret, чтобы ответить.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret на устройстве $device разблокирован';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'лица или отпечатка пальца',
      },
    );
    return 'Разблокировать с помощью $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'PIN-код тоже всегда подходит. После запуска Ferret сначала один раз попросит PIN-код.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'лицо или отпечаток пальца',
      },
    );
    return 'Использовать $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'лицо или отпечаток пальца',
      },
    );
    return 'Введите PIN-код один раз, и вы снова сможете использовать $_temp0.';
  }

  @override
  String get biometricReason => 'Разблокировать Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Подтвердите разблокировку Ferret на устройстве $device';
  }

  @override
  String get resetPinTitle =>
      'Введите PIN-код Ferret этого устройства, чтобы подтвердить';

  @override
  String get resetCannotTitle => 'Сначала настройте блокировку';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'планшете',
        'other': 'телефоне',
      },
    );
    return 'Чтобы подтверждать, на этом $_temp0 нужен PIN-код Ferret или собственная блокировка экрана. Так подтвердить сможете только вы.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return 'Устройство $device слишком часто просило сбросить PIN-код Ferret. Его запросы на время отложены.';
  }

  @override
  String get appLockHelloPin => 'PIN-код Windows Hello тоже подходит.';
}
