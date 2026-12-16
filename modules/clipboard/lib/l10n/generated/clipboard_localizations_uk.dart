// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class ClipboardLocalizationsUk extends ClipboardLocalizations {
  ClipboardLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Буфер обміну';

  @override
  String sentTo(String devices) {
    return 'Надіслано: $devices';
  }

  @override
  String get sentNowhere => 'Скопійовано тут, жоден пристрій не підʼєднано';

  @override
  String get sentWaiting => 'Очікування на зʼєднання пристрою';

  @override
  String sentWhenBack(String devices) {
    return 'Надіслано ($devices), коли пристрій знову зʼявився в мережі';
  }

  @override
  String get skippedSensitive => 'Не синхронізовано: позначено як приватне';

  @override
  String get skippedImagesOff => 'Не синхронізовано: зображення вимкнено';

  @override
  String get skippedTooLarge => 'Не синхронізовано: завелике';

  @override
  String writeFailed(String device) {
    return 'З $device, ще не в цьому буфері обміну. Торкніться «Копіювати».';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Скопійовано на $device';
  }

  @override
  String get activityNotSent => 'Буфер обміну не надіслано';

  @override
  String activityQuote(String text) {
    return '«$text»';
  }

  @override
  String get imageLabel => 'Зображення';

  @override
  String get privateCleared => 'Приватний елемент, стерто з памʼяті';

  @override
  String get privateHidden => 'Приватний елемент';

  @override
  String get copy => 'Копіювати';

  @override
  String get copied => 'Скопійовано';

  @override
  String get sendClipboard => 'Надіслати буфер обміну';

  @override
  String get offerBackgroundSend =>
      'Надсилайте скопійоване автоматично, навіть у фоні.';

  @override
  String get offerTurnOn => 'Увімкнути';

  @override
  String get offerTile =>
      'Надсилайте буфер обміну одним дотиком за допомогою плитки Ferret у швидких налаштуваннях.';

  @override
  String get offerAddTile => 'Додати плитку';

  @override
  String get resultSent => 'Надіслано.';

  @override
  String get resultNothingToSend =>
      'Буфер обміну порожній або містить не текст і не зображення.';

  @override
  String get resultDuplicate => 'Уже надіслано.';

  @override
  String get resultSensitive =>
      'Не надіслано: застосунок, з якого ви копіювали, позначив це як приватне. Щоб надсилати таке, увімкніть «Включати паролі» в Налаштуваннях → Буфер обміну.';

  @override
  String get resultImagesOff =>
      'Не надіслано: зображення вимкнено. Щоб їх надсилати, увімкніть «Зображення» в Налаштуваннях → Буфер обміну.';

  @override
  String get resultTooLarge => 'Не надіслано: більше за дозволений розмір.';

  @override
  String get resultNoDevices =>
      'Жоден пристрій не підʼєднано. Відкрийте Ferret на іншому пристрої в тій самій мережі Wi-Fi.';

  @override
  String get resultFailed =>
      'Не вдалося звʼязатися з вашими пристроями. Перевірте, чи вони в тій самій мережі Wi-Fi, і спробуйте ще раз.';

  @override
  String get summarySyncs => 'Синхронізується автоматично';

  @override
  String get summarySends => 'Надсилається автоматично';

  @override
  String get summaryByHand => 'Надсилати вручну';

  @override
  String get healthSyncs => 'Синхронізується автоматично';

  @override
  String get healthByHand => 'Надсилати вручну';

  @override
  String healthOnlyHereSends(String name) {
    return 'Надсилається автоматично. $name надсилає вручну.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name надсилає автоматично. Звідси надсилайте вручну.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Потрібне оновлення Ferret на $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Надсилання у фоні зупинено: Shizuku або root більше не ввімкнено. Налаштуйте знову в Налаштуваннях → Керування → Розширені можливості.';

  @override
  String get settingsAutoSend => 'Надсилати автоматично';

  @override
  String get settingsAutoSendBody =>
      'Надсилайте скопійоване тут на підʼєднані пристрої.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Цей планшет дозволяє',
        'other': 'Цей телефон дозволяє',
      },
    );
    return '$_temp0 це лише для копіювання всередині Ferret. Решту надсилайте кнопкою «Надіслати буфер обміну».';
  }

  @override
  String get settingsBackgroundSend => 'Надсилати автоматично у фоні';

  @override
  String get settingsBackgroundSendBody =>
      'Надсилайте текст, скопійований у будь-якому застосунку, і коли Ferret закрито. Працює через ваші розширені можливості (Shizuku або root). Зображення, як і раніше, надсилаються кнопкою «Надіслати буфер обміну».';

  @override
  String get settingsWhyManual => 'Навіщо «Надіслати буфер обміну»?';

  @override
  String get settingsWhyManualAndroid =>
      'Android не дозволяє застосункам читати буфер обміну у фоні. Скопіюйте, а потім торкніться «Надіслати буфер обміну» у Ferret, у його сповіщенні або на плитці швидких налаштувань.';

  @override
  String get settingsWhyManualIos =>
      'iPhone дозволяє застосункам читати буфер обміну лише на ваш запит. Скопіюйте, а потім торкніться «Надіслати буфер обміну».';

  @override
  String get settingsBackgroundSendLocked =>
      'Потрібен Shizuku або root. Налаштуйте один із них у Налаштуваннях → Керування → Розширені можливості.';

  @override
  String get settingsAutoReceive => 'Отримувати автоматично';

  @override
  String get settingsAutoReceiveBody =>
      'Одразу поміщати надіслане з ваших пристроїв у цей буфер обміну. Коли вимкнено, торкніться «Копіювати» біля отриманого.';

  @override
  String get settingsImages => 'Зображення';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Синхронізувати скопійовані зображення до $megabytes МБ.';
  }

  @override
  String get settingsSensitive => 'Включати паролі';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
      many: '$minutes хв',
      few: '$minutes хв',
      one: '$minutes хв',
    );
    return 'Типово вимкнено: скопійовані паролі пропускаються. Якщо ввімкнено, вони синхронізуються й стираються через $_temp0.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента в історії, лише в памʼяті.',
      many: '$count елементів в історії, лише в памʼяті.',
      few: '$count елементи в історії, лише в памʼяті.',
      one: '$count елемент в історії, лише в памʼяті.',
      zero: 'Історія порожня. Вона зберігається в памʼяті, ніколи не на диску.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Очистити історію';

  @override
  String get settingsWhyManualWayland =>
      'У Wayland про нове копіювання дізнається лише вікно на передньому плані. У GNOME обійти це неможливо, тому Ferret надсилає скопійоване, коли його вікно знову стає першим, або коли ви вибираєте «Надіслати буфер обміну» на пристрої чи в області сповіщень. У KDE Plasma і Sway встановіть wl-clipboard (версії 2.3 або новішої для Plasma 6.5 і новіших), і Ferret стежитиме сам.';

  @override
  String get settingsAutoSendBodyWayland =>
      'На цьому компʼютері копії надсилаються, поки вікно Ferret на передньому плані. Решту надсилайте кнопкою «Надіслати буфер обміну».';

  @override
  String get recentClips => 'Нещодавно скопійоване';

  @override
  String get recentClipsMenu => 'Нещодавно скопійоване…';

  @override
  String get recentClipsEmpty =>
      'Поки що нічого не скопійовано. Те, що ви копіюєте тут або на пристроях, зʼявиться тут.';

  @override
  String get recentClipsNote =>
      'Останні 20, зберігаються в памʼяті, доки Ferret не закрито. Приватні елементи тут ніколи не зʼявляються.';

  @override
  String recentClipsKeys(String keys) {
    return 'Відкривайте це в будь-якому застосунку за допомогою $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'З $device';
  }

  @override
  String get recentCopiedHere => 'Скопійовано тут';

  @override
  String get recentHidden =>
      'Попередній перегляд з цього пристрою тут приховано. Копіювання працює.';

  @override
  String get recentClipsDrag =>
      'Перетягніть елемент у будь-який застосунок, щоб вставити його.';
}
