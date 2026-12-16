// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class MessagesLocalizationsUk extends MessagesLocalizations {
  MessagesLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Повідомлення';

  @override
  String cardTitle(String phone) {
    return 'Повідомлення · $phone';
  }

  @override
  String get back => 'Назад';

  @override
  String get explainer => 'Читайте SMS і відповідайте на них з компʼютера.';

  @override
  String get explainerDetail =>
      'Ferret читає SMS на цьому телефоні й показує їх лише на ваших власних компʼютерах. Нічого не залишає вашу мережу. Контакти дають розмовам імена й фото.';

  @override
  String get rcsNote =>
      'Чати в Google Повідомленнях (RCS, ті, де зʼявляються крапки набору) не можуть читати інші застосунки. Вони все одно надходять на ваш компʼютер як сповіщення, і ви можете відповісти на них там.';

  @override
  String get turnOn => 'Увімкнути';

  @override
  String get turnOff => 'Вимкнути';

  @override
  String get noTelephony =>
      'Цей пристрій не може надсилати чи отримувати SMS, тож ділитися нічим.';

  @override
  String get accessOff => 'Доступ до SMS вимкнено';

  @override
  String get accessStillOff =>
      'Досі вимкнено. Дозвольте SMS, щоб Ferret міг читати ваші повідомлення.';

  @override
  String get accessHowTo =>
      'Ferret потрібен дозвіл на SMS, щоб читати й надсилати повідомлення, і на «Контакти», щоб показувати імена.';

  @override
  String get allowAccess => 'Дозволити доступ';

  @override
  String get accessBlocked =>
      'Android більше не запитуватиме. Відкрийте налаштування Ferret, торкніться «Дозволи», а потім дозвольте SMS і «Контакти».';

  @override
  String get openAppSettings => 'Відкрити налаштування';

  @override
  String get openSettingsFailed =>
      'Не вдалося відкрити налаштування. Відкрийте самостійно Налаштування Android → Застосунки → Ferret → Дозволи.';

  @override
  String get accessOn =>
      'Ваші компʼютери можуть читати SMS і відповідати на них';

  @override
  String get contactsOff =>
      'Контакти вимкнено, тож у розмовах показуються номери замість імен.';

  @override
  String get sendOff =>
      'Надсилання вимкнено, тож відповіді з вашого компʼютера не підуть.';

  @override
  String get offerDescription =>
      'Читайте SMS і відповідайте на них з компʼютера.';

  @override
  String get phoneCardNeedsAccess =>
      'Повідомлення ввімкнено, але Ferret ще не може читати SMS цього телефона.';

  @override
  String get fix => 'Виправити';

  @override
  String get setUp => 'Налаштувати';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитаного повідомлення',
      many: '$count непрочитаних повідомлень',
      few: '$count непрочитані повідомлення',
      one: '$count непрочитане повідомлення',
      zero: 'Немає непрочитаних повідомлень',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Відкрити';

  @override
  String get conversationsEmpty => 'Розмов поки що немає.';

  @override
  String statusOffline(String name) {
    return '$name не в мережі. Ви можете читати збережені повідомлення й відповісти, коли він повернеться.';
  }

  @override
  String statusChecking(String name) {
    return 'Зʼєднання з $name…';
  }

  @override
  String statusOff(String name) {
    return 'Повідомлення вимкнено на $name. На $name: Ferret → Більше можливостей → Повідомлення.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret на $name ще не може читати SMS. На $name відкрийте Ferret і дозвольте SMS.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name не відповів. На $name відкрийте Ferret і спробуйте ще раз.';
  }

  @override
  String get healthOk => 'SMS і відповіді';

  @override
  String healthOff(String name) {
    return 'Вимкнено на $name';
  }

  @override
  String get healthNoAccess => 'Android вимкнув доступ для Ferret';

  @override
  String get healthChecking => 'Перевірка…';

  @override
  String healthOffHelp(String name) {
    return 'На $name: Ferret → Більше можливостей → Повідомлення.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'На $name відкрийте Ferret і дозвольте SMS.';
  }

  @override
  String get healthOffThisPhone => 'Вимкнено на цьому телефоні';

  @override
  String get healthOffThisPhoneHelp =>
      'На цьому телефоні: Налаштування → На компʼютер → Повідомлення.';

  @override
  String get settingsNeedsAccess => 'Потрібен доступ';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Потрібен доступ на $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name не відповів';
  }

  @override
  String get retry => 'Спробувати ще раз';

  @override
  String get syncing => 'Синхронізація нещодавніх розмов…';

  @override
  String get loadingOlder => 'Завантаження старіших повідомлень…';

  @override
  String loadFailed(String name) {
    return 'Не вдалося завантажити повідомлення з $name.';
  }

  @override
  String get pickConversation => 'Виберіть розмову';

  @override
  String get composerHint => 'Текстове повідомлення';

  @override
  String get send => 'Надіслати';

  @override
  String composerOffline(String name) {
    return 'Відповісти можна, коли $name повернеться.';
  }

  @override
  String composerGroup(String name) {
    return 'Групові повідомлення потребують MMS, яке може надсилати лише застосунок для повідомлень на $name. Відповідайте на $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'Надсилання вимкнено на $name. На $name відкрийте Ferret і дозвольте SMS, щоб відповідати звідси.';
  }

  @override
  String get sending => 'Надсилання…';

  @override
  String notSentBecause(String reason) {
    return 'Не надіслано. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name не підʼєднано.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret не дозволено надсилати SMS на $name. На $name відкрийте Ferret і дозвольте SMS.';
  }

  @override
  String get outcomeNoRecipient => 'У цій розмові немає кому надсилати.';

  @override
  String outcomeGroup(String name) {
    return 'Групові повідомлення можна надсилати лише з $name.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name не має сигналу.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name не підтвердив вчасно. Перевірте розмову на $name, перш ніж надсилати знову.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name не зміг це надіслати. Надішліть знову або надішліть з $name.';
  }

  @override
  String get retrySend => 'Надіслати знову';

  @override
  String get discard => 'Відхилити';

  @override
  String get kindFailed => 'Не доставлено';

  @override
  String get kindQueued => 'Очікує надсилання';

  @override
  String get kindOutbox => 'Надсилання…';

  @override
  String get photo => 'Фото';

  @override
  String get video => 'Відео';

  @override
  String get audio => 'Аудіо';

  @override
  String get contactCard => 'Контакт';

  @override
  String get attachment => 'Вкладення';

  @override
  String attachmentFrom(String name) {
    return '$name: вкладення';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Сьогодні';

  @override
  String get yesterday => 'Учора';

  @override
  String get you => 'Ви';

  @override
  String imageFailed(String name) {
    return 'Не вдалося завантажити зображення з $name.';
  }

  @override
  String get rcsComputerNote =>
      'Чати RCS тут не показуються. Вони надходять разом зі сповіщеннями вашого телефона, і там на них можна відповісти.';

  @override
  String get replyAction => 'Відповісти';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Нове повідомлення на $device';
  }

  @override
  String get markReadAction => 'Позначити як прочитане';

  @override
  String get replyFailedTitle => 'Відповідь не надіслано';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нових',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Показувати нові повідомлення як сповіщення';

  @override
  String get notifyDetail =>
      'З кнопкою «Відповісти», якщо розмову ще не відкрито тут.';

  @override
  String get forgetHistory => 'Забути збережені повідомлення';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Ferret зберігає нещодавні повідомлення на $_temp0, щоб їх було видно, поки телефон не в мережі.';
  }

  @override
  String get forgetConfirmTitle => 'Забути збережені повідомлення?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Це видалить повідомлення, збережені на $_temp0. На телефоні вони всі залишаться.';
  }

  @override
  String get forgetConfirm => 'Забути';

  @override
  String get cancel => 'Скасувати';

  @override
  String get searchHint => 'Пошук за іменами, номерами й повідомленнями';

  @override
  String get searchNoMatch => 'Жодна розмова не збігається.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переглянуто $count розмови на цьому компʼютері.',
      many: 'Переглянуто $count розмов на цьому компʼютері.',
      few: 'Переглянуто $count розмови на цьому компʼютері.',
      one: 'Переглянуто $count розмову на цьому компʼютері.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Шукати глибше в минулому';

  @override
  String get copyCode => 'Копіювати код';

  @override
  String get codeCopied => 'Скопійовано';
}
