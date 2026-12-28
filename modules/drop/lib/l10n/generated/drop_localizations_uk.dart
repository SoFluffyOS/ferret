// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class DropLocalizationsUk extends DropLocalizations {
  DropLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Файли';

  @override
  String get cardEmpty =>
      'Перетягніть файли сюди, щоб надіслати їх на ваші пристрої.';

  @override
  String get cardEmptyPhone => 'Надсилайте фото й файли на інші ваші пристрої.';

  @override
  String get otherApps => 'Дозволити іншим телефонам надсилати вам файли';

  @override
  String get sendFiles => 'Надіслати файли';

  @override
  String activityFrom(String what, String device) {
    return '$what від $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what для $device';
  }

  @override
  String get activityText => 'Текст';

  @override
  String activitySavedTo(String folder) {
    return 'Збережено в «$folder»';
  }

  @override
  String get activitySaved => 'Збережено';

  @override
  String get activitySent => 'Надіслано';

  @override
  String activityProgress(String done, String total) {
    return '$done із $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done із $total · залишилося $eta';
  }

  @override
  String get activityWaiting => 'Очікування відповіді…';

  @override
  String activityOffer(String device) {
    return '$device хоче надіслати';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Показати у Finder';

  @override
  String get guestTitle => 'Отримати файл через Quick Share або LocalSend';

  @override
  String get guestTitleLocalSend => 'Отримати файл через LocalSend';

  @override
  String get guestBody =>
      'Той, хто не спарений, може надіслати сюди один файл через Quick Share, LocalSend або Ferret. Більше він тут нічого не побачить. Закриється через 10 хвилин або коли надійде файл.';

  @override
  String get guestBodyLocalSend =>
      'Той, хто не спарений, може надіслати сюди один файл через LocalSend або Ferret. Більше він тут нічого не побачить. Закриється через 10 хвилин або коли надійде файл.';

  @override
  String get guestBodyFerret =>
      'Той, хто не спарений, може надіслати сюди один файл через Ferret. Більше він тут нічого не побачить. Закриється через 10 хвилин або коли надійде файл.';

  @override
  String get guestBodyQuickShare =>
      'Той, хто не спарений, може надіслати сюди один файл через Quick Share або Ferret. Більше він тут нічого не побачить. Закриється через 10 хвилин або коли надійде файл.';

  @override
  String get guestTitleQuickShare => 'Отримати файл через Quick Share';

  @override
  String get guestTitleFerret => 'Отримати файл через Ferret';

  @override
  String get guestAction => 'Дозволити раз';

  @override
  String get guestWaiting =>
      'Відкрито для одного файлу від гостя. На його пристрої потрібно вибрати назву нижче, а ви спершу підтвердите. Закривається, коли файл надійде.';

  @override
  String get guestUnseen =>
      'Не зʼявляється в нього? Готельні й гостьові мережі Wi-Fi часто розділяють пристрої. Спробуйте точку доступу на телефоні.';

  @override
  String get clearFinished => 'Очистити завершені';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Текст';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Очікування, поки $device прийме…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device хоче це надіслати';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'Для $device · $done із $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'Від $device · $done із $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/с · залишилося $eta';
  }

  @override
  String get statusVerifying => 'Перевірка файлу…';

  @override
  String statusSent(String device) {
    return 'Надіслано для $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Збережено ✓ · від $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'Від $device';
  }

  @override
  String get statusCancelled => 'Скасовано';

  @override
  String get statusDeclined => 'Відхилено';

  @override
  String failureDeclined(String device) {
    return '$device відхилив.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device не відповів вчасно.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device не в мережі. Передавання продовжиться, коли $device повернеться.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device не в мережі. Надсилання продовжиться, коли $device повернеться.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'Призупинено на $done із $total. Продовжиться, коли $device повернеться.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Очікування на $device. Надсилання почнеться, щойно $device повернеться.';
  }

  @override
  String noticePaused(String device) {
    return 'Призупинено з $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device не підʼєднано. На $device відкрийте Ferret, а потім спробуйте тут ще раз.';
  }

  @override
  String failureUnsupported(String device) {
    return 'Щоб отримувати файли, $device потрібна новіша версія Ferret.';
  }

  @override
  String get failureStorage =>
      'Не вдалося зберегти файл. Перевірте вільне місце й папку для отриманих файлів.';

  @override
  String failureStorageSending(String device) {
    return '$device не вдалося зберегти файл. Можливо, закінчилося місце.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Недостатньо місця для «$name»: потрібно $needed, вільно $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return 'На $device закінчилося місце: потрібно $needed, вільно $free';
  }

  @override
  String get actionStorageSettings => 'Відкрити налаштування';

  @override
  String get failureChecksum => 'Файл надійшов пошкодженим.';

  @override
  String get failureSourceChanged =>
      'Файл змінився або був переміщений під час надсилання.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device скасував.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device втратив це передавання. Надішліть ще раз.';
  }

  @override
  String failureProtocol(String device) {
    return 'Щось пішло не так із $device.';
  }

  @override
  String get actionOpen => 'Відкрити';

  @override
  String get actionReveal => 'Показати в папці';

  @override
  String get actionRetry => 'Спробувати ще раз';

  @override
  String get actionResume => 'Продовжити';

  @override
  String get actionCancel => 'Скасувати';

  @override
  String get actionAccept => 'Прийняти';

  @override
  String get actionDecline => 'Відхилити';

  @override
  String get actionCopy => 'Копіювати';

  @override
  String get actionDismiss => 'Закрити';

  @override
  String noticeSending(String device) {
    return 'Надсилання для $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Отримання від $device';
  }

  @override
  String noticeSent(String device) {
    return 'Надіслано для $device';
  }

  @override
  String noticeText(String device) {
    return 'Текст від $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Передавання з $device зупинено';
  }

  @override
  String noticeOffer(String device) {
    return '$device хоче вам щось надіслати';
  }

  @override
  String get noticeNoDevice => 'Немає пристрою для надсилання';

  @override
  String get noticeNoDeviceBody =>
      'Відкрийте Ferret на одному з ваших пристроїв і спробуйте ще раз.';

  @override
  String get noticeNothing => 'Нічого надсилати';

  @override
  String get noticeNothingBody =>
      'Папки поки що не можна надсилати. Виберіть файли всередині.';

  @override
  String get pickerTitle => 'На який пристрій надіслати?';

  @override
  String get settingsReceiveFolder => 'Папка для отриманих файлів';

  @override
  String get settingsChange => 'Змінити…';

  @override
  String get settingsUseDefault => 'Типова';

  @override
  String get settingsFolderName => 'Назва папки в «Завантаження»';

  @override
  String get settingsSave => 'Зберегти';

  @override
  String get settingsAutoAccept => 'Приймати з моїх пристроїв';

  @override
  String get settingsAutoAcceptBody =>
      'Файли з ваших пристроїв, з якими створено пару, одразу потрапляють у папку для отриманих файлів. Вимкніть, щоб підтверджувати кожен.';

  @override
  String failurePinRequired(String device) {
    return '$device просить PIN-код. Дізнайтеся його в власника й введіть.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Забагато неправильних PIN-кодів для $device. Зачекайте трохи й спробуйте ще раз.';
  }

  @override
  String failureBusy(String device) {
    return '$device зайнятий іншим передаванням. Спробуйте ще раз, коли воно завершиться.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Не вдалося звʼязатися з $device. На $device залиште LocalSend відкритим у тій самій мережі Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device не той пристрій, за який себе видає. Нічого не надіслано.';
  }

  @override
  String get actionEnterPin => 'Ввести PIN-код';

  @override
  String pinTitle(String device) {
    return 'PIN-код для $device';
  }

  @override
  String get pinLabel => 'PIN-код';

  @override
  String get pinSend => 'Надіслати';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Відбиток $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    return '$names і ще $count';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device не має пари з Ferret. Приймайте, лише якщо чекаєте на файл.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Пошук пристроїв LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'Пристроїв LocalSend не знайдено. На іншому пристрої відкрийте LocalSend у тій самій мережі Wi-Fi.';

  @override
  String get pickerNoDevices => 'Жоден із ваших пристроїв не підʼєднано.';

  @override
  String get pickerSearchAgain => 'Шукати ще раз';

  @override
  String get pickerLinkTitle => 'На який пристрій надіслати посилання?';

  @override
  String get pickerOpenTitle => 'Або відкрийте його там';

  @override
  String pickerOpenOn(String device) {
    return 'Відкрити на $device';
  }

  @override
  String noticeGone(String device) {
    return 'Не вдалося знайти $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'На $device відкрийте LocalSend, а потім надішліть ще раз.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Дозвольте пристроям із застосунком LocalSend надсилати сюди файли.';

  @override
  String get receiveStarting => 'Увімкнення…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Видно як $alias · залишилося $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Видно як $alias · завжди ввімкнено';
  }

  @override
  String get receiveCannotListen =>
      'Не вдалося запустити. Можливо, його блокує брандмауер або інший застосунок.';

  @override
  String get receiveNoIdentity =>
      'Не вдалося підготувати цей пристрій для LocalSend.';

  @override
  String get receiveTurnOn => 'Дозволити на 10 хв';

  @override
  String get receiveTryAgain => 'Спробувати ще раз';

  @override
  String get receiveStop => 'Зупинити';

  @override
  String get settingsLocalSend => 'Працювати з LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Надсилайте файли на пристрої із застосунком LocalSend і отримуйте від них, коли ви це ввімкнете. Кожен файл із LocalSend спершу запитує дозвіл.';

  @override
  String get settingsReceiveAlways => 'Завжди отримувати з LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Цей пристрій залишається видимим для пристроїв LocalSend у вашій мережі, в тому числі після перезапуску. Коли вимкнено, він видимий 10 хвилин, коли ви цього попросите.';

  @override
  String failureConnectionLost(String device) {
    return 'Зʼєднання з $device перервано. На $device надішліть ще раз.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Щось пішло не так із $device. На $device надішліть ще раз.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN-код $pin. Він має збігатися з тим, що на $device.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN-код $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Код $code. Він має збігатися з кодом на $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Код $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Перевірте, що $device показує код $code.';
  }

  @override
  String get pickerGuest => 'Ferret, не спарено';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Дозвольте телефонам Android без Ferret надсилати сюди файли.';

  @override
  String get quickShareFinishing => 'Більше не видно. Завершення передавання…';

  @override
  String get quickShareCannotAdvertise =>
      'Не вдалося стати видимим. Можливо, його блокує брандмауер або VPN.';

  @override
  String get quickShareTurnOn => 'Показувати 10 хв';

  @override
  String get settingsQuickShare => 'Працювати з Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Телефони Android можуть надсилати файли на цей пристрій через Quick Share, поки ви робите його видимим. Кожен файл спершу запитує дозвіл.';

  @override
  String get healthOk => 'Поки що нічого не надіслано';

  @override
  String healthArrive(String folder) {
    return 'Надходять у «$folder»';
  }

  @override
  String healthLastSent(String name) {
    return '$name отримав останнє надіслане вами';
  }

  @override
  String healthLastReceived(String name) {
    return 'Останнє, що надіслав $name, надійшло';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name відхилив останнє надіслане вами';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Ви відхилили останнє, що надіслав $name';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name скасував останнє передавання';
  }

  @override
  String get healthCancelledHere => 'Ви скасували останнє передавання';

  @override
  String healthNoAnswerThere(String name) {
    return '$name не відповів, коли ви надсилали востаннє';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Останнє, що надіслав $name, не прийняли вчасно';
  }

  @override
  String get healthSendAgain => 'Надішліть файли звідси ще раз.';

  @override
  String healthSendAgainThere(String name) {
    return 'На $name надішліть файли ще раз.';
  }

  @override
  String summaryFolder(String folder) {
    return 'У «$folder»';
  }

  @override
  String get summaryOff => 'Вимкнено';

  @override
  String get summaryAlwaysReceives => 'Завжди отримує';

  @override
  String get summaryReceivingNow => 'Отримує зараз';

  @override
  String get summaryReceivesOnAsk => 'Отримує, коли ви дозволите';

  @override
  String get summaryCannotReceive => 'Зараз не може отримувати';

  @override
  String sizeBytes(String value) {
    return '$value Б';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value КБ';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value МБ';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value ГБ';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds с',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours год',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хв',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return 'Перетягніть файли сюди, щоб надіслати їх на $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Виберіть фото й файли, щоб надіслати їх на $device.';
  }

  @override
  String get filesChoose => 'Вибрати файли…';

  @override
  String filesOffline(String device) {
    return '$device не підʼєднано. Надішліть файли, коли він зʼявиться в мережі.';
  }

  @override
  String get filesRecent => 'Надіслані й отримані';

  @override
  String filesNone(String device) {
    return 'Файли, які ви надсилаєте на $device, і ті, що він надсилає вам, зʼявляться тут.';
  }

  @override
  String get back => 'Назад';

  @override
  String progressWeak(String progress) {
    return 'Слабке зʼєднання · $progress';
  }

  @override
  String get actionTryAll => 'Спробувати всі ще раз';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret на $device застарів і не підтримує папки. Оновіть його або надішліть файли.';
  }

  @override
  String get actionSendLoose => 'Надіслати файли';

  @override
  String get filesChooseFolder => 'Вибрати папку…';

  @override
  String get sendFolder => 'Надіслати папку';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total файлів',
      many: '$total файлів',
      few: '$total файлів',
      one: '$total файлу',
    );
    return '$done із $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count посилання чи спеціального файлу',
      many: '$count посилань чи спеціальних файлів',
      few: '$count посилання чи спеціальні файли',
      one: '$count посилання чи спеціальний файл',
    );
    return 'Пропущено: $_temp0';
  }

  @override
  String get folderFilesApp => 'Файли › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому iPad',
        'other': 'цьому iPhone',
      },
    );
    return 'Залишайте Ferret відкритим на $_temp0, поки надсилаються файли.';
  }

  @override
  String get heldTitle =>
      'Надіслати те, що надійшло, поки Ferret був заблокований?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поки Ferret був заблокований, йому передали $count елемента.',
      many: 'Поки Ferret був заблокований, йому передали $count елементів.',
      few: 'Поки Ferret був заблокований, йому передали $count елементи.',
      one: 'Поки Ferret був заблокований, йому передали $count елемент.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Надіслати';

  @override
  String get heldDiscard => 'Видалити';
}
