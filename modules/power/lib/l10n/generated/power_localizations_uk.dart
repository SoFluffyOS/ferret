// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class PowerLocalizationsUk extends PowerLocalizations {
  PowerLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Розширені можливості';

  @override
  String get back => 'Назад';

  @override
  String get settingsUnsupported =>
      '«Розширені можливості» — це додаткові функції для телефонів Android. Тут нічого налаштовувати не потрібно.';

  @override
  String get settingsSummaryStandard =>
      'Ferret працює як звичайний застосунок. З Shizuku або root він також може надсилати ваш буфер обміну у фоні.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku ввімкнено. Ferret може надсилати ваш буфер обміну у фоні.';

  @override
  String get settingsSummaryRoot =>
      'Root ввімкнено. Ferret може надсилати ваш буфер обміну у фоні, у тому числі після перезавантаження.';

  @override
  String get settingsOpen => 'Відкрити «Розширені можливості»';

  @override
  String get settingsShortStandard => 'Вимкнено';

  @override
  String get settingsShortShizuku => 'Shizuku ввімкнено';

  @override
  String get settingsShortRoot => 'Root ввімкнено';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цей планшет дозволяє',
        'other': 'цей телефон дозволяє',
      },
    );
    return 'Що $_temp0 робити Ferret';
  }

  @override
  String get rungBasic => 'Базово';

  @override
  String get rungNotifications => '+ Сповіщення';

  @override
  String get rungMessagesAndCalls => '+ Повідомлення й дзвінки';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Ввімкнено';

  @override
  String get rungOff => 'Ще не ввімкнено';

  @override
  String get perkFiles => 'Надсилати й отримувати файли';

  @override
  String get perkClipboardTap => 'Надсилати буфер обміну одним дотиком';

  @override
  String get perkHandoff => 'Продовжувати сторінку на іншому пристрої';

  @override
  String get perkMedia => 'Керувати тим, що відтворюється';

  @override
  String get perkFind => 'Дзвонити на загублений пристрій';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Бачити сповіщення $_temp0 на інших пристроях';
  }

  @override
  String get perkReplies => 'Відповідати на них і закривати їх звідти';

  @override
  String get perkMessages => 'Читати SMS і відповідати на них з компʼютера';

  @override
  String get perkCalls => 'Бачити, хто дзвонить, і відповідати або відхиляти';

  @override
  String get perkClipboardBackground =>
      'Надсилати скопійоване автоматично, у тому числі у фоні';

  @override
  String get perkOneTapSetup =>
      'Вмикати доступ до сповіщень і роботу у фоні одним дотиком';

  @override
  String get perkSameAsShizuku => 'Усе, що додає Shizuku';

  @override
  String get perkSurvivesRestart => 'Працює й після перезавантаження телефона';

  @override
  String get notificationsOpenSettings => 'Відкрити доступ до сповіщень';

  @override
  String get notificationsOpenShort => 'Відкрити налаштування';

  @override
  String get notificationsTurnOnNow => 'Увімкнути зараз';

  @override
  String get notificationsRestricted =>
      'Якщо Android повідомляє, що налаштування обмежене, відкрийте «Про застосунок», торкніться трьох крапок і виберіть «Дозволити обмежені налаштування». Потім спробуйте ще раз.';

  @override
  String get appInfo => 'Про застосунок';

  @override
  String get messagesHint =>
      'Ferret запитує це, коли ви вмикаєте «Повідомлення» або «Дзвінки». Відмовили помилково? Змініть це в розділі «Про застосунок».';

  @override
  String get shizukuTitle => 'Налаштування Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku — безкоштовний застосунок із відкритим кодом. Він дозволяє Ferret робити кілька речей, які Android залишає для системи, без отримання root на телефоні.';

  @override
  String get stepInstallTitle => '1. Установіть Shizuku';

  @override
  String get stepInstallBody =>
      'Завантажте його з вебсайту. Він є й на F-Droid.';

  @override
  String get stepInstallButton => 'Отримати Shizuku';

  @override
  String get stepStartTitle => '2. Запустіть Shizuku';

  @override
  String get stepStartBody =>
      'Відкрийте Shizuku і виконайте кроки запуску, а потім поверніться сюди. Ferret перевірить знову, коли ви повернетеся.';

  @override
  String get stepStartButton => 'Відкрити Shizuku';

  @override
  String get stepAllowTitle => '3. Дозвольте Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku запитає, чи може Ferret ним користуватися. Виберіть «Дозволяти завжди».';

  @override
  String get stepAllowButton => 'Дозволити Ferret';

  @override
  String get shizukuOn => 'Shizuku ввімкнено.';

  @override
  String get shizukuOnBody =>
      'Далі: увімкніть «Надсилати автоматично у фоні» в Налаштуваннях → Буфер обміну. Shizuku зупиняється після перезавантаження телефона; запустіть його знову у його застосунку.';

  @override
  String get stopUsingShizuku => 'Більше не використовувати Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku відмовив. Відкрийте Shizuku, дозвольте Ferret у списку застосунків і спробуйте ще раз.';

  @override
  String get noticeShizukuNotOpened =>
      'Не вдалося відкрити Shizuku. Перевірте, чи його встановлено.';

  @override
  String get noticeLinkFailed =>
      'Не вдалося відкрити браузер. Знайдіть Shizuku на F-Droid або GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Android не прийняв зміну. Спробуйте ще раз або ввімкніть її в налаштуваннях $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'У доступі root відмовлено. Дозвольте Ferret у вашому менеджері root і спробуйте ще раз.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цього планшета',
        'other': 'цього телефона',
      },
    );
    return 'Не вдалося відкрити налаштування $_temp0. Відкрийте «Налаштування», потім «Застосунки», потім Ferret.';
  }

  @override
  String get batteryTitle => 'Залишати Ferret працювати у фоні';

  @override
  String get batteryBody =>
      'Не дає Android переводити Ferret у сплячий режим, тож ваші пристрої залишаються на звʼязку.';

  @override
  String get batteryOn => 'Ferret може працювати у фоні.';

  @override
  String get turnOn => 'Увімкнути';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'На $_temp0 немає root, і він не потрібен: Shizuku додає ті самі можливості.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'На $_temp0 знайдено root.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'На $_temp0 знайдено root ($manager).';
  }

  @override
  String get rootWarning =>
      'Root дає застосунку повний контроль над вашим телефоном. Вмикайте його, лише якщо ви самі отримали root на телефоні. Ferret використовує root лише для перелічених вище можливостей і лише поки це ввімкнено.';

  @override
  String get useRoot => 'Використовувати root';

  @override
  String get rootPromptHint => 'Ваш менеджер root попросить вас підтвердити.';

  @override
  String get rootOn => 'Root ввімкнено.';

  @override
  String get stopUsingRoot => 'Більше не використовувати root';

  @override
  String get cardStartShizuku =>
      'Запустіть Shizuku, і Ferret надсилатиме скопійоване автоматично.';

  @override
  String get cardAllowShizuku =>
      'Дозвольте Shizuku, і Ferret надсилатиме скопійоване автоматично.';

  @override
  String get cardShizukuStopped =>
      'Shizuku зупинено, тому буфер обміну у фоні призупинено. Він зупиняється щоразу після перезавантаження телефона. Запустіть його знову.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku більше не дозволяє Ferret, тому буфер обміну у фоні призупинено.';

  @override
  String get cardUseRoot =>
      'Використовуйте root, і Ferret надсилатиме скопійоване автоматично.';

  @override
  String get cardRootLost =>
      'Доступ root скасовано, тому буфер обміну у фоні призупинено.';

  @override
  String get cardSetUp => 'Відкрити «Розширені можливості»';

  @override
  String get cardAskAgain => 'Запитати ще раз';
}
