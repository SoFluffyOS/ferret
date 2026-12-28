// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class DropLocalizationsRu extends DropLocalizations {
  DropLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Файлы';

  @override
  String get cardEmpty =>
      'Перетащите сюда файлы, чтобы отправить их на свои устройства.';

  @override
  String get cardEmptyPhone =>
      'Отправляйте фото и файлы на свои другие устройства.';

  @override
  String get otherApps => 'Разрешить другим телефонам отправлять вам файлы';

  @override
  String get sendFiles => 'Отправить файлы';

  @override
  String activityFrom(String what, String device) {
    return '$what с $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what на $device';
  }

  @override
  String get activityText => 'Текст';

  @override
  String activitySavedTo(String folder) {
    return 'Сохранено в папку «$folder»';
  }

  @override
  String get activitySaved => 'Сохранено';

  @override
  String get activitySent => 'Отправлено';

  @override
  String activityProgress(String done, String total) {
    return '$done из $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done из $total · осталось $eta';
  }

  @override
  String get activityWaiting => 'Ждём ответа…';

  @override
  String activityOffer(String device) {
    return '$device хочет отправить';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Показать в Finder';

  @override
  String get guestTitle => 'Получить файл через Quick Share или LocalSend';

  @override
  String get guestTitleLocalSend => 'Получить файл через LocalSend';

  @override
  String get guestBody =>
      'Тот, кто не сопряжён, может отправить сюда один файл через Quick Share, LocalSend или Ferret. Больше он здесь ничего не увидит. Закроется через 10 минут или когда придёт файл.';

  @override
  String get guestBodyLocalSend =>
      'Тот, кто не сопряжён, может отправить сюда один файл через LocalSend или Ferret. Больше он здесь ничего не увидит. Закроется через 10 минут или когда придёт файл.';

  @override
  String get guestBodyFerret =>
      'Тот, кто не сопряжён, может отправить сюда один файл через Ferret. Больше он здесь ничего не увидит. Закроется через 10 минут или когда придёт файл.';

  @override
  String get guestBodyQuickShare =>
      'Тот, кто не сопряжён, может отправить сюда один файл через Quick Share или Ferret. Больше он здесь ничего не увидит. Закроется через 10 минут или когда придёт файл.';

  @override
  String get guestTitleQuickShare => 'Получить файл через Quick Share';

  @override
  String get guestTitleFerret => 'Получить файл через Ferret';

  @override
  String get guestAction => 'Разрешить один раз';

  @override
  String get guestWaiting =>
      'Открыто для одного файла от гостя. На его устройстве нужно выбрать имя ниже, а вы сначала подтверждаете. Закроется, когда файл придёт.';

  @override
  String get guestUnseen =>
      'Не появляетесь у гостя? Wi-Fi в отелях и гостевые сети часто разделяют устройства. Попробуйте точку доступа на телефоне.';

  @override
  String get clearFinished => 'Убрать завершённые';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Текст';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Ждём, пока $device примет…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device хочет отправить это';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'На $device · $done из $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'С $device · $done из $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/с · осталось $eta';
  }

  @override
  String get statusVerifying => 'Проверка файла…';

  @override
  String statusSent(String device) {
    return 'Отправлено на $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Сохранено ✓ · с $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'С $device';
  }

  @override
  String get statusCancelled => 'Отменено';

  @override
  String get statusDeclined => 'Отклонено';

  @override
  String failureDeclined(String device) {
    return '$device: отклонено.';
  }

  @override
  String failureTimedOut(String device) {
    return 'Нет ответа от $device: время вышло.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device не в сети. Передача продолжится, когда $device снова появится.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device не в сети. Отправка продолжится, когда $device снова появится.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'Приостановлено: $done из $total. Продолжится, когда $device снова появится.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Ждём $device. Продолжится сразу, как $device появится.';
  }

  @override
  String noticePaused(String device) {
    return 'Приостановлено: $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device не подключено. На $device откройте Ferret, затем повторите здесь.';
  }

  @override
  String failureUnsupported(String device) {
    return 'Чтобы получать файлы, на $device нужна более новая версия Ferret.';
  }

  @override
  String get failureStorage =>
      'Не удалось сохранить файл. Проверьте свободное место и папку для получения.';

  @override
  String failureStorageSending(String device) {
    return '$device не удалось сохранить файл. Возможно, там нет места.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Не хватает места для «$name»: нужно $needed, свободно $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return 'На $device не хватает места: нужно $needed, свободно $free';
  }

  @override
  String get actionStorageSettings => 'Открыть настройки';

  @override
  String get failureChecksum => 'Файл пришёл повреждённым.';

  @override
  String get failureSourceChanged =>
      'Файл изменился или был перемещён во время отправки.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device: отменено.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device: передача потеряна. Отправьте снова.';
  }

  @override
  String failureProtocol(String device) {
    return 'Что-то пошло не так с $device.';
  }

  @override
  String get actionOpen => 'Открыть';

  @override
  String get actionReveal => 'Показать в папке';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get actionResume => 'Продолжить';

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionAccept => 'Принять';

  @override
  String get actionDecline => 'Отклонить';

  @override
  String get actionCopy => 'Копировать';

  @override
  String get actionDismiss => 'Закрыть';

  @override
  String noticeSending(String device) {
    return 'Отправка на $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Получение с $device';
  }

  @override
  String noticeSent(String device) {
    return 'Отправлено на $device';
  }

  @override
  String noticeText(String device) {
    return 'Текст с $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Передача с $device прервана';
  }

  @override
  String noticeOffer(String device) {
    return '$device хочет вам что-то отправить';
  }

  @override
  String get noticeNoDevice => 'Некуда отправлять';

  @override
  String get noticeNoDeviceBody =>
      'Откройте Ferret на одном из своих устройств и повторите.';

  @override
  String get noticeNothing => 'Нечего отправлять';

  @override
  String get noticeNothingBody =>
      'Папки пока отправлять нельзя. Выберите файлы внутри папки.';

  @override
  String get pickerTitle => 'На какое устройство отправить?';

  @override
  String get settingsReceiveFolder => 'Папка для получения';

  @override
  String get settingsChange => 'Изменить…';

  @override
  String get settingsUseDefault => 'По умолчанию';

  @override
  String get settingsFolderName => 'Название папки в «Загрузках»';

  @override
  String get settingsSave => 'Сохранить';

  @override
  String get settingsAutoAccept => 'Принимать с моих устройств';

  @override
  String get settingsAutoAcceptBody =>
      'Файлы с ваших подключённых устройств сразу попадают в папку для получения. Выключите, чтобы подтверждать каждый.';

  @override
  String failurePinRequired(String device) {
    return '$device просит PIN-код. Узнайте его у владельца и введите.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Слишком много неверных PIN-кодов для $device. Подождите немного и повторите.';
  }

  @override
  String failureBusy(String device) {
    return '$device занято другой передачей. Повторите, когда она закончится.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Не удалось связаться с $device. На $device оставьте LocalSend открытым, в той же сети Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device не то устройство, за которое себя выдаёт. Ничего не отправлено.';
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
  String get pinSend => 'Отправить';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Отпечаток $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
    );
    return '$names и ещё $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device не подключено к Ferret. Принимайте, только если ждёте файлы.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Поиск устройств LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'Устройства LocalSend не найдены. На другом устройстве откройте LocalSend, в той же сети Wi-Fi.';

  @override
  String get pickerNoDevices => 'Ни одно из ваших устройств не подключено.';

  @override
  String get pickerSearchAgain => 'Искать снова';

  @override
  String get pickerLinkTitle => 'На какое устройство отправить ссылку?';

  @override
  String get pickerOpenTitle => 'Или откройте её там';

  @override
  String pickerOpenOn(String device) {
    return 'Открыть на $device';
  }

  @override
  String noticeGone(String device) {
    return 'Не удалось найти $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'На $device откройте LocalSend и отправьте снова.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Разрешить устройствам с приложением LocalSend отправлять сюда.';

  @override
  String get receiveStarting => 'Включение…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Видно как $alias · осталось $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Видно как $alias · всегда включено';
  }

  @override
  String get receiveCannotListen =>
      'Не удалось запустить. Возможно, мешает брандмауэр или другое приложение.';

  @override
  String get receiveNoIdentity =>
      'Не удалось подготовить это устройство для LocalSend.';

  @override
  String get receiveTurnOn => 'Разрешить на 10 мин';

  @override
  String get receiveTryAgain => 'Повторить';

  @override
  String get receiveStop => 'Остановить';

  @override
  String get settingsLocalSend => 'Работать с LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Отправляйте файлы на устройства с приложением LocalSend и получайте от них, когда это включено. Каждый файл из LocalSend сначала спрашивает вас.';

  @override
  String get settingsReceiveAlways => 'Всегда принимать из LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Устройство остаётся видимым для устройств LocalSend в вашей сети, в том числе после перезапуска. Если выключить, оно видно 10 минут по вашему запросу.';

  @override
  String failureConnectionLost(String device) {
    return 'Связь с $device прервана. На $device отправьте снова.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Что-то пошло не так с $device. На $device отправьте снова.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN-код $pin. Он должен совпадать с кодом на $device.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN-код $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Код $code. Он должен совпадать с кодом на $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Код $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Проверьте, что $device показывает код $code.';
  }

  @override
  String get pickerGuest => 'Ferret, не сопряжено';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Разрешить телефонам на Android без Ferret отправлять сюда.';

  @override
  String get quickShareFinishing => 'Больше не видно. Завершается передача…';

  @override
  String get quickShareCannotAdvertise =>
      'Не удалось стать видимым. Возможно, мешает брандмауэр или VPN.';

  @override
  String get quickShareTurnOn => 'Показать на 10 мин';

  @override
  String get settingsQuickShare => 'Работать с Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Телефоны на Android могут отправлять файлы на это устройство через Quick Share, пока оно видно. Каждый файл сначала спрашивает вас.';

  @override
  String get healthOk => 'Пока ничего не отправлено';

  @override
  String healthArrive(String folder) {
    return 'Приходят в папку «$folder»';
  }

  @override
  String healthLastSent(String name) {
    return 'Последнее, что вы отправили, дошло до $name';
  }

  @override
  String healthLastReceived(String name) {
    return 'Последняя отправка от $name дошла';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name: последняя отправка отклонена';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Вы отклонили последнюю отправку от $name';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name: последняя передача отменена';
  }

  @override
  String get healthCancelledHere => 'Вы отменили последнюю передачу';

  @override
  String healthNoAnswerThere(String name) {
    return '$name: нет ответа на последнюю отправку';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Последняя отправка от $name не принята вовремя';
  }

  @override
  String get healthSendAgain => 'Отправьте файлы отсюда ещё раз.';

  @override
  String healthSendAgainThere(String name) {
    return 'На $name отправьте файлы ещё раз.';
  }

  @override
  String summaryFolder(String folder) {
    return 'В папку «$folder»';
  }

  @override
  String get summaryOff => 'Выкл.';

  @override
  String get summaryAlwaysReceives => 'Всегда принимает';

  @override
  String get summaryReceivingNow => 'Идёт получение';

  @override
  String get summaryReceivesOnAsk => 'Принимает, когда вы разрешите';

  @override
  String get summaryCannotReceive => 'Сейчас не может принимать';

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
      other: '$minutes мин',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ч',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return 'Перетащите сюда файлы, чтобы отправить их на $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Выберите фото и файлы для отправки на $device.';
  }

  @override
  String get filesChoose => 'Выбрать файлы…';

  @override
  String filesOffline(String device) {
    return '$device не подключено. Отправьте файлы, когда устройство подключится.';
  }

  @override
  String get filesRecent => 'Отправленные и полученные';

  @override
  String filesNone(String device) {
    return 'Здесь появятся файлы, которые вы отправляете на $device, и те, что оно отправляет вам.';
  }

  @override
  String get back => 'Назад';

  @override
  String progressWeak(String progress) {
    return 'Слабый сигнал · $progress';
  }

  @override
  String get actionTryAll => 'Повторить все';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Версия Ferret на $device слишком старая для папок. Обновите её или отправьте файлы по отдельности.';
  }

  @override
  String get actionSendLoose => 'Отправить файлы';

  @override
  String get filesChooseFolder => 'Выбрать папку…';

  @override
  String get sendFolder => 'Отправить папку';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total файла',
      many: '$total файлов',
      few: '$total файлов',
      one: '$total файла',
    );
    return '$done из $_temp0';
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
      other: '$count ссылки или особого файла',
      many: '$count ссылок или особых файлов',
      few: '$count ссылки или особых файла',
      one: '$count ссылка или особый файл',
    );
    return 'Пропущено: $_temp0';
  }

  @override
  String get folderFilesApp => 'Файлы › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом iPad',
        'other': 'этом iPhone',
      },
    );
    return 'Пока отправляют, держите Ferret открытым на $_temp0.';
  }

  @override
  String get heldTitle =>
      'Отправить то, что пришло, пока Ferret был заблокирован?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пока Ferret был заблокирован, ему передали $count элемента.',
      many: 'Пока Ferret был заблокирован, ему передали $count элементов.',
      few: 'Пока Ferret был заблокирован, ему передали $count элемента.',
      one: 'Пока Ferret был заблокирован, ему передали $count элемент.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Отправить';

  @override
  String get heldDiscard => 'Удалить';
}
