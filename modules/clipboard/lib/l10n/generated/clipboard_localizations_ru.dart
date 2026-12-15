// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class ClipboardLocalizationsRu extends ClipboardLocalizations {
  ClipboardLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Буфер обмена';

  @override
  String sentTo(String devices) {
    return 'Отправлено: $devices';
  }

  @override
  String get sentNowhere =>
      'Скопировано здесь, ни одно устройство не подключено';

  @override
  String get sentWaiting => 'Ждём подключения устройства';

  @override
  String sentWhenBack(String devices) {
    return 'Отправлено на $devices, когда устройство снова появилось в сети';
  }

  @override
  String get skippedSensitive => 'Не синхронизировано: помечено как личное';

  @override
  String get skippedImagesOff => 'Не синхронизировано: изображения выключены';

  @override
  String get skippedTooLarge => 'Не синхронизировано: слишком большой размер';

  @override
  String writeFailed(String device) {
    return 'Получено с $device, но в буфер обмена пока не попало. Нажмите «Копировать».';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Скопировано на $device';
  }

  @override
  String get activityNotSent => 'Буфер обмена не отправлен';

  @override
  String activityQuote(String text) {
    return '«$text»';
  }

  @override
  String get imageLabel => 'Изображение';

  @override
  String get privateCleared => 'Личный элемент, удалён из памяти';

  @override
  String get privateHidden => 'Личный элемент';

  @override
  String get copy => 'Копировать';

  @override
  String get copied => 'Скопировано';

  @override
  String get sendClipboard => 'Отправить буфер обмена';

  @override
  String get offerBackgroundSend =>
      'Отправляйте всё, что копируете, автоматически, даже в фоновом режиме.';

  @override
  String get offerTurnOn => 'Включить';

  @override
  String get offerTile =>
      'Отправляйте буфер обмена одним нажатием с элемента Ferret в быстрых настройках.';

  @override
  String get offerAddTile => 'Добавить элемент';

  @override
  String get resultSent => 'Отправлено.';

  @override
  String get resultNothingToSend =>
      'Буфер обмена пуст или в нём не текст и не изображение.';

  @override
  String get resultDuplicate => 'Уже отправлено.';

  @override
  String get resultSensitive =>
      'Не отправлено: приложение, из которого вы копировали, пометило это как личное. Чтобы отправлять такое, включите «Включать пароли» в Настройки → Буфер обмена.';

  @override
  String get resultImagesOff =>
      'Не отправлено: изображения выключены. Чтобы отправлять их, включите «Изображения» в Настройки → Буфер обмена.';

  @override
  String get resultTooLarge => 'Не отправлено: больше допустимого размера.';

  @override
  String get resultNoDevices =>
      'Ни одно устройство не подключено. Откройте Ferret на другом устройстве в той же сети Wi-Fi.';

  @override
  String get resultFailed =>
      'Не удалось связаться с вашими устройствами. Проверьте, что они в той же сети Wi-Fi, и повторите.';

  @override
  String get summarySyncs => 'Синхронизируется само';

  @override
  String get summarySends => 'Отправляется само';

  @override
  String get summaryByHand => 'Отправка вручную';

  @override
  String get healthSyncs => 'Синхронизируется само';

  @override
  String get healthByHand => 'Отправка вручную';

  @override
  String healthOnlyHereSends(String name) {
    return 'Здесь отправляется само. Устройство $name отправляет вручную.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return 'Устройство $name отправляет само. Отсюда отправляйте вручную.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Нужно обновить Ferret на $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Отправка в фоне остановилась: Shizuku или root больше не включены. Настройте их снова в Настройки → Управление → Расширенные возможности.';

  @override
  String get settingsAutoSend => 'Отправлять автоматически';

  @override
  String get settingsAutoSendBody =>
      'Отправлять скопированное здесь на ваши подключённые устройства.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Этот планшет разрешает',
        'other': 'Этот телефон разрешает',
      },
    );
    return '$_temp0 это только для копий, сделанных в самом Ferret. Для остального используйте «Отправить буфер обмена».';
  }

  @override
  String get settingsBackgroundSend => 'Отправлять автоматически в фоне';

  @override
  String get settingsBackgroundSendBody =>
      'Отправлять текст, скопированный в любом приложении, в том числе когда Ferret закрыт. Работает через Shizuku или root. Изображения по-прежнему отправляются через «Отправить буфер обмена».';

  @override
  String get settingsWhyManual => 'Зачем «Отправить буфер обмена»?';

  @override
  String get settingsWhyManualAndroid =>
      'Android не позволяет приложениям читать буфер обмена в фоне. Скопируйте, затем нажмите «Отправить буфер обмена» в Ferret, в его уведомлении или на элементе быстрых настроек.';

  @override
  String get settingsWhyManualIos =>
      'iPhone даёт приложениям читать буфер обмена только по вашему запросу. Скопируйте, затем нажмите «Отправить буфер обмена».';

  @override
  String get settingsBackgroundSendLocked =>
      'Нужен Shizuku или root. Настройте один из них в Настройки → Управление → Расширенные возможности.';

  @override
  String get settingsAutoReceive => 'Получать автоматически';

  @override
  String get settingsAutoReceiveBody =>
      'Сразу помещать присланное с ваших устройств в этот буфер обмена. Если выключить, нажимайте «Копировать» рядом с полученным.';

  @override
  String get settingsImages => 'Изображения';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Синхронизировать скопированные изображения размером до $megabytes МБ.';
  }

  @override
  String get settingsSensitive => 'Включать пароли';

  @override
  String settingsSensitiveBody(int minutes) {
    return 'По умолчанию выключено: скопированные пароли пропускаются. Если включить, они синхронизируются и стираются через $minutes мин.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента в истории, только в памяти.',
      many: '$count элементов в истории, только в памяти.',
      few: '$count элемента в истории, только в памяти.',
      one: '$count элемент в истории, только в памяти.',
      zero: 'История пуста. Она хранится только в памяти, не на диске.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Очистить историю';

  @override
  String get settingsWhyManualWayland =>
      'В Wayland о новом копировании узнаёт только окно на переднем плане. В GNOME обойти это нельзя, поэтому Ferret отправит скопированное, когда его окно снова окажется впереди, или когда вы выберете «Отправить буфер обмена» на устройстве или в трее. В KDE Plasma и Sway установите wl-clipboard (версии 2.3 или новее в Plasma 6.5 и позже), и Ferret будет следить сам.';

  @override
  String get settingsAutoSendBodyWayland =>
      'На этом компьютере копии отправляются, пока окно Ferret на переднем плане. Для остального используйте «Отправить буфер обмена».';

  @override
  String get recentClips => 'Недавние фрагменты';

  @override
  String get recentClipsMenu => 'Недавние фрагменты…';

  @override
  String get recentClipsEmpty =>
      'Пока ничего не скопировано. Здесь появится всё, что вы копируете здесь и на своих устройствах.';

  @override
  String get recentClipsNote =>
      'Последние 20, хранятся в памяти, пока Ferret не закроется. Личные элементы здесь не показываются.';

  @override
  String recentClipsKeys(String keys) {
    return 'Откройте это из любого приложения: $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'С $device';
  }

  @override
  String get recentCopiedHere => 'Скопировано здесь';

  @override
  String get recentHidden =>
      'Просмотр с этого устройства здесь скрыт. Копирование работает.';

  @override
  String get recentClipsDrag =>
      'Перетащите фрагмент в любое приложение, чтобы вставить его туда.';
}
