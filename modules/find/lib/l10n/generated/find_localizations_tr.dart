// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class FindLocalizationsTr extends FindLocalizations {
  FindLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Bul';

  @override
  String get ring => 'Çaldır';

  @override
  String get foundIt => 'Buldum';

  @override
  String get stop => 'Durdur';

  @override
  String get ringAgain => 'Tekrar çaldır';

  @override
  String get dismiss => 'Kapat';

  @override
  String get done => 'Bitti';

  @override
  String get ringingTitle => 'Ferret çalıyor';

  @override
  String ringingBody(String name) {
    return '$name bu cihazı arıyor.';
  }

  @override
  String get ringingMuted => 'Bu cihaz sessizde, bu yüzden yalnızca titreşir.';

  @override
  String get ringingHere => 'Bu cihaz çalıyor';

  @override
  String findDevice(String name) {
    return '$name cihazını bul';
  }

  @override
  String outgoingRequesting(String name) {
    return '$name cihazından çalması isteniyor…';
  }

  @override
  String outgoingRinging(String name) {
    return '$name çalıyor…';
  }

  @override
  String get outgoingRingingDetail =>
      'En fazla 2 dakika veya biri Buldum’a dokunana kadar çalar.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name sessizde, bu yüzden yalnızca titreşir. $name üzerinde: Ferret → Ayarlar → Kontrol’ü aç ve Sessizde çal’ı etkinleştir.';
  }

  @override
  String outgoingFound(String name) {
    return '$name bulundu.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name kendiliğinden çalmayı bıraktı.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return '$name çalması durduruldu.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name başka bir cihazdan durduruldu.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name ses çalamadı.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return '$name üzerinde: sesin çalıştığından emin ol. Sonra tekrar çaldır.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name yanıt vermedi.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return '$name cihazının açık ve aynı Wi-Fi ağında olduğundan emin ol, sonra tekrar çaldır.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name henüz çalamıyor.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return '$name üzerinde Ferret’i güncelle, sonra tekrar çaldır.';
  }

  @override
  String outgoingLostConnection(String name) {
    return '$name ile bağlantı koptu.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name en fazla 2 dakika veya orada biri Buldum’a dokunana kadar çalmaya devam eder.';
  }

  @override
  String get settingsRingOnSilent => 'Sessizde çal';

  @override
  String get settingsRingOnSilentAndroid =>
      'Sessizde veya Rahatsız Etmeyin açıkken bile tam sesle çalar. Ses sonra eski haline döner.';

  @override
  String get settingsRingOnSilentMac =>
      'Çalarken sesi açar ve kapalıysa açık yapar, sonra eski haline getirir.';

  @override
  String get settingsFlashTorch => 'El fenerini yak';

  @override
  String get settingsFlashTorchBody =>
      'Çalarken el fenerini yakıp söndürür; karanlıkta kolay fark edersin.';

  @override
  String get settingsDndOn => 'Rahatsız Etmeyin açıkken de çalar.';

  @override
  String get settingsDndOff => 'Rahatsız Etmeyin erişimi kapalı';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tablet',
        'other': 'bu telefon',
      },
    );
    return 'Bu olmadan $_temp0 sessizde çalar ama Rahatsız Etmeyin açıkken sessiz kalır. Ayarlar’da İzin ver’e dokun, listede Ferret’i bul ve aç.';
  }

  @override
  String get settingsDndStillOff =>
      'Hâlâ kapalı. Listede Ferret’i bul, aç, sonra geri dön.';

  @override
  String get settingsAllow => 'Ayarlar’da izin ver';

  @override
  String get settingsOpenFailed =>
      'Ayarlar açılamadı. Ayarlar’ı, sonra Bildirimler’i ve Rahatsız Etmeyin erişimi’ni aç, Ferret’i etkinleştir.';

  @override
  String get settingsFullScreenOff =>
      'Çalma ekranı kilit ekranının üstünde gösterilemiyor';

  @override
  String get settingsFullScreenHowTo =>
      'Yine de sesini duyarsın ve bildirim alırsın. Buldum’u hemen görmek için tam ekran bildirimlerine izin ver.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu iPad',
        'other': 'Bu iPhone',
      },
    );
    return '$_temp0 sessizde bile yalnızca Ferret açıkken çalar. iOS, uygulamaları ekrandan çıkınca kısa süre sonra durdurur.';
  }

  @override
  String get settingsLimitDesktop =>
      'Şu anki ses düzeyinde çalar. Duymak için sesi açık tut.';

  @override
  String get settingsLimitNoPlayer =>
      'Ses oynatıcı bulunamadı, bu yüzden bu bilgisayar çalamıyor. pw-play, paplay veya aplay kur.';

  @override
  String get settingsTestRing => 'Deneme çaldır';

  @override
  String get settingsTestRingBody => 'Bu cihazı 5 saniye çaldırır.';

  @override
  String get summaryOnSilent => 'Sessizde çalar';

  @override
  String get summaryQuietOnSilent => 'Sessizde sessiz kalır';

  @override
  String get summaryQuietInDnd => 'Rahatsız Etmeyin’de sessiz kalır';

  @override
  String get summaryCurrentVolume => 'Şu anki ses düzeyinde çalar';

  @override
  String get summaryWhileOpen => 'Ferret açıkken çalar';

  @override
  String get summaryCantRing => 'Henüz çalamıyor';

  @override
  String healthChecking(String name) {
    return '$name denetleniyor…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return '$name üzerinde: Ferret → Ayarlar → Kontrol’ü aç ve Sessizde çal altında Ayarlar’da izin ver’e dokun.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return '$name üzerinde: Ferret’i güncelle.';
  }

  @override
  String healthLoud(String name) {
    return 'Sessizde bile çalar';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Çalar, sessizde sessiz kalır';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Yalnızca $name üzerinde Ferret açıkken çalar';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Rahatsız Etmeyin, $name cihazını sessiz tutuyor';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name son çaldırmaya yanıt vermedi';
  }

  @override
  String healthNoSound(String name) {
    return '$name geçen sefer ses çalamadı';
  }

  @override
  String healthUnsupported(String name) {
    return '$name üzerinde Ferret güncellemesi gerekiyor';
  }

  @override
  String ringToFind(String name) {
    return 'Bulmak için $name cihazını çaldır';
  }
}
