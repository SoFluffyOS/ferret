// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class FindLocalizationsRu extends FindLocalizations {
  FindLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Поиск';

  @override
  String get ring => 'Позвонить';

  @override
  String get foundIt => 'Найдено';

  @override
  String get stop => 'Остановить';

  @override
  String get ringAgain => 'Позвонить снова';

  @override
  String get dismiss => 'Закрыть';

  @override
  String get done => 'Готово';

  @override
  String get ringingTitle => 'Ferret звонит';

  @override
  String ringingBody(String name) {
    return '$name ищет это устройство.';
  }

  @override
  String get ringingMuted =>
      'На этом устройстве выключен звук, поэтому оно только вибрирует.';

  @override
  String get ringingHere => 'Это устройство звонит';

  @override
  String findDevice(String name) {
    return 'Найти $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Просим $name зазвонить…';
  }

  @override
  String outgoingRinging(String name) {
    return 'Звонок на $name…';
  }

  @override
  String get outgoingRingingDetail =>
      'Звонит до 2 минут или пока кто-нибудь не нажмёт «Найдено».';

  @override
  String outgoingRingingMuted(String name) {
    return 'На $name выключен звук, поэтому устройство только вибрирует. На $name откройте Ferret → Настройки → Управление и включите «Звонок без звука».';
  }

  @override
  String outgoingFound(String name) {
    return '$name: устройство найдено.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name: звонок закончился сам.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Звонок на $name остановлен.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return 'Звонок на $name остановлен с другого устройства.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name: не удалось проиграть звук.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'На $name проверьте, работает ли звук, и позвоните снова.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name: нет ответа.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Убедитесь, что $name включено и в той же сети Wi-Fi, и позвоните снова.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name: пока не умеет звонить.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Обновите Ferret на $name и позвоните снова.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Связь с $name потеряна.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name продолжает звонить до 2 минут или пока кто-нибудь не нажмёт там «Найдено».';
  }

  @override
  String get settingsRingOnSilent => 'Звонок без звука';

  @override
  String get settingsRingOnSilentAndroid =>
      'Звонит на полной громкости, даже при выключенном звуке или в режиме «Не беспокоить». Потом громкость возвращается.';

  @override
  String get settingsRingOnSilentMac =>
      'Во время звонка включает звук и делает громче, а потом возвращает как было.';

  @override
  String get settingsFlashTorch => 'Мигать фонариком';

  @override
  String get settingsFlashTorchBody =>
      'Во время звонка мигает фонарик, чтобы устройство было видно в темноте.';

  @override
  String get settingsDndOn => 'Звонит даже в режиме «Не беспокоить».';

  @override
  String get settingsDndOff => 'Доступ к режиму «Не беспокоить» выключен';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этот планшет',
        'other': 'этот телефон',
      },
    );
    return 'Без него $_temp0 звонит при выключенном звуке, но молчит в режиме «Не беспокоить». Нажмите «Разрешить в настройках», найдите Ferret в списке и включите.';
  }

  @override
  String get settingsDndStillOff =>
      'Всё ещё выключено. Найдите Ferret в списке, включите и вернитесь.';

  @override
  String get settingsAllow => 'Разрешить в настройках';

  @override
  String get settingsOpenFailed =>
      'Не удалось открыть настройки. Откройте «Настройки», затем «Уведомления», «Доступ к режиму „Не беспокоить“» и включите Ferret.';

  @override
  String get settingsFullScreenOff =>
      'Экран звонка не может появиться поверх экрана блокировки';

  @override
  String get settingsFullScreenHowTo =>
      'Вы всё равно услышите звонок и получите уведомление. Разрешите полноэкранные уведомления, чтобы сразу видеть кнопку «Найдено».';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Этот iPad',
        'other': 'Этот iPhone',
      },
    );
    return '$_temp0 звонит, даже когда звук выключен, только пока Ferret открыт. iOS останавливает приложения вскоре после того, как они уходят с экрана.';
  }

  @override
  String get settingsLimitDesktop =>
      'Звонит с текущей громкостью. Чтобы услышать, не выключайте звук.';

  @override
  String get settingsLimitNoPlayer =>
      'Проигрыватель звука не найден, поэтому этот компьютер не может звонить. Установите pw-play, paplay или aplay.';

  @override
  String get settingsTestRing => 'Проверить звонок';

  @override
  String get settingsTestRingBody => 'Это устройство звонит 5 секунд.';

  @override
  String get summaryOnSilent => 'Звонит без звука';

  @override
  String get summaryQuietOnSilent => 'Молчит без звука';

  @override
  String get summaryQuietInDnd => 'Молчит в режиме «Не беспокоить»';

  @override
  String get summaryCurrentVolume => 'Звонит с текущей громкостью';

  @override
  String get summaryWhileOpen => 'Звонит, пока Ferret открыт';

  @override
  String get summaryCantRing => 'Пока не может звонить';

  @override
  String healthChecking(String name) {
    return 'Проверяем $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'На $name откройте Ferret → Настройки → Управление и нажмите «Разрешить в настройках» под пунктом «Звонок без звука».';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'На $name обновите Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Звонит, даже без звука';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Звонит, но молчит без звука';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Звонит, только пока Ferret открыт на $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Режим «Не беспокоить» заглушает $name';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name: нет ответа на последний звонок';
  }

  @override
  String healthNoSound(String name) {
    return '$name: в прошлый раз не удалось проиграть звук';
  }

  @override
  String healthUnsupported(String name) {
    return 'Нужно обновить Ferret на $name';
  }

  @override
  String ringToFind(String name) {
    return 'Позвонить на $name, чтобы найти';
  }
}
