// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class PhotosLocalizationsUk extends PhotosLocalizations {
  PhotosLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Фото';

  @override
  String get back => 'Назад';

  @override
  String get autoScreenshots => 'Нові знімки екрана надходять самі';

  @override
  String autoScreenshotsBody(String device) {
    return 'Кожен знімок екрана, зроблений на $device, потрапляє сюди, поки Ferret працює на обох пристроях.';
  }

  @override
  String get recent => 'Нещодавні';

  @override
  String get select => 'Вибрати';

  @override
  String get cancel => 'Скасувати';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зберегти $count фото',
      one: 'Зберегти 1 фото',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Зберегти';

  @override
  String get saving => 'Збереження…';

  @override
  String get openSaved => 'Відкрити';

  @override
  String get revealSaved => 'Показати в папці';

  @override
  String get revealSavedFinder => 'Показати у Finder';

  @override
  String get saved => 'Збережено у вашу папку для отриманих файлів.';

  @override
  String get saveFailed => 'Не вдалося зберегти. Спробуйте ще раз.';

  @override
  String limited(String device) {
    return '$device ділиться лише вибраними вами фото.';
  }

  @override
  String get allowMore => 'Дозволити більше фото';

  @override
  String loading(String device) {
    return 'Завантаження фото з $device…';
  }

  @override
  String offline(String device) {
    return '$device не в мережі. Його фото зʼявляться тут, коли він повернеться.';
  }

  @override
  String unsupported(String device) {
    return 'Щоб ділитися фото, $device потрібна новіша версія Ferret.';
  }

  @override
  String failed(String device) {
    return '$device не відповів.';
  }

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String notAllowedTitle(String device) {
    return '$device ще не ділиться фото тут';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Ваші фото залишаються на телефоні, доки ви цього не дозволите. На $device відкрийте $_temp0 у Ferret і ввімкніть перемикач фото в розділі «Що може використовувати».';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret на $device ще не бачить фото';
  }

  @override
  String noPermissionBody(String device) {
    return 'Телефон не надав Ferret доступ до фото. Дозвольте це на $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Запитати на $device';
  }

  @override
  String get askShort => 'Запитати доступ';

  @override
  String askedOnDevice(String device) {
    return 'На $device чекає сповіщення.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Відкрийте Ferret на $device, щоб бачити фото';
  }

  @override
  String unavailableBody(String device) {
    return '$device ділиться фото, лише поки на ньому відкрито Ferret.';
  }

  @override
  String empty(String device) {
    return 'На $device поки що немає фото.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Фото з $device зараз приховано на $_temp0.';
  }

  @override
  String kindPhoto(String date) {
    return 'Фото, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Знімок екрана, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Відео, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збереження $count фото з $device',
      one: 'Збереження фото з $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережено $count фото з $device',
      one: 'Збережено фото з $device',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Знімок екрана з $device';
  }

  @override
  String activityFailed(String device) {
    return 'Не вдалося зберегти фото з $device';
  }

  @override
  String get activityInFolder => 'У вашій папці для отриманих файлів';

  @override
  String failOffline(String device) {
    return '$device не в мережі.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цим Mac',
        'windows': 'цим ПК',
        'other': 'цим компʼютером',
      },
    );
    return '$device не ділиться фото з $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret на $device не може читати фото.';
  }

  @override
  String failMissing(String device) {
    return 'Цих фото більше немає на $device.';
  }

  @override
  String get failOther => 'Передавання зупинено. Спробуйте ще раз.';

  @override
  String permissionLabel(String device) {
    return 'Дозволити $device бачити ваші фото';
  }

  @override
  String permissionDetail(String device) {
    return 'Нещодавні фото й знімки екрана, поки працює Ferret. $device може переглядати й зберігати, але ніколи не видаляє.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret бачить лише вибрані вами фото. Змініть це в Параметрах → Фото.';

  @override
  String get permissionDetailDenied =>
      'Доступ до фото для Ferret вимкнено. Увімкніть його в Параметрах → Фото.';

  @override
  String noticeAskTitle(String device) {
    return '$device хоче бачити ваші фото';
  }

  @override
  String get noticeAskBody => 'Торкніться, щоб вибрати, що можна бачити.';

  @override
  String get settingsFull => 'Ferret бачить усі ваші фото.';

  @override
  String get settingsLimited => 'Ferret бачить лише вибрані вами фото.';

  @override
  String get settingsDenied => 'Доступ до фото для Ferret вимкнено.';

  @override
  String get settingsNotAsked =>
      'Ferret запитує доступ до фото, коли ви ділитеся фото з компʼютером.';

  @override
  String get settingsUnavailable => 'Зараз фото не можна прочитати.';

  @override
  String get allowPhotos => 'Дозволити фото';

  @override
  String get openSettings => 'Відкрити параметри';

  @override
  String get settingsPerDevice =>
      'Вибирайте, які компʼютери бачать ваші фото, на сторінці кожного компʼютера в розділі «Що може використовувати». Звідси нічого не видаляється.';

  @override
  String settingsSharing(String devices) {
    return 'Спільний доступ: $devices';
  }

  @override
  String get settingsSharingNone =>
      'Немає спільного доступу з жодним компʼютером.';

  @override
  String get dragHint =>
      'Перетягніть фото в будь-який застосунок, щоб вставити його туди.';
}
