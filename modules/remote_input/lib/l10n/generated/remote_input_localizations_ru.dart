// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class RemoteInputLocalizationsRu extends RemoteInputLocalizations {
  RemoteInputLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Управление';

  @override
  String get useAsTouchpad => 'Управление';

  @override
  String get back => 'Назад';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Разрешить $device управлять $_temp0?';
  }

  @override
  String consentBody(String device) {
    return '$device может двигать указатель, нажимать и печатать здесь, пока вы его не остановите. Вы будете видеть это всё время.';
  }

  @override
  String get allowOnce => 'Разрешить один раз';

  @override
  String get allowAlways => 'Всегда разрешать';

  @override
  String get dontAllow => 'Запретить';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'С $time. Можно двигать указатель и печатать.';
  }

  @override
  String get stop => 'Остановить управление';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return '$device управляет $_temp0';
  }

  @override
  String get activityStop => 'Остановить';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Управление $_temp0 с $device';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин',
      one: '1 мин',
      zero: 'Менее минуты',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Нажмите «Остановить управление», чтобы забрать $_temp0 обратно.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return '$device пока не может управлять $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Разрешите Ferret в настройках универсального доступа, затем повторите попытку на $device.';
  }

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get dismiss => 'Закрыть';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин',
      one: '1 мин',
      zero: 'менее минуты',
    );
    return 'Управление $_temp0 с $device: $_temp1, $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Разрешить моим устройствам управлять $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Телефон становится его тачпадом и клавиатурой, а другой компьютер одалживает свои. Каждое устройство сначала спросит вас.';

  @override
  String get statusReadyQuartz =>
      'Включено. Использует «Универсальный доступ».';

  @override
  String get statusReadySendInput =>
      'Включено. Приложениями, запущенными от имени администратора, управлять нельзя.';

  @override
  String get statusReadyUinput =>
      'Включено. Использует виртуальное устройство ввода.';

  @override
  String get statusReadyXdotool =>
      'Включено. Использует xdotool, работает только в X11.';

  @override
  String get statusReadyYdotool => 'Включено. Использует ydotool.';

  @override
  String get statusNeedsPermission =>
      'Доступ через «Универсальный доступ» выключен';

  @override
  String get statusNeedsPermissionBody =>
      'macOS спрашивает разрешение, прежде чем приложение сможет двигать указатель или печатать. Включите Ferret в списке и вернитесь сюда. Переключатель неактивен? На рабочем Mac это решает ваш IT-отдел.';

  @override
  String get allowAccess => 'Разрешить доступ';

  @override
  String get statusNoLinuxBackend => 'Этим компьютером пока нельзя управлять';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret нужен доступ на запись к /dev/uinput либо xdotool (X11) или ydotool (Wayland). Установите что-то из этого через менеджер пакетов и проверьте снова.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool установлен, но его служба не запущена';

  @override
  String get statusYdotoolNotRunningBody =>
      'Запустите службу ydotoold и проверьте снова.';

  @override
  String get statusFailed => 'Ещё не проверено';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Ferret пока не знает, можно ли управлять $_temp0. Проверьте снова.';
  }

  @override
  String get checkAgain => 'Проверить снова';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Чтобы разрешить телефону или компьютеру управлять $_temp0 без запроса, откройте его на главной странице.';
  }

  @override
  String get settingsHostTitle => 'Указатель и клавиатура';

  @override
  String get settingsTouchpadTitle => 'Тачпад';

  @override
  String get summaryOn => 'Вкл.';

  @override
  String get summaryOff => 'Выкл.';

  @override
  String get summaryNeedsAccess => 'Нужен доступ';

  @override
  String get summaryUnavailable => 'Пока недоступно';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Управлять $_temp0 без запроса';
  }

  @override
  String get permissionAlwaysDetail =>
      'Вы всё равно видите это всё время, с кнопкой «Остановить управление».';

  @override
  String get permissionAlwaysOff =>
      'Управление выключено. Включите его в «Настройки» → «Управление».';

  @override
  String get settingsHistoryTitle => 'Кто управлял';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Никто пока не управлял $_temp0.';
  }

  @override
  String get clearHistory => 'Очистить историю';

  @override
  String get settingsSpeed => 'Скорость тачпада';

  @override
  String get settingsSpeedBody =>
      'Насколько далеко сдвигается указатель при том же движении пальца.';

  @override
  String get settingsNaturalScroll => 'Естественная прокрутка';

  @override
  String get settingsNaturalScrollBody =>
      'Проведите двумя пальцами вверх, чтобы прокрутить вниз, как на экране телефона.';

  @override
  String requesting(String device) {
    return 'Запрашиваем разрешение у $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Ждём $device';
  }

  @override
  String waitingBody(String device) {
    return 'На $device нажмите «Разрешить один раз». Выберите «Всегда разрешать», и вопроса больше не будет.';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get touchpadHint =>
      'Один палец двигает указатель. Нажатие — клик, удержание — правый клик. Два пальца — прокрутка. Нажмите и проведите, чтобы перетащить.';

  @override
  String get leftButton => 'Левый клик';

  @override
  String get rightButton => 'Правый клик';

  @override
  String get keyboardHint => 'Печатайте здесь';

  @override
  String get showKeyboard => 'Клавиатура';

  @override
  String get hideKeyboard => 'Скрыть клавиатуру';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Влево';

  @override
  String get keyRight => 'Вправо';

  @override
  String get keyUp => 'Вверх';

  @override
  String get keyDown => 'Вниз';

  @override
  String get mediaPrevious => 'Предыдущий';

  @override
  String get mediaPlayPause => 'Воспроизвести или пауза';

  @override
  String get mediaNext => 'Следующий';

  @override
  String get volumeDown => 'Тише';

  @override
  String get volumeMute => 'Выключить звук';

  @override
  String get volumeUp => 'Громче';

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
    return 'На $device отказали.';
  }

  @override
  String deniedTimeout(String device) {
    return 'На $device никто не ответил.';
  }

  @override
  String deniedBusy(String device) {
    return '$device сейчас управляется с другого устройства.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            'Сначала на $device нужно разрешить доступ в «Универсальном доступе». На $device: откройте Ferret и разрешите.',
        'linux':
            'Сначала для $device нужен доступ на запись к /dev/uinput либо xdotool или ydotool. На $device: откройте Ferret → «Настройки» → «Управление», чтобы узнать, что нужно.',
        'other':
            'Сначала на $device нужно разрешение двигать указатель и печатать. На $device: откройте Ferret → «Настройки» → «Управление» и нажмите «Разрешить доступ».',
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
            'Устройством $device пока нельзя управлять. Нужен доступ на запись к /dev/uinput либо xdotool или ydotool. На $device: откройте Ferret → «Настройки» → «Управление», чтобы узнать, что именно.',
        'other':
            'Устройством $device пока нельзя управлять. На $device: откройте Ferret → «Настройки» → «Управление», чтобы узнать причину.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'На $device управление выключено. На $device: откройте Ferret → «Настройки» → «Управление» и включите его.';
  }

  @override
  String deniedVersion(String device) {
    return 'На $device старая версия Ferret. Обновите Ferret на $device и повторите попытку.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'На $device управление остановили.';
  }

  @override
  String get stoppedIdle => 'Остановлено: долго не было ввода.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return '$device больше не разрешает управлять собой с $_temp0.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            'На $device указатель и ввод больше не работают. На $device: проверьте «Универсальный доступ».',
        'linux':
            'На $device указатель и ввод больше не работают. На $device: откройте Ferret → «Настройки» → «Управление» и проверьте /dev/uinput, xdotool или ydotool.',
        'other':
            'На $device указатель и ввод больше не работают. На $device: откройте Ferret → «Настройки» → «Управление», чтобы узнать причину.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Потеряна связь с $device.';
  }

  @override
  String unreachable(String device) {
    return 'Нет ответа от $device. На $device: откройте Ferret.';
  }

  @override
  String get tryAgain => 'Повторить';

  @override
  String healthAsksFirst(String device) {
    return 'Сначала спрашивает на $device';
  }

  @override
  String healthAlways(String device) {
    return 'Разрешено на $device без запроса';
  }

  @override
  String healthControlling(String device) {
    return 'Идёт управление $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'На $device: откройте Ferret → «Настройки» → «Управление» и нажмите «Разрешить доступ».';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'На $device: откройте Ferret → «Настройки» → «Управление», чтобы узнать, что нужно.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'На $device: откройте Ferret → «Настройки» → «Управление» и включите «Разрешить моим устройствам управлять $_temp0».';
  }

  @override
  String healthVersion(String device) {
    return 'Нужно обновить Ferret на $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'На $device: обновите Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return 'Нет ответа от $device в прошлый раз';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'На $device: откройте Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Спрашивает, прежде чем управлять $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Может управлять $_temp0 без запроса';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Сейчас управляет $_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Выключено на $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Откройте «Настройки» → «Управление» и включите «Разрешить моим устройствам управлять $_temp0».';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Нужен доступ в «Универсальном доступе» на этом Mac',
        'windows': 'Нужно разрешение на этом компьютере',
        'other': 'Нужно разрешение на этом компьютере',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Откройте «Настройки» → «Управление» и нажмите «Разрешить доступ».';

  @override
  String get healthHostUnavailable => 'Пока нельзя управлять';

  @override
  String get healthHostUnavailableHelp =>
      'Откройте «Настройки» → «Управление», чтобы узнать, что нужно.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Нужен «Универсальный доступ» на $device',
        'linux': 'Нужны uinput, xdotool или ydotool на $device',
        'other': 'Нужно разрешение на $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return 'Устройством $device нельзя управлять';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Выключено на $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Разрешить $device заблокировать $_temp0?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device просит заблокировать экран сейчас. Выберите «Всегда разрешать», и в следующий раз блокировка сработает сразу.';
  }

  @override
  String lockDevice(String device) {
    return 'Заблокировать $device';
  }

  @override
  String get lockShort => 'Заблокировать';

  @override
  String lockAsking(String device) {
    return 'Блокируем $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Если появится вопрос, ответьте на $device.';
  }

  @override
  String lockLocked(String device) {
    return 'Заблокировано: $device';
  }

  @override
  String lockDenied(String device) {
    return 'На $device запретили блокировку';
  }

  @override
  String lockTimedOut(String device) {
    return 'Нет ответа от $device';
  }

  @override
  String get lockTimedOutDetail =>
      'Там никто не успел разрешить, или устройство отключилось.';

  @override
  String lockBusy(String device) {
    return 'На $device уже идёт запрос от другого устройства';
  }

  @override
  String lockTurnedOff(String device) {
    return 'Управление выключено на $device';
  }

  @override
  String get lockTurnedOffDetail =>
      'Включите его там в «Настройки» → «Управление».';

  @override
  String lockFailed(String device) {
    return 'Не удалось заблокировать $device';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Блокировать $_temp0 без запроса';
  }

  @override
  String get permissionLockDetail =>
      'Блокировка с телефона, без вопроса здесь.';

  @override
  String presentOn(String device) {
    return 'Презентация на $device';
  }

  @override
  String get presentShort => 'Презентация';

  @override
  String get presentTitle => 'Презентация';

  @override
  String get presentNext => 'Далее';

  @override
  String get presentPrevious => 'Назад';

  @override
  String get presentBlackScreen => 'Чёрный экран';

  @override
  String get presentShowSlides => 'Показать слайды';

  @override
  String get presentTimerHint => 'Таймер запускается с первым слайдом';

  @override
  String get presentRestartTimer => 'Нажмите на время, чтобы начать заново';

  @override
  String get presentWorksWith =>
      'Работает с PowerPoint, Keynote, Google Slides и PDF в полноэкранном режиме, как пульт для презентаций.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Разрешить $device управлять $_temp0 с помощью своих клавиатуры и мыши?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Когда вы переключитесь на $device, клавиатура и мышь с него будут двигать указатель, нажимать и печатать здесь, пока вы не остановите. Вы будете видеть это всё время.';
  }

  @override
  String get settingsScreenTitle => 'Одна клавиатура и мышь';

  @override
  String get shortcutScreenNext => 'Клавиатура и мышь на следующий компьютер';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Клавиатура и мышь обратно на $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Использовать клавиатуру и мышь $_temp0 на других моих компьютерах';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next переключает их на следующий подключённый компьютер, $home возвращает обратно. Каждый компьютер спрашивает в первый раз.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ работает как Ctrl на ПК или компьютере с Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl работает как ⌘ на Mac';

  @override
  String get settingsScreenSwapBody =>
      'Копирование и вставка работают одинаково на обоих. Уже поменяли местами Ctrl и ⌘ в настройках macOS? Выключите это.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Включено. $next переключает на $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Включено. Пока некуда переключаться: откройте Ferret на другом компьютере.';

  @override
  String get settingsScreenAccess =>
      'Нужны «Мониторинг ввода» и «Универсальный доступ»';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Чтобы Ferret мог перехватывать клавиши и указатель $_temp0, пока вы работаете на другом компьютере. Если это сообщение не исчезнет после обоих разрешений, завершите Ferret и откройте снова.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Клавиши $next или $home использует другое приложение, поэтому они не доходят до Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next на следующий компьютер, $home обратно сюда';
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
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return '$next на $_temp0 передаёт клавиатуру и мышь на следующий подключённый компьютер в порядке имён. Нажимайте снова, пока не дойдёте до $device. $home возвращает их обратно. $device спросит в первый раз.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Откройте «Настройки» → «Управление» и включите «Использовать клавиатуру и мышь $_temp0 на других моих компьютерах».';
  }

  @override
  String activityScreenAway(String device) {
    return 'Клавиатура и мышь на $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home возвращает их обратно';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Ждём, пока $device разрешит использовать вашу клавиатуру и мышь';
  }

  @override
  String get screenBringBack => 'Вернуть';

  @override
  String get screenNoComputer => 'Некуда переключаться';

  @override
  String get screenNoComputerBody =>
      'Сначала подключите компьютер Mac, Windows или Linux, где установлен Ferret.';

  @override
  String get screenNeedsAccess => 'Ferret нужны два разрешения';

  @override
  String get screenNeedsAccessBody =>
      'Разрешите «Мониторинг ввода» и «Универсальный доступ» в «Системные настройки» → «Конфиденциальность и безопасность», затем снова нажмите ⌃⌥→. Переключатель неактивен? На рабочем Mac это решает ваш IT-отдел.';

  @override
  String get settingsScreenAccessLinux => 'Нужен доступ к клавиатуре и мыши';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret читает их из /dev/input, для этого нужна группа input. Выполните sudo usermod -aG input \$USER в терминале, затем выйдите из системы и войдите снова.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret не может читать клавиатуру и мышь';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Выполните sudo usermod -aG input \$USER в терминале, выйдите из системы и войдите снова, затем снова нажмите $next.';
  }

  @override
  String get screenSecureInput => 'Открыто поле для пароля';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Завершите ввод или закройте его, затем снова нажмите ⌃⌥→. Пока оно открыто, macOS скрывает ваш ввод от Ferret, поэтому клавиши остаются на $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return 'Приложение $app удерживает ваши клавиши';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Завершите $app или закройте в нём поле для пароля, затем снова нажмите ⌃⌥→. Приложение включило защищённый ввод macOS, который скрывает ваш ввод от Ferret.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Не удалось перехватить клавиатуру и мышь $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Клавиатура и мышь снова на $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return 'На $device не разрешили использовать вашу клавиатуру и мышь';
  }

  @override
  String screenLost(String device) {
    return 'Потеряна связь с $device';
  }

  @override
  String screenStopped(String device) {
    return 'На $device это остановили';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Работает в наших тестах, но пока не проверено на достаточном числе реальных устройств';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return 'Управлять $device с помощью тачпада и клавиатуры';
  }
}
