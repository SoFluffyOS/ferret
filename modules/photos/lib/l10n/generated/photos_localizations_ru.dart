// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class PhotosLocalizationsRu extends PhotosLocalizations {
  PhotosLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Фото';

  @override
  String get back => 'Назад';

  @override
  String get autoScreenshots => 'Новые снимки экрана приходят сами';

  @override
  String autoScreenshotsBody(String device) {
    return 'Каждый снимок экрана, сделанный на $device, появляется здесь, пока Ferret запущен на обоих устройствах.';
  }

  @override
  String get recent => 'Недавние';

  @override
  String get select => 'Выбрать';

  @override
  String get cancel => 'Отмена';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранить $count фото',
      many: 'Сохранить $count фото',
      few: 'Сохранить $count фото',
      one: 'Сохранить $count фото',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Сохранить';

  @override
  String get saving => 'Сохранение…';

  @override
  String get openSaved => 'Открыть';

  @override
  String get revealSaved => 'Показать в папке';

  @override
  String get revealSavedFinder => 'Показать в Finder';

  @override
  String get saved => 'Сохранено в папку для получения.';

  @override
  String get saveFailed => 'Не удалось сохранить. Повторите.';

  @override
  String limited(String device) {
    return '$device делится только выбранными вами фото.';
  }

  @override
  String get allowMore => 'Разрешить больше фото';

  @override
  String loading(String device) {
    return 'Загрузка фото с $device…';
  }

  @override
  String offline(String device) {
    return '$device не в сети. Его фото появятся здесь, когда оно вернётся.';
  }

  @override
  String unsupported(String device) {
    return 'Чтобы делиться фото, на $device нужна более новая версия Ferret.';
  }

  @override
  String failed(String device) {
    return 'Нет ответа от $device.';
  }

  @override
  String get tryAgain => 'Повторить';

  @override
  String notAllowedTitle(String device) {
    return '$device пока не делится здесь своими фото';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Ваши фото остаются на телефоне, пока вы не разрешите. На $device откройте в Ferret $_temp0 и включите переключатель фото в разделе «Что может использовать».';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret на $device пока не видит фото';
  }

  @override
  String noPermissionBody(String device) {
    return 'Телефон не дал Ferret доступ к фото. Разрешите его на $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Спросить на $device';
  }

  @override
  String get askShort => 'Запросить доступ';

  @override
  String askedOnDevice(String device) {
    return 'На $device ждёт уведомление.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Откройте Ferret на $device, чтобы видеть фото';
  }

  @override
  String unavailableBody(String device) {
    return '$device делится фото, только пока на нём открыт Ferret.';
  }

  @override
  String empty(String device) {
    return 'На $device пока нет фото.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этом Mac',
        'windows': 'этом компьютере',
        'other': 'этом компьютере',
      },
    );
    return 'Фото с $device сейчас скрыты на $_temp0.';
  }

  @override
  String kindPhoto(String date) {
    return 'Фото, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Снимок экрана, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Видео, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохраняем $count фото с $device',
      many: 'Сохраняем $count фото с $device',
      few: 'Сохраняем $count фото с $device',
      one: 'Сохраняем фото с $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранено $count фото с $device',
      many: 'Сохранено $count фото с $device',
      few: 'Сохранено $count фото с $device',
      one: 'Фото с $device сохранено',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Снимок экрана с $device';
  }

  @override
  String activityFailed(String device) {
    return 'Не удалось сохранить фото с $device';
  }

  @override
  String get activityInFolder => 'В папке для получения';

  @override
  String failOffline(String device) {
    return '$device не в сети.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этим Mac',
        'windows': 'этим компьютером',
        'other': 'этим компьютером',
      },
    );
    return '$device не делится фото с $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret на $device не может читать фото.';
  }

  @override
  String failMissing(String device) {
    return 'Этих фото больше нет на $device.';
  }

  @override
  String get failOther => 'Передача прервана. Повторите.';

  @override
  String permissionLabel(String device) {
    return 'Разрешить $device видеть ваши фото';
  }

  @override
  String permissionDetail(String device) {
    return 'Недавние фото и снимки экрана, пока Ferret запущен. $device может смотреть и сохранять, но никогда не удаляет.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret видит только выбранные вами фото. Измените это в Настройки → Фото.';

  @override
  String get permissionDetailDenied =>
      'Доступ к фото для Ferret выключен. Включите его в Настройки → Фото.';

  @override
  String noticeAskTitle(String device) {
    return '$device хочет видеть ваши фото';
  }

  @override
  String get noticeAskBody => 'Нажмите, чтобы выбрать, что можно видеть.';

  @override
  String get settingsFull => 'Ferret видит все ваши фото.';

  @override
  String get settingsLimited => 'Ferret видит только выбранные вами фото.';

  @override
  String get settingsDenied => 'Доступ к фото для Ferret выключен.';

  @override
  String get settingsNotAsked =>
      'Ferret запросит доступ к фото, когда вы поделитесь фото с компьютером.';

  @override
  String get settingsUnavailable => 'Сейчас не удаётся прочитать фото.';

  @override
  String get allowPhotos => 'Разрешить доступ к фото';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get settingsPerDevice =>
      'Выберите, какие компьютеры видят ваши фото, на странице каждого компьютера в разделе «Что может использовать». Отсюда ничего никогда не удаляется.';

  @override
  String settingsSharing(String devices) {
    return 'Доступно: $devices';
  }

  @override
  String get settingsSharingNone => 'Ни одному компьютеру не доступно.';

  @override
  String get dragHint =>
      'Перетащите фото в любое приложение, чтобы вставить его туда.';
}
