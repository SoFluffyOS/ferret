// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class HandoffLocalizationsUk extends HandoffLocalizations {
  HandoffLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Продовжити';

  @override
  String get cardTitle => 'Продовжити';

  @override
  String continueFrom(String title, String device) {
    return 'Продовжити «$title» з $device';
  }

  @override
  String get open => 'Відкрити';

  @override
  String get dismiss => 'Закрити';

  @override
  String get cancel => 'Скасувати';

  @override
  String get openFailed =>
      'Цей пристрій не може це відкрити. Можливо, потрібен застосунок, якого тут немає.';

  @override
  String get openDeferred => 'Відкрийте Ferret, щоб продовжити.';

  @override
  String get actionSendLink => 'Надіслати посилання…';

  @override
  String get actionSendCurrentPage => 'Надіслати поточну сторінку';

  @override
  String sendLinkTitle(String device) {
    return 'Надіслати на $device';
  }

  @override
  String get sendLinkLabel => 'Посилання або текст';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Надіслати';

  @override
  String get sendEmpty => 'Нічого надсилати. Вставте посилання або текст.';

  @override
  String sendOpened(String device) {
    return 'Відкрито на $device';
  }

  @override
  String sendSuggested(String device) {
    return 'На $device торкніться сповіщення, щоб відкрити.';
  }

  @override
  String sendFailed(String device) {
    return '$device не зміг це відкрити. Можливо, там немає потрібного застосунку.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Не вдалося звʼязатися з $device. Перевірте, чи він увімкнений і в тій самій мережі Wi-Fi.';
  }

  @override
  String get currentPageNone =>
      'Сторінку в браузері не знайдено. Відкрийте сторінку в Safari або браузері на основі Chromium і спробуйте ще раз.';

  @override
  String get currentPageDenied =>
      'macOS заборонила Ferret читати ваш браузер. Дозвольте це в Системних параметрах → Приватність і безпека → Автоматизація.';

  @override
  String get currentPageFailed =>
      'Не вдалося прочитати сторінку в браузері. Спробуйте ще раз або надішліть посилання через «Надіслати посилання…».';

  @override
  String get settingsPassive => 'Пропонувати те, що я роблю';

  @override
  String get settingsPassiveBody =>
      'Ваші інші пристрої непомітно пропонують продовжити сторінку, на якій ви зараз. Пропозиції зникають через 5 хвилин.';

  @override
  String get settingsOpenAutomatically =>
      'Одразу відкривати надіслані посилання';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Коли вимкнено, надіслане сюди чекає в сповіщенні, доки ви його не відкриєте.';

  @override
  String get settingsBrowserTab => 'Читати поточну сторінку в браузері';

  @override
  String get settingsBrowserTabBody =>
      'Додає «Надіслати поточну сторінку» й пропонує сторінку, яку ви залишаєте. macOS запитує один раз для кожного браузера.';

  @override
  String get settingsAssistantTitle => 'Продовжуйте з будь-якого застосунку';

  @override
  String get settingsAssistantBody =>
      'Зробіть Ferret своїм цифровим помічником, а потім на будь-якому екрані довго утримуйте кнопку «Головний екран» (або проведіть пальцем угору від нижнього кута), щоб надіслати екран на інший пристрій. Увімкніть «Використовувати текст з екрана» на тій самій сторінці налаштувань.';

  @override
  String get settingsAssistantOn => 'Ferret — ваш помічник';

  @override
  String get settingsAssistantOff => 'Ferret ще не є вашим помічником';

  @override
  String get settingsAssistantOpen => 'Налаштування помічника';

  @override
  String get settingsShareHint =>
      'Також можна поділитися будь-яким посиланням через «Надіслати через Ferret» і вибрати «Відкрити на…».';

  @override
  String get summaryPassive => 'Пропонує сторінку, на якій ви зараз';

  @override
  String get summarySendsOnly => 'Лише те, що ви надсилаєте';

  @override
  String get summaryBrowserOff => 'Вимкнено';

  @override
  String get summaryNoBrowser => 'Браузера ще немає';

  @override
  String healthUnsupported(String name) {
    return 'Потрібне оновлення Ferret на $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Посилання з $name відкриваються одразу';
  }

  @override
  String healthWaits(String name) {
    return 'Посилання з $name чекають у сповіщенні';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name не отримав останнє надіслане вами посилання';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'На $name відкрийте Ferret, а потім надішліть посилання ще раз.';
  }

  @override
  String noticeTitle(String title) {
    return 'Продовжити «$title»';
  }

  @override
  String noticeFrom(String device) {
    return 'З $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Скопійовано текст з $device';
  }

  @override
  String noticeSent(String device) {
    return 'Надіслано на $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Не вдалося надіслати на $device';
  }

  @override
  String get noticeNotSentBody =>
      'Перевірте, чи він увімкнений і в тій самій мережі Wi-Fi, а потім поділіться ще раз.';

  @override
  String get noticeNothingToSend =>
      'У тому, чим ви поділилися, не було чого продовжувати.';

  @override
  String get pickDeviceTitle => 'Продовжити на';

  @override
  String get pickDeviceEmpty =>
      'Зараз жоден пристрій не підʼєднано. Відкрийте Ferret на іншому пристрої в тій самій мережі Wi-Fi.';

  @override
  String get back => 'Назад';

  @override
  String browserPairTitle(String browser) {
    return 'Дозволити $browser використовувати Ferret?';
  }

  @override
  String browserPairBody(String code) {
    return 'Переконайтеся, що браузер показує $code. Після цього він зможе надсилати вкладки на ваші пристрої й відкривати сторінки, які вони надсилають сюди.';
  }

  @override
  String get browserPairAllow => 'Дозволити';

  @override
  String get browserPairDeny => 'Не дозволяти';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Код $code. Відкрийте Ferret, щоб дозволити.';
  }

  @override
  String get settingsBrowserBridge => 'Розширення для браузера';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Дозволяє розширенню Ferret у Chrome, Edge, Brave або Firefox надсилати вкладки й відкривати сторінки з ваших пристроїв. Воно слухає лише на $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Щоб додати інший браузер, створіть пару на сторінці налаштувань розширення.';

  @override
  String get browserBridgeFailed =>
      'Ferret не зміг запустити зʼєднання з браузером. Можливо, працює інша копія Ferret: закрийте її й спробуйте ще раз.';

  @override
  String get browserBridgeRetry => 'Спробувати ще раз';

  @override
  String get browserClientsEmpty =>
      'Браузера ще немає. Установіть розширення, відкрийте його налаштування й виберіть «Створити пару з Ferret».';

  @override
  String get browserClientConnected => 'Зʼєднано';

  @override
  String get browserClientOffline => 'Не зʼєднано';

  @override
  String get browserClientRemove => 'Вилучити';

  @override
  String continueUntitledFrom(String device) {
    return 'Продовжити з $device';
  }

  @override
  String get settingsHistory => 'Історія';

  @override
  String get settingsHistoryBody =>
      'Те, що ви продовжили між пристроями, зберігається на цьому пристрої щонайбільше 30 днів.';

  @override
  String get settingsHistoryClear => 'Очистити';

  @override
  String healthLastOpenFailed(String name) {
    return '$name не зміг відкрити останнє надіслане вами посилання';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Воно чекає в розділі «Активність» на $name з кнопками «Копіювати» і «Відкрити».';
  }

  @override
  String get copy => 'Копіювати';

  @override
  String get copied => 'Скопійовано';

  @override
  String activityReceived(String device) {
    return 'З $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Не вдалося відкрити те, що надіслав $device';
  }

  @override
  String activitySent(String device) {
    return 'Надіслано на $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device не зміг це відкрити';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Не вдалося відкрити «$title»';
  }
}
