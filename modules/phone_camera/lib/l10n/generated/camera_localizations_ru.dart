// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class CameraLocalizationsRu extends CameraLocalizations {
  CameraLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Камера';

  @override
  String get takePhoto => 'Сделать фото';

  @override
  String get scanDocument => 'Сканировать документ';

  @override
  String askPhotoTitle(String device) {
    return '$device запрашивает фото';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device запрашивает скан документа';
  }

  @override
  String get askBody =>
      'Ничего не снимется, пока вы не нажмёте кнопку затвора.';

  @override
  String get askCapturing => 'Камера открыта.';

  @override
  String get askTakePhoto => 'Сделать фото';

  @override
  String get askScan => 'Сканировать';

  @override
  String get askNotNow => 'Не сейчас';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'Нажмите, чтобы ответить на $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'Ждём фото с $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Ждём скан с $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Сделайте его на $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Получаем снимок с $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Фото с $device';
  }

  @override
  String activityScan(String device) {
    return 'Скан с $device';
  }

  @override
  String get activityOnClipboard => 'В вашем буфере обмена';

  @override
  String get activityInFolder => 'В папке для получения';

  @override
  String get copy => 'Копировать';

  @override
  String get cancel => 'Отмена';

  @override
  String get tryAgain => 'Повторить';

  @override
  String endDeclined(String device) {
    return '$device: не сейчас';
  }

  @override
  String endCancelled(String device) {
    return 'На $device ничего не снято';
  }

  @override
  String endUnsupported(String device) {
    return '$device так не умеет';
  }

  @override
  String get endUnsupportedDetail =>
      'Нет камеры, которую может открыть Ferret, или нет сканера документов.';

  @override
  String endNoPermission(String device) {
    return 'Нет доступа к камере на $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Разрешите Ferret использовать камеру в настройках телефона.';

  @override
  String endBusy(String device) {
    return 'Камера на $device уже открыта';
  }

  @override
  String endOffline(String device) {
    return '$device не подключено';
  }

  @override
  String endFailed(String device) {
    return 'Снимок с $device не пришёл';
  }

  @override
  String endExpired(String device) {
    return 'На $device так никто и не сделал фото';
  }
}
