// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class IphoneLocalizationsTr extends IphoneLocalizations {
  IphoneLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return '$device üzerinde çalıyor';
  }

  @override
  String pausedOn(String device) {
    return '$device üzerinde duraklatıldı';
  }

  @override
  String get play => 'Oynat';

  @override
  String get pause => 'Duraklat';

  @override
  String get next => 'Sonraki';

  @override
  String get previous => 'Önceki';

  @override
  String get volumeUp => 'Sesi artır';

  @override
  String get volumeDown => 'Sesi azalt';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’e',
        'windows': 'Bu bilgisayara',
        'other': 'Bu bilgisayara',
      },
    );
    return '$device yanıt vermedi. $_temp0 yakın tut, sonra tekrar dene.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth kapalı';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'iPhone’unun bildirimlerini ve medyasını burada görmek için $_temp0 Bluetooth’u aç.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret Bluetooth’u kullanamıyor';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return 'Ferret için Bluetooth’a $_temp0 gizlilik ayarlarından izin ver, sonra tekrar dene.';
  }

  @override
  String get problemNoDeviceTitle => 'iPhone’unu seç';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’le',
        'windows': 'bu bilgisayarla',
        'other': 'bu bilgisayarla',
      },
    );
    return 'Onu $_temp0 eşleştir, sonra Ferret’te seç.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’le',
        'windows': 'bu bilgisayarla',
        'other': 'bu bilgisayarla',
      },
    );
    return '$device, $_temp0 paylaşmıyor';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac',
        'windows': 'bu bilgisayar',
        'other': 'bu bilgisayar',
      },
    );
    return '$device üzerinde: Ayarlar → Bluetooth’ta $_temp0 yanındaki ⓘ simgesine dokun, sonra Sistem Bildirimlerini Paylaş’ı aç. Orada yoksa yeniden eşleştir.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Bluetooth ayarları';

  @override
  String get openFailed =>
      'Bluetooth ayarları açılamadı. Sistem ayarlarından aç.';

  @override
  String get setUp => 'Ayarla';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get settingsEnable => 'iPhone bağla';

  @override
  String get settingsEnableBody =>
      'Bildirimlerini ve çaldıklarını Bluetooth üzerinden gösterir. iPhone’a bir şey yüklemen gerekmez.';

  @override
  String get worksTitle => 'iPhone ile neler çalışır';

  @override
  String get worksBody =>
      'Gelen bildirimler; Temizle, Yanıtla ve Reddet ile. iPhone’un çaldığı şey için oynat, duraklat, atla ve ses.';

  @override
  String get limitsTitle => 'Henüz yok';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 kısa mesajları (SMS ve iMessage) okuma ve gönderme, aramaları yanıtlama. Apple dosyaları, panoyu ve Handoff’u kendi cihazlarına saklıyor.';
  }

  @override
  String get macNoteTitle => 'Mac’te Beta';

  @override
  String get macNote =>
      'Yalnızca macOS’in kendisi iPhone’a Bluetooth ile bağlıyken çalışır ve macOS iPhone’un bildirimlerini kendine saklayabilir.';

  @override
  String get statusUnsupported =>
      'Bu bilgisayarda, iPhone bağlantısının gerektirdiği Bluetooth LE yok.';

  @override
  String get statusNotConfigured =>
      'Ferret’in bu sürümünün Bluetooth’u kullanmasına izin yok.';

  @override
  String statusConnecting(String device) {
    return '$device cihazına bağlanılıyor…';
  }

  @override
  String statusConnected(String device) {
    return '$device cihazına bağlandı';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device menzil dışında. Geri gelince Ferret yeniden bağlanır.';
  }

  @override
  String statusFailed(String device) {
    return '$device ile iletişim kurulamadı. Birazdan tekrar denenecek.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 kullanılamıyor';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device menzil dışında';
  }

  @override
  String summaryNotShared(String device) {
    return '$device paylaşmıyor';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac',
        'windows': 'bu bilgisayar',
        'other': 'bu bilgisayar',
      },
    );
    return '$device bildirimlerini paylaşmıyor. $device üzerinde: Ayarlar → Bluetooth’ta $_temp0 yanındaki ⓘ simgesine dokun, sonra Sistem Bildirimlerini Paylaş’ı aç.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’le',
        'windows': 'bu bilgisayarla',
        'other': 'bu bilgisayarla',
      },
    );
    return '$device, çaldıklarını $_temp0 paylaşmıyor.';
  }

  @override
  String get setupTitle => 'iPhone’unu eşleştir';

  @override
  String get setupStepUnlock =>
      'iPhone’da: kilidini aç ve Ayarlar → Bluetooth’u aç. Bu ekranı açık tut.';

  @override
  String get setupStepPairWindows =>
      'Bu bilgisayarda Bluetooth ayarlarını aç, Cihaz ekle → Bluetooth’u seç ve iPhone’u seç. Kodu iki cihazda da onayla.';

  @override
  String get setupStepPairMac =>
      'iPhone’un oturumu açık ve Bluetooth açıkken bu Mac’in yakınında dursun; macOS ona bağlansın.';

  @override
  String get setupStepPairLinux =>
      'Bu bilgisayar artık iPhone’da Diğer Aygıtlar altında görünür. Orada ona dokun ve kodu iki cihazda da onayla.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'iPhone sorduğunda, $_temp0 bildirim göstermesine izin ver.';
  }

  @override
  String get setupStepChoose => 'Aşağıdan iPhone’u seç.';

  @override
  String get devicesTitle => 'Eşleştirilmiş cihazlar';

  @override
  String get devicesEmpty => 'Henüz eşleştirilmiş iPhone bulunamadı.';

  @override
  String get devicesRefresh => 'Tekrar bak';

  @override
  String get deviceUse => 'Kullan';

  @override
  String get deviceConnected => 'Bağlı';

  @override
  String get deviceUnnamed => 'Adsız cihaz';

  @override
  String get forget => 'Başka bir iPhone kullan';

  @override
  String get settingsNotifications => 'Bildirimleri göster';

  @override
  String get settingsNotificationsBody =>
      'Yalnızca yeni olanlar. iPhone’da önceden olanlar orada kalır.';

  @override
  String get settingsMedia => 'Medya denetimleri';

  @override
  String get settingsMediaBody =>
      'iPhone’un çaldığını gösteren bir kart ve denetimleri.';

  @override
  String get settingsHidePreviews => 'Bildirim içeriğini gizle';

  @override
  String get settingsHidePreviewsBody =>
      'Başkaları ekranını görebiliyorsa yalnızca hangi uygulama olduğunu göster.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Yeni bildirim';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Temizle';

  @override
  String get actionAnswer => 'Yanıtla';

  @override
  String get actionDecline => 'Reddet';

  @override
  String get actionCallBack => 'Geri ara';

  @override
  String get actionAccept => 'Kabul et';

  @override
  String actionFailedTitle(String device) {
    return '$device yanıt vermedi';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’e',
        'windows': 'Bu bilgisayara',
        'other': 'Bu bilgisayara',
      },
    );
    return 'Bu $device cihazına ulaşmadı. $_temp0 yakın tut, sonra tekrar dene.';
  }
}
