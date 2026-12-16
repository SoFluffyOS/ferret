// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class ClipboardLocalizationsTr extends ClipboardLocalizations {
  ClipboardLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Pano';

  @override
  String sentTo(String devices) {
    return 'Gönderildi: $devices';
  }

  @override
  String get sentNowhere => 'Burada kopyalandı, bağlı cihaz yok';

  @override
  String get sentWaiting => 'Bir cihazın bağlanması bekleniyor';

  @override
  String sentWhenBack(String devices) {
    return 'Geri döndüğünde gönderildi: $devices';
  }

  @override
  String get skippedSensitive => 'Eşitlenmedi: gizli olarak işaretli';

  @override
  String get skippedImagesOff => 'Eşitlenmedi: görüntüler kapalı';

  @override
  String get skippedTooLarge => 'Eşitlenmedi: çok büyük';

  @override
  String writeFailed(String device) {
    return '$device cihazından geldi, henüz bu panoda değil. Kopyala’ya dokun.';
  }

  @override
  String activityCopiedOn(String device) {
    return '$device üzerinde kopyalandı';
  }

  @override
  String get activityNotSent => 'Pano gönderilmedi';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => 'Görüntü';

  @override
  String get privateCleared => 'Gizli öğe, bellekten silindi';

  @override
  String get privateHidden => 'Gizli öğe';

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get sendClipboard => 'Panoyu gönder';

  @override
  String get offerBackgroundSend =>
      'Kopyaladığını arka planda bile kendiliğinden gönder.';

  @override
  String get offerTurnOn => 'Aç';

  @override
  String get offerTile =>
      'Hızlı Ayarlar’daki Ferret kutucuğundan panonu tek dokunuşla gönder.';

  @override
  String get offerAddTile => 'Kutucuk ekle';

  @override
  String get resultSent => 'Gönderildi.';

  @override
  String get resultNothingToSend =>
      'Pano boş veya metin ya da görüntü dışında bir şey içeriyor.';

  @override
  String get resultDuplicate => 'Zaten gönderildi.';

  @override
  String get resultSensitive =>
      'Gönderilmedi: kopyaladığın uygulama bunu gizli olarak işaretledi. Bunları göndermek için Ayarlar → Pano’da Parolaları dahil et’i aç.';

  @override
  String get resultImagesOff =>
      'Gönderilmedi: görüntüler kapalı. Göndermek için Ayarlar → Pano’da Görüntüler’i aç.';

  @override
  String get resultTooLarge => 'Gönderilmedi: boyut sınırından büyük.';

  @override
  String get resultNoDevices =>
      'Bağlı cihaz yok. Diğer cihazında, aynı Wi-Fi ağında Ferret’i aç.';

  @override
  String get resultFailed =>
      'Cihazlarına ulaşılamadı. Aynı Wi-Fi ağında olduklarından emin ol, sonra tekrar dene.';

  @override
  String get summarySyncs => 'Kendiliğinden eşitler';

  @override
  String get summarySends => 'Kendiliğinden gönderir';

  @override
  String get summaryByHand => 'Elle gönder';

  @override
  String get healthSyncs => 'Kendiliğinden eşitler';

  @override
  String get healthByHand => 'Elle gönder';

  @override
  String healthOnlyHereSends(String name) {
    return 'Kendiliğinden gönderir. $name elle gönderir.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name kendiliğinden gönderir. Buradan elle gönder.';
  }

  @override
  String healthUnsupported(String name) {
    return '$name üzerinde Ferret güncellemesi gerekiyor';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Arka planda gönderme durdu: Shizuku veya root artık açık değil. Ayarlar → Kontrol → Güçlendirmeler’den yeniden kur.';

  @override
  String get settingsAutoSend => 'Otomatik gönder';

  @override
  String get settingsAutoSendBody =>
      'Burada kopyaladığını bağlı cihazlarına gönder.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablet',
        'other': 'Bu telefon',
      },
    );
    return '$_temp0 buna yalnızca Ferret içinde yapılan kopyalamalarda izin veriyor. Geri kalanı için Panoyu gönder’i kullan.';
  }

  @override
  String get settingsBackgroundSend => 'Arka planda otomatik gönder';

  @override
  String get settingsBackgroundSendBody =>
      'Herhangi bir uygulamada kopyaladığın metni, Ferret kapalıyken bile gönder. Güçlendirmeni (Shizuku veya root) kullanır. Görüntüler için yine Panoyu gönder gerekir.';

  @override
  String get settingsWhyManual => 'Neden Panoyu gönder?';

  @override
  String get settingsWhyManualAndroid =>
      'Android, uygulamaların panonu arka planda okumasına izin vermez. Kopyala, sonra Ferret’te, bildiriminde veya Hızlı Ayarlar kutucuğunda Panoyu gönder’e dokun.';

  @override
  String get settingsWhyManualIos =>
      'iPhone, uygulamaların panonu yalnızca sen isteyince okumasına izin verir. Kopyala, sonra Panoyu gönder’e dokun.';

  @override
  String get settingsBackgroundSendLocked =>
      'Shizuku veya root gerekir. Ayarlar → Kontrol → Güçlendirmeler’den birini kur.';

  @override
  String get settingsAutoReceive => 'Otomatik al';

  @override
  String get settingsAutoReceiveBody =>
      'Cihazlarının gönderdiklerini doğrudan bu panoya koy. Kapalıyken, gelenin yanındaki Kopyala’ya dokun.';

  @override
  String get settingsImages => 'Görüntüler';

  @override
  String settingsImagesBody(int megabytes) {
    return '$megabytes MB’a kadar kopyalanan görüntüleri eşitle.';
  }

  @override
  String get settingsSensitive => 'Parolaları dahil et';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
    );
    return 'Varsayılan olarak kapalı: kopyalanan parolalar atlanır. Açıkken eşitlenir ve $_temp0 sonra silinir.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geçmişte $count öğe, yalnızca bellekte.',
      one: 'Geçmişte 1 öğe, yalnızca bellekte.',
      zero: 'Geçmiş boş. Bellekte durur, diskte asla.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Geçmişi temizle';

  @override
  String get settingsWhyManualWayland =>
      'Wayland’de yeni bir kopyalamayı yalnızca öndeki pencere duyar. GNOME’da bunun etrafından dolanmanın yolu yok; bu yüzden Ferret, kopyaladığını penceresi tekrar öne gelince, ya da bir cihazda veya bildirim alanında Panoyu gönder’i seçince gönderir. KDE Plasma ve Sway’de wl-clipboard’u kur (Plasma 6.5 ve sonrasında 2.3 veya daha yeni) ve Ferret kendiliğinden izler.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Bu masaüstünde kopyalamalar, Ferret penceresi öndeyken gider. Geri kalanı için Panoyu gönder’i kullan.';

  @override
  String get recentClips => 'Son kopyalananlar';

  @override
  String get recentClipsMenu => 'Son kopyalananlar…';

  @override
  String get recentClipsEmpty =>
      'Henüz bir şey kopyalanmadı. Burada veya cihazlarında kopyaladıkların burada görünür.';

  @override
  String get recentClipsNote =>
      'Son 20, Ferret kapanana kadar bellekte tutulur. Gizli öğeler burada asla görünmez.';

  @override
  String recentClipsKeys(String keys) {
    return 'Bunu herhangi bir uygulamadan $keys ile aç.';
  }

  @override
  String recentFrom(String device) {
    return '$device cihazından';
  }

  @override
  String get recentCopiedHere => 'Burada kopyalandı';

  @override
  String get recentHidden =>
      'Bu cihazın önizlemeleri burada gizli. Kopyalama yine çalışır.';

  @override
  String get recentClipsDrag =>
      'Bırakmak için birini herhangi bir uygulamaya sürükle.';
}
