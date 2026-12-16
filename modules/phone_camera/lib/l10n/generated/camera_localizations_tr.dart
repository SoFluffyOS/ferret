// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class CameraLocalizationsTr extends CameraLocalizations {
  CameraLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Kamera';

  @override
  String get takePhoto => 'Fotoğraf çek';

  @override
  String get scanDocument => 'Belge tara';

  @override
  String askPhotoTitle(String device) {
    return '$device bir fotoğraf istiyor';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device bir belge taraması istiyor';
  }

  @override
  String get askBody => 'Sen deklanşöre basana kadar hiçbir şey çekilmez.';

  @override
  String get askCapturing => 'Kamera açık.';

  @override
  String get askTakePhoto => 'Fotoğraf çek';

  @override
  String get askScan => 'Tara';

  @override
  String get askNotNow => 'Şimdi değil';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablette',
        'other': 'Bu telefonda',
      },
    );
    return '$_temp0 yanıtlamak için dokun.';
  }

  @override
  String activityWaiting(String device) {
    return '$device cihazından fotoğraf bekleniyor';
  }

  @override
  String activityWaitingScan(String device) {
    return '$device cihazından tarama bekleniyor';
  }

  @override
  String activityWaitingDetail(String device) {
    return '$device üzerinde çek.';
  }

  @override
  String activityReceiving(String device) {
    return '$device cihazından resim alınıyor';
  }

  @override
  String activityPhoto(String device) {
    return '$device cihazından fotoğraf';
  }

  @override
  String activityScan(String device) {
    return '$device cihazından tarama';
  }

  @override
  String get activityOnClipboard => 'Panonda';

  @override
  String get activityInFolder => 'Alma klasöründe';

  @override
  String get copy => 'Kopyala';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String endDeclined(String device) {
    return '$device şimdi değil dedi';
  }

  @override
  String endCancelled(String device) {
    return '$device üzerinde resim çekilmedi';
  }

  @override
  String endUnsupported(String device) {
    return '$device bunu çekemiyor';
  }

  @override
  String get endUnsupportedDetail =>
      'Ferret’in açabildiği bir kamerası veya belge tarayıcısı yok.';

  @override
  String endNoPermission(String device) {
    return '$device üzerinde kamera erişimi yok';
  }

  @override
  String get endNoPermissionDetail =>
      'Telefonun ayarlarında Ferret için kameraya izin ver.';

  @override
  String endBusy(String device) {
    return '$device üzerindeki kamera zaten açık';
  }

  @override
  String endOffline(String device) {
    return '$device bağlı değil';
  }

  @override
  String endFailed(String device) {
    return '$device cihazından resim gelmedi';
  }

  @override
  String endExpired(String device) {
    return '$device üzerinde kimse fotoğraf çekmedi';
  }
}
