// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class MirroringLocalizationsTr extends MirroringLocalizations {
  MirroringLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Ekran';

  @override
  String get showScreen => 'Ekranı göster';

  @override
  String windowTitle(String device) {
    return '$device — Ekran';
  }

  @override
  String inWindowTitle(String device) {
    return '$device cihazının ekranı kendi penceresinde';
  }

  @override
  String get bringToFront => 'Öne getir';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return '$device cihazının ekranını $_temp0 gör';
  }

  @override
  String launcherBody(String device) {
    return '$device her seferinde sana sorar; yalnızca izin verdiğin bir kablodaysa sormaz.';
  }

  @override
  String get stop => 'Durdur';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get back => 'Geri';

  @override
  String get dismiss => 'Kapat';

  @override
  String get fullScreen => 'Tam ekran';

  @override
  String get exitFullScreen => 'Tam ekrandan çık';

  @override
  String requestingTitle(String device) {
    return '$device cihazına soruluyor…';
  }

  @override
  String waitingTitle(String device) {
    return '$device cihazında yanıtla';
  }

  @override
  String waitingBody(String device) {
    return '$device cihazında tüm ekranı paylaşmayı seç, sonra Başlat’a dokun.';
  }

  @override
  String startingTitle(String device) {
    return '$device evet dedi';
  }

  @override
  String get startingBody => 'İlk görüntü bekleniyor…';

  @override
  String screenOffTitle(String device) {
    return '$device cihazının ekranı kapalı';
  }

  @override
  String screenOffBody(String device) {
    return 'Tekrar görmek için $device cihazını uyandır.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device reddetti';
  }

  @override
  String endDeniedBody(String device) {
    return 'Biri $device cihazında Vazgeç’e dokundu.';
  }

  @override
  String endTimedOutTitle(String device) {
    return '$device cihazında kimse yanıt vermedi';
  }

  @override
  String endTimedOutBody(String device) {
    return 'Soru $device cihazında bir dakika kalır. $device cihazını uyandır, sonra tekrar sor.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device ekranını zaten paylaşıyor';
  }

  @override
  String get endBusyBody =>
      'Bir telefon ekranını aynı anda yalnızca bir cihazla paylaşır. Önce diğerini durdur.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device ekranını paylaşamıyor';
  }

  @override
  String get endUnsupportedBody =>
      'Ekran göstermek için Ferret yüklü bir Android telefon gerekir.';

  @override
  String endTurnedOffTitle(String device) {
    return '$device cihazında ekran paylaşımı kapalı';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return '$device cihazında: Ferret → Ayarlar → Bilgisayarına bölümünü açıp “Bilgisayarlarım bu ekranı görmek için izin isteyebilsin” seçeneğini aç. Sonra orada $_temp0 sayfasını aç ve izin isteyebildiğine bak.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device soruyu gösteremedi';
  }

  @override
  String endCannotAskBody(String device) {
    return '$device cihazında: Ferret’i aç ya da bildirimlerine izin ver. Sonra tekrar sor.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device cihazında daha yeni bir Ferret gerekli';
  }

  @override
  String endVersionBody(String device) {
    return '$device cihazında Ferret’i güncelle, sonra tekrar dene.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return '$device, $_temp0 gösterebileceği bir görüntü gönderemiyor';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return '$device cihazında ve $_temp0 Ferret’i güncelle, sonra tekrar dene.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device bağlı değil';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'other': 'Bu bilgisayar',
      },
    );
    return '$device cihazında: Ferret’i aç. $_temp0 ile aynı Wi-Fi ağında mı?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device yanıt vermedi';
  }

  @override
  String endNoAnswerBody(String device) {
    return '$device cihazında: Ferret’i aç. Sonra tekrar dene.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return '$device cihazında durduruldu';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Biri $device cihazında Durdur’a dokundu.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device paylaşımı durdurdu';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android, $device kilitlenince ya da biri durum çubuğundan durdurunca paylaşımı keser. $device cihazının kilidini aç, sonra yeniden göster.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return '$device ile bağlantı koptu';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac',
        'windows': 'bu bilgisayar',
        'other': 'bu bilgisayar',
      },
    );
    return '$device cihazının açık olduğunu ve $_temp0 ile aynı Wi-Fi ağında olduğunu kontrol et.';
  }

  @override
  String get endFailedTitle => 'Görüntü durdu';

  @override
  String endFailedBody(String device) {
    return '$device ekranını yakalayamadı.';
  }

  @override
  String get endDecoderFailedTitle => 'Bu bilgisayar görüntüyü gösteremedi';

  @override
  String endDecoderFailedBody(String device) {
    return '$device cihazından gelen video burada oynatılamadı.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Bu bilgisayar videoyu henüz oynatamıyor';

  @override
  String endDecoderMissingBody(String device, String package) {
    return '$device cihazını burada göstermek için $package paketini kur, sonra tekrar dene.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return '$device cihazını burada göstermek için Windows’un Media Feature Pack’e ihtiyacı var. Windows 11: Ayarlar → Sistem → İsteğe bağlı özellikler → Özellikleri görüntüle. Windows 10: Ayarlar → Uygulamalar → Uygulamalar ve özellikler → İsteğe bağlı özellikler → Özellik ekle. Kur, bilgisayarı yeniden başlat, sonra tekrar dene.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kare atlandı',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return '$device cihazının ekranı gösteriliyor';
  }

  @override
  String sharingTitle(String device) {
    return 'Ekran $device cihazıyla paylaşılıyor';
  }

  @override
  String sharingBody(String time) {
    return 'Bu ekrandaki her şey orada görünüyor. Başlangıç: $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device bu ekranı görmek istiyor';
  }

  @override
  String get askingBody =>
      'Android’in sorusunu yanıtla. Görmüyorsan Ferret’in bildirimine dokun.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tabletin',
        'other': 'bu telefonun',
      },
    );
    return '$device, $_temp0 ekranını $duration boyunca gördü · $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return '$device cihazının ekranını $duration boyunca görüntüledin · $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sn',
      one: '1 sn',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
      one: '1 dk',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours sa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => 'Yanıtlamak için dokun';

  @override
  String get noticeAskChannel => 'Ekran paylaşımı istekleri';

  @override
  String get noticeSharingBody => 'Bu ekrandaki her şey orada görünüyor';

  @override
  String get noticeSharingChannel => 'Ekran paylaşımı';

  @override
  String get settingsAllow =>
      'Bilgisayarlarım bu ekranı görmek için izin isteyebilsin';

  @override
  String get settingsAllowBody =>
      'Android her seferinde sana sorar. Sen evet demeden hiçbir şey paylaşılmaz.';

  @override
  String sharingTitleSound(String device) {
    return 'Ekran ve ses $device cihazıyla paylaşılıyor';
  }

  @override
  String sharingBodySound(String time) {
    return 'Bu ekrandaki her şey sesiyle birlikte orada görünüyor. Başlangıç: $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Bu ekrandaki her şey sesiyle birlikte orada görünüyor';

  @override
  String get settingsSendSound => 'Sesi de gönder';

  @override
  String get settingsSendSoundBody =>
      'Bu ekranı gösteren bilgisayarlar, ekranın çaldığı sesi de duyar: müzik, videolar, oyunlar. Yalnızca ekran paylaşılırken, mikrofon asla. Bazı uygulamalar buna izin vermez ve sessiz kalır.';

  @override
  String get settingsSendSoundPermission =>
      'Android bu izni “ses kaydet” diye adlandırır ve Mikrofon altında toplar. Ferret yalnızca telefonun çaldığını yakalar.';

  @override
  String get settingsSendSoundDenied =>
      'Android buna izin vermedi. Değiştirmek için Android’in uygulama ayarlarında Ferret’i aç, sonra İzinler → Mikrofon’a git.';

  @override
  String get settingsSendSoundUnsupported =>
      'Ses göndermek için Android 10 veya daha yenisi gerekir.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablet',
        'other': 'Bu telefon',
      },
    );
    return '$_temp0 ekranını yakalayamıyor';
  }

  @override
  String get settingsHistoryTitle => 'Geçmiş';

  @override
  String get settingsHistoryEmptyShared => 'Bu ekranı henüz kimse görmedi.';

  @override
  String get clearHistory => 'Geçmişi temizle';

  @override
  String get settingsPerDevice =>
      'Bir bilgisayarın sormasını engellemek için onu Ana sayfa’dan aç.';

  @override
  String get summaryOff => 'Kapalı';

  @override
  String get summaryAsks => 'Her seferinde sorar';

  @override
  String get summaryCantCapture => 'Yakalanamıyor';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 ekranını görmek için sor';
  }

  @override
  String get permissionAskOff =>
      'Ekran tüm bilgisayarlar için kapalı. Ayarlar → Bilgisayarına bölümünden aç.';

  @override
  String healthAsks(String device) {
    return '$device cihazında her seferinde sorar';
  }

  @override
  String get healthTryAgainHelp => 'Tekrar denemek için Ekranı göster’i seç.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tablette',
        'other': 'bu telefonda',
      },
    );
    return '$_temp0 kapalı';
  }

  @override
  String get healthShareOffHelp =>
      'Ayarlar → Bilgisayarına bölümünü açıp “Bilgisayarlarım bu ekranı görmek için izin isteyebilsin” seçeneğini aç.';

  @override
  String healthShareBlocked(String device) {
    return '$device için kapalı';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tabletin',
        'other': 'bu telefonun',
      },
    );
    return 'Bu sayfanın aşağısında, $device için “$_temp0 ekranını görmek için sor” seçeneğini aç.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tabletin',
        'other': 'bu telefonun',
      },
    );
    return '$_temp0 ekranını şu an görüyor';
  }

  @override
  String get healthShareAsks => 'Her seferinde sana sorar';

  @override
  String get healthViewing => 'Ekranını burada gösteriyor';

  @override
  String healthTurnedOff(String device) {
    return '$device cihazında kapalı';
  }

  @override
  String healthUnsupported(String device) {
    return '$device ekranını paylaşamıyor';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device soruyu gösteremedi';
  }

  @override
  String healthFailed(String device) {
    return '$device ekranını yakalayamadı';
  }

  @override
  String get healthDecoderFailed => 'Bu bilgisayar görüntüyü gösteremedi';

  @override
  String get healthDecoderMissing =>
      'Bu bilgisayarın önce bir video kod çözücüye ihtiyacı var';

  @override
  String get targetCable => 'Kablo';

  @override
  String get targetWireless => 'Kablosuz hata ayıklama';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Android’in platform araçlarını (adb dahil) $_temp0 kur. Bu sayfa kendiliğinden ilerler.';
  }

  @override
  String get setupDownloadToolTitle => 'Android’in yardımcı aracını al';

  @override
  String get setupDownloadToolBody =>
      'Ferret, Android’in platform araçlarını Google’dan bir kez indirir, yaklaşık 16 MB.';

  @override
  String get download => 'İndir';

  @override
  String get downloading => 'İndiriliyor…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return 'İndirme bitmedi. $_temp0 internet bağlantısını kontrol edip tekrar dene.';
  }

  @override
  String get setupStartToolTitle => 'Android’in yardımcı aracını başlat';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Ferret, adb’yi $_temp0 başlatamıyor. Android Studio’yu aç ya da Terminal’de adb start-server komutunu çalıştır. Bu sayfa kendiliğinden ilerler.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Ferret için $_temp0 onayın gerekli';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return '$_temp0 gizlilik ayarlarında Yerel Ağ altında Ferret’e izin ver.';
  }

  @override
  String get buttonBack => 'Geri';

  @override
  String get buttonHome => 'Ana ekran';

  @override
  String get buttonRecents => 'Son uygulamalar';

  @override
  String get receiverAirplayTitle => 'iPhone ve iPad ekranlarını burada göster';

  @override
  String get receiverAirplayBody =>
      'Bu bilgisayar, iPhone’un Denetim Merkezi’nde Ekran Yansıtma altında görünür. Bir şey görünmeden önce sana sorulur.';

  @override
  String get receiverOtherTitle =>
      'Diğer cihazlar ekranını buraya gönderebilsin';

  @override
  String get receiverOtherBody => 'Bir şey görünmeden önce sana sorulur.';

  @override
  String allowTitle(String device) {
    return '$device ekranını burada göstermek istiyor';
  }

  @override
  String get allow => 'Göster';

  @override
  String get dontAllow => 'İzin verme';

  @override
  String get close => 'Kapat';

  @override
  String get showAgain => 'Tekrar göster';

  @override
  String get askAgain => 'Tekrar sor';

  @override
  String askAgainIn(String time) {
    return '$time sonra tekrar sorabilirsin.';
  }

  @override
  String get how => 'Nasıl';

  @override
  String get why => 'Neden?';

  @override
  String get wake => 'Uyandır';

  @override
  String get notMine => 'Benim değil';

  @override
  String get showIt => 'Göster';

  @override
  String startingCableTitle(String device) {
    return '$device gösteriliyor…';
  }

  @override
  String waitingNothing(String device) {
    return '$device cihazında bir şey yok mu? Ferret’in bildirimini aç.';
  }

  @override
  String get waitingWhy =>
      'Android her seferinde sorar. Ferret bunu atlayamaz, atlamak da istemez.';

  @override
  String timeLeft(String time) {
    return '$time kaldı';
  }

  @override
  String reconnectingTitle(String device) {
    return '$device cihazına yeniden bağlanılıyor…';
  }

  @override
  String lostTitle(String device) {
    return '$device ile bağlantı koptu';
  }

  @override
  String lostBody(String device) {
    return '$device geri gelince devam eder.';
  }

  @override
  String lostCableBody(String device) {
    return '$device kablosunu geri tak. Görüntü kendiliğinden devam eder.';
  }

  @override
  String notConnectedWaits(String device) {
    return '$device bağlanınca bu kendiliğinden başlar.';
  }

  @override
  String get orDivider => 'veya';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’e',
        'windows': 'bu bilgisayara',
        'other': 'bu bilgisayara',
      },
    );
    return '$device cihazını $_temp0 tak';
  }

  @override
  String get plugInBody => 'Üzerinde tıklayıp yazı da yazabilirsin.';

  @override
  String get buttonRotate => 'Döndür';

  @override
  String get buttonKeyboard => 'Klavye';

  @override
  String get buttonScreenshot => 'Ekran görüntüsü';

  @override
  String screenshotSaved(String folder) {
    return 'Kaydedildi: $folder';
  }

  @override
  String get screenshotFailed => 'Ekran görüntüsü kaydedilemedi.';

  @override
  String get showInFinder => 'Finder’da göster';

  @override
  String get showInFolder => 'Klasörde göster';

  @override
  String get buttonNotifications => 'Bildirim paneli';

  @override
  String get buttonVolumeUp => 'Sesi aç';

  @override
  String get buttonVolumeDown => 'Sesi kıs';

  @override
  String get buttonPower => 'Güç';

  @override
  String get more => 'Diğer';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'sağ tık';

  @override
  String get keyMiddleClick => 'orta tık';

  @override
  String get viewOnly => 'Yalnızca görüntüleme';

  @override
  String viewOnlyBody(String device) {
    return '$device görüntüsünü paylaşır, kontrollerini değil. Tıklayıp yazı yazmak için kabloyla tak.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'Bir iPhone ya da iPad görüntüsünü paylaşır, kontrollerini değil.';

  @override
  String get controlWithCable => 'Kabloyla kontrol et';

  @override
  String get viewOnlyToast => 'Yalnızca görüntüleme.';

  @override
  String get keepToolbar => 'Araç çubuğu hep görünsün';

  @override
  String get phoneScreenOff => 'Telefon ekranı kapalı';

  @override
  String get soundTitle => 'Ses';

  @override
  String get soundDetailHere => 'Burada';

  @override
  String get soundDetailThere => 'Telefonda';

  @override
  String get soundDetailNone => 'Yok';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0';
  }

  @override
  String soundThere(String device) {
    return '$device cihazında';
  }

  @override
  String get soundVolume => 'Ses';

  @override
  String soundMovesNote(String device) {
    return 'Sesi burada çalarken $device sessizleşir.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device de çalmaya devam eder: sesi yalnızca burada duymak için onun sesini kıs. Bazı video uygulamaları gibi yakalamayı engelleyen uygulamalar sessiz kalır.';
  }

  @override
  String soundNextTime(String device) {
    return '$device yeniden evet demeli, bu yüzden ses bir dahaki sefere başlar.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device sesini göndermiyor. Telefonda Ferret’i aç, sonra Ayarlar → Ekran’da Sesi de gönder’i aç.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device sesini gönderemiyor. Bunun için Android 11 veya daha yenisi ve görüntü başlarken kilidi açık bir ekran gerekir.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device sesini gönderemiyor. Bunun için Android 10 veya daha yenisi ve üzerinde en son Ferret gerekir.';
  }

  @override
  String soundFailed(String device) {
    return '$device sesini yakalayamadı. Durdur, sonra ekranı yeniden göster.';
  }

  @override
  String get soundNoOutput =>
      'Bu bilgisayar sesi çalamadı. Ses çıkışını kontrol et.';

  @override
  String get soundAirplay =>
      'AirPlay ile ses henüz burada yok. iPhone’da kalır.';

  @override
  String get soundWaiting => 'Ses bekleniyor…';

  @override
  String get qualityGood => 'İyi';

  @override
  String get qualitySlow => 'Yavaş';

  @override
  String get qualityPoor => 'Zayıf';

  @override
  String get pictureTitle => 'Görüntü';

  @override
  String pictureTooltip(String quality) {
    return 'Görüntü: $quality';
  }

  @override
  String get presetAuto => 'Otomatik';

  @override
  String get presetAutoBody => 'Ferret uyum sağlar';

  @override
  String get presetSharp => 'Net';

  @override
  String get presetSharpBody => 'Tam boyut';

  @override
  String get presetFast => 'Hızlı';

  @override
  String get presetFastBody => 'Daha küçük, akıcı';

  @override
  String get presetRestarts => 'Değiştirmek görüntüyü yeniden başlatır.';

  @override
  String presetNextTime(String device) {
    return 'Değişiklik için $device yeniden evet demeli, bu yüzden bir dahaki sefere uygulanır.';
  }

  @override
  String get presetAirplay => 'Kaliteyi iPhone seçer.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 şimdilik temel görüntü (saniyede yaklaşık 10 kare).';
  }

  @override
  String get details => 'Ayrıntılar';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Kablo';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Bunun yerine kabloyla gösteriliyor.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Kabloda $device her seferinde sormaz. Bunu yalnızca kendi telefonunla yap.';
  }

  @override
  String noticeSlow(String device) {
    return '$device ile bağlantı yavaş.';
  }

  @override
  String noticeSlowHelp(String device) {
    return '$device ile bağlantı yavaş. Wi-Fi’ye yaklaş ya da kabloyla tak.';
  }

  @override
  String get useFast => 'Hızlı’yı kullan';

  @override
  String get textFieldHint => 'Yaz ya da yapıştır, sonra Enter’a bas';

  @override
  String get send => 'Gönder';

  @override
  String replaceTitle(String current, String next) {
    return '$current gösterimi bırakılıp $next gösterilsin mi?';
  }

  @override
  String replaceConfirm(String device) {
    return '$device cihazını göster';
  }

  @override
  String leaveTitle(String device) {
    return '$device gösterimi durdurulsun mu?';
  }

  @override
  String get leaveBody =>
      'Bu sayfadan çıkmak paylaşımı iki cihazda da durdurur.';

  @override
  String get keepShowing => 'Göstermeye devam et';

  @override
  String setupTitle(String device) {
    return '$device cihazını kabloyla göster';
  }

  @override
  String get setupSubtitle => 'Telefonda uygulama gerekmez.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’e',
        'windows': 'bu bilgisayara',
        'other': 'bu bilgisayara',
      },
    );
    return 'Telefonu $_temp0 tak';
  }

  @override
  String get stepDebugging => 'USB hata ayıklamayı aç';

  @override
  String get stepDebuggingOn => 'Telefonda:';

  @override
  String get stepDebugging1 => 'Ayarlar → Telefon hakkında';

  @override
  String get stepDebugging2 => 'Derleme numarasına 7 kez dokun';

  @override
  String get stepDebugging3 =>
      'Ayarlar → Sistem → Geliştirici seçenekleri → USB hata ayıklama';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, diğerleri';

  @override
  String get brandsBody =>
      'Samsung: Derleme numarası Telefon hakkında → Yazılım bilgileri altında.\nXiaomi: Derleme numarası yerine işletim sistemi sürümüne dokun, bir de USB hata ayıklamayı (Güvenlik ayarları) aç, yoksa tıklamalar çalışmaz.\nDiğer telefonlar: Ayarlar’da Derleme numarasını ara.';

  @override
  String get stepAllow => 'Telefonda İzin ver’e dokun';

  @override
  String stepAllowNamed(String device) {
    return '$device cihazında: İzin ver’e dokun. Bu bilgisayardan her zaman izin ver’i işaretle.';
  }

  @override
  String get setupWaiting => 'Telefon bekleniyor…';

  @override
  String get setupCables =>
      'Birçok kablo yalnızca şarj eder. Başka birini dene.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac',
        'windows': 'bu bilgisayar',
        'other': 'bu bilgisayar',
      },
    );
    return 'İzin verildikten sonra $_temp0 telefonu sormadan görebilir ve kontrol edebilir. Bunu yalnızca kendi telefonunla yap.';
  }

  @override
  String get setupUnsupported =>
      'Bu bilgisayar bir telefonu kabloyla gösteremiyor.';

  @override
  String airplayOn(String device) {
    return '$device cihazında:';
  }

  @override
  String get airplayStep1 => 'Denetim Merkezi’ni aç (sağ üstten aşağı kaydır)';

  @override
  String get airplayStep2 => 'Ekran Yansıtma’ya dokun';

  @override
  String airplayStep3(String computer) {
    return '“$computer” seç';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Dinleniyor… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Yalnızca görüntüleme. Ses yok. Beta: bir iOS güncellemesi bozabilir.';

  @override
  String get airplayMacTitle => 'Mac’ler bunu zaten yapıyor';

  @override
  String airplayMacBody(String device) {
    return '$device cihazında Ekran Yansıtma altında bu Mac’i seç ya da iPhone Yansıtma’yı kullan.';
  }

  @override
  String get useFerretAnyway => 'Yine de Ferret’i kullan';

  @override
  String airplayConnecting(String device) {
    return '$device bağlanıyor';
  }

  @override
  String get airplayConnectingBody =>
      'Ad, cihazın kendine verdiği addır. Yalnızca seninse evet de.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Kimse $_temp0 seçmedi';
  }

  @override
  String get airplayTimedOutBody => 'Ferret iki dakika dinledi, sonra durdu.';

  @override
  String get listenAgain => 'Tekrar dinle';

  @override
  String viewingDetail(String time, String way) {
    return 'Başlangıç: $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return '$device cihazına soruluyor…';
  }

  @override
  String get lookForCableTitle => 'Kablolu telefonları ara';

  @override
  String get lookForCableBody =>
      'USB hata ayıklaması açık, takılı her Android telefonu gösterir.';

  @override
  String get summaryCable => 'Kablo arıyor';

  @override
  String sharingReconnecting(String device) {
    return '$device bağlantıdan düştü. Geri gelmesi için biraz bekleniyor.';
  }

  @override
  String get endStoppedHereTitle => 'Durduruldu';

  @override
  String endStoppedHereBody(String device) {
    return '$device artık ekranını paylaşmıyor.';
  }

  @override
  String get allowNoticeBody => 'Yalnızca seninse evet de.';

  @override
  String get controlAsk => 'Kontrol';

  @override
  String get controlAsking => 'Soruluyor…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return '$device cihazında, $_temp0 orada tıklayıp yazı yazabilmesi için Bir kez ya da Her zaman’a dokun.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Artık $device cihazında tıklayıp yazı yazabilirsin.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device kontrolü reddetti. Yine de izleyebilirsin.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return '$device cihazında kimse yanıt vermedi. Tekrar sormak için Kontrol’e tıkla.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device kontrolü durdurdu. Yine de izleyebilirsin.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Wi-Fi üzerinden tıklayıp yazı yazmak için $device cihazında Ferret kontrolünü aç: orada Ferret’i, sonra Ayarlar → Bilgisayarına’yı aç.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return '$computer, ekranını gösterirken $phone cihazını kontrol edebilsin mi?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return '$computer, $phone cihazını kontrol edebilsin mi?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Bu ekranı gösterirken $computer, sen durdurana kadar burada dokunabilir, kaydırabilir ve yazı yazabilir.';
  }

  @override
  String get controlAlways => 'Her zaman';

  @override
  String get controlOnce => 'Bir kez';

  @override
  String get controlNo => 'Hayır';

  @override
  String controlledTitle(String computer) {
    return '$computer tarafından kontrol ediliyor';
  }

  @override
  String get controlledBody =>
      'Bu ekranı gösterirken burada dokunabilir ve yazı yazabilir.';

  @override
  String get controlStop => 'Kontrolü durdur';

  @override
  String get controlStopSharing => 'Paylaşımı durdur';

  @override
  String get noticeControlChannel => 'Bilgisayardan kontrol';

  @override
  String get settingsControlTitle => 'Bilgisayardan kontrol';

  @override
  String get settingsControlPowerUps =>
      'Bu ekranı gösteren bir bilgisayar, Güçlendirmeler aracılığıyla burada dokunabilir ve yazı yazabilir. Önce sana sorar.';

  @override
  String get settingsControlService =>
      'Ferret kontrolü açık. Bu ekranı gösteren bir bilgisayar, sana sorduktan sonra burada dokunabilir ve yazı yazabilir.';

  @override
  String get settingsControlOff =>
      'Bu ekranı gösteren bir bilgisayarın burada dokunup yazı yazabilmesi için Android’in Erişilebilirlik ayarlarında Ferret kontrolünü aç.';

  @override
  String get settingsControlTurnOn => 'Ferret kontrolünü aç…';

  @override
  String get settingsControlTurnOnShort => 'Kontrolü aç…';

  @override
  String get settingsControlOpen => 'Erişilebilirlik ayarları';

  @override
  String get settingsControlOpenShort => 'Ayarları aç';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilgisayar',
      one: '1 bilgisayar',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tableti',
        'other': 'bu telefonu',
      },
    );
    return '$_temp0 $_temp1 sormadan kontrol ediyor.';
  }

  @override
  String get settingsControlAskAgain => 'Her seferinde sor';

  @override
  String get controlDisclosureTitle => 'Ferret kontrolü açılsın mı?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tablette',
        'other': 'bu telefonda',
      },
    );
    return 'Ferret kontrolü bir Android erişilebilirlik hizmetidir. Bununla eşleştirdiğin bir bilgisayar, $_temp0 dokunabilir, kaydırabilir, Geri ve Ana ekran düğmelerine basabilir ve yazı yazabilir.\n\nYalnızca bu ekranı o bilgisayara gösterdiğin ve kontrole evet dediğin sürece çalışır. Bir bildirim bunu baştan sona Durdur düğmesiyle söyler.\n\nYazı yazmak için yazdığın metin alanını okur. Başka hiçbir şeyi okumaz, hiçbir şeyi saklamaz ve hiçbir yere göndermez.';
  }

  @override
  String get controlDisclosureSteps =>
      'Sonra Erişilebilirlik’te Ferret kontrolüne dokun ve aç.';

  @override
  String get controlDisclosureOpen => 'Ayarları aç';

  @override
  String get notNow => 'Şimdi değil';

  @override
  String useCamera(String device) {
    return '$device cihazının kamerasını kullan';
  }

  @override
  String get useCameraShort => 'Kamerayı kullan';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Kamera';
  }

  @override
  String get cameraSavePicture => 'Fotoğraf kaydet';

  @override
  String get cameraSwitch => 'Kamerayı değiştir';

  @override
  String get cameraUseAgain => 'Tekrar kullan';

  @override
  String get cameraPictureNote => 'Web kamerası gibi, saniyede 30 kare 720p.';

  @override
  String cameraWaitingBody(String device) {
    return '$device cihazında kamerasını açmak için Bir kez ya da Her zaman’a dokun.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return '$device cihazında bir şey yok mu? Orada Ferret’i aç.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Biri $device cihazında Hayır’a dokundu.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device meşgul';
  }

  @override
  String get cameraBusyBody =>
      'Ekranı ya da kamerası zaten bir cihaz için açık. Önce onu durdur.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device kamerasını paylaşamıyor';
  }

  @override
  String get cameraUnsupportedBody =>
      'Bir telefonun kamerasını kullanmak için en son Ferret yüklü bir Android telefon gerekir.';

  @override
  String cameraTurnedOffTitle(String device) {
    return '$device cihazında kamera kapalı';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return '$device cihazında: Ferret → Ayarlar → Bilgisayarına bölümünü açıp “Bilgisayarlarım bu kamerayı kullanmak için izin isteyebilsin” seçeneğini aç. Sonra orada $_temp0 sayfasını aç ve izin isteyebildiğine bak.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device kamerasını açamadı';
  }

  @override
  String cameraCannotStartBody(String device) {
    return '$device cihazında: Ferret’i açıp kameraya izin ver. Sonra tekrar sor.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return '$device cihazının kamerası kapalı.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device kamerasını kapattı';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android kamerayı kapattı ya da başka bir uygulama aldı. $device hazır olunca tekrar kullan.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device kamerasını başlatamadı.';
  }

  @override
  String cameraViewingTitle(String device) {
    return '$device cihazının kamerası kullanılıyor';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return '$device cihazının kamerasını $duration boyunca kullandın · $time';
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
        'tablet': 'bu tabletin',
        'other': 'bu telefonun',
      },
    );
    return '$device, $_temp0 kamerasını $duration boyunca kullandı · $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return '$device cihazının kamerasını kullanmayı durdurmak istiyor musun?';
  }

  @override
  String get cameraLeaveBody => 'Bu sayfadan çıkmak kamerayı kapatır.';

  @override
  String get cameraKeep => 'Açık kalsın';

  @override
  String cameraAskTitle(String computer) {
    return '$computer kameranı kullanmak istiyor';
  }

  @override
  String get cameraAskBody =>
      'Sen durdurana kadar kameradan görür ve mikrofonu dinler.';

  @override
  String cameraOnTitle(String computer) {
    return '$computer için kamera açık';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablet',
        'other': 'Bu telefon',
      },
    );
    return '$_temp0 aracılığıyla görür ve duyar. Başlangıç: $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 kamerasından görür. Mikrofon kapalı. Başlangıç: $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablet',
        'other': 'Bu telefon',
      },
    );
    return '$_temp0 aracılığıyla görür ve duyar';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 kamerasından görür';
  }

  @override
  String get noticeCameraChannel => 'Bilgisayar için kamera';

  @override
  String get settingsCameraTitle => 'Bilgisayar için kamera';

  @override
  String get settingsCameraAllow =>
      'Bilgisayarlarım bu kamerayı kullanmak için izin isteyebilsin';

  @override
  String get settingsCameraAllowBody =>
      'Bir kez, Her zaman ya da Hayır diye yanıtlarsın. Kamera açıkken Durdur düğmeli bir bildirim görünür kalır.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilgisayar bu kamerayı sormadan kullanıyor.',
      one: '1 bilgisayar bu kamerayı sormadan kullanıyor.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 kamerasını kullanmak için sor';
  }

  @override
  String get permissionCameraAskOff =>
      'Kamera tüm bilgisayarlar için kapalı. Ayarlar → Bilgisayarına bölümünden aç.';

  @override
  String get cameraTitle => 'Kamera';

  @override
  String displayUse(String device) {
    return '$device cihazını ekran olarak kullan';
  }

  @override
  String displayStopUsing(String device) {
    return '$device cihazını ekran olarak kullanmayı bırak';
  }

  @override
  String get displayUseShort => 'Ekran olarak kullan';

  @override
  String get displayStopShort => 'Ekranı durdur';

  @override
  String displayAskingTitle(String device) {
    return '$device cihazından ekran olması isteniyor…';
  }

  @override
  String displayAskingBody(String device) {
    return '$device cihazında biri orada evet demeli.';
  }

  @override
  String displayStartingTitle(String device) {
    return '$device için ekran oluşturuluyor…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac için',
        'windows': 'bu bilgisayar için',
        'other': 'bu bilgisayar için',
      },
    );
    return '$device, $_temp0 ek ekran';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Başlangıç: $time · Sistem Ayarları → Ekranlar’da düzenle';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device ekran olmayı reddetti',
        'timedOut': '$device cihazında kimse yanıt vermedi',
        'busy': '$device zaten başka bir bilgisayarın ekranı',
        'unsupported': '$device henüz ekran olamıyor. Orada Ferret’i güncelle.',
        'notConnected': '$device bağlı değil',
        'noAnswer': '$device yanıt vermedi',
        'cannotExtend': 'Bu Mac ek ekran oluşturamıyor. macOS 12.3 veya daha yenisi gerekir.',
        'needsScreenRecording':
            '$device cihazını ekran olarak kullanmak için Ferret’e Ekran Kaydı izni ver',
        'stoppedHere': '$device cihazını ekran olarak kullanmak durduruldu',
        'stoppedThere': '$device ekran olmayı bıraktı',
        'lostConnection': '$device ile bağlantı koptu, ekranı da kayboldu',
        'systemEnded': 'macOS, $device cihazındaki ekranı sonlandırdı',
        'other': '$device cihazındaki ekran çalışmayı bıraktı',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Sistem Ayarları → Gizlilik ve Güvenlik → Ekran Kaydı. Ferret’i aç, sonra çıkıp yeniden aç. Anahtar gri mi? İş Mac’inde bunu BT ekibin belirler.';

  @override
  String get displayOpenSettings => 'Ayarlar’ı aç';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'android': 'bu telefonu',
        'tablet': 'bu tableti',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 ekran olarak kullanmak istiyor';
  }

  @override
  String get displayAllowBody =>
      'Farenin ve klavyen onun masaüstünde çalışır. Yalnızca seninse izin ver.';

  @override
  String get displayAllow => 'İzin ver';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'android': 'Bu telefon',
        'tablet': 'Bu tablet',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0, $device cihazının ekranı';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Başlangıç: $time · Esc tam ekrandan çıkar';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Ekran';
  }

  @override
  String displayConnectingTitle(String device) {
    return '$device cihazına bağlanılıyor…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device, bu ekranın boyutunda bir ekran oluşturuyor.';
  }

  @override
  String displayBarTitle(String device) {
    return '$device cihazının ekranı';
  }

  @override
  String get displayEscHint => 'Esc tam ekrandan çıkar';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'android': 'bu telefonu',
        'tablet': 'bu tableti',
        'other': 'bu bilgisayarı',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device, $_temp0 ekran olarak kullanmayı bıraktı',
        'stoppedHere': '$device cihazının ekranı olmak durduruldu',
        'lostConnection': '$device ile bağlantı koptu',
        'noAnswer': '$device ekranını göndermedi',
        'denied': '$device teklifini geri çekti',
        'other': '$device cihazının ekranı çalışmayı bıraktı',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device henüz tıklamalarını alamıyor: orada Ferret’e Erişilebilirlik izni ver.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Parmakların onun faresi gibi çalışır. Yalnızca seninse izin ver.';

  @override
  String displayShowingSince(String time) {
    return 'Başlangıç: $time';
  }

  @override
  String get displayTouchHint =>
      'Tıklamak için dokun · Sağ tık için basılı tut · İki parmak kaydırır';

  @override
  String displayHandleLabel(String device) {
    return '$device cihazının ekran çubuğunu göster';
  }

  @override
  String displayStopTitle(String device) {
    return '$device cihazının ekranı olmak durdurulsun mu?';
  }

  @override
  String displayStopBody(String device) {
    return 'Bu ekrandaki pencereler $device cihazına geri döner.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Testlerimizde çalışıyor, ama henüz yeterince gerçek cihazda denenmedi';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablet',
        'other': 'Bu telefon',
      },
    );
    return '$_temp0, $device cihazının ekranı';
  }

  @override
  String get displayingBody =>
      'Tekrar görmek için dokun. Arka planda 10 dakika sonra kendiliğinden durur.';

  @override
  String get desktop => 'Masaüstü';

  @override
  String get openAppShort => 'Uygulama aç';

  @override
  String openAppOn(String device) {
    return '$device cihazındaki bir uygulamayı pencerede aç';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Masaüstü';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key tam ekrandan çıkar';
  }

  @override
  String desktopSearchHint(String device) {
    return '$device uygulamalarında ara';
  }

  @override
  String desktopOnPhone(String device) {
    return '$device üzerinde açık';
  }

  @override
  String get appKeepOnTop => 'Her zaman üstte';

  @override
  String appMoveToPhone(String device) {
    return '$device cihazına taşı';
  }

  @override
  String get appOpenOwnWindow => 'Kendi penceresinde aç';

  @override
  String get appMoveToDesktop => 'Masaüstüne taşı';

  @override
  String get desktopFavourites => 'Favoriler';

  @override
  String get desktopRecent => 'Son kullanılanlar';

  @override
  String get desktopAllApps => 'Tüm uygulamalar';

  @override
  String desktopNoResults(String query) {
    return '“$query” ile eşleşen uygulama yok';
  }

  @override
  String desktopScalePercent(String percent) {
    return '%$percent';
  }

  @override
  String get desktopSettings => 'Ayarlar';

  @override
  String get desktopSettingsApp => 'Masaüstü ayarları';

  @override
  String get desktopWallpaperTracks => 'İzler';

  @override
  String get desktopWallpaperPaws => 'Patiler';

  @override
  String get desktopWallpaperRelay => 'Bayrak';

  @override
  String get desktopWallpaperOled => 'Siyah (OLED)';

  @override
  String get desktopPhoneApps => 'Telefon uygulamaları';

  @override
  String get desktopAppSize => 'Uygulama boyutu';

  @override
  String get desktopAppSizeKeywords => 'ölçek yakınlaştır büyük küçük metin';

  @override
  String get desktopAppSizeNote =>
      'Bundan sonra açtığınız uygulamalar yeni boyutu alır.';

  @override
  String get desktopPictures => 'Resimler';

  @override
  String get desktopAddFavourite => 'Favorilere ekle';

  @override
  String get desktopRemoveFavourite => 'Favorilerden kaldır';

  @override
  String desktopLoading(String device) {
    return '$device uygulamalarına bakılıyor…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return '$device cihazını bağla';
  }

  @override
  String get desktopNeedsCableBody =>
      'Masaüstü telefonun uygulamalarını adb ile açar: USB hata ayıklama açık bir USB kablosu veya aynı Wi-Fi\'de kablosuz hata ayıklama.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Masaüstü için Android 10 veya üstü gerekir';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device cihazında Android $version var.';
  }

  @override
  String get desktopNoAppsTitle => 'Uygulama bulunamadı';

  @override
  String desktopNoAppsBody(String device) {
    return '$device kilidini açıp yeniden deneyin.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device aynı anda daha fazla uygulama gönderemiyor';
  }

  @override
  String desktopLimitBody(String app) {
    return '$app uygulamasını açmak için pencerelerinden birini kapatın.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app, $device cihazına geri döndü';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret uygulamayı öne getiremedi. Telefonun son uygulamalarından açın.';

  @override
  String desktopWelcomeTitle(String device) {
    return '$device uygulamaları Dock’ta';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Bir pencerede açmak için birine tıklayın ya da hepsinde aramak için $keys tuşlarına basın.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Bir pencerede açmak için birine tıklayın ya da büyüteçle hepsinde arayın.';

  @override
  String appOpening(String app) {
    return '$app açılıyor…';
  }

  @override
  String appMoving(String app, String device) {
    return '$app, $device cihazından taşınıyor…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app, $device üzerinde kaldı';
  }

  @override
  String get appStayedBody =>
      'Bazı uygulamalar yalnızca telefonun kendi ekranında açılır. Bölünmüş ekran mı? Çıkıp yeniden dene.';

  @override
  String appLockedTitle(String device) {
    return '$device kilidini açın';
  }

  @override
  String appLockedBody(String app) {
    return 'Kilit açılır açılmaz $app burada açılır.';
  }

  @override
  String get endPhoneLockedBody => 'Kilidini açıp yeniden deneyin.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device, $app uygulamasını gönderemedi';
  }

  @override
  String get appFailedBody => 'Yeniden deneyin veya telefonu yeniden başlatın.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device artık bağlı değil';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Yeniden bağla, sonra $app uygulamasını tekrar aç.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return '$device uygulamalarına bakılamadı';
  }

  @override
  String dropHoverTitle(String device) {
    return '$device cihazına göndermek için bırak';
  }

  @override
  String get dropHoverAdb =>
      'Uygulamalar (.apk) kurulur. Diğer dosyalar İndirilenler’e gider.';

  @override
  String get dropHoverFerret =>
      'Dosyalar Ferret’in aldıklarını kaydettiği yere gider. Uygulama kurmak için kablo tak veya Kablosuz hata ayıklama’yı aç.';

  @override
  String filesCopying(String file, String device, int percent) {
    return '$file, $device cihazına kopyalanıyor… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya $device cihazına kopyalanıyor… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return '$file, $device cihazına gönderiliyor… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya $device cihazına gönderiliyor… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return '$app, $device cihazına kopyalanıyor… $percent%';
  }

  @override
  String appInstalling(String app) {
    return '$app kuruluyor…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return '$app kuruluyor, $index/$total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return '$app kuruluyor… $device cihazına bak, sana bir şey soruyor olabilir.';
  }

  @override
  String appInstalled(String app) {
    return '$app kuruldu.';
  }

  @override
  String appUpdated(String app) {
    return '$app güncellendi.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uygulama kuruldu.',
      one: '1 uygulama kuruldu.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed uygulama kuruldu',
      one: '1 uygulama kuruldu',
    );
    return '$_temp0, $failed kurulamadı.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device cihazında $app uygulamasının daha yeni bir sürümü var. Verileri bu eski sürümle çalışmayabilir.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device, $app uygulamasının daha yeni sürümünü tutuyor. Android yalnızca test sürümlerinin eski bir sürüme dönmesine izin verir.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$device cihazındaki $app başka birinden geliyor. Bunu kurmak için önce oradan kaldır. Kaldırmak verilerini siler, o yüzden önce yedekle.';
  }

  @override
  String appNoSpace(String device, String app) {
    return '$device cihazında $app için yeterli yer yok.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app, $device için yapılmamış.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app daha yeni bir Android gerektiriyor.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device, bilgisayardan kurulumları engelliyor.';
  }

  @override
  String appCouldNotInstall(String app) {
    return '$app kurulamadı.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android’in yanıtı: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file, $device cihazında İndirilenler’de.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya $device cihazında İndirilenler’de.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret henüz .$extension dosyalarını kuramıyor. Dosya $device cihazında İndirilenler’de.';
  }

  @override
  String get foldersNotYet => 'Klasörler henüz gönderilemiyor.';

  @override
  String filesCouldNotSend(String file, String device) {
    return '$file, $device cihazına gönderilemedi.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya $device cihazına gönderilemedi.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file, $device cihazında. Buradan kurmak için kablo tak veya Kablosuz hata ayıklama’yı aç.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file, $device cihazına gönderildi.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya $device cihazına gönderildi.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Yine de dene';

  @override
  String get openApp => 'Aç';

  @override
  String get showDetails => 'Ayrıntılar';

  @override
  String get showFailed => 'Göster';

  @override
  String get sendFile => 'Dosya gönder…';

  @override
  String closeAppTitle(String app) {
    return '$app kapatılsın mı?';
  }

  @override
  String closeAppBody(String device) {
    return '$device cihazında da kapanır.';
  }

  @override
  String closeAppNamed(String app) {
    return '$app uygulamasını kapat';
  }

  @override
  String get dontAskAgain => 'Bir daha sorma';

  @override
  String get forceStop => 'Durmaya zorla';

  @override
  String forceStopTitle(String app) {
    return '$app durmaya zorlansın mı?';
  }

  @override
  String forceStopBody(String device) {
    return '$device cihazında yaptığı her şey durur, arka planda bile. Kaydedilmemiş olanlar kaybolabilir.';
  }

  @override
  String get desktopAskBeforeClosing => 'Bir uygulamayı kapatmadan önce sor';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'kapat çık durdur onayla pencere';

  @override
  String get desktopOpenInWindow => 'Bir pencerede aç';
}
