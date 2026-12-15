// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class IphoneLocalizationsRu extends IphoneLocalizations {
  IphoneLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Сейчас играет на $device';
  }

  @override
  String pausedOn(String device) {
    return 'Пауза на $device';
  }

  @override
  String get play => 'Воспроизвести';

  @override
  String get pause => 'Пауза';

  @override
  String get next => 'Далее';

  @override
  String get previous => 'Назад';

  @override
  String get volumeUp => 'Громче';

  @override
  String get volumeDown => 'Тише';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Нет ответа от $device. Держите его рядом с $_temp0 и повторите.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth выключен';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Включите Bluetooth на $_temp0, чтобы получать здесь уведомления и медиа с iPhone.';
  }

  @override
  String get problemUnauthorizedTitle =>
      'Ferret не может использовать Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Разрешите Ferret использовать Bluetooth в настройках конфиденциальности $_temp0 и повторите.';
  }

  @override
  String get problemNoDeviceTitle => 'Выберите свой iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этому Mac',
        'windows': 'этому компьютеру',
        'other': 'этому компьютеру',
      },
    );
    return 'Подключите его к $_temp0, затем выберите его в Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return '$device не делится данными с $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'На $device откройте Настройки → Bluetooth, нажмите ⓘ рядом с $_temp0 и включите «Показывать системные уведомления». Его нет в списке? Подключите его заново.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Настройки Bluetooth';

  @override
  String get openFailed =>
      'Не удалось открыть настройки Bluetooth. Откройте их в системных настройках.';

  @override
  String get setUp => 'Настроить';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get settingsEnable => 'Подключить iPhone';

  @override
  String get settingsEnableBody =>
      'Показывает его уведомления и то, что на нём играет, через Bluetooth. Устанавливать ничего на iPhone не нужно.';

  @override
  String get worksTitle => 'Что работает с iPhone';

  @override
  String get worksBody =>
      'Уведомления по мере поступления, с кнопками «Очистить», «Ответить» и «Отклонить». Воспроизведение, пауза, переключение треков и громкость для всего, что играет на iPhone.';

  @override
  String get limitsTitle => 'Пока нет';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Чтение и отправка сообщений (SMS и iMessage) и звонки на $_temp0. Файлы, буфер обмена и Handoff Apple оставляет только для своих устройств.';
  }

  @override
  String get macNoteTitle => 'Бета на Mac';

  @override
  String get macNote =>
      'Работает, только пока сам macOS подключён к iPhone по Bluetooth, а macOS может оставлять уведомления iPhone только себе.';

  @override
  String get statusUnsupported =>
      'На этом компьютере нет Bluetooth LE, а он нужен для связи с iPhone.';

  @override
  String get statusNotConfigured =>
      'Этой сборке Ferret не разрешено использовать Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Подключение к $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Подключено к $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device вне зоны досягаемости. Ferret подключится снова, когда устройство вернётся.';
  }

  @override
  String statusFailed(String device) {
    return 'Не удалось связаться с $device. Скоро повторим.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Недоступно на $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device вне зоны досягаемости';
  }

  @override
  String summaryNotShared(String device) {
    return '$device не делится данными';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return '$device не делится своими уведомлениями. На $device откройте Настройки → Bluetooth, нажмите ⓘ рядом с $_temp0 и включите «Показывать системные уведомления».';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return '$device не делится с $_temp0 тем, что на нём играет.';
  }

  @override
  String get setupTitle => 'Подключите iPhone';

  @override
  String get setupStepUnlock =>
      'На iPhone разблокируйте его и откройте Настройки → Bluetooth. Не закрывайте этот экран.';

  @override
  String get setupStepPairWindows =>
      'На этом компьютере откройте настройки Bluetooth, выберите «Добавить устройство» → Bluetooth и выберите iPhone. Подтвердите код на обоих устройствах.';

  @override
  String get setupStepPairMac =>
      'Оставьте iPhone в своей учётной записи рядом с этим Mac, с включённым Bluetooth, чтобы macOS подключился к нему.';

  @override
  String get setupStepPairLinux =>
      'Теперь этот компьютер виден на iPhone в разделе «Другие устройства». Нажмите на него там и подтвердите код на обоих устройствах.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Когда iPhone спросит, разрешите ему показывать уведомления на $_temp0.';
  }

  @override
  String get setupStepChoose => 'Выберите iPhone ниже.';

  @override
  String get devicesTitle => 'Подключённые устройства';

  @override
  String get devicesEmpty => 'Подключённый iPhone пока не найден.';

  @override
  String get devicesRefresh => 'Искать снова';

  @override
  String get deviceUse => 'Выбрать';

  @override
  String get deviceConnected => 'Подключено';

  @override
  String get deviceUnnamed => 'Устройство без названия';

  @override
  String get forget => 'Другой iPhone';

  @override
  String get settingsNotifications => 'Показывать уведомления';

  @override
  String get settingsNotificationsBody =>
      'Только новые. То, что уже было на iPhone, там и остаётся.';

  @override
  String get settingsMedia => 'Управление медиа';

  @override
  String get settingsMediaBody =>
      'Карточка с тем, что играет на iPhone, и кнопками управления.';

  @override
  String get settingsHidePreviews => 'Скрывать текст уведомлений';

  @override
  String get settingsHidePreviewsBody =>
      'Показывать только название приложения, если ваш экран могут видеть другие.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Новое уведомление';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Очистить';

  @override
  String get actionAnswer => 'Ответить';

  @override
  String get actionDecline => 'Отклонить';

  @override
  String get actionCallBack => 'Перезвонить';

  @override
  String get actionAccept => 'Принять';

  @override
  String actionFailedTitle(String device) {
    return 'Нет ответа от $device';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return 'Команда не дошла до $device. Держите его рядом с $_temp0 и повторите.';
  }
}
