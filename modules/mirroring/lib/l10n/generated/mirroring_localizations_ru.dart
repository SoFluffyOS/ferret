// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class MirroringLocalizationsRu extends MirroringLocalizations {
  MirroringLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Экран';

  @override
  String get showScreen => 'Показать экран';

  @override
  String windowTitle(String device) {
    return '$device — Экран';
  }

  @override
  String inWindowTitle(String device) {
    return 'Экран $device открыт в отдельном окне';
  }

  @override
  String get bringToFront => 'Вынести на передний план';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Смотреть экран $device на $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device спрашивает каждый раз, если только устройство не подключено по разрешённому кабелю.';
  }

  @override
  String get stop => 'Остановить';

  @override
  String get cancel => 'Отмена';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get back => 'Назад';

  @override
  String get dismiss => 'Закрыть';

  @override
  String get fullScreen => 'Во весь экран';

  @override
  String get exitFullScreen => 'Выйти из полноэкранного режима';

  @override
  String requestingTitle(String device) {
    return 'Запрашиваем разрешение у $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Ответьте на $device';
  }

  @override
  String waitingBody(String device) {
    return 'На $device выберите показ всего экрана, затем «Начать».';
  }

  @override
  String startingTitle(String device) {
    return 'На $device разрешили показ';
  }

  @override
  String get startingBody => 'Ждём первое изображение…';

  @override
  String screenOffTitle(String device) {
    return 'Экран $device выключен';
  }

  @override
  String screenOffBody(String device) {
    return 'Разбудите $device, чтобы снова увидеть экран.';
  }

  @override
  String endDeniedTitle(String device) {
    return 'На $device отказали';
  }

  @override
  String endDeniedBody(String device) {
    return 'На $device нажали «Отмена».';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'На $device никто не ответил';
  }

  @override
  String endTimedOutBody(String device) {
    return 'Вопрос остаётся на $device в течение минуты. Включите экран $device и спросите снова.';
  }

  @override
  String endBusyTitle(String device) {
    return 'Экран $device уже показывается';
  }

  @override
  String get endBusyBody =>
      'Телефон может показывать экран только одному устройству за раз. Сначала остановите другое.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device не может показывать экран';
  }

  @override
  String get endUnsupportedBody =>
      'Для показа экрана нужен телефон на Android с Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Показ экрана выключен на $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'На $device: откройте Ferret → «Настройки» → «На компьютер» и включите «Разрешить моим компьютерам запрашивать показ этого экрана». Затем найдите там $_temp0 и проверьте, что ему разрешено спрашивать.';
  }

  @override
  String endCannotAskTitle(String device) {
    return 'Не удалось показать вопрос на $device';
  }

  @override
  String endCannotAskBody(String device) {
    return 'На $device: откройте Ferret или разрешите его уведомления. Затем спросите снова.';
  }

  @override
  String endVersionTitle(String device) {
    return 'Для $device нужна более новая версия Ferret';
  }

  @override
  String endVersionBody(String device) {
    return 'Обновите Ferret на $device и повторите попытку.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return '$device не может передать изображение, которое покажет $_temp0';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Обновите Ferret на $device и на $_temp0, затем повторите попытку.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return 'Нет подключения к $device';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'На $device: откройте Ferret. Он в той же сети Wi-Fi, что и $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return 'Нет ответа от $device';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'На $device: откройте Ferret. Затем повторите попытку.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Остановлено на $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'На $device нажали «Остановить».';
  }

  @override
  String endSystemEndedTitle(String device) {
    return 'Показ с $device остановлен';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android останавливает показ, когда $device блокируется или когда его останавливают в строке состояния. Разблокируйте $device и покажите экран снова.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Потеряна связь с $device';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Убедитесь, что устройство $device включено и находится в той же сети Wi-Fi, что и $_temp0.';
  }

  @override
  String get endFailedTitle => 'Изображение пропало';

  @override
  String endFailedBody(String device) {
    return 'Не удалось захватить экран $device.';
  }

  @override
  String get endDecoderFailedTitle =>
      'Не удалось показать изображение на этом компьютере';

  @override
  String endDecoderFailedBody(String device) {
    return 'Видео с $device не воспроизвелось здесь.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Этот компьютер пока не может воспроизвести видео';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Чтобы показать здесь $device, установите $package и повторите попытку.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Чтобы показать здесь $device, Windows нужен Media Feature Pack. Windows 11: Параметры → Система → Дополнительные компоненты → Просмотреть компоненты. Windows 10: Параметры → Приложения → Приложения и возможности → Дополнительные компоненты → Добавить компонент. Установите его, перезагрузите компьютер и повторите попытку.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps кадр/с';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Мбит/с';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
    );
    return 'Пропущено: $_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Экран $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Показ экрана на $device';
  }

  @override
  String sharingBody(String time) {
    return 'Всё, что на этом экране, видно там. С $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device хочет видеть этот экран';
  }

  @override
  String get askingBody =>
      'Ответьте на запрос Android. Если его не видно, нажмите уведомление от Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Экран $_temp0 был виден на $device: $duration, $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Вы смотрели экран $device: $duration, $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds с',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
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
  String get noticeAskBody => 'Нажмите, чтобы ответить';

  @override
  String get noticeAskChannel => 'Запросы на показ экрана';

  @override
  String get noticeSharingBody => 'Всё, что на этом экране, видно там';

  @override
  String get noticeSharingChannel => 'Показ экрана';

  @override
  String get settingsAllow =>
      'Разрешить моим компьютерам запрашивать показ этого экрана';

  @override
  String get settingsAllowBody =>
      'Android спрашивает каждый раз. Пока вы не разрешите, ничего не показывается.';

  @override
  String sharingTitleSound(String device) {
    return 'Показ экрана и звука на $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Всё, что на этом экране, видно там, со звуком. С $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Всё, что на этом экране, видно там, со звуком';

  @override
  String get settingsSendSound => 'Передавать и звук';

  @override
  String get settingsSendSoundBody =>
      'Компьютеры, показывающие этот экран, слышат и то, что он воспроизводит: музыку, видео, игры. Только пока экран показывается, и никогда не микрофон. Некоторые приложения блокируют это и остаются без звука.';

  @override
  String get settingsSendSoundPermission =>
      'Android называет это разрешение «Запись аудио» и относит его к разделу «Микрофон». Ferret захватывает только то, что воспроизводит телефон.';

  @override
  String get settingsSendSoundDenied =>
      'Android не разрешил это. Чтобы изменить, откройте Ferret в настройках приложений Android, затем «Разрешения» → «Микрофон».';

  @override
  String get settingsSendSoundUnsupported =>
      'Для передачи звука нужен Android 10 или новее.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Этот планшет',
        'other': 'Этот телефон',
      },
    );
    return '$_temp0 не может захватывать свой экран';
  }

  @override
  String get settingsHistoryTitle => 'История';

  @override
  String get settingsHistoryEmptyShared => 'Этот экран пока никто не видел.';

  @override
  String get clearHistory => 'Очистить историю';

  @override
  String get settingsPerDevice =>
      'Чтобы запретить компьютеру спрашивать, откройте его на главной странице.';

  @override
  String get summaryOff => 'Выкл.';

  @override
  String get summaryAsks => 'Спрашивает каждый раз';

  @override
  String get summaryCantCapture => 'Захват недоступен';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Запрашивать показ экрана $_temp0';
  }

  @override
  String get permissionAskOff =>
      'Показ экрана выключен для всех компьютеров. Включите его в «Настройки» → «На компьютер».';

  @override
  String healthAsks(String device) {
    return 'Спрашивает на $device каждый раз';
  }

  @override
  String get healthTryAgainHelp => 'Нажмите «Показать экран», чтобы повторить.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'Выключено на $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Откройте «Настройки» → «На компьютер» и включите «Разрешить моим компьютерам запрашивать показ этого экрана».';

  @override
  String healthShareBlocked(String device) {
    return 'Выключено для $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Включите «Запрашивать показ экрана $_temp0» для $device ниже на этой странице.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Сейчас видит экран $_temp0';
  }

  @override
  String get healthShareAsks => 'Спрашивает вас каждый раз';

  @override
  String get healthViewing => 'Показывает свой экран здесь';

  @override
  String healthTurnedOff(String device) {
    return 'Выключено на $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device не может показывать экран';
  }

  @override
  String healthCannotAsk(String device) {
    return 'Не удалось показать вопрос на $device';
  }

  @override
  String healthFailed(String device) {
    return 'Не удалось захватить экран $device';
  }

  @override
  String get healthDecoderFailed =>
      'Не удалось показать изображение на этом компьютере';

  @override
  String get healthDecoderMissing =>
      'Этому компьютеру сначала нужен видеодекодер';

  @override
  String get targetCable => 'Кабель';

  @override
  String get targetWireless => 'Отладка по Wi-Fi';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Установите платформенные инструменты Android (в них есть adb) на $_temp0. Эта страница обновится сама.';
  }

  @override
  String get setupDownloadToolTitle =>
      'Получить вспомогательный инструмент Android';

  @override
  String get setupDownloadToolBody =>
      'Ferret один раз скачает платформенные инструменты Android с сайта Google, около 16 МБ.';

  @override
  String get download => 'Скачать';

  @override
  String get downloading => 'Скачивание…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Скачивание не завершилось. Проверьте подключение к интернету на $_temp0 и повторите попытку.';
  }

  @override
  String get setupStartToolTitle =>
      'Запустить вспомогательный инструмент Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Ferret не может запустить adb на $_temp0. Откройте Android Studio или выполните в Терминале команду adb start-server. Эта страница обновится сама.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Ferret нужно ваше разрешение на $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Разрешите Ferret в разделе «Локальная сеть» в настройках конфиденциальности $_temp0.';
  }

  @override
  String get buttonBack => 'Назад';

  @override
  String get buttonHome => 'Домой';

  @override
  String get buttonRecents => 'Недавние';

  @override
  String get receiverAirplayTitle => 'Показывать экраны iPhone и iPad здесь';

  @override
  String get receiverAirplayBody =>
      'Этот компьютер появится в разделе «Повтор экрана» в Пункте управления на iPhone. Перед показом вас спросят.';

  @override
  String get receiverOtherTitle =>
      'Разрешить другим устройствам показывать сюда свой экран';

  @override
  String get receiverOtherBody => 'Перед показом вас спросят.';

  @override
  String allowTitle(String device) {
    return '$device хочет показать здесь свой экран';
  }

  @override
  String get allow => 'Показать';

  @override
  String get dontAllow => 'Запретить';

  @override
  String get close => 'Закрыть';

  @override
  String get showAgain => 'Показать снова';

  @override
  String get askAgain => 'Спросить снова';

  @override
  String askAgainIn(String time) {
    return 'Спросить снова можно через $time.';
  }

  @override
  String get how => 'Как';

  @override
  String get why => 'Почему?';

  @override
  String get wake => 'Разбудить';

  @override
  String get notMine => 'Не моё';

  @override
  String get showIt => 'Показать';

  @override
  String startingCableTitle(String device) {
    return 'Показываем $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'На $device ничего нет? Откройте уведомление от Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android спрашивает каждый раз. Ferret не может это пропустить и не стал бы.';

  @override
  String timeLeft(String time) {
    return 'Осталось: $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Повторное подключение к $device…';
  }

  @override
  String lostTitle(String device) {
    return 'Потеряна связь с $device';
  }

  @override
  String lostBody(String device) {
    return 'Показ возобновится, когда $device снова будет на связи.';
  }

  @override
  String lostCableBody(String device) {
    return 'Снова подключите $device кабелем. Изображение вернётся само.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Это начнётся само, когда $device подключится.';
  }

  @override
  String get orDivider => 'или';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этому Mac',
        'windows': 'этому компьютеру',
        'other': 'этому компьютеру',
      },
    );
    return 'Подключите $device к $_temp0';
  }

  @override
  String get plugInBody => 'На нём можно также нажимать и печатать.';

  @override
  String get buttonRotate => 'Повернуть';

  @override
  String get buttonKeyboard => 'Клавиатура';

  @override
  String get buttonScreenshot => 'Снимок экрана';

  @override
  String screenshotSaved(String folder) {
    return 'Сохранено в $folder';
  }

  @override
  String get screenshotFailed => 'Не удалось сохранить снимок экрана.';

  @override
  String get showInFinder => 'Показать в Finder';

  @override
  String get showInFolder => 'Показать в папке';

  @override
  String get buttonNotifications => 'Панель уведомлений';

  @override
  String get buttonVolumeUp => 'Громче';

  @override
  String get buttonVolumeDown => 'Тише';

  @override
  String get buttonPower => 'Питание';

  @override
  String get more => 'Ещё';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'правая кнопка';

  @override
  String get keyMiddleClick => 'средняя кнопка';

  @override
  String get viewOnly => 'Только просмотр';

  @override
  String viewOnlyBody(String device) {
    return '$device передаёт изображение, но не управление. Чтобы нажимать и печатать, подключите его кабелем.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'iPhone или iPad передаёт изображение, но не управление.';

  @override
  String get controlWithCable => 'Управлять по кабелю';

  @override
  String get viewOnlyToast => 'Только просмотр.';

  @override
  String get keepToolbar => 'Не скрывать панель';

  @override
  String get phoneScreenOff => 'Экран телефона выключен';

  @override
  String get soundTitle => 'Звук';

  @override
  String get soundDetailHere => 'Здесь';

  @override
  String get soundDetailThere => 'На телефоне';

  @override
  String get soundDetailNone => 'Нет';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'На $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'На $device';
  }

  @override
  String get soundVolume => 'Громкость';

  @override
  String soundMovesNote(String device) {
    return 'Пока звук $device воспроизводится здесь, на самом устройстве тихо.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device тоже продолжает играть: убавьте на нём громкость, чтобы слышать только здесь. Приложения, блокирующие захват, например некоторые видеоприложения, остаются без звука.';
  }

  @override
  String soundNextTime(String device) {
    return 'Для $device нужно снова дать разрешение, поэтому звук появится в следующий раз.';
  }

  @override
  String soundNotAllowed(String device) {
    return 'Устройство $device не передаёт звук. На телефоне откройте Ferret, затем «Настройки» → «Экран» и включите «Передавать и звук».';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device не может передавать звук. Для этого нужен Android 11 или новее и разблокированный экран в момент запуска изображения.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device не может передавать звук. Для этого нужен Android 10 или новее и последняя версия Ferret.';
  }

  @override
  String soundFailed(String device) {
    return 'Не удалось захватить звук $device. Остановите показ и запустите снова.';
  }

  @override
  String get soundNoOutput =>
      'Этот компьютер не смог воспроизвести звук. Проверьте вывод звука.';

  @override
  String get soundAirplay =>
      'Звук через AirPlay пока недоступен. Он остаётся на iPhone.';

  @override
  String get soundWaiting => 'Ждём звук…';

  @override
  String get qualityGood => 'Хорошее';

  @override
  String get qualitySlow => 'Медленное';

  @override
  String get qualityPoor => 'Плохое';

  @override
  String get pictureTitle => 'Изображение';

  @override
  String pictureTooltip(String quality) {
    return 'Изображение: $quality';
  }

  @override
  String get presetAuto => 'Авто';

  @override
  String get presetAutoBody => 'Ferret подстраивается';

  @override
  String get presetSharp => 'Чёткое';

  @override
  String get presetSharpBody => 'Полный размер';

  @override
  String get presetFast => 'Быстрое';

  @override
  String get presetFastBody => 'Меньше, плавно';

  @override
  String get presetRestarts => 'После изменения изображение перезапустится.';

  @override
  String presetNextTime(String device) {
    return 'Для изменения $device нужно снова дать разрешение, поэтому оно применится в следующий раз.';
  }

  @override
  String get presetAirplay => 'Качество выбирает iPhone.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Пока простое изображение на $_temp0 (около 10 кадров в секунду).';
  }

  @override
  String get details => 'Подробности';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Кабель';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Вместо этого показываем по кабелю.';

  @override
  String noticeCableNoAsk(String device) {
    return 'По кабелю $device не спрашивает каждый раз. Делайте так только со своим телефоном.';
  }

  @override
  String noticeSlow(String device) {
    return 'Медленное соединение с $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Медленное соединение с $device. Подойдите ближе к роутеру Wi-Fi или подключите его кабелем.';
  }

  @override
  String get useFast => 'Выбрать «Быстрое»';

  @override
  String get textFieldHint => 'Введите или вставьте текст и нажмите Enter';

  @override
  String get send => 'Отправить';

  @override
  String replaceTitle(String current, String next) {
    return 'Прекратить показ $current и показать $next?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Показать $device';
  }

  @override
  String leaveTitle(String device) {
    return 'Прекратить показ $device?';
  }

  @override
  String get leaveBody =>
      'Если уйти с этой страницы, показ остановится на обоих устройствах.';

  @override
  String get keepShowing => 'Продолжить показ';

  @override
  String setupTitle(String device) {
    return 'Показать $device по кабелю';
  }

  @override
  String get setupSubtitle => 'Приложение на телефоне не нужно.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этому Mac',
        'windows': 'этому компьютеру',
        'other': 'этому компьютеру',
      },
    );
    return 'Подключите телефон к $_temp0';
  }

  @override
  String get stepDebugging => 'Включите отладку по USB';

  @override
  String get stepDebuggingOn => 'На телефоне:';

  @override
  String get stepDebugging1 => 'Настройки → О телефоне';

  @override
  String get stepDebugging2 => 'Нажмите «Номер сборки» 7 раз';

  @override
  String get stepDebugging3 =>
      'Настройки → Система → Для разработчиков → Отладка по USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi и другие';

  @override
  String get brandsBody =>
      'Samsung: «Номер сборки» находится в разделе «О телефоне» → «Сведения о ПО».\nXiaomi: нажимайте на версию ОС вместо номера сборки и включите ещё отладку по USB (в настройках безопасности), иначе нажатия не будут работать.\nЛюбой другой телефон: найдите «Номер сборки» через поиск в настройках.';

  @override
  String get stepAllow => 'Нажмите «Разрешить» на телефоне';

  @override
  String stepAllowNamed(String device) {
    return 'На $device: нажмите «Разрешить». Отметьте «Всегда разрешать с этого компьютера».';
  }

  @override
  String get setupWaiting => 'Ждём телефон…';

  @override
  String get setupCables => 'Многие кабели только заряжают. Попробуйте другой.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'После разрешения $_temp0 сможет видеть телефон и управлять им без запроса. Делайте так только со своим телефоном.';
  }

  @override
  String get setupUnsupported =>
      'Этот компьютер не может показать телефон по кабелю.';

  @override
  String airplayOn(String device) {
    return 'На $device:';
  }

  @override
  String get airplayStep1 =>
      'Откройте Пункт управления (смахните вниз от правого верхнего угла)';

  @override
  String get airplayStep2 => 'Нажмите «Повтор экрана»';

  @override
  String airplayStep3(String computer) {
    return 'Выберите «$computer»';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Ожидание… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Только просмотр. Без звука. Beta: обновление iOS может это сломать.';

  @override
  String get airplayMacTitle => 'На Mac это уже есть';

  @override
  String airplayMacBody(String device) {
    return 'На $device выберите этот Mac в разделе «Повтор экрана» или используйте «Повтор iPhone».';
  }

  @override
  String get useFerretAnyway => 'Всё равно использовать Ferret';

  @override
  String airplayConnecting(String device) {
    return '$device подключается';
  }

  @override
  String get airplayConnectingBody =>
      'Это имя, которым устройство называет себя. Разрешайте, только если оно ваше.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Никто не выбрал $_temp0';
  }

  @override
  String get airplayTimedOutBody => 'Ferret ждал две минуты и остановился.';

  @override
  String get listenAgain => 'Ждать снова';

  @override
  String viewingDetail(String time, String way) {
    return 'С $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Запрашиваем разрешение у $device…';
  }

  @override
  String get lookForCableTitle => 'Искать телефоны по кабелю';

  @override
  String get lookForCableBody =>
      'Показывает любой телефон Android, подключённый кабелем при включённой отладке по USB.';

  @override
  String get summaryCable => 'Ищет кабель';

  @override
  String sharingReconnecting(String device) {
    return 'Связь с $device прервалась. Подождите немного, пока она вернётся.';
  }

  @override
  String get endStoppedHereTitle => 'Остановлено';

  @override
  String endStoppedHereBody(String device) {
    return '$device больше не показывает экран.';
  }

  @override
  String get allowNoticeBody => 'Разрешайте, только если оно ваше.';

  @override
  String get controlAsk => 'Управление';

  @override
  String get controlAsking => 'Спрашиваем…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этому Mac',
        'windows': 'этому компьютеру',
        'other': 'этому компьютеру',
      },
    );
    return 'На $device нажмите «Один раз» или «Всегда», чтобы $_temp0 можно было нажимать и печатать там.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Теперь вы можете нажимать и печатать на $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return 'На $device запретили управление. Смотреть всё равно можно.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'На $device никто не ответил. Нажмите «Управление», чтобы спросить снова.';
  }

  @override
  String noticeControlStopped(String device) {
    return 'На $device управление остановили. Смотреть всё равно можно.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Чтобы нажимать и печатать по Wi-Fi, включите управление Ferret на $device: откройте там Ferret, затем «Настройки» → «На компьютер».';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Разрешить компьютеру $computer управлять устройством $phone, пока показывается его экран?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Разрешить компьютеру $computer управлять устройством $phone?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Пока показывается этот экран, $computer может нажимать, смахивать и печатать здесь, пока вы не остановите.';
  }

  @override
  String get controlAlways => 'Всегда';

  @override
  String get controlOnce => 'Один раз';

  @override
  String get controlNo => 'Нет';

  @override
  String controlledTitle(String computer) {
    return 'Управляет $computer';
  }

  @override
  String get controlledBody =>
      'Он может нажимать и печатать здесь, пока показывается этот экран.';

  @override
  String get controlStop => 'Остановить управление';

  @override
  String get controlStopSharing => 'Остановить показ';

  @override
  String get noticeControlChannel => 'Управление с компьютера';

  @override
  String get settingsControlTitle => 'Управление с компьютера';

  @override
  String get settingsControlPowerUps =>
      'Компьютер, показывающий этот экран, может нажимать и печатать здесь через «Расширенные возможности». Сначала он спросит вас.';

  @override
  String get settingsControlService =>
      'Управление Ferret включено. Компьютер, показывающий этот экран, может нажимать и печатать здесь после вашего разрешения.';

  @override
  String get settingsControlOff =>
      'Чтобы компьютер, показывающий этот экран, мог нажимать и печатать здесь, включите управление Ferret в разделе «Специальные возможности» Android.';

  @override
  String get settingsControlTurnOn => 'Включить управление Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Включить управление…';

  @override
  String get settingsControlOpen => 'Специальные возможности';

  @override
  String get settingsControlOpenShort => 'Открыть настройки';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count компьютера управляют',
      many: '$count компьютеров управляют',
      few: '$count компьютера управляют',
      one: '$count компьютер управляет',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этим планшетом',
        'other': 'этим телефоном',
      },
    );
    return '$_temp0 $_temp1 без запроса.';
  }

  @override
  String get settingsControlAskAgain => 'Спрашивать каждый раз';

  @override
  String get controlDisclosureTitle => 'Включить управление Ferret?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'Управление Ferret — это служба специальных возможностей Android. С ней сопряжённый компьютер может нажимать, смахивать, нажимать «Назад» и «Домой» и печатать на $_temp0.\n\nОна работает, только пока вы показываете этот экран компьютеру и разрешили управление. Всё это время вы видите уведомление с кнопкой «Остановить».\n\nЧтобы печатать, она считывает текстовое поле, в которое вы вводите текст. Больше ничего не читает, ничего не хранит и никуда не отправляет.';
  }

  @override
  String get controlDisclosureSteps =>
      'Затем в разделе «Специальные возможности» нажмите «Управление Ferret» и включите его.';

  @override
  String get controlDisclosureOpen => 'Открыть настройки';

  @override
  String get notNow => 'Не сейчас';

  @override
  String useCamera(String device) {
    return 'Использовать камеру $device';
  }

  @override
  String get useCameraShort => 'Использовать камеру';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Камера';
  }

  @override
  String get cameraSavePicture => 'Сохранить снимок';

  @override
  String get cameraSwitch => 'Переключить камеру';

  @override
  String get cameraUseAgain => 'Использовать снова';

  @override
  String get cameraPictureNote =>
      '720p, 30 кадров в секунду, как у веб-камеры.';

  @override
  String cameraWaitingBody(String device) {
    return 'На $device нажмите «Один раз» или «Всегда», чтобы включить камеру.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'На $device ничего нет? Откройте там Ferret.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'На $device нажали «Нет».';
  }

  @override
  String cameraBusyTitle(String device) {
    return 'Устройство $device занято';
  }

  @override
  String get cameraBusyBody =>
      'Его экран или камера уже включены для другого устройства. Сначала остановите это.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device не может передавать камеру';
  }

  @override
  String get cameraUnsupportedBody =>
      'Для использования камеры телефона нужен телефон на Android с последней версией Ferret.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'Камера выключена на $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'На $device: откройте Ferret → «Настройки» → «На компьютер» и включите «Разрешить моим компьютерам запрашивать использование этой камеры». Затем найдите там $_temp0 и проверьте, что ему разрешено спрашивать.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return 'Не удалось включить камеру на $device';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'На $device: откройте Ferret и разрешите камеру. Затем спросите снова.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'Камера $device выключена.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return 'Камера на $device выключена';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android закрыл камеру, или её заняло другое приложение. Используйте её снова, когда $device будет готово.';
  }

  @override
  String cameraFailedBody(String device) {
    return 'Не удалось запустить камеру на $device.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Используется камера $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Вы использовали камеру $device: $duration, $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Камера $_temp0 использовалась на $device: $duration, $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Прекратить использование камеры $device?';
  }

  @override
  String get cameraLeaveBody => 'Если уйти с этой страницы, камера выключится.';

  @override
  String get cameraKeep => 'Оставить включённой';

  @override
  String cameraAskTitle(String computer) {
    return '$computer хочет использовать вашу камеру';
  }

  @override
  String get cameraAskBody =>
      'Он будет видеть через камеру и слышать через микрофон, пока вы не остановите.';

  @override
  String cameraOnTitle(String computer) {
    return 'Камера включена для $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этот планшет',
        'other': 'этот телефон',
      },
    );
    return 'Он видит и слышит через $_temp0. С $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Он видит через камеру $_temp0. Микрофон выключен. С $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этот планшет',
        'other': 'этот телефон',
      },
    );
    return 'Он видит и слышит через $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Он видит через камеру $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Камера для компьютера';

  @override
  String get settingsCameraTitle => 'Камера для компьютера';

  @override
  String get settingsCameraAllow =>
      'Разрешить моим компьютерам запрашивать использование этой камеры';

  @override
  String get settingsCameraAllowBody =>
      'Вы отвечаете «Один раз», «Всегда» или «Нет». Пока камера включена, висит уведомление с кнопкой «Остановить».';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count компьютера используют эту камеру без запроса.',
      many: '$count компьютеров используют эту камеру без запроса.',
      few: '$count компьютера используют эту камеру без запроса.',
      one: '$count компьютер использует эту камеру без запроса.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Запрашивать использование камеры $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'Камера выключена для всех компьютеров. Включите её в «Настройки» → «На компьютер».';

  @override
  String get cameraTitle => 'Камера';

  @override
  String displayUse(String device) {
    return 'Использовать $device как дисплей';
  }

  @override
  String displayStopUsing(String device) {
    return 'Не использовать $device как дисплей';
  }

  @override
  String get displayUseShort => 'Как дисплей';

  @override
  String get displayStopShort => 'Отключить дисплей';

  @override
  String displayAskingTitle(String device) {
    return 'Просим $device стать дисплеем…';
  }

  @override
  String displayAskingBody(String device) {
    return 'На $device нужно дать разрешение.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Создаём дисплей для $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return '$device — дисплей для $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'С $time · Расположите его в «Системные настройки» → «Дисплеи»';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': 'На $device запретили использовать его как дисплей',
        'timedOut': 'На $device никто не ответил',
        'busy': '$device уже служит дисплеем другого компьютера',
        'unsupported':
            '$device пока не может быть дисплеем. Обновите там Ferret.',
        'notConnected': 'Нет подключения к $device',
        'noAnswer': 'Нет ответа от $device',
        'cannotExtend': 'Этот Mac не может создать дополнительный дисплей. Нужна macOS 12.3 или новее.',
        'needsScreenRecording':
            'Разрешите Ferret запись экрана, чтобы использовать $device как дисплей',
        'stoppedHere': 'Использование $device как дисплея прекращено',
        'stoppedThere': '$device больше не служит дисплеем',
        'lostConnection': 'Связь с $device потеряна, дисплей пропал',
        'systemEnded': 'Дисплей на $device остановлен системой macOS',
        'other': 'Дисплей на $device перестал работать',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      '«Системные настройки» → «Конфиденциальность и безопасность» → «Запись экрана». Включите Ferret, затем завершите его и откройте снова. Переключатель неактивен? На рабочем Mac это решает ваш IT-отдел.';

  @override
  String get displayOpenSettings => 'Открыть настройки';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'android': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    return '$device хочет использовать $_temp0 как дисплей';
  }

  @override
  String get displayAllowBody =>
      'Мышь и клавиатура будут работать на его рабочем столе. Разрешайте, только если он ваш.';

  @override
  String get displayAllow => 'Разрешить';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Этот Mac',
        'windows': 'Этот компьютер',
        'android': 'Этот телефон',
        'tablet': 'Этот планшет',
        'other': 'Этот компьютер',
      },
    );
    return '$_temp0 — дисплей для $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'С $time · Esc — выход из полноэкранного режима';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Дисплей';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Подключение к $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device создаёт дисплей размером с этот экран.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Дисплей $device';
  }

  @override
  String get displayEscHint => 'Esc — выход из полноэкранного режима';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'android': 'этот телефон',
        'tablet': 'этот планшет',
        'other': 'этот компьютер',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device больше не использует $_temp0 как дисплей',
        'stoppedHere': 'Больше не служит дисплеем для $device',
        'lostConnection': 'Связь с $device потеряна',
        'noAnswer': '$device не передаёт свой дисплей',
        'denied': 'Предложение от $device отозвано',
        'other': 'Дисплей $device перестал работать',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device пока не принимает ваши нажатия: разрешите там Ferret в разделе «Универсальный доступ».';
  }

  @override
  String get displayAllowBodyTouch =>
      'Ваши пальцы будут работать как мышь. Разрешайте, только если он ваш.';

  @override
  String displayShowingSince(String time) {
    return 'С $time';
  }

  @override
  String get displayTouchHint =>
      'Нажатие — клик · Удержание — правый клик · Два пальца — прокрутка';

  @override
  String displayHandleLabel(String device) {
    return 'Показать панель дисплея $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'Перестать быть дисплеем для $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'Его окна на этом экране вернутся на $device.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Работает в наших тестах, но пока не проверено на достаточном числе реальных устройств';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Этот планшет',
        'other': 'Этот телефон',
      },
    );
    return '$_temp0 — дисплей для $device';
  }

  @override
  String get displayingBody =>
      'Нажмите, чтобы увидеть снова. Показ остановится сам через 10 минут в фоне.';

  @override
  String get desktop => 'Рабочий стол';

  @override
  String get openAppShort => 'Открыть приложение';

  @override
  String openAppOn(String device) {
    return 'Открыть приложение с $device в окне';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Рабочий стол';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key — выход из полноэкранного режима';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Поиск приложений на $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Открыто на $device';
  }

  @override
  String get appKeepOnTop => 'Поверх других окон';

  @override
  String appMoveToPhone(String device) {
    return 'Перенести на $device';
  }

  @override
  String get appOpenOwnWindow => 'Открыть в отдельном окне';

  @override
  String get appMoveToDesktop => 'Перенести на Рабочий стол';

  @override
  String get desktopFavourites => 'Избранное';

  @override
  String get desktopRecent => 'Недавние';

  @override
  String get desktopAllApps => 'Все приложения';

  @override
  String desktopNoResults(String query) {
    return 'Нет приложений по запросу «$query»';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Настройки';

  @override
  String get desktopSettingsApp => 'Настройки Рабочего стола';

  @override
  String get desktopWallpaperTracks => 'Следы';

  @override
  String get desktopWallpaperPaws => 'Лапки';

  @override
  String get desktopWallpaperRelay => 'Эстафета';

  @override
  String get desktopWallpaperOled => 'Чёрный (OLED)';

  @override
  String get desktopPhoneApps => 'Приложения телефона';

  @override
  String get desktopAppSize => 'Размер приложений';

  @override
  String get desktopAppSizeKeywords =>
      'масштаб увеличить уменьшить крупнее мельче текст';

  @override
  String get desktopAppSizeNote =>
      'Приложения, которые вы откроете теперь, получат новый размер.';

  @override
  String get desktopPictures => 'Изображения';

  @override
  String get desktopAddFavourite => 'Добавить в избранное';

  @override
  String get desktopRemoveFavourite => 'Убрать из избранного';

  @override
  String desktopLoading(String device) {
    return 'Смотрим приложения на $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Подключите $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Рабочий стол открывает приложения телефона через adb: USB-кабель с отладкой по USB или отладка по Wi-Fi в той же сети.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Для рабочего стола нужен Android 10 или новее';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return 'На $device Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Приложения не найдены';

  @override
  String desktopNoAppsBody(String device) {
    return 'Разблокируйте $device и попробуйте ещё раз.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device не может отправлять больше приложений одновременно';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Закройте одно из его окон, чтобы открыть $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app снова на $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret не смог вывести приложение на передний план. Откройте его из недавних приложений телефона.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Приложения $device — в Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Нажмите на приложение, чтобы открыть его в окне, или нажмите $keys, чтобы найти любое.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Нажмите на приложение, чтобы открыть его в окне, или найдите любое с помощью лупы.';

  @override
  String appOpening(String app) {
    return 'Открываем $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'Переносим $app с $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app осталось на $device';
  }

  @override
  String get appStayedBody =>
      'Некоторые приложения открываются только на экране самого телефона. Разделённый экран? Выйдите из него и попробуйте снова.';

  @override
  String appLockedTitle(String device) {
    return 'Разблокируйте $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app откроется здесь, как только устройство будет разблокировано.';
  }

  @override
  String get endPhoneLockedBody => 'Разблокируйте его и попробуйте снова.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device не смог отправить $app';
  }

  @override
  String get appFailedBody => 'Попробуйте ещё раз или перезапустите телефон.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device больше не подключён';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Подключите его снова и заново откройте $app.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Не удалось посмотреть приложения на $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Отпустите, чтобы отправить на $device';
  }

  @override
  String get dropHoverAdb =>
      'Приложения (.apk) установятся. Остальные файлы попадут в «Загрузки».';

  @override
  String get dropHoverFerret =>
      'Файлы попадут туда, куда Ferret сохраняет полученное. Чтобы устанавливать приложения, подключите кабель или включите «Отладку по Wi-Fi».';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Копирование $file на $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Копирование файлов ($count) на $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Отправка $file на $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправка файлов ($count) на $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Копирование $app на $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Установка $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Установка $app, $index из $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Установка $app… Проверьте $device, возможно, там нужно ответить на вопрос.';
  }

  @override
  String appInstalled(String app) {
    return 'Приложение $app установлено.';
  }

  @override
  String appUpdated(String app) {
    return 'Приложение $app обновлено.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Установлено $count приложения.',
      many: 'Установлено $count приложений.',
      few: 'Установлено $count приложения.',
      one: 'Установлено $count приложение.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: 'Установлено $installed приложения',
      many: 'Установлено $installed приложений',
      few: 'Установлено $installed приложения',
      one: 'Установлено $installed приложение',
    );
    return '$_temp0, не установлено: $failed.';
  }

  @override
  String appNewerThere(String device, String app) {
    return 'На $device есть более новая версия $app. Её данные могут не работать с этой старой.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return 'На $device остаётся более новая версия $app. Android разрешает вернуться к старой версии только тестовым сборкам.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return 'Приложение $app на $device от кого-то другого. Чтобы установить это, сначала удалите его там. При этом его данные удалятся, поэтому сначала сделайте резервную копию.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Недостаточно места на $device для $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app не подходит для $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return 'Для $app нужна более новая версия Android.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device блокирует установку с компьютера.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Не удалось установить $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'Ответ Android: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file в «Загрузках» на $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Файлы ($count) в «Загрузках» на $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret пока не умеет устанавливать файлы .$extension. Файл в «Загрузках» на $device.';
  }

  @override
  String get foldersNotYet => 'Папки пока нельзя отправлять.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Не удалось отправить $file на $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось отправить файлы ($count) на $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file на $device. Чтобы установить его отсюда, подключите кабель или включите «Отладку по Wi-Fi».';
  }

  @override
  String filesSent(String file, String device) {
    return 'Отправлено на $device: $file.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Файлы ($count) отправлены на $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Всё равно попробовать';

  @override
  String get openApp => 'Открыть';

  @override
  String get showDetails => 'Подробнее';

  @override
  String get showFailed => 'Показать';

  @override
  String get sendFile => 'Отправить файл…';

  @override
  String closeAppTitle(String app) {
    return 'Закрыть $app?';
  }

  @override
  String closeAppBody(String device) {
    return 'Приложение закроется и на $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Закрыть $app';
  }

  @override
  String get dontAskAgain => 'Больше не спрашивать';

  @override
  String get forceStop => 'Остановить';

  @override
  String forceStopTitle(String app) {
    return 'Принудительно остановить $app?';
  }

  @override
  String forceStopBody(String device) {
    return 'Всё, что оно делает на $device, остановится, даже в фоне. Несохранённое может пропасть.';
  }

  @override
  String get desktopAskBeforeClosing => 'Спрашивать перед закрытием приложения';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'закрыть выйти остановить подтвердить окно';

  @override
  String get desktopOpenInWindow => 'Открыть в окне';
}
