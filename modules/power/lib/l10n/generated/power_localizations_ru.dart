// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class PowerLocalizationsRu extends PowerLocalizations {
  PowerLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Расширенные возможности';

  @override
  String get back => 'Назад';

  @override
  String get settingsUnsupported =>
      'Расширенные возможности — это дополнительные функции для телефонов на Android. Здесь ничего настраивать не нужно.';

  @override
  String get settingsSummaryStandard =>
      'Ferret работает как обычное приложение. С Shizuku или root он ещё может отправлять буфер обмена в фоновом режиме.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku включён. Ferret может отправлять буфер обмена в фоновом режиме.';

  @override
  String get settingsSummaryRoot =>
      'Root включён. Ferret может отправлять буфер обмена в фоновом режиме, в том числе после перезагрузки.';

  @override
  String get settingsOpen => 'Открыть расширенные возможности';

  @override
  String get settingsShortStandard => 'Выкл.';

  @override
  String get settingsShortShizuku => 'Shizuku вкл.';

  @override
  String get settingsShortRoot => 'Root вкл.';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этот планшет разрешает',
        'other': 'этот телефон разрешает',
      },
    );
    return 'Что $_temp0 Ferret';
  }

  @override
  String get rungBasic => 'Базовые';

  @override
  String get rungNotifications => '+ Уведомления';

  @override
  String get rungMessagesAndCalls => '+ Сообщения и звонки';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Включено';

  @override
  String get rungOff => 'Ещё не включено';

  @override
  String get perkFiles => 'Отправка и получение файлов';

  @override
  String get perkClipboardTap => 'Отправка буфера обмена одним нажатием';

  @override
  String get perkHandoff => 'Продолжение страницы на другом устройстве';

  @override
  String get perkMedia => 'Управление тем, что играет';

  @override
  String get perkFind => 'Звонок на потерянное устройство';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Уведомления $_temp0 на ваших других устройствах';
  }

  @override
  String get perkReplies => 'Ответы на них и закрытие их оттуда';

  @override
  String get perkMessages => 'Чтение SMS и ответы на них с компьютера';

  @override
  String get perkCalls => 'Видно, кто звонит, и можно ответить или отклонить';

  @override
  String get perkClipboardBackground =>
      'Автоматическая отправка скопированного, в том числе в фоновом режиме';

  @override
  String get perkOneTapSetup =>
      'Доступ к уведомлениям и работа в фоне включаются одним нажатием';

  @override
  String get perkSameAsShizuku => 'Всё, что даёт Shizuku';

  @override
  String get perkSurvivesRestart => 'Работает и после перезагрузки телефона';

  @override
  String get notificationsOpenSettings => 'Открыть доступ к уведомлениям';

  @override
  String get notificationsOpenShort => 'Открыть настройки';

  @override
  String get notificationsTurnOnNow => 'Включить сейчас';

  @override
  String get notificationsRestricted =>
      'Если Android сообщает, что настройка ограничена, откройте «О приложении», нажмите три точки и выберите «Разрешить ограниченные настройки». Затем повторите.';

  @override
  String get appInfo => 'О приложении';

  @override
  String get messagesHint =>
      'Ferret запросит эти разрешения, когда вы включите «Сообщения» или «Звонки». Отказали по ошибке? Измените это в «О приложении».';

  @override
  String get shizukuTitle => 'Настройка Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku — бесплатное приложение с открытым кодом. Оно позволяет Ferret делать то, что Android оставляет для системы, без root на вашем телефоне.';

  @override
  String get stepInstallTitle => '1. Установите Shizuku';

  @override
  String get stepInstallBody => 'Скачайте его на сайте. Оно есть и в F-Droid.';

  @override
  String get stepInstallButton => 'Скачать Shizuku';

  @override
  String get stepStartTitle => '2. Запустите Shizuku';

  @override
  String get stepStartBody =>
      'Откройте Shizuku, выполните его шаги запуска и вернитесь сюда. Ferret проверит снова, когда вы вернётесь.';

  @override
  String get stepStartButton => 'Открыть Shizuku';

  @override
  String get stepAllowTitle => '3. Разрешите Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku спросит, можно ли Ferret его использовать. Выберите «Всегда разрешать».';

  @override
  String get stepAllowButton => 'Разрешить Ferret';

  @override
  String get shizukuOn => 'Shizuku включён.';

  @override
  String get shizukuOnBody =>
      'Дальше: включите «Отправлять автоматически в фоне» в Настройки → Буфер обмена. Shizuku останавливается при перезагрузке телефона, запустите его снова в его приложении.';

  @override
  String get stopUsingShizuku => 'Не использовать Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku отказал. Откройте Shizuku, разрешите Ferret в списке приложений и повторите.';

  @override
  String get noticeShizukuNotOpened =>
      'Не удалось открыть Shizuku. Проверьте, что он установлен.';

  @override
  String get noticeLinkFailed =>
      'Не удалось открыть браузер. Найдите Shizuku в F-Droid или на GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Android не принял изменение. Повторите или включите это в настройках $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'В доступе root отказано. Разрешите Ferret в менеджере root и повторите.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Не удалось открыть настройки $_temp0. Откройте «Настройки», затем «Приложения» и Ferret.';
  }

  @override
  String get batteryTitle => 'Держать Ferret запущенным в фоне';

  @override
  String get batteryBody =>
      'Android не будет усыплять Ferret, и ваши устройства останутся на связи.';

  @override
  String get batteryOn => 'Ferret может работать в фоне.';

  @override
  String get turnOn => 'Включить';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'На $_temp0 нет root, и он не нужен: Shizuku добавляет те же функции.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'На $_temp0 найден root.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'На $_temp0 найден root ($manager).';
  }

  @override
  String get rootWarning =>
      'Root даёт приложению полный контроль над телефоном. Включайте его, только если вы сами получили root на телефоне. Ferret использует root только для перечисленного выше и только пока это включено.';

  @override
  String get useRoot => 'Использовать root';

  @override
  String get rootPromptHint => 'Менеджер root попросит вас подтвердить.';

  @override
  String get rootOn => 'Root включён.';

  @override
  String get stopUsingRoot => 'Не использовать root';

  @override
  String get cardStartShizuku =>
      'Запустите Shizuku, и Ferret будет сам отправлять то, что вы копируете.';

  @override
  String get cardAllowShizuku =>
      'Разрешите Shizuku, и Ferret будет сам отправлять то, что вы копируете.';

  @override
  String get cardShizukuStopped =>
      'Shizuku остановлен, поэтому отправка буфера обмена в фоне приостановлена. Он останавливается при каждой перезагрузке телефона. Запустите его снова.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku больше не разрешает доступ Ferret, поэтому отправка буфера обмена в фоне приостановлена.';

  @override
  String get cardUseRoot =>
      'Используйте root, и Ferret будет сам отправлять то, что вы копируете.';

  @override
  String get cardRootLost =>
      'Доступ root отозван, поэтому отправка буфера обмена в фоне приостановлена.';

  @override
  String get cardSetUp => 'Открыть расширенные возможности';

  @override
  String get cardAskAgain => 'Спросить снова';
}
