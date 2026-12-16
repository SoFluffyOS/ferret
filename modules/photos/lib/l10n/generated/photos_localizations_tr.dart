// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class PhotosLocalizationsTr extends PhotosLocalizations {
  PhotosLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Fotoğraflar';

  @override
  String get back => 'Geri';

  @override
  String get autoScreenshots => 'Yeni ekran görüntüleri kendiliğinden gelir';

  @override
  String autoScreenshotsBody(String device) {
    return '$device üzerinde aldığın her ekran görüntüsü, Ferret iki cihazda da çalışırken buraya düşer.';
  }

  @override
  String get recent => 'Son';

  @override
  String get select => 'Seç';

  @override
  String get cancel => 'Vazgeç';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğrafı kaydet',
      one: '1 fotoğrafı kaydet',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Kaydet';

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get openSaved => 'Aç';

  @override
  String get revealSaved => 'Klasörde göster';

  @override
  String get revealSavedFinder => 'Finder’da göster';

  @override
  String get saved => 'Alma klasörüne kaydedildi.';

  @override
  String get saveFailed => 'Kaydedilemedi. Tekrar dene.';

  @override
  String limited(String device) {
    return '$device yalnızca seçtiğin fotoğrafları paylaşıyor.';
  }

  @override
  String get allowMore => 'Daha fazla fotoğrafa izin ver';

  @override
  String loading(String device) {
    return '$device cihazından fotoğraflar yükleniyor…';
  }

  @override
  String offline(String device) {
    return '$device çevrimdışı. Geri gelince fotoğrafları burada görünür.';
  }

  @override
  String unsupported(String device) {
    return '$device cihazının fotoğraf paylaşabilmesi için daha yeni bir Ferret gerekiyor.';
  }

  @override
  String failed(String device) {
    return '$device yanıt vermedi.';
  }

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String notAllowedTitle(String device) {
    return '$device fotoğraflarını henüz burada paylaşmıyor';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Sen izin verene kadar fotoğrafların telefonda kalır. $device üzerinde, Ferret’te $_temp0 aç ve Kullanabilecekleri altındaki fotoğraflar düğmesini aç.';
  }

  @override
  String noPermissionTitle(String device) {
    return '$device üzerindeki Ferret henüz fotoğrafları göremiyor';
  }

  @override
  String noPermissionBody(String device) {
    return 'Telefon Ferret’e fotoğraf erişimi vermedi. $device üzerinde izin ver.';
  }

  @override
  String askOnDevice(String device) {
    return '$device üzerinde sor';
  }

  @override
  String get askShort => 'Erişim iste';

  @override
  String askedOnDevice(String device) {
    return '$device üzerinde bir bildirim bekliyor.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Fotoğrafları görmek için $device üzerinde Ferret’i aç';
  }

  @override
  String unavailableBody(String device) {
    return '$device fotoğrafları yalnızca üzerinde Ferret açıkken paylaşır.';
  }

  @override
  String empty(String device) {
    return '$device üzerinde henüz fotoğraf yok.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return '$device cihazının fotoğrafları şu an $_temp0 gizli.';
  }

  @override
  String kindPhoto(String date) {
    return 'Fotoğraf, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Ekran görüntüsü, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Video, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$device cihazından $count fotoğraf kaydediliyor',
      one: '$device cihazından bir fotoğraf kaydediliyor',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$device cihazından $count fotoğraf kaydedildi',
      one: '$device cihazından bir fotoğraf kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return '$device cihazından ekran görüntüsü';
  }

  @override
  String activityFailed(String device) {
    return '$device cihazından fotoğraflar kaydedilemedi';
  }

  @override
  String get activityInFolder => 'Alma klasöründe';

  @override
  String failOffline(String device) {
    return '$device çevrimdışı oldu.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’le',
        'windows': 'bu bilgisayarla',
        'other': 'bu bilgisayarla',
      },
    );
    return '$device, fotoğrafları $_temp0 paylaşmıyor.';
  }

  @override
  String failNoPermission(String device) {
    return '$device üzerindeki Ferret fotoğrafları okuyamıyor.';
  }

  @override
  String failMissing(String device) {
    return 'Bu fotoğraflar artık $device üzerinde yok.';
  }

  @override
  String get failOther => 'Aktarım durdu. Tekrar dene.';

  @override
  String permissionLabel(String device) {
    return '$device fotoğraflarını görebilsin';
  }

  @override
  String permissionDetail(String device) {
    return 'Ferret çalışırken son fotoğraflar ve ekran görüntüleri. $device bakabilir ve kaydedebilir, asla silemez.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret yalnızca seçtiğin fotoğrafları görür. Ayarlar → Fotoğraflar’dan değiştir.';

  @override
  String get permissionDetailDenied =>
      'Ferret için fotoğraf erişimi kapalı. Ayarlar → Fotoğraflar’dan aç.';

  @override
  String noticeAskTitle(String device) {
    return '$device fotoğraflarını görmek istiyor';
  }

  @override
  String get noticeAskBody => 'Neleri görebileceğini seçmek için dokun.';

  @override
  String get settingsFull => 'Ferret tüm fotoğraflarını görebilir.';

  @override
  String get settingsLimited => 'Ferret yalnızca seçtiğin fotoğrafları görür.';

  @override
  String get settingsDenied => 'Ferret için fotoğraf erişimi kapalı.';

  @override
  String get settingsNotAsked =>
      'Ferret, fotoğrafları bir bilgisayarla paylaştığında fotoğraf erişimi ister.';

  @override
  String get settingsUnavailable => 'Fotoğraflar şu an okunamıyor.';

  @override
  String get allowPhotos => 'Fotoğraflara izin ver';

  @override
  String get openSettings => 'Ayarlar’ı aç';

  @override
  String get settingsPerDevice =>
      'Fotoğraflarını hangi bilgisayarların göreceğini, her bilgisayarın sayfasında Kullanabilecekleri altından seç. Buradan hiçbir şey silinmez.';

  @override
  String settingsSharing(String devices) {
    return 'Paylaşılan: $devices';
  }

  @override
  String get settingsSharingNone => 'Hiçbir bilgisayarla paylaşılmıyor.';

  @override
  String get dragHint =>
      'Bırakmak için bir fotoğrafı herhangi bir uygulamaya sürükle.';
}
