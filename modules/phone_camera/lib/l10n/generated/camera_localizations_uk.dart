// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class CameraLocalizationsUk extends CameraLocalizations {
  CameraLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Камера';

  @override
  String get takePhoto => 'Зробити фото';

  @override
  String get scanDocument => 'Сканувати документ';

  @override
  String askPhotoTitle(String device) {
    return '$device просить фото';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device просить скан документа';
  }

  @override
  String get askBody =>
      'Нічого не знімається, доки ви не натиснете кнопку затвора.';

  @override
  String get askCapturing => 'Камеру відкрито.';

  @override
  String get askTakePhoto => 'Зробити фото';

  @override
  String get askScan => 'Сканувати';

  @override
  String get askNotNow => 'Не зараз';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цьому планшеті',
        'other': 'цьому телефоні',
      },
    );
    return 'Торкніться, щоб відповісти на $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'Очікування фото від $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Очікування скана від $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Зробіть його на $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Отримання зображення від $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Фото від $device';
  }

  @override
  String activityScan(String device) {
    return 'Скан від $device';
  }

  @override
  String get activityOnClipboard => 'У вашому буфері обміну';

  @override
  String get activityInFolder => 'У вашій папці для отриманих файлів';

  @override
  String get copy => 'Копіювати';

  @override
  String get cancel => 'Скасувати';

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String endDeclined(String device) {
    return '$device відповів «Не зараз»';
  }

  @override
  String endCancelled(String device) {
    return 'На $device не зроблено знімка';
  }

  @override
  String endUnsupported(String device) {
    return '$device не може цього зробити';
  }

  @override
  String get endUnsupportedDetail =>
      'Немає камери, яку може відкрити Ferret, або сканера документів.';

  @override
  String endNoPermission(String device) {
    return 'Немає доступу до камери на $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Дозвольте Ferret використовувати камеру в налаштуваннях телефона.';

  @override
  String endBusy(String device) {
    return 'Камеру на $device уже відкрито';
  }

  @override
  String endOffline(String device) {
    return '$device не підʼєднано';
  }

  @override
  String endFailed(String device) {
    return 'Зображення від $device не надійшло';
  }

  @override
  String endExpired(String device) {
    return 'Ніхто не зробив фото на $device';
  }
}
