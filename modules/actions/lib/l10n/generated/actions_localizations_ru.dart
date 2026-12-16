// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class ActionsLocalizationsRu extends ActionsLocalizations {
  ActionsLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Действия на компьютере';

  @override
  String get dismiss => 'Закрыть';

  @override
  String get cancel => 'Отмена';

  @override
  String get allowOnce => 'Разрешить один раз';

  @override
  String get allowAlways => 'Всегда разрешать';

  @override
  String get dontAllow => 'Запретить';

  @override
  String get actionLock => 'Заблокировать';

  @override
  String get actionSleep => 'Сон';

  @override
  String get actionRestart => 'Перезагрузить';

  @override
  String get actionShutDown => 'Выключить';

  @override
  String get actionMute => 'Включить или выключить звук';

  @override
  String get actionVolumeUp => 'Громче';

  @override
  String get actionVolumeDown => 'Тише';

  @override
  String get actionVolume => 'Громкость';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Разрешить устройству $device перевести $_temp0 в режим сна?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Разрешить устройству $device перезагрузить $_temp0?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Разрешить устройству $device выключить $_temp0?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Разрешить устройству $device менять громкость $_temp0?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Разрешить устройству $device запустить «$name» на $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Если выбрать «Всегда разрешать», в следующий раз $device сделает это без вопроса. Отменить это можно на странице устройства.';
  }

  @override
  String get consentCountsDown => 'У вас будет 10 секунд, чтобы отменить.';

  @override
  String get consentCommandLabel => 'Будет запущено именно это:';

  @override
  String consentCommandNotice(String command) {
    return 'Запуск: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return 'Перезагрузка $_temp0 через $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return 'Выключение $_temp0 через $_temp1';
  }

  @override
  String countdownBody(String device) {
    return 'Запрос от устройства $device. Сохраните работу или отмените.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Перезагрузка $_temp0: запрос от $device';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Выключение $_temp0: запрос от $device';
  }

  @override
  String get countdownNoticeBody =>
      'Это произойдёт через 10 секунд. Нажмите «Отмена», чтобы остановить.';

  @override
  String recordTitle(String action, String device) {
    return '$action: запрос от $device';
  }

  @override
  String get recordDone => 'Готово';

  @override
  String get recordDenied => 'Вы отказали.';

  @override
  String get recordNotAnswered => 'Здесь никто не ответил.';

  @override
  String get recordCancelled => 'Здесь отменено.';

  @override
  String get recordFailed => 'Не получилось.';

  @override
  String recordExitCode(int code) {
    return 'Завершено с кодом $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунд',
      one: '$seconds секунды',
    );
    return 'Остановлено: выполнялось дольше $_temp0.';
  }

  @override
  String get recordNotStarted =>
      'Не удалось запустить. Проверьте команду в настройках.';

  @override
  String get groupTitle => 'Питание и звук';

  @override
  String groupHint(String device) {
    return 'В первый раз $device спросит на своём экране.';
  }

  @override
  String get groupYourActions => 'Ваши действия';

  @override
  String get restartEllipsis => 'Перезагрузить…';

  @override
  String get shutDownEllipsis => 'Выключить…';

  @override
  String confirmRestartTitle(String device) {
    return 'Перезагрузить $device?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Сначала будет 10 секунд обратного отсчёта, и любой, кто сидит за $device, может отменить. Когда устройство включится, Ferret подключится снова.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'Выключить $device?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Сначала будет 10 секунд обратного отсчёта, и любой, кто сидит за $device, может отменить. Когда устройство выключится, Ferret не сможет до него достучаться, пока его кто-нибудь не включит.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Спрашиваем $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Если появится вопрос, ответьте на $device.';
  }

  @override
  String outCountingDown(String device) {
    return 'На $device идёт обратный отсчёт: 10 секунд.';
  }

  @override
  String outSleep(String device) {
    return 'Сон: $device';
  }

  @override
  String outRestart(String device) {
    return 'Перезагрузка: $device';
  }

  @override
  String outShutDown(String device) {
    return 'Выключение: $device';
  }

  @override
  String outCustom(String device, String name) {
    return '$device: запущено «$name»';
  }

  @override
  String outDenied(String device) {
    return '$device: отказано';
  }

  @override
  String outNotAnswered(String device) {
    return 'На $device никто не ответил';
  }

  @override
  String get outNotAnsweredDetail =>
      'Вопрос остаётся на экране минуту. Повторите, когда кто-нибудь будет рядом.';

  @override
  String outBusy(String device) {
    return '$device занято другим запросом';
  }

  @override
  String outTurnedOff(String device) {
    return 'Действия выключены на $device';
  }

  @override
  String get outTurnedOffDetail => 'Включите их там: Настройки → Управление.';

  @override
  String outUnknown(String device) {
    return 'На $device больше нет этого действия';
  }

  @override
  String outFailed(String device) {
    return 'На $device не получилось';
  }

  @override
  String outFailedCode(String name, int code) {
    return '«$name» завершилось там с кодом $code.';
  }

  @override
  String outCancelled(String device) {
    return 'Отменено на $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '«$name» выполнялось слишком долго на $device';
  }

  @override
  String get outTimedOutDetail => 'Там его остановили.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Разрешить вашим устройствам выполнять действия на $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Сон, перезагрузка, выключение, громкость и ваши собственные действия. Каждое устройство сначала спросит здесь.';

  @override
  String get settingsPerDevice =>
      'Что устройству можно делать без вопроса, настраивается на его странице.';

  @override
  String get yourActionsTitle => 'Ваши действия';

  @override
  String get yourActionsEmpty =>
      'Ваша команда, скрипт или быстрая команда под любым именем. Устройства видят только имя.';

  @override
  String get addAction => 'Добавить действие';

  @override
  String get editAction => 'Изменить';

  @override
  String get editNewTitle => 'Новое действие';

  @override
  String get editTitle => 'Изменить действие';

  @override
  String get editName => 'Название';

  @override
  String get editNameHint => 'Спокойной ночи';

  @override
  String get editCommand => 'Команда, скрипт или быстрая команда';

  @override
  String editCommandHelp(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return 'Запускается от вашего имени и без оболочки: без конвейеров и &&. Поместите их в скрипт и укажите путь к нему. Через $_temp0 выполнение останавливается.';
  }

  @override
  String get editCommandChanged =>
      'Новая команда снова спросит каждое устройство.';

  @override
  String get save => 'Сохранить';

  @override
  String get remove => 'Удалить';

  @override
  String get historyTitle => 'Что запускалось здесь';

  @override
  String get historyEmpty => 'Пока ничего не запускалось.';

  @override
  String get clearHistory => 'Очистить историю';

  @override
  String get summaryOff => 'Выкл.';

  @override
  String get summaryOn => 'Сначала спросит';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ваших',
      many: '$count ваших',
      few: '$count ваших',
      one: '$count ваше',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Блокировать $_temp0 одним нажатием';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Переводить $_temp0 в режим сна без вопроса';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Перезагружать $_temp0 без вопроса';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Выключать $_temp0 без вопроса';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Менять громкость $_temp0 без вопроса';
  }

  @override
  String permissionCustom(String name) {
    return 'Запускать «$name» без вопроса';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count действия',
      many: '$count действий',
      few: '$count действия',
      one: '$count действие',
    );
    return '$_temp0. В первый раз $device спросит.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Действия выключены на $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'На $device откройте Настройки → Управление и включите «Действия на компьютере».';
  }

  @override
  String get healthHostAsks => 'В первый раз спросит вас здесь';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Действия выключены на $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Включите «Действия на компьютере» в Настройки → Управление.';

  @override
  String get leaveTitle => 'Блокировать, когда телефон уходит';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Блокировать $_temp0, когда $device уходит';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минуту',
    );
    return 'Когда $device пропадает из сети Wi-Fi и не появляется $_temp0.';
  }

  @override
  String get leaveAfter => 'Блокировать через';

  @override
  String leaveMinutes(int minutes) {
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
  String get leaveNote =>
      'Ferret дожидается, пока минуту никто не трогает клавиатуру и мышь, и даёт вам 10 секунд на отмену. Он никогда не разблокирует. Если вы приостановили Ferret на телефоне, это не считается уходом.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Подключите телефон на Android, чтобы блокировать $_temp0, когда он уходит. С iPhone так не получится: iOS останавливает Ferret в фоновом режиме, и телефон казался бы ушедшим всё время.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return 'Блокировка $_temp0 через $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return 'Устройство $device ушло. Отмените, если вы всё ещё здесь.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Блокировка $_temp0: устройство $device ушло';
  }

  @override
  String get leaveNoticeBody => 'Нажмите «Отмена», чтобы не блокировать.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Этот Mac',
        'windows': 'Этот компьютер',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 заблокирован: устройство $device ушло';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минуту',
    );
    return 'Не было $_temp0, за клавиатурой никого';
  }

  @override
  String leaveCancelled(String device) {
    return 'Блокировки не было: устройство $device ушло';
  }

  @override
  String get leaveCancelledDetail => 'Вы отменили блокировку';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Не удалось заблокировать $_temp0 после ухода $device';
  }

  @override
  String get leaveFailedDetail => 'Система отказала. Заблокируйте вручную.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минуту',
    );
    return 'Через $_temp0 отсутствия, если за клавиатурой никого';
  }
}
