// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class ActionsLocalizationsUk extends ActionsLocalizations {
  ActionsLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Дії на компʼютері';

  @override
  String get dismiss => 'Закрити';

  @override
  String get cancel => 'Скасувати';

  @override
  String get allowOnce => 'Дозволити раз';

  @override
  String get allowAlways => 'Завжди дозволяти';

  @override
  String get dontAllow => 'Не дозволяти';

  @override
  String get actionLock => 'Заблокувати';

  @override
  String get actionSleep => 'Сон';

  @override
  String get actionRestart => 'Перезапустити';

  @override
  String get actionShutDown => 'Вимкнути';

  @override
  String get actionMute => 'Вимкнути чи ввімкнути звук';

  @override
  String get actionVolumeUp => 'Гучніше';

  @override
  String get actionVolumeDown => 'Тихіше';

  @override
  String get actionVolume => 'Гучність';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Дозволити $device переводити $_temp0 у режим сну?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Дозволити $device перезапускати $_temp0?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Дозволити $device вимикати $_temp0?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Дозволити $device змінювати гучність $_temp0?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Дозволити $device запускати «$name» на $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Виберіть «Завжди дозволяти», і наступного разу $device зробить це без запиту. Це можна скасувати на сторінці пристрою.';
  }

  @override
  String get consentCountsDown =>
      'Перед виконанням є 10 секунд, щоб скасувати.';

  @override
  String get consentCommandLabel => 'Буде запущено саме це:';

  @override
  String consentCommandNotice(String command) {
    return 'Запуск: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунди',
      many: '$seconds секунд',
      few: '$seconds секунди',
      one: '$seconds секунду',
    );
    return 'Перезапуск $_temp0 через $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунди',
      many: '$seconds секунд',
      few: '$seconds секунди',
      one: '$seconds секунду',
    );
    return 'Вимкнення $_temp0 через $_temp1';
  }

  @override
  String countdownBody(String device) {
    return 'Це запитав пристрій $device. Збережіть роботу або скасуйте.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return '$device перезапускає $_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return '$device вимикає $_temp0';
  }

  @override
  String get countdownNoticeBody =>
      'Це станеться за 10 секунд. Скасуйте, щоб зупинити.';

  @override
  String recordTitle(String action, String device) {
    return '$action, запит від $device';
  }

  @override
  String get recordDone => 'Готово';

  @override
  String get recordDenied => 'Ви відмовили.';

  @override
  String get recordNotAnswered => 'Тут ніхто не відповів.';

  @override
  String get recordCancelled => 'Скасовано тут.';

  @override
  String get recordFailed => 'Не вдалося.';

  @override
  String recordExitCode(int code) {
    return 'Завершено з кодом $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Зупинено: тривало понад $seconds с.';
  }

  @override
  String get recordNotStarted =>
      'Не вдалося запустити. Перевірте команду в налаштуваннях.';

  @override
  String get groupTitle => 'Живлення і звук';

  @override
  String groupHint(String device) {
    return 'Спершу $device запитає на власному екрані.';
  }

  @override
  String get groupYourActions => 'Ваші дії';

  @override
  String get restartEllipsis => 'Перезапустити…';

  @override
  String get shutDownEllipsis => 'Вимкнути…';

  @override
  String confirmRestartTitle(String device) {
    return 'Перезапустити $device?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Спочатку буде відлік 10 секунд, і будь-хто біля $device може скасувати. Ferret підключиться знову, щойно пристрій увімкнеться.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'Вимкнути $device?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Спочатку буде відлік 10 секунд, і будь-хто біля $device може скасувати. Після вимкнення Ferret не зможе з ним звʼязатися, доки хтось його не ввімкне.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Запит до $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Якщо зʼявиться запит, дайте відповідь на $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device спочатку відлічує 10 секунд.';
  }

  @override
  String outSleep(String device) {
    return '$device переходить у режим сну';
  }

  @override
  String outRestart(String device) {
    return '$device перезапускається';
  }

  @override
  String outShutDown(String device) {
    return '$device вимикається';
  }

  @override
  String outCustom(String device, String name) {
    return '$device запустив «$name»';
  }

  @override
  String outDenied(String device) {
    return '$device відмовив';
  }

  @override
  String outNotAnswered(String device) {
    return 'На $device ніхто не відповів';
  }

  @override
  String get outNotAnsweredDetail =>
      'Запит залишається на екрані хвилину. Спробуйте ще раз, коли хтось буде поруч.';

  @override
  String outBusy(String device) {
    return '$device зайнятий іншим запитом';
  }

  @override
  String outTurnedOff(String device) {
    return 'Дії вимкнено на $device';
  }

  @override
  String get outTurnedOffDetail =>
      'Увімкніть їх там: Налаштування → Керування.';

  @override
  String outUnknown(String device) {
    return 'На $device більше немає такої дії';
  }

  @override
  String outFailed(String device) {
    return 'На $device не вдалося';
  }

  @override
  String outFailedCode(String name, int code) {
    return '«$name» завершилася там із кодом $code.';
  }

  @override
  String outCancelled(String device) {
    return 'Скасовано на $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '«$name» тривала задовго на $device';
  }

  @override
  String get outTimedOutDetail => 'Її зупинили там.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Дозволити вашим пристроям запускати дії на $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Сон, перезапуск, вимкнення, гучність і ваші власні дії. Кожен пристрій спершу запитує тут.';

  @override
  String get settingsPerDevice =>
      'Що пристрій може робити без запиту, налаштовується на його сторінці.';

  @override
  String get yourActionsTitle => 'Ваші дії';

  @override
  String get yourActionsEmpty =>
      'Ваша команда, скрипт або швидка команда під одним іменем. Ваші пристрої бачать лише імʼя.';

  @override
  String get addAction => 'Додати дію';

  @override
  String get editAction => 'Змінити';

  @override
  String get editNewTitle => 'Нова дія';

  @override
  String get editTitle => 'Змінити дію';

  @override
  String get editName => 'Назва';

  @override
  String get editNameHint => 'На добраніч';

  @override
  String get editCommand => 'Команда, скрипт або швидка команда';

  @override
  String editCommandHelp(int seconds) {
    return 'Вона запускається від вашого імені, без оболонки: без конвеєрів і &&. Помістіть їх у скрипт і вкажіть шлях до нього. Її зупиняють через $seconds с.';
  }

  @override
  String get editCommandChanged =>
      'Нова команда знову запитає дозвіл у кожного пристрою.';

  @override
  String get save => 'Зберегти';

  @override
  String get remove => 'Вилучити';

  @override
  String get historyTitle => 'Дії, запущені тут';

  @override
  String get historyEmpty => 'Поки що нічого не запускалося.';

  @override
  String get clearHistory => 'Очистити історію';

  @override
  String get summaryOff => 'Вимкнено';

  @override
  String get summaryOn => 'Спершу запитує';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вашої дії',
      many: '$count ваших дій',
      few: '$count ваші дії',
      one: '$count ваша дія',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Блокувати $_temp0 одним дотиком';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Переводити $_temp0 у режим сну без запиту';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Перезапускати $_temp0 без запиту';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Вимикати $_temp0 без запиту';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Змінювати гучність $_temp0 без запиту';
  }

  @override
  String permissionCustom(String name) {
    return 'Запускати «$name» без запиту';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дії',
      many: '$count дій',
      few: '$count дії',
      one: '$count дія',
    );
    return '$_temp0. $device запитає вперше.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Дії вимкнено на $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'На $device відкрийте Налаштування → Керування й увімкніть «Дії на компʼютері».';
  }

  @override
  String get healthHostAsks => 'Спершу запитає вас тут';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Дії вимкнено на $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Увімкніть «Дії на компʼютері» в Налаштуваннях → Керування.';

  @override
  String get leaveTitle => 'Блокувати, коли телефон віддаляється';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Блокувати $_temp0, коли $device віддаляється';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилини',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилину',
    );
    return 'Коли $device зникає з мережі Wi-Fi і не повертається $_temp0.';
  }

  @override
  String get leaveAfter => 'Блокувати через';

  @override
  String leaveMinutes(int minutes) {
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
  String get leaveNote =>
      'Блокування чекає, доки хвилину ніхто не торкався клавіатури чи миші, а потім дає вам 10 секунд, щоб скасувати. Розблоковувати воно ніколи не буде. Призупинення Ferret на телефоні не вважається віддаленням.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Створіть пару з телефоном Android, щоб блокувати $_temp0, коли він віддаляється. З iPhone так не вийде: iOS зупиняє Ferret у фоні, і телефон здаватиметься постійно відсутнім.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунди',
      many: '$seconds секунд',
      few: '$seconds секунди',
      one: '$seconds секунду',
    );
    return 'Блокування $_temp0 через $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device віддалився. Скасуйте, якщо ви ще тут.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Блокування $_temp0: $device віддалився';
  }

  @override
  String get leaveNoticeBody => 'Скасуйте, щоб не блокувати.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Заблоковано $_temp0: $device віддалився';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилини',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилину',
    );
    return 'Відсутній $_temp0, за клавіатурою нікого';
  }

  @override
  String leaveCancelled(String device) {
    return 'Не заблоковано після того, як $device віддалився';
  }

  @override
  String get leaveCancelledDetail => 'Ви скасували блокування';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Не вдалося заблокувати $_temp0 після того, як $device віддалився';
  }

  @override
  String get leaveFailedDetail => 'Система відмовила. Заблокуйте вручну.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилини',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилину',
    );
    return 'Через $_temp0 відсутності, якщо за клавіатурою нікого';
  }
}
