// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class MessagesLocalizationsRu extends MessagesLocalizations {
  MessagesLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Сообщения';

  @override
  String cardTitle(String phone) {
    return 'Сообщения · $phone';
  }

  @override
  String get back => 'Назад';

  @override
  String get explainer => 'Читайте SMS и отвечайте на них с компьютера.';

  @override
  String get explainerDetail =>
      'Ferret читает SMS на этом телефоне и показывает их только на ваших компьютерах. Ничего не уходит за пределы вашей сети. Контакты нужны, чтобы у переписок были имена и фото.';

  @override
  String get rcsNote =>
      'Чаты в Google Messages (RCS, те, где мигают точки набора) другие приложения прочитать не могут. Они всё равно приходят на компьютер как уведомления, и отвечать на них можно там.';

  @override
  String get turnOn => 'Включить';

  @override
  String get turnOff => 'Выключить';

  @override
  String get noTelephony =>
      'Это устройство не может отправлять и получать SMS, так что делиться нечем.';

  @override
  String get accessOff => 'Доступ к SMS выключен';

  @override
  String get accessStillOff =>
      'Всё ещё выключено. Разрешите доступ к SMS, чтобы Ferret мог читать сообщения.';

  @override
  String get accessHowTo =>
      'Ferret нужен доступ к SMS, чтобы читать и отправлять сообщения, и к контактам, чтобы показывать имена.';

  @override
  String get allowAccess => 'Разрешить доступ';

  @override
  String get accessBlocked =>
      'Android больше не спросит. Откройте настройки Ferret, нажмите «Разрешения» и разрешите SMS и контакты.';

  @override
  String get openAppSettings => 'Открыть настройки';

  @override
  String get openSettingsFailed =>
      'Не удалось открыть настройки. Откройте их сами: Настройки Android → Приложения → Ferret → Разрешения.';

  @override
  String get accessOn => 'Ваши компьютеры могут читать SMS и отвечать на них';

  @override
  String get contactsOff =>
      'Доступ к контактам выключен, поэтому вместо имён в переписках показываются номера.';

  @override
  String get sendOff =>
      'Отправка выключена, поэтому ответы с компьютера не уйдут.';

  @override
  String get offerDescription => 'Читайте SMS и отвечайте на них с компьютера.';

  @override
  String get phoneCardNeedsAccess =>
      'Сообщения включены, но Ferret пока не может читать SMS на этом телефоне.';

  @override
  String get fix => 'Исправить';

  @override
  String get setUp => 'Настроить';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанного сообщения',
      many: '$count непрочитанных сообщений',
      few: '$count непрочитанных сообщения',
      one: '$count непрочитанное сообщение',
      zero: 'Нет непрочитанных сообщений',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Открыть';

  @override
  String get conversationsEmpty => 'Переписок пока нет.';

  @override
  String statusOffline(String name) {
    return '$name не в сети. Сохранённые сообщения можно читать, а отвечать — когда устройство вернётся.';
  }

  @override
  String statusChecking(String name) {
    return 'Подключение к $name…';
  }

  @override
  String statusOff(String name) {
    return 'Сообщения выключены на $name. На $name: Ferret → Больше возможностей → Сообщения.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret на $name пока не может читать SMS. На $name откройте Ferret и разрешите доступ к SMS.';
  }

  @override
  String statusUnreachable(String name) {
    return 'Нет ответа от $name. На $name откройте Ferret и повторите.';
  }

  @override
  String get healthOk => 'Сообщения и ответы';

  @override
  String healthOff(String name) {
    return 'Выключено на $name';
  }

  @override
  String get healthNoAccess => 'Android отключил доступ Ferret';

  @override
  String get healthChecking => 'Проверка…';

  @override
  String healthOffHelp(String name) {
    return 'На $name: Ferret → Больше возможностей → Сообщения.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'На $name откройте Ferret и разрешите доступ к SMS.';
  }

  @override
  String get healthOffThisPhone => 'Выключено на этом телефоне';

  @override
  String get healthOffThisPhoneHelp =>
      'На этом телефоне: Настройки → На компьютер → Сообщения.';

  @override
  String get settingsNeedsAccess => 'Нужен доступ';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Нужен доступ на $name';
  }

  @override
  String healthUnreachable(String name) {
    return 'Нет ответа от $name';
  }

  @override
  String get retry => 'Повторить';

  @override
  String get syncing => 'Загрузка последних переписок…';

  @override
  String get loadingOlder => 'Загрузка старых сообщений…';

  @override
  String loadFailed(String name) {
    return 'Не удалось загрузить сообщения с $name.';
  }

  @override
  String get pickConversation => 'Выберите переписку';

  @override
  String get composerHint => 'Сообщение';

  @override
  String get send => 'Отправить';

  @override
  String composerOffline(String name) {
    return 'Ответить можно, когда $name снова будет в сети.';
  }

  @override
  String composerGroup(String name) {
    return 'Для групповых сообщений нужен MMS, а его может отправить только приложение сообщений на $name. Ответьте на $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'Отправка выключена на $name. На $name откройте Ferret и разрешите доступ к SMS, чтобы отвечать отсюда.';
  }

  @override
  String get sending => 'Отправка…';

  @override
  String notSentBecause(String reason) {
    return 'Не отправлено. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name не подключено.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret не разрешено отправлять SMS на $name. На $name откройте Ferret и разрешите доступ к SMS.';
  }

  @override
  String get outcomeNoRecipient => 'В этой переписке некому отправлять.';

  @override
  String outcomeGroup(String name) {
    return 'Групповые сообщения можно отправлять только с $name.';
  }

  @override
  String outcomeNoService(String name) {
    return 'На $name нет сигнала.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name не подтвердило отправку вовремя. Проверьте переписку на $name, прежде чем отправлять снова.';
  }

  @override
  String outcomeFailed(String name) {
    return 'На $name не удалось отправить. Отправьте снова или отправьте с $name.';
  }

  @override
  String get retrySend => 'Отправить снова';

  @override
  String get discard => 'Удалить';

  @override
  String get kindFailed => 'Не доставлено';

  @override
  String get kindQueued => 'Ждёт отправки';

  @override
  String get kindOutbox => 'Отправка…';

  @override
  String get photo => 'Фото';

  @override
  String get video => 'Видео';

  @override
  String get audio => 'Аудио';

  @override
  String get contactCard => 'Контакт';

  @override
  String get attachment => 'Вложение';

  @override
  String attachmentFrom(String name) {
    return '$name: вложение';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String get you => 'Вы';

  @override
  String imageFailed(String name) {
    return 'Не удалось загрузить изображение с $name.';
  }

  @override
  String get rcsComputerNote =>
      'Чаты RCS здесь не показываются. Они приходят с уведомлениями телефона, и отвечать на них можно там.';

  @override
  String get replyAction => 'Ответить';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Новое сообщение на $device';
  }

  @override
  String get markReadAction => 'Отметить как прочитанное';

  @override
  String get replyFailedTitle => 'Ответ не отправлен';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'новых: $count',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Показывать новые сообщения в уведомлениях';

  @override
  String get notifyDetail =>
      'С кнопкой «Ответить», если переписка ещё не открыта здесь.';

  @override
  String get forgetHistory => 'Забыть сохранённые сообщения';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Ferret хранит последние сообщения на $_temp0, чтобы их можно было видеть, когда телефон не в сети.';
  }

  @override
  String get forgetConfirmTitle => 'Забыть сохранённые сообщения?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Сообщения, сохранённые на $_temp0, будут удалены. На телефоне они останутся.';
  }

  @override
  String get forgetConfirm => 'Забыть';

  @override
  String get cancel => 'Отмена';

  @override
  String get searchHint => 'Поиск по именам, номерам и сообщениям';

  @override
  String get searchNoMatch => 'Подходящих переписок нет.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Просмотрено $count переписки на этом компьютере.',
      many: 'Просмотрено $count переписок на этом компьютере.',
      few: 'Просмотрено $count переписки на этом компьютере.',
      one: 'Просмотрена $count переписка на этом компьютере.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Искать глубже';

  @override
  String get copyCode => 'Копировать код';

  @override
  String get codeCopied => 'Скопировано';
}
