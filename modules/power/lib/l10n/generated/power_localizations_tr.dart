// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class PowerLocalizationsTr extends PowerLocalizations {
  PowerLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Güçlendirmeler';

  @override
  String get back => 'Geri';

  @override
  String get settingsUnsupported =>
      'Güçlendirmeler, Android telefonlar için ek yeteneklerdir. Burada ayarlanacak bir şey yok.';

  @override
  String get settingsSummaryStandard =>
      'Ferret normal bir uygulama olarak çalışır. Shizuku veya root ile panonu arka planda da gönderebilir.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku açık. Ferret panonu arka planda gönderebilir.';

  @override
  String get settingsSummaryRoot =>
      'Root açık. Ferret panonu arka planda, yeniden başlatmadan sonra bile gönderebilir.';

  @override
  String get settingsOpen => 'Güçlendirmeler’i aç';

  @override
  String get settingsShortStandard => 'Kapalı';

  @override
  String get settingsShortShizuku => 'Shizuku açık';

  @override
  String get settingsShortRoot => 'Root açık';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablet',
        'other': 'Bu telefon',
      },
    );
    return '$_temp0 Ferret’in nelere yapmasına izin veriyor';
  }

  @override
  String get rungBasic => 'Temel';

  @override
  String get rungNotifications => '+ Bildirimler';

  @override
  String get rungMessagesAndCalls => '+ Mesajlar ve aramalar';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Açık';

  @override
  String get rungOff => 'Henüz açık değil';

  @override
  String get perkFiles => 'Dosya gönder ve al';

  @override
  String get perkClipboardTap => 'Panonu tek dokunuşla gönder';

  @override
  String get perkHandoff => 'Bir sayfaya başka bir cihazda devam et';

  @override
  String get perkMedia => 'Çalanı denetle';

  @override
  String get perkFind => 'Kayıp bir cihazı çaldır';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 bildirimlerini diğer cihazlarında gör';
  }

  @override
  String get perkReplies => 'Oradan yanıtla ve kapat';

  @override
  String get perkMessages => 'Kısa mesajları bilgisayarından oku ve yanıtla';

  @override
  String get perkCalls => 'Kimin aradığını gör, sonra yanıtla veya reddet';

  @override
  String get perkClipboardBackground =>
      'Kopyaladığını arka planda da kendiliğinden gönder';

  @override
  String get perkOneTapSetup =>
      'Bildirim erişimini ve arka planda çalışmayı tek dokunuşla aç';

  @override
  String get perkSameAsShizuku => 'Shizuku’nun eklediği her şey';

  @override
  String get perkSurvivesRestart =>
      'Telefon yeniden başladıktan sonra da çalışmaya devam eder';

  @override
  String get notificationsOpenSettings => 'Bildirim erişimini aç';

  @override
  String get notificationsOpenShort => 'Ayarlar’ı aç';

  @override
  String get notificationsTurnOnNow => 'Şimdi aç';

  @override
  String get notificationsRestricted =>
      'Android ayarın kısıtlandığını söylerse Uygulama bilgisi’ni aç, üç noktaya dokun ve Kısıtlanmış ayarlara izin ver’i seç. Sonra tekrar dene.';

  @override
  String get appInfo => 'Uygulama bilgisi';

  @override
  String get messagesHint =>
      'Mesajlar’ı veya Aramalar’ı açtığında Ferret bunları ister. Yanlışlıkla hayır mı dedin? Uygulama bilgisi’nden değiştir.';

  @override
  String get shizukuTitle => 'Shizuku’yu kur';

  @override
  String get shizukuIntro =>
      'Shizuku ücretsiz, açık kaynaklı bir uygulamadır. Telefonuna root atmadan Ferret’in, Android’in sisteme ayırdığı birkaç şeyi yapmasını sağlar.';

  @override
  String get stepInstallTitle => '1. Shizuku’yu yükle';

  @override
  String get stepInstallBody => 'Web sitesinden indir. F-Droid’de de var.';

  @override
  String get stepInstallButton => 'Shizuku’yu edin';

  @override
  String get stepStartTitle => '2. Shizuku’yu başlat';

  @override
  String get stepStartBody =>
      'Shizuku’yu aç ve Başlat adımlarını izle, sonra buraya dön. Döndüğünde Ferret tekrar denetler.';

  @override
  String get stepStartButton => 'Shizuku’yu aç';

  @override
  String get stepAllowTitle => '3. Ferret’e izin ver';

  @override
  String get stepAllowBody =>
      'Shizuku, Ferret’in onu kullanıp kullanamayacağını sorar. Her zaman izin ver’i seç.';

  @override
  String get stepAllowButton => 'Ferret’e izin ver';

  @override
  String get shizukuOn => 'Shizuku açık.';

  @override
  String get shizukuOnBody =>
      'Sıradaki: Ayarlar → Pano’da Arka planda otomatik gönder’i aç. Shizuku telefon yeniden başlayınca durur; uygulamasından tekrar başlat.';

  @override
  String get stopUsingShizuku => 'Shizuku’yu kullanmayı bırak';

  @override
  String get noticeShizukuRefused =>
      'Shizuku hayır dedi. Shizuku’yu aç, uygulama listesinde Ferret’e izin ver, sonra tekrar dene.';

  @override
  String get noticeShizukuNotOpened =>
      'Shizuku açılamadı. Yüklü olduğundan emin ol.';

  @override
  String get noticeLinkFailed =>
      'Tarayıcı açılamadı. Shizuku’yu F-Droid’de veya GitHub’da ara.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tabletin',
        'other': 'bu telefonun',
      },
    );
    return 'Android değişikliği kabul etmedi. Tekrar dene veya $_temp0 Ayarlar’ından aç.';
  }

  @override
  String get noticeRootRefused =>
      'Root erişimi reddedildi. Root yöneticinde Ferret’e izin ver, sonra tekrar dene.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 Ayarlar’ı açılamadı. Ayarlar’ı, sonra Uygulamalar’ı ve Ferret’i aç.';
  }

  @override
  String get batteryTitle => 'Ferret’i arka planda çalışır tut';

  @override
  String get batteryBody =>
      'Android’in Ferret’i uykuya almasını engeller; böylece cihazların bağlı kalır.';

  @override
  String get batteryOn => 'Ferret arka planda çalışabilir.';

  @override
  String get turnOn => 'Aç';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablette',
        'other': 'Bu telefonda',
      },
    );
    return '$_temp0 root yok ve olması da gerekmiyor: Shizuku aynı özellikleri ekler.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablette',
        'other': 'Bu telefonda',
      },
    );
    return '$_temp0 root bulundu.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablette',
        'other': 'Bu telefonda',
      },
    );
    return '$_temp0 root bulundu ($manager).';
  }

  @override
  String get rootWarning =>
      'Root, bir uygulamaya telefonun üzerinde tam denetim verir. Bunu yalnızca telefona root’u kendin attıysan aç. Ferret root’u yalnızca yukarıda listelenenler için kullanır, başka bir şey için kullanmaz ve yalnızca bu açıkken kullanır.';

  @override
  String get useRoot => 'Root kullan';

  @override
  String get rootPromptHint => 'Root yöneticin onaylamanı isteyecek.';

  @override
  String get rootOn => 'Root açık.';

  @override
  String get stopUsingRoot => 'Root kullanmayı bırak';

  @override
  String get cardStartShizuku =>
      'Shizuku’yu başlat, Ferret kopyaladığını kendiliğinden göndersin.';

  @override
  String get cardAllowShizuku =>
      'Shizuku’ya izin ver, Ferret kopyaladığını kendiliğinden göndersin.';

  @override
  String get cardShizukuStopped =>
      'Shizuku durdu, bu yüzden arka plandaki pano duraklatıldı. Telefon her yeniden başladığında durur. Tekrar başlat.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku artık Ferret’e izin vermiyor, bu yüzden arka plandaki pano duraklatıldı.';

  @override
  String get cardUseRoot =>
      'Root’u kullan, Ferret kopyaladığını kendiliğinden göndersin.';

  @override
  String get cardRootLost =>
      'Root erişimi geri alındı, bu yüzden arka plandaki pano duraklatıldı.';

  @override
  String get cardSetUp => 'Güçlendirmeler’i aç';

  @override
  String get cardAskAgain => 'Tekrar sor';
}
