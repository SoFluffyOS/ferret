// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class HandoffLocalizationsRu extends HandoffLocalizations {
  HandoffLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Продолжить';

  @override
  String get cardTitle => 'Продолжить';

  @override
  String continueFrom(String title, String device) {
    return 'Продолжить «$title» с $device';
  }

  @override
  String get open => 'Открыть';

  @override
  String get dismiss => 'Закрыть';

  @override
  String get cancel => 'Отмена';

  @override
  String get openFailed =>
      'Это устройство не может это открыть. Возможно, нужно приложение, которого здесь нет.';

  @override
  String get openDeferred => 'Откройте Ferret, чтобы продолжить.';

  @override
  String get actionSendLink => 'Отправить ссылку…';

  @override
  String get actionSendCurrentPage => 'Отправить текущую страницу';

  @override
  String sendLinkTitle(String device) {
    return 'Отправить на $device';
  }

  @override
  String get sendLinkLabel => 'Ссылка или текст';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Отправить';

  @override
  String get sendEmpty => 'Нечего отправлять. Вставьте ссылку или текст.';

  @override
  String sendOpened(String device) {
    return 'Открыто на $device';
  }

  @override
  String sendSuggested(String device) {
    return 'На $device нажмите уведомление, чтобы открыть.';
  }

  @override
  String sendFailed(String device) {
    return '$device не удалось это открыть. Возможно, там нет нужного приложения.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Не удалось связаться с $device. Проверьте, что устройство включено и в той же сети Wi-Fi.';
  }

  @override
  String get currentPageNone =>
      'Страница в браузере не найдена. Откройте страницу в Safari или в браузере на основе Chromium и повторите.';

  @override
  String get currentPageDenied =>
      'macOS не дала Ferret читать ваш браузер. Разрешите это в Системных настройках → Конфиденциальность и безопасность → Автоматизация.';

  @override
  String get currentPageFailed =>
      'Не удалось прочитать страницу в браузере. Повторите или отправьте ссылку через «Отправить ссылку…».';

  @override
  String get settingsPassive => 'Предлагать то, чем я занят';

  @override
  String get settingsPassiveBody =>
      'Ваши другие устройства тихо предлагают продолжить страницу, которую вы открыли. Предложения исчезают через 5 минут.';

  @override
  String get settingsOpenAutomatically => 'Сразу открывать присланные ссылки';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Если выключить, присланное будет ждать в уведомлении, пока вы его не откроете.';

  @override
  String get settingsBrowserTab => 'Читать текущую страницу в браузере';

  @override
  String get settingsBrowserTabBody =>
      'Добавляет «Отправить текущую страницу» и предлагает страницу, которую вы закрыли. macOS спросит один раз для каждого браузера.';

  @override
  String get settingsAssistantTitle => 'Продолжить из любого приложения';

  @override
  String get settingsAssistantBody =>
      'Сделайте Ferret своим цифровым помощником, затем нажмите и удерживайте кнопку «Домой» (или смахните вверх из нижнего угла) на любом экране, чтобы отправить его на другое устройство. На той же странице настроек включите «Использовать текст с экрана».';

  @override
  String get settingsAssistantOn => 'Ferret — ваш помощник';

  @override
  String get settingsAssistantOff => 'Ferret пока не ваш помощник';

  @override
  String get settingsAssistantOpen => 'Настройки помощника';

  @override
  String get settingsShareHint =>
      'Ещё можно поделиться любой ссылкой через «Отправить через Ferret» и выбрать «Открыть на…».';

  @override
  String get summaryPassive => 'Предлагает страницу, которую вы открыли';

  @override
  String get summarySendsOnly => 'Только то, что вы отправляете';

  @override
  String get summaryBrowserOff => 'Выкл.';

  @override
  String get summaryNoBrowser => 'Браузера пока нет';

  @override
  String healthUnsupported(String name) {
    return 'Нужно обновить Ferret на $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Ссылки с $name открываются сразу';
  }

  @override
  String healthWaits(String name) {
    return 'Ссылки с $name ждут в уведомлении';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name: последняя ссылка не дошла';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'На $name откройте Ferret и отправьте ссылку ещё раз.';
  }

  @override
  String noticeTitle(String title) {
    return 'Продолжить «$title»';
  }

  @override
  String noticeFrom(String device) {
    return 'С $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Текст скопирован с $device';
  }

  @override
  String noticeSent(String device) {
    return 'Отправлено на $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Не удалось отправить на $device';
  }

  @override
  String get noticeNotSentBody =>
      'Проверьте, что устройство включено и в той же сети Wi-Fi, и поделитесь ещё раз.';

  @override
  String get noticeNothingToSend =>
      'В том, чем вы поделились, нечего продолжать.';

  @override
  String get pickDeviceTitle => 'Продолжить на';

  @override
  String get pickDeviceEmpty =>
      'Сейчас ни одно устройство не подключено. Откройте Ferret на другом устройстве в той же сети Wi-Fi.';

  @override
  String get back => 'Назад';

  @override
  String browserPairTitle(String browser) {
    return 'Разрешить $browser использовать Ferret?';
  }

  @override
  String browserPairBody(String code) {
    return 'Убедитесь, что в браузере показан код $code. После этого он сможет отправлять вкладки на ваши устройства и открывать присланные страницы.';
  }

  @override
  String get browserPairAllow => 'Разрешить';

  @override
  String get browserPairDeny => 'Запретить';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Код $code. Откройте Ferret, чтобы разрешить.';
  }

  @override
  String get settingsBrowserBridge => 'Расширение для браузера';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Позволяет расширению Ferret в Chrome, Edge, Brave или Firefox отправлять вкладки и открывать страницы с ваших устройств. Оно работает только на $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Чтобы добавить ещё один браузер, подключите его на странице настроек расширения.';

  @override
  String get browserBridgeFailed =>
      'Ferret не удалось запустить связь с браузером. Возможно, запущена другая копия Ferret: закройте её и повторите.';

  @override
  String get browserBridgeRetry => 'Повторить';

  @override
  String get browserClientsEmpty =>
      'Браузеров пока нет. Установите расширение, откройте его настройки и выберите «Подключить к Ferret».';

  @override
  String get browserClientConnected => 'Подключено';

  @override
  String get browserClientOffline => 'Не подключено';

  @override
  String get browserClientRemove => 'Удалить';

  @override
  String continueUntitledFrom(String device) {
    return 'Продолжить с $device';
  }

  @override
  String get settingsHistory => 'История';

  @override
  String get settingsHistoryBody =>
      'Что вы продолжили на разных устройствах. Хранится на этом устройстве не дольше 30 дней.';

  @override
  String get settingsHistoryClear => 'Очистить';

  @override
  String healthLastOpenFailed(String name) {
    return '$name: не удалось открыть последнюю ссылку';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Она ждёт в «Активности» на $name, с кнопками «Копировать» и «Открыть».';
  }

  @override
  String get copy => 'Копировать';

  @override
  String get copied => 'Скопировано';

  @override
  String activityReceived(String device) {
    return 'С $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Не удалось открыть то, что прислали с $device';
  }

  @override
  String activitySent(String device) {
    return 'Отправлено на $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device не удалось это открыть';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Не удалось открыть «$title»';
  }
}
