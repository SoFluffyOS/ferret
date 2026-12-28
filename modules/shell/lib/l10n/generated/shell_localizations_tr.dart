// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class ShellLocalizationsTr extends ShellLocalizations {
  ShellLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Cihazların';

  @override
  String get homeNearby => 'Yakında';

  @override
  String get homePairDevice => 'Cihaz ekle';

  @override
  String get deviceConnected => 'Bağlı';

  @override
  String get deviceOffline => 'Bağlı değil';

  @override
  String get deviceReconnecting => 'Yeniden bağlanılıyor…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Bağlı · zayıf bağlantı';

  @override
  String get deviceNeedsAttention => 'Bağlı, dikkat gerekiyor';

  @override
  String get spokenOk => 'Tamam';

  @override
  String get spokenOff => 'Kapalı';

  @override
  String get spokenWarning => 'Dikkat gerekiyor';

  @override
  String get spokenProblem => 'Sorun';

  @override
  String get spokenChecking => 'Denetleniyor';

  @override
  String get deviceConnectsWhenOpen => 'Üzerinde Ferret açıkken bağlanır';

  @override
  String get pairTitle => 'Cihaz ekle';

  @override
  String get pairShowCode => 'QR kodla eşleştir';

  @override
  String get pairShowCodeShort => 'QR kod kullan';

  @override
  String get pairEnterCode => 'Diğer yollar';

  @override
  String get pairIphoneBody =>
      'Ferret ikisinde de açıkken bilgisayarın Yakında altında görünür. Orada yok mu? Bilgisayarında Ferret’i aç, +’ya tıkla, sonra QR kodla eşleştir’i seç. Kodu burada ya da Kamera uygulamasıyla tara.';

  @override
  String get pairShowCodeBody =>
      'Telefonunda Ferret’i aç ve +’ya dokun, sonra QR kodla eşleştir’i seç.';

  @override
  String get pairCopyLink => 'Bağlantıyı kopyala';

  @override
  String get pairLinkCopied => 'Kopyalandı';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
    );
    return '$_temp0 içinde sona erer';
  }

  @override
  String get pairNewCode => 'Yeni kod';

  @override
  String get pairLinkLabel => 'Bağlantı yapıştır';

  @override
  String get pairLinkHint => 'ferret://pair bağlantısını yapıştır';

  @override
  String get pairLinkInvalid => 'Bu bir Ferret eşleştirme bağlantısı değil.';

  @override
  String get pairAddressLabel => 'Diğer cihazın adresi';

  @override
  String get pairAddressHint => 'örn. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Diğer cihazının bu kodu gösterdiğinden emin ol, sonra orada Eşleştir’e dokun.';

  @override
  String get pairWaiting => 'Diğer cihazın bekleniyor…';

  @override
  String pairSuccess(String device) {
    return '$device ile eşleştirildi';
  }

  @override
  String get pairFailedUnreachable =>
      'Bu cihaza ulaşılamadı. İkisini de aynı Wi-Fi ağına bağla, sonra tekrar dene.';

  @override
  String get pairFailedUnreachableIphone =>
      'Bu bilgisayara ulaşılamadı. İkisinin de aynı Wi-Fi ağında olduğunu ve Ferret’in Ayarlar’da yerel ağı kullanabildiğini kontrol et.';

  @override
  String get pairFailedRejected => 'Diğer cihazın şimdi değil dedi.';

  @override
  String get pairFailedExpired =>
      'Bu kodun süresi doldu. Bilgisayarında Yeni kod’a tıkla, sonra tekrar tara.';

  @override
  String get pairFailedBadProof =>
      'Kodlar eşleşmedi, bu yüzden hiçbir şey eşleştirilmedi. Diğer cihazına yakınken bir kez daha dene.';

  @override
  String get pairFailedWrongDevice =>
      'Başka bir cihaz yanıt verdi. Güvenliğin için eşleştirme durduruldu.';

  @override
  String get pairFailedTimedOut => 'Diğer cihazın yanıt vermedi.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name cihazında daha yeni bir Ferret var. Burada Ferret’i güncelle, sonra tekrar tara.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name cihazında daha yeni bir Ferret gerekli. Orada güncelle, sonra kodu tekrar göster.';
  }

  @override
  String get pairFailedProtocol => 'Eşleştirme bitmeden durdu. Tekrar dene.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Kod: $digits';
  }

  @override
  String promptTitle(String device) {
    return '$device ile eşleştirilsin mi?';
  }

  @override
  String promptBody(String device) {
    return 'Yalnızca $device aynı kodu gösteriyorsa eşleştir.';
  }

  @override
  String get promptAccept => 'Eşleştir';

  @override
  String get promptReject => 'Şimdi değil';

  @override
  String deviceIdLine(String id) {
    return 'Cihaz kimliği $id';
  }

  @override
  String get deviceActions => 'Eylemler';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsThisDevice => 'Bu cihaz';

  @override
  String get settingsPrivacy => 'Gizlilik';

  @override
  String get settingsPrivacyBody =>
      'Paylaştığın her şey yalnızca eşleştirdiğin cihazlara, doğrudan ağında ve uçtan uca şifreli gider. Hesap yok, bulut yok, telemetri yok.';

  @override
  String get settingsQuit => 'Ferret’ten çık';

  @override
  String get settingsClose => 'Ferret’i kapat';

  @override
  String get settingsCloseTip =>
      'Bu ekranı kapatır. Ferret arka planda çalışmaya devam eder, böylece cihazların bağlı kalır.';

  @override
  String get back => 'Geri';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get menuOpen => 'Ferret’i Aç';

  @override
  String get menuOpenWindow => 'Ferret Penceresini Aç';

  @override
  String get homeOpenWindow => 'Ferret penceresini aç';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Dock’ta her zaman göster';

  @override
  String get settingsAlwaysInDockBody =>
      'Kapalıyken Ferret yalnızca penceresi açıkken Dock’ta görünür.';

  @override
  String get menuPair => 'Cihaz Ekle…';

  @override
  String get menuSettings => 'Ayarlar…';

  @override
  String get menuQuit => 'Ferret’ten Çık';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · $device cihazına bağlı';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihaz bağlı',
      one: '1 cihaz bağlı',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Bağlı cihaz yok';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · $device cihazına gönderiliyor';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · $device cihazından alınıyor';
  }

  @override
  String get menubarTipSending => 'Ferret · Gönderiliyor';

  @override
  String get menubarTipReceiving => 'Ferret · Alınıyor';

  @override
  String get menubarTipDone => 'Ferret · Bitti';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device eşleşmek istiyor';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device sana bir şey göndermek istiyor';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count istek seni bekliyor',
      one: '1 istek seni bekliyor',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Duraklatıldı';

  @override
  String get welcomeTitle => 'Cihazların birlikte çalışıyor';

  @override
  String get welcomePrivacy => 'Hesap yok. Bulut yok. Ağında kalır.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Son görülme: az önce';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
    );
    return 'Son görülme: $_temp0 önce';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '1 saat',
    );
    return 'Son görülme: $_temp0 önce';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün',
      one: '1 gün',
    );
    return 'Son görülme: $_temp0 önce';
  }

  @override
  String get resume => 'Sürdür';

  @override
  String get pause => 'Duraklat';

  @override
  String get pauseOneHour => 'Eşitlemeyi 1 saatliğine duraklat';

  @override
  String get pauseUntilTomorrow => 'Eşitlemeyi yarına kadar duraklat';

  @override
  String get pauseUntilResume => 'Ben sürdürene kadar eşitlemeyi duraklat';

  @override
  String get doctorTitle => 'Bağlantıyı düzelt';

  @override
  String doctorIntro(String device) {
    return '$device neden bağlı değil, denetleniyor.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac Wi-Fi’ye ya da kabloya bağlı',
        'windows': 'Bu bilgisayar Wi-Fi’ye ya da kabloya bağlı',
        'phone': 'Bu telefon Wi-Fi’ye bağlı',
        'tablet': 'Bu tablet Wi-Fi’ye bağlı',
        'other': 'Bu bilgisayar Wi-Fi’ye ya da kabloya bağlı',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'phone': 'Bu telefon',
        'tablet': 'Bu tablet',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0 bir ağa bağlı değil. Wi-Fi’ye ya da Ethernet’e bağlan.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'phone': 'Bu telefon',
        'tablet': 'Bu tablet',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0 mobil veride ve Ferret’in cihazlarını bulması için Wi-Fi gerekiyor. Onlarla aynı Wi-Fi ağına bağlan.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'phone': 'Bu telefon',
        'tablet': 'Bu tablet',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0 mobil veride ve Ferret’in $device cihazını bulması için Wi-Fi gerekiyor. Aynı Wi-Fi ağına bağlan ya da $device cihazına kendi VPN’inle ulaş.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'phone': 'Bu telefon',
        'tablet': 'Bu tablet',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0 mobil veride. Ferret $device cihazını VPN’inle deneyecek.';
  }

  @override
  String doctorVpn(String name) {
    return 'Bir VPN açık ($name). Wi-Fi ağındaki cihazları gizleyebilir. VPN uygulamasında yerel ağ erişimine izin ver ya da kapat. İş bilgisayarındaysan BT ekibine sor.';
  }

  @override
  String doctorPort(String port) {
    return 'Her zamanki bağlantı noktası dolu olduğu için Ferret $port numaralı bağlantı noktasını kullanıyor. Sorun değil.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return '$device ile $_temp0 son seferde aynı Wi-Fi ağındaydı';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return '$device en son farklı bir ağda görüldü ($address). $device ile $_temp0 aynı Wi-Fi ağında olsun.';
  }

  @override
  String doctorReachableRunning(String device) {
    return '$device cihazının kapısı çalınıyor…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device yanıt verdi';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device yanıt vermiyor.';
  }

  @override
  String get doctorAcceptedRunning => 'Bağlanılıyor…';

  @override
  String get doctorAcceptedOk => 'Bağlandı. Her şey yolunda.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'phone': 'bu telefonu',
        'tablet': 'bu tableti',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device yanıt verdi ama artık $_temp0 tanımıyor. Sıfırlanmış ya da yeniden kurulmuş olabilir. Tekrar eşleştir.';
  }

  @override
  String get doctorFixTryAgain => 'Tekrar dene';

  @override
  String get doctorFixConnectByAddress => 'Adresle bağlan';

  @override
  String get doctorFixPairAgain => 'Tekrar eşleştir';

  @override
  String get doctorFixCopy =>
      'Ayrıntıları yardım isteyeceğin kişi için kopyala';

  @override
  String get connectTitle => 'Adresle bağlan';

  @override
  String get connectBody =>
      'Diğer cihazda Ferret’i, sonra Ayarlar ve Gelişmiş’i aç. Gösterdiği adresi yaz.';

  @override
  String get stayTitle => 'Bağlı kal';

  @override
  String get stayBody =>
      'Android, pil tasarrufu için arka plandaki uygulamaları durdurur. Bu adımlar Ferret’i bağlı tutar. Günde yaklaşık %1 pil kullanır.';

  @override
  String get stayNotifications =>
      'Android’in Ferret’i çalışır tutması için Ferret’in bildirimine izin ver.';

  @override
  String get stayNotificationsFix => 'İzin ver';

  @override
  String get stayBattery =>
      'Android, Ferret’i arka planda durdurabilir. Çalışmaya devam etmesine izin ver.';

  @override
  String get stayBatteryFix => 'Düzelt';

  @override
  String get stayRestricted =>
      'Ferret için pil kullanımı Kısıtlı olarak ayarlı, bu yüzden uygulamadan her çıkışında Android Ferret’i durduruyor.';

  @override
  String get stayRestrictedSteps =>
      'Uygulama pil kullanımı’nı aç ve Kısıtlanmamış’ı seç.';

  @override
  String get stayRestrictedFix => 'Düzelt';

  @override
  String get stayStepsXiaomi =>
      'Ayarlar → Uygulamalar → Uygulamaları yönet → Ferret: Otomatik başlatma’yı aç ve Pil tasarrufu’nu Kısıtlama yok olarak ayarla.';

  @override
  String get stayStepsSamsung =>
      'Ayarlar → Pil → Arka plan kullanım sınırları → Asla uyumayan uygulamalar: Ferret’i ekle.';

  @override
  String get stayStepsOneplus =>
      'Ayarlar → Uygulamalar → Ferret → Pil kullanımı: Arka plan etkinliğine izin ver’i aç. Sonra Ferret’i son uygulamalar görünümünde kilitle.';

  @override
  String get stayStepsHuawei =>
      'Ayarlar → Pil → Uygulama başlatma → Ferret: Otomatik yönet’i kapat ve üç anahtarı da açık tut.';

  @override
  String get stayStepsOppo =>
      'Ayarlar → Uygulamalar → Ferret → Pil kullanımı: Arka plan etkinliğine izin ver ve Otomatik başlatmaya izin ver’i aç.';

  @override
  String get stayStepsVivo =>
      'Ayarlar → Pil → Arka plan güç tüketimi yönetimi → Ferret: izin ver. Ferret için Otomatik başlatma’yı da aç.';

  @override
  String stayMaker(String maker) {
    return '$maker telefonunun kendi pil tasarrufu da var. Orada Ferret’e izin ver.';
  }

  @override
  String get stayMakerFix => 'Ayarlar’ı aç';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kez',
      one: 'bir kez',
    );
    return 'Android bugün Ferret’i $_temp0 durdurdu.';
  }

  @override
  String stayBootAsk(String device) {
    return '$device yeniden başlayınca Ferret başlasın mı? Yoksa yalnızca sen açınca yeniden bağlanır.';
  }

  @override
  String get stayBootYes => 'Evet';

  @override
  String get stayBootNotNow => 'Şimdi değil';

  @override
  String get settingsBackground => 'Arka plan';

  @override
  String get settingsKeepRunning => 'Arka planda çalışmaya devam et';

  @override
  String get settingsKeepRunningBody =>
      'Ferret kapalıyken de bağlı kalır. Sessiz bir bildirim gösterir.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Tablet',
        'other': 'Telefon',
      },
    );
    return '$_temp0 açılınca başlat';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosyayı şuraya gönder…',
      one: 'Dosyayı şuraya gönder…',
      zero: 'Dosyaları şuraya gönder…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Göndermek için bırak';

  @override
  String get dropTilePick => 'Buraya gönder';

  @override
  String get dropTileOffline => 'Çevrimdışı';

  @override
  String get dropAllDevices => 'Tüm cihazlarım';

  @override
  String get dropNobody => 'Gönderilecek cihaz yok';

  @override
  String get dropNobodyDetail => 'Önce diğer cihazında Ferret’i aç.';

  @override
  String dropSendingTo(String name) {
    return '$name cihazına gönderiliyor';
  }

  @override
  String dropSentTo(String name) {
    return '$name cihazına gönderildi';
  }

  @override
  String dropFailedTo(String name) {
    return '$name cihazına gönderilemedi';
  }

  @override
  String get dropFailedDetail =>
      'Dosyalar gönderilemedi. Birazdan tekrar dene.';

  @override
  String get dropAllDevicesName => 'tüm cihazlarım';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klasör',
      one: '1 klasör',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files ve $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Metni şuraya gönder…';

  @override
  String get dropTitleLink => 'Bağlantıyı şurada aç…';

  @override
  String get dropKindText => 'Metin, panosuna';

  @override
  String get dropKindLink => 'Bağlantı, orada açılır';

  @override
  String get dropTryAgain => 'Tekrar dene';

  @override
  String get dropResume => 'Sürdür';

  @override
  String get dropClose => 'Kapat';

  @override
  String get dropCancel => 'Vazgeç';

  @override
  String get dropHide => 'Gizle';

  @override
  String dropSendTo(String name) {
    return '$name cihazına gönder';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihaza',
    );
    return 'Tüm $_temp0 gönder';
  }

  @override
  String dropToSendTo(String name) {
    return '$name cihazına göndermek için bırak';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name çevrimdışı';
  }

  @override
  String get scanTitle => 'Kodu tara';

  @override
  String get scanBody =>
      'Bilgisayarında Ferret’i aç ve QR kodla eşleştir’i seç. Sonra kameranı ona tut.';

  @override
  String get scanButton => 'Bilgisayarındaki kodu tara';

  @override
  String get scanButtonShort => 'Kodu tara';

  @override
  String get scanNotFerret =>
      'Bu bir Ferret kodu değil. Bilgisayarında Ferret’i aç, +’ya tıkla, sonra QR kodla eşleştir’i seç.';

  @override
  String get scanCameraOff =>
      'Ferret kamerayı kullanamıyor. Ayarlar’da izin ver, sonra buraya dön.';

  @override
  String get offersTitle => 'Daha fazlası';

  @override
  String get offersSubtitle => 'Açabileceğin ekstralar. Hepsi isteğe bağlı.';

  @override
  String get offersNotNow => 'Şimdi değil';

  @override
  String get offersNotNowTooltip =>
      'Şimdi değil. Daha fazlası Ayarlar’da kalır.';

  @override
  String get offersAllOn =>
      'Buradaki her şey açık. Yeni ekstralar burada görünür.';

  @override
  String get onboardNameLabel => 'Cihaz adı';

  @override
  String get settingsRename => 'Yeniden adlandır';

  @override
  String get settingsRenameTitle => 'Bu cihaza ad ver';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’teki',
        'windows': 'Bu bilgisayardaki',
        'other': 'Bu bilgisayardaki',
      },
    );
    return '$_temp0 diğer hesaplar da Ferret kullanıyor. Her birinin kendi cihazları var.';
  }

  @override
  String get thisDeviceOnlyMe => 'Yalnızca ben';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Yalnızca ben $_temp0 kullanıyorum. Bir cihaz için kapatmadıysan önizlemeler yeniden gösterilir ve ad hesabı bırakır. Ferret burada başka bir hesap duyarsa yine paylaşılan sayılır.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return '$port numaralı bağlantı noktası dinleniyor: $usual numarası başka bir hesapta.';
  }

  @override
  String get privateCoverBody => 'Görmek için Ferret’i aç.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 gizli';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 önizlemeleri göster';
  }

  @override
  String previewsBody(String device) {
    return '$device cihazından gelen bildirimler, mesajlar, arayanlar ve kopyalanan metin bu ekranda görünür. Kapalıyken Ferret yalnızca bir şey geldiğini söyler. Ekran kilitliyken ya da başka bir hesap öndeyken hep gizlenir.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’teki',
        'windows': 'bu bilgisayardaki',
        'other': 'bu bilgisayardaki',
      },
    );
    return 'Burada başta kapalı, çünkü $_temp0 diğer hesaplar da Ferret kullanıyor.';
  }

  @override
  String settingsAddress(String address) {
    return 'Adres: $address';
  }

  @override
  String get settingsAddressHint =>
      'Başka bir cihaz bunu bulamıyorsa: onda Cihaz ekle’yi, sonra Diğer yollar’ı aç ve bu adresi yaz.';

  @override
  String get deviceWhyLong => 'Neden bağlanmıyor?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Bu telefonun hotspot’unu aç ve diğer cihazdan ona bağlan.',
        'other': 'Telefonunun hotspot’unu dene.',
      },
    );
    return 'Bu Wi-Fi ağı cihazları birbirinden ayırıyor gibi. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Bağlantıyı düzelt';

  @override
  String deviceWhatWorks(String device) {
    return '$device ile neler çalışıyor';
  }

  @override
  String get deviceDetails => 'Ayrıntılar';

  @override
  String deviceForget(String device) {
    return '$device eşleştirmesini kaldır';
  }

  @override
  String get deviceForgetShort => 'Eşleştirmeyi kaldır';

  @override
  String deviceForgetConfirmTitle(String device) {
    return '$device eşleştirmesi kaldırılsın mı?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return '$device ile $_temp0 birbirini unutur. Dilediğin zaman tekrar eşleştirebilirsin.';
  }

  @override
  String get doctorTryAgainPrimary => 'Tekrar dene';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return 'Şunu dene:\n1. $device cihazında Ferret’i aç.\n2. $device ile $_temp0 aynı Wi-Fi ağında olsun.\n3. Misafir ve ofis Wi-Fi ağları çoğu zaman cihazları birbirinden ayırır. Ev Wi-Fi ağını ya da bir telefon hotspot’unu dene.';
  }

  @override
  String get nearbyLooking => 'Diğer cihazın aranıyor…';

  @override
  String get nearbyNone => 'Henüz cihaz bulunamadı.';

  @override
  String get nearbyLookAgain => 'Tekrar ara';

  @override
  String get nearbyPair => 'Eşleştir';

  @override
  String nearbyPairWith(String name) {
    return '$name ile eşleştir';
  }

  @override
  String nearbyConnecting(String device) {
    return '$device cihazına bağlanılıyor…';
  }

  @override
  String nearbyCheckCode(String device) {
    return '$device cihazının bu kodu gösterdiğinden emin ol.';
  }

  @override
  String get nearbyTheyMatch => 'Eşleşiyor';

  @override
  String nearbyTapThere(String device) {
    return '$device cihazında Eşleştir’e dokun.';
  }

  @override
  String nearbyWaiting(String device) {
    return '$device bekleniyor…';
  }

  @override
  String get nearbyTryAgain => 'Tekrar dene';

  @override
  String nearbyNoAnswer(String device) {
    return '$device yanıt vermedi.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device şimdi değil dedi.';
  }

  @override
  String nearbyUnreachable(String device) {
    return '$device cihazına ulaşılamadı. İkisi de aynı Wi-Fi ağında mı?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret cihazlarını arayamıyor';

  @override
  String get nearbyBlockedBody =>
      'Sistemin senin onayına ihtiyacı var. Gizlilik ve Güvenlik altında, Yerel Ağ’da Ferret’e izin ver.';

  @override
  String get nearbyOpenSettings => 'Ayarlar’ı aç';

  @override
  String get pairCantSeeSteps =>
      '1. Diğer cihazda Ferret’i aç.\n2. İkisini de aynı Wi-Fi ağına bağla.\n3. Hâlâ bir şey yok mu? Ağımı denetle sana nedenini söyler.';

  @override
  String promptAlsoOne(String first) {
    return 'Ayrıca $first ile de bağlanacaksın.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Ayrıca $first ve $second ile de bağlanacaksın.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihaz daha',
    );
    return 'Ayrıca $first, $second ve $_temp0 ile de bağlanacaksın.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye kaldı',
      one: '1 saniye kaldı',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device eşleşmek istiyor';
  }

  @override
  String get promptNoticeBody => 'Kodu karşılaştırmak için Ferret’i aç.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker, $device cihazını cihazlarına eklemek istiyor';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’ten',
        'windows': 'bu bilgisayardan',
        'phone': 'bu telefondan',
        'tablet': 'bu tabletten',
        'other': 'bu bilgisayardan',
      },
    );
    return '$asker neleri kullanabiliyorsa onu alır. Şimdi değil, onu $_temp0 uzak tutar.';
  }

  @override
  String get groupJoinAdd => 'Ekle';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’e',
        'windows': 'bu bilgisayara',
        'phone': 'bu telefona',
        'tablet': 'bu tablete',
        'other': 'bu bilgisayara',
      },
    );
    return '$device cihazını $_temp0 ekle';
  }

  @override
  String get groupJoinNotNow => 'Şimdi değil';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’ten',
        'windows': 'bu bilgisayardan',
        'phone': 'bu telefondan',
        'tablet': 'bu tabletten',
        'other': 'bu bilgisayardan',
      },
    );
    return '$device cihazını $_temp0 uzak tut';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’ten',
        'windows': 'bu bilgisayardan',
        'phone': 'bu telefondan',
        'tablet': 'bu tabletten',
        'other': 'bu bilgisayardan',
      },
    );
    return '$asker, $device cihazını $_temp0 kaldırmak istiyor';
  }

  @override
  String get groupRemoveAskDetail =>
      'Orada tüm cihazlarından kaldırıldı. Sakla, onu burada eşleştirilmiş bırakır.';

  @override
  String get groupRemove => 'Kaldır';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’ten',
        'windows': 'bu bilgisayardan',
        'phone': 'bu telefondan',
        'tablet': 'bu tabletten',
        'other': 'bu bilgisayardan',
      },
    );
    return '$device cihazını $_temp0 kaldır';
  }

  @override
  String get groupKeep => 'Sakla';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return '$device cihazını $_temp0 ile eşleştirilmiş tut';
  }

  @override
  String get groupRequestNoticeBody => 'Yanıtlamak için Ferret’i aç.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cihazlarında $count değişiklik seni bekliyor',
      one: 'Cihazlarında 1 değişiklik seni bekliyor',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return '$device üzerinden eşleştirildi';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device diğer cihazlarına da bağlı.';
  }

  @override
  String get deviceForgetEverywhere => 'Tüm cihazlarımdan kaldır';

  @override
  String get deviceForgetEverywhereShort => 'Her yerden kaldır';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'phone': 'bu telefonda',
        'tablet': 'bu tablette',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Yalnızca $_temp0 eşleştirmeyi kaldır';
  }

  @override
  String get deviceForgetHereShort => 'Yalnızca burada kaldır';

  @override
  String get settingsSharePairings =>
      'Bir kez eşleştir, tüm cihazlarıma uygula';

  @override
  String get settingsSharePairingsBody =>
      'Burada eşleştirdiğin bir cihaz diğer cihazlarına da katılır. Onlardan biri cihaz eklediğinde ya da kaldırdığında, buradaki Ferret önce sana sorar.';

  @override
  String get settingsAlwaysVisible => 'Her zaman görünür';

  @override
  String get settingsAlwaysVisibleBody =>
      'Bu cihazı her Wi-Fi ağında göster. Kapalıyken yalnızca cihazlarınla daha önce karşılaştığı yerde ya da bir cihaz eklerken görünür. Başka yerlerde yalnızca dinler ve cihazların onu yine de bulur.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return 'Bu Wi-Fi ağı cihazları birbirinden ayırıyor, bu yüzden $_temp0 $device cihazına ulaşamıyor. Kafe, otel ve misafir Wi-Fi ağları çoğu zaman böyle yapar. İkisini de ev Wi-Fi ağına ya da telefonunun hotspot’una bağla.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret bu ağda başka bir cihaz duymadı. Diğer cihaz aynı Wi-Fi ağındaysa, bu ağ kafe, otel ve misafir Wi-Fi ağlarının sık yaptığı gibi cihazları birbirinden ayırıyor olabilir. İkisini de telefonunun hotspot’una ya da bir ev ağına bağla.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'phone': 'Bu telefonda',
        'tablet': 'Bu tablette',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 her şey yolunda görünüyor. $device cihazında Ferret’i aç.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'phone': 'Bu telefonda',
        'tablet': 'Bu tablette',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 ağ denetleniyor.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'phone': 'Bu telefonda',
        'tablet': 'Bu tablette',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 her şey yolunda görünüyor. Aynı Wi-Fi ağındaki diğer cihazında Ferret’i aç.';
  }

  @override
  String get connectAction => 'Bu adresi dene';

  @override
  String get settingsGroupClipboard => 'Pano';

  @override
  String get settingsGroupFiles => 'Dosyalar';

  @override
  String get settingsGroupContinue => 'Devam et ve medya';

  @override
  String get settingsGroupFromPhone => 'Telefonundan';

  @override
  String get settingsGroupToComputer => 'Bilgisayarına';

  @override
  String get settingsGroupControl => 'Kontrol';

  @override
  String get settingsGroupOtherApps => 'Diğer uygulamalar';

  @override
  String get settingsOn => 'Açık';

  @override
  String get settingsOff => 'Kapalı';

  @override
  String settingsCountOn(int on, int total) {
    return '$total içinde $on açık';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names açık';
  }

  @override
  String get settingsNeedsAttention => 'Dikkat gerekiyor';

  @override
  String get settingsAdvanced => 'Gelişmiş';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageSystem => 'Sistemle aynı';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Menüler, menü çubuğu simgesi ve bildirimler Ferret’in bir sonraki başlayışında değişir.',
        'other': 'Menüler, bildirim alanı simgesi ve bildirimler Ferret’in bir sonraki başlayışında değişir.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Hakkında · Gizlilik';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'GPL-3.0 altında özgür yazılım. Protokol de MIT altında açık.';

  @override
  String get settingsSponsor => 'Ferret’e sponsor ol';

  @override
  String get settingsSponsorDetail =>
      'Ferret ücretsiz. Zamanından tasarruf ettiriyorsa, çalışmasına GitHub’da sponsor olabilirsin.';

  @override
  String get settingsDeviceIdLabel => 'Cihaz kimliği';

  @override
  String get settingsAddressLabel => 'Adres';

  @override
  String get settingsCheckNetwork => 'Ağımı denetle';

  @override
  String get settingsNothingHere =>
      'Burada ayarlanacak bir şey yok. Önce bir cihaz eşleştir.';

  @override
  String get settingsShortcutTitle => 'Ferret’i her yerden aç';

  @override
  String get settingsClipsShortcutTitle => 'Son kopyalananlar her yerden';

  @override
  String get settingsClipsShortcutBody =>
      'Herhangi bir uygulamada bu tuşlara basarak son kopyaladığın şeyleri, her cihazdan gör.';

  @override
  String get settingsShortcutBody =>
      'Herhangi bir uygulamada bu tuşlara basarak Ferret’in menüsünü aç ya da kapat.';

  @override
  String get settingsShortcutOff => 'Kapalı';

  @override
  String get settingsShortcutChange => 'Değiştir';

  @override
  String get settingsShortcutTurnOff => 'Kapat';

  @override
  String get settingsShortcutTurnOn => 'Aç';

  @override
  String get settingsShortcutRecording => 'Yeni tuşlara bas. Esc iptal eder.';

  @override
  String get settingsShortcutTaken =>
      'macOS bu tuşları kabul etmedi. Başkalarını dene.';

  @override
  String deviceMay(String device) {
    return '$device şunları yapabilir';
  }

  @override
  String deviceMayFolded(String device) {
    return '$device neler yapabilir';
  }

  @override
  String get deviceMayChange => 'Değiştir';

  @override
  String get deviceHow => 'Nasıl?';

  @override
  String get deviceFix => 'Düzelt';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return '$date tarihinde eşleştirildi';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Henüz gösterilecek bir şey yok. $device cihazında Ferret’i açık tut.';
  }

  @override
  String get addDontSee => 'Göremiyor musun?';

  @override
  String addShowsAs(String name) {
    return '$name olarak görünür';
  }

  @override
  String get qrScanEnough =>
      'Taramak yeter, Ferret ile ya da telefonun kamerasıyla. Karşılaştırılacak kod yok.';

  @override
  String get qrWaiting => 'Telefonun bekleniyor…';

  @override
  String get otherShowQr => 'QR kod göster';

  @override
  String get otherLinkTitle => 'Bağlantıyla';

  @override
  String get otherLinkBody =>
      'Bu cihazın bağlantısını kopyala ve diğerinde aç, ya da diğerinin bağlantısını buraya yapıştır.';

  @override
  String get otherAddressTitle => 'Adresle';

  @override
  String get otherAddressBody =>
      'Ağların cihazları birbirinden gizlediği durumlar için. Adres, diğer cihazda Ferret’in Ayarlar’ında, Gelişmiş altında.';

  @override
  String get otherPairLink => 'Bağlantıyla eşleştir';

  @override
  String get otherPairAddress => 'Adresle eşleştir';

  @override
  String get homeMore => 'Diğer';

  @override
  String get homeStatusPaused => 'Duraklatıldı';

  @override
  String deviceAttention(String feature) {
    return 'Bağlı · $feature: dikkat gerekiyor';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çevrimdışı',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Göster';

  @override
  String get devicesPin => 'Üste sabitle';

  @override
  String get devicesUnpin => 'Sabitlemeyi kaldır';

  @override
  String get devicePinned => 'Sabitlendi';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihaz 30 gündür görülmedi',
      one: '1 cihaz 30 gündür görülmedi',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Kaldır…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’ten',
        'windows': 'bu bilgisayardan',
        'phone': 'bu telefondan',
        'tablet': 'bu tabletten',
        'other': 'bu bilgisayardan',
      },
    );
    return '$names, $_temp0 kaldırılsın mı?';
  }

  @override
  String get devicesStaleConfirmBody =>
      '30 gündür görülmedi. Diğer cihazların onları saklar ve dilediğin zaman tekrar eşleştirebilirsin.';

  @override
  String get devicesStaleRemove => 'Kaldır';

  @override
  String get deviceRename => 'Yeniden adlandır…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'phone': 'Bu telefonda',
        'tablet': 'Bu tablette',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 görünen ad';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return 'Bu adı yalnızca $_temp0 kullanır. $device kendi adını korur.';
  }

  @override
  String get deviceRenameSave => 'Kaydet';

  @override
  String get deviceRenameReset => 'Kendi adını kullan';

  @override
  String deviceSameName(String name) {
    return 'Cihazlarından biri de $name adını taşıyor. Bu cihaza tanıyacağın bir ad ver.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Kendine $name diyor';
  }

  @override
  String get activityFilterAll => 'Tümü';

  @override
  String get sidebarFind => 'Cihaz bul';

  @override
  String sidebarNoMatch(String query) {
    return '“$query” adlı cihaz yok';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çevrimdışı',
      one: '1 çevrimdışı',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Ferret’i diğer cihazına da kur ve aç. İkisi de aynı Wi-Fi ağındayken burada görünür.';

  @override
  String get emptyBodyIphone =>
      'Ferret’i bilgisayarına da kur ve aç. İkisi de aynı Wi-Fi ağındayken burada görünür.';

  @override
  String get emptyCantSee => 'Göremiyor musun?';

  @override
  String get emptyGetForComputer => 'Bilgisayarın için Ferret’i al';

  @override
  String get welcomeNearbyBody =>
      'Diğer cihazının yanındaki Eşleştir’e dokun. Bunu yalnızca bir kez yaparsın.';

  @override
  String get nearbyNotTheOne =>
      'İstediğin bu değil mi? Diğer cihazında Ferret’i aç.';

  @override
  String get activityTitle => 'Etkinlik';

  @override
  String get activitySeeAll => 'Tümünü gör';

  @override
  String get activityDismiss => 'Kapat';

  @override
  String get activityQuickLook => 'Hızlı Bakış';

  @override
  String get needsYouTitle => 'Bakman gerekenler';

  @override
  String get activityEmpty =>
      'Henüz bir şey yok. Bir şey kopyala ya da dosya gönder.';

  @override
  String get activityNow => 'şimdi';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag =>
      'Göndermek için dosyaları bir cihazın üzerine sürükle';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Eşitlemek için Ferret’i açık tut. Aksi halde $_temp0 onu duraklatır.';
  }

  @override
  String get footerNobody =>
      'Şu an bağlı değil. Aynı Wi-Fi ağındaki diğer cihazında Ferret’i aç.';

  @override
  String footerPausedUntil(String time) {
    return '$time saatine kadar duraklatıldı';
  }

  @override
  String get footerPaused => 'Sürdürene kadar duraklatıldı';

  @override
  String tipCopyHere(String device) {
    return 'Dene: burada bir şey kopyala, sonra $device cihazında yapıştır.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Dene: $device cihazında bir şey kopyala, sonra burada yapıştır.';
  }

  @override
  String get tipDone => 'Hepsi bu.';

  @override
  String get tipDrag =>
      'Göndermek için dosyaları menü çubuğundaki Ferret simgesine sürükle.';

  @override
  String get tipDismiss => 'Anladım';

  @override
  String get tipPaste =>
      'Yapıştırma izni sorusundan bıktın mı? Ayarlar → Ferret → Diğer Uygulamalardan Yapıştır → İzin Ver';

  @override
  String get tipPasteOpen => 'Ayarlar’ı aç';

  @override
  String get doctorFirewall =>
      'Windows Güvenlik Duvarı Ferret’i engelliyor olabilir.\n1. Güvenlik duvarından izin ver’e tıkla, Windows sorunca Evet’e tıkla.\n2. Tekrar dene.\nYa da Windows Güvenlik Duvarı’nı aç’a tıkla, sonra Ayarları değiştir’e tıkla ve Ferret’i işaretle.';

  @override
  String get doctorFixOpenFirewall => 'Windows Güvenlik Duvarı’nı aç';

  @override
  String get sidebarHide => 'Kenar çubuğunu gizle';

  @override
  String get sidebarShow => 'Kenar çubuğunu göster';

  @override
  String get activityPaneHide => 'Etkinliği gizle';

  @override
  String get activityPaneShow => 'Etkinliği göster';

  @override
  String get sectionOverview => 'Genel bakış';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Dosya';

  @override
  String get menuView => 'Görünüm';

  @override
  String get menuDevice => 'Cihaz';

  @override
  String get menuWindow => 'Pencere';

  @override
  String get menuSendFiles => 'Dosyaları Gönder…';

  @override
  String get menuSendClipboard => 'Panoyu Gönder';

  @override
  String get menuTakePhoto => 'Fotoğraf Çek';

  @override
  String menuTakePhotoWith(String device) {
    return '$device ile Fotoğraf Çek';
  }

  @override
  String get menuCloseWindow => 'Pencereyi Kapat';

  @override
  String get menuShowSidebar => 'Kenar Çubuğunu Göster';

  @override
  String get menuHideSidebar => 'Kenar Çubuğunu Gizle';

  @override
  String get menuBack => 'Geri';

  @override
  String get menuNextDevice => 'Sonraki Cihaz';

  @override
  String get menuPreviousDevice => 'Önceki Cihaz';

  @override
  String get menuFixConnection => 'Bağlantıyı Düzelt…';

  @override
  String get activityPaneNow => 'Şimdi';

  @override
  String activityPaneRecent(String device) {
    return '$device ile son işlemler';
  }

  @override
  String activityPaneEmpty(String device) {
    return '$device ile gönderdiğin ve aldığın şeyler burada görünür.';
  }

  @override
  String get menuShowActivityPane => 'Etkinlik Bölmesini Göster';

  @override
  String get menuHideActivityPane => 'Etkinlik Bölmesini Gizle';

  @override
  String get menuForgetDevice => 'Bu Cihazın Eşleştirmesini Kaldır…';

  @override
  String get activityOpen => 'Aç';

  @override
  String sectionOffline(String device, String time) {
    return '$device çevrimdışı. Son güncelleme: $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device çevrimdışı. Burada en son olan bu.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall açık ve izin verene kadar Ferret’i engelliyor.\n1. Komutu kopyala’ya tıkla.\n2. Bir terminale yapıştır ve parolanı gir.\n3. Tekrar dene.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Komutu kopyala';

  @override
  String get doctorFirewallAllowed =>
      'Windows Güvenlik Duvarı özel ağlarda Ferret’e izin veriyor. Hâlâ gizli mi? Bu ağın Özel olarak ayarlı olduğundan emin ol: Ayarlar → Ağ ve internet → Wi-Fi ağın.';

  @override
  String get doctorFixAllowFirewall => 'Güvenlik duvarından izin ver';

  @override
  String get traySendClipboard => 'Panoyu cihazlarıma gönder';

  @override
  String get trayStillRunningTitle => 'Ferret hâlâ çalışıyor';

  @override
  String get trayStillRunningBody =>
      'Saatin yanındaki bildirim alanında bul. Menüsünden çık.';

  @override
  String get noticeChannelTransfers => 'Aktarımlar';

  @override
  String get noticeChannelIncoming => 'Cihazlarından';

  @override
  String get noticeChannelSuggestions => 'Devam önerileri';

  @override
  String get noticeChannelFind => 'Bul';

  @override
  String get noticeChannelProblems => 'Bağlantı sorunları';

  @override
  String get settingsStartAtLoginDenied =>
      'Masaüstün hayır dedi. Sistem ayarlarında Ferret’in arka planda çalışmasına izin ver, sonra bunu tekrar aç.';

  @override
  String get settingsStartAtLogin => 'Oturum açınca Ferret’i başlat';

  @override
  String get settingsStartAtLoginNoTray =>
      'Bu masaüstünde bildirim alanı olmadığı için oturum açınca penceresi açılır. Cihazların ihtiyacın olmadan önce bağlanır.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Menü çubuğunda açılır, böylece cihazların ihtiyacın olmadan önce bağlanır.',
        'other': 'Bildirim alanında başlar, böylece cihazların ihtiyacın olmadan önce bağlanır.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Yardım';

  @override
  String get menuKeyboardShortcuts => 'Klavye Kısayolları';

  @override
  String get menuCheckNetwork => 'Ağımı Denetle…';

  @override
  String get menuSponsor => 'Ferret’e Sponsor Ol…';

  @override
  String get shortcutsTitle => 'Klavye kısayolları';

  @override
  String get shortcutSections => 'Seçili cihazın bölümleri';

  @override
  String get shortcutSidebar => 'Cihaz listesini göster ya da gizle';

  @override
  String get shortcutActivityPane => 'Etkinlik bölmesini göster ya da gizle';

  @override
  String get shortcutsInWindow => 'Pencerede';

  @override
  String get shortcutsAnyApp => 'Her uygulamadan';

  @override
  String get shortcutRecentClips => 'Son kopyalananlar';

  @override
  String accessTitle(String device) {
    return '$device neleri kullanabilir';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’e',
        'windows': 'bu bilgisayara',
        'phone': 'bu telefona',
        'tablet': 'bu tablete',
        'other': 'bu bilgisayara',
      },
    );
    return '$device, $_temp0 yalnızca burada açık olanlar üzerinden, doğrudan ağında ulaşır. Birini kapatırsan hemen, iki cihazda da durur.';
  }

  @override
  String accessOffline(String device) {
    return '$device çevrimdışı. Yaptığın değişiklikler, bir şey kullanabilmeden önce uygulanır.';
  }

  @override
  String get accessSummaryAll => 'Hepsi açık';

  @override
  String get accessSummaryNone => 'Hepsi kapalı';

  @override
  String accessSummarySome(int off, int total) {
    return '$total içinde $off kapalı';
  }

  @override
  String get accessTurnAllOff => 'Hepsini kapat';

  @override
  String get accessTurnAllOn => 'Hepsini geri aç';

  @override
  String accessForgetHint(String device) {
    return 'Hepsini kapatmak $device cihazını eşleştirilmiş tutar. Hiç bağlanmasını engellemek için sayfasının altında eşleştirmesini kaldır.';
  }

  @override
  String get accessClipboard => 'Kopyaladıkların, iki yönde';

  @override
  String get accessDrop => 'Gönderdiğin dosyalar ve bağlantılar, iki yönde';

  @override
  String get accessNotifications =>
      'Telefonun bildirimleri ve geri gönderdiğin yanıtlar ve eylemler';

  @override
  String get accessMessages =>
      'Telefonun mesajları ve kişi adları, bilgisayardan gönderdiğin mesajlar';

  @override
  String get accessCalls =>
      'Kimin aradığı, son aramalar, arama yanıtlama ve yapma';

  @override
  String get accessHandoff =>
      'Üzerinde olduğun sayfa ya da şey, diğer cihazda devam etmek için';

  @override
  String get accessMedia =>
      'Çalan medya ve diğer cihazdan oynat, duraklat, atla';

  @override
  String get accessMirroring =>
      'Telefonun ekranını gösterme, her seferinde yalnızca telefon evet dedikten sonra';

  @override
  String get accessRemoteInput =>
      'İmleci hareket ettirme ve yazı yazma, yalnızca sen izin verdikten sonra';

  @override
  String get accessFind => 'Bir cihazı bulmak için çaldırma';

  @override
  String get accessActions =>
      'Uyku, yeniden başlatma, kapatma, ses ve kendi eylemlerin, her biri yalnızca sen izin verdikten sonra';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 kontrol ediyor';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device bu ekranı görebilir';
  }

  @override
  String get deviceUpdateThere => 'Daha yeni bir Ferret gerekli';

  @override
  String get deviceUpdateHere => 'Bağlanmak için Ferret’i burada güncelle';

  @override
  String updateThereTitle(String name) {
    return '$name cihazında Ferret’i güncelle';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return '$name cihazında, $_temp0 ile artık konuşamayan eski bir Ferret ($version) var. Kurduğun yerden güncelle, sonra bir kez aç. Kendiliğinden yeniden bağlanırlar.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'phone': 'Bu telefonda',
        'tablet': 'Bu tablette',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 Ferret’i güncelle';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'phone': 'bu telefon',
        'tablet': 'bu tablet',
        'other': 'bu bilgisayar',
      },
    );
    return '$name cihazında, $_temp0 ile henüz konuşamayan daha yeni bir Ferret var. Burada Ferret’i güncelle, kendiliğinden yeniden bağlanırlar.';
  }

  @override
  String get updateGet => 'Güncellemeyi al';

  @override
  String replaceTitle(String name) {
    return 'Bu yeni $name cihazın mı?';
  }

  @override
  String replaceBody(String old) {
    return '$old o günden beri görülmedi. Değiştirirsen tüm cihazlarından kalkar, bu cihaz ise adını, sabitlemesini ve kullanabildiklerini korur.';
  }

  @override
  String get replaceAction => 'Eskisini değiştir';

  @override
  String get replaceKeepBoth => 'İkisini de sakla';

  @override
  String whatsNewLine(String version) {
    return 'Ferret $version sürümüne güncellendi';
  }

  @override
  String get whatsNewAction => 'Yenilikler';

  @override
  String get settingsTipsAgain => 'İpuçlarını yeniden göster';

  @override
  String get settingsTipsAgainDetail =>
      'Ferret’in en üstündeki kısa ipuçları, örneğin nasıl kopyalanacağı.';

  @override
  String get settingsTipsAgainDone => 'İpuçları geri geldi, teker teker.';

  @override
  String get settingsPrivacyPerDevice =>
      'Bir cihazın neleri kullanabileceğini seçmek için o cihazı aç ve Neleri kullanabilir bölümüne bak.';

  @override
  String get deviceAway => 'Bağlı · kilitli';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’ten',
        'windows': 'bu bilgisayardan',
        'phone': 'bu telefondan',
        'tablet': 'bu tabletten',
        'other': 'bu bilgisayardan',
      },
    );
    return 'Ortak Wi-Fi ağı yok mu? $phone cihazının hotspot’unu aç ve $_temp0 ona bağlan. Ferret onun üzerinden çalışır ve cihazlarının arasında giden her şey mobil veri kullanmaz.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’ten',
        'windows': 'bu bilgisayardan',
        'phone': 'diğer cihazından',
        'tablet': 'bu tabletten',
        'other': 'bu bilgisayardan',
      },
    );
    return 'Ortak Wi-Fi ağı yok mu? Telefonunun hotspot’unu aç ve $_temp0 ona bağlan. Ferret onun üzerinden çalışır ve cihazlarının arasında giden her şey mobil veri kullanmaz.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Ortak Wi-Fi ağı yok mu? Bu telefonun hotspot’unu aç ve $device cihazından ona bağlan. Ferret onun üzerinden çalışır ve cihazlarının arasında giden her şey mobil veri kullanmaz.';
  }

  @override
  String webcamRow(String device) {
    return '$device cihazını web kamerası olarak kullan';
  }

  @override
  String webcamTitle(String device) {
    return '$device web kamerası olarak';
  }

  @override
  String get webcamIntro =>
      'Android 14 ve üzeri birçok Android telefon tek başına USB web kamerası olabilir. Uygulama yok, sürücü yok.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'bu Mac’e',
        'windows': 'bu bilgisayara',
        'phone': 'bu telefona',
        'tablet': 'bu tablete',
        'other': 'bu bilgisayara',
      },
    );
    return '1. $device cihazını USB kablosuyla $_temp0 tak.\n2. $device cihazında yukarıdan aşağı çek ve USB bildirimine dokun.\n3. Web Kamerası’nı seç.\n4. Video uygulamanda kamera olarak telefonu seç.';
  }

  @override
  String webcamMissing(String device) {
    return 'Listede Web Kamerası yok mu? $device cihazında henüz yok. Pixel 6’dan itibaren Pixel telefonlarda var.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Kablo yok mu? $device cihazının kamerasını kullan, görüntüyü Wi-Fi üzerinden bir Ferret penceresine gönderir. Video uygulamaları kamerayı henüz oradan seçemez.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Pil $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Pil $percent, şarj oluyor';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device pili %$percent';
  }

  @override
  String get lowBatteryBody => 'Bağlı kalması için yakında şarja tak.';

  @override
  String get settingsLowBattery => 'Düşük pil bildirimi';

  @override
  String get settingsLowBatteryBody =>
      'Cihazlarından biri %15’e düşünce bir kez söyler.';

  @override
  String get vpnRow => 'Evden uzakta da eriş';

  @override
  String vpnTitle(String device) {
    return '$device cihazına evden uzakta eriş';
  }

  @override
  String vpnIntro(String device) {
    return 'Aynı Wi-Fi ağında değil misin? $device ve bu cihaz ikisi de Tailscale, ZeroTier ya da WireGuard gibi kendi VPN’indeyse, Ferret ona orada ulaşabilir. Ferret hesabı yok, Ferret sunucusu yok: VPN senin.';
  }

  @override
  String vpnSwitch(String device) {
    return '$device cihazına VPN’inle de eriş';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret her seferinde önce yerel ağını dener. Kapalıyken hiç dışına çıkmaz.';

  @override
  String get vpnReachAt => 'Eriş';

  @override
  String get vpnReachAtHint => '100.101.102.103 veya pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Adresi kaydet';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device VPN adreslerini paylaştı: $addresses. Yukarıdaki adres isteğe bağlı.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device VPN adreslerini henüz paylaşmadı. Bir VPN’deyse bir sonraki bağlanışında paylaşır. Ya da adresini yukarıya yaz.';
  }

  @override
  String get vpnData =>
      'Wi-Fi dışındayken VPN’inden geçen her şey, VPN’de olan her uçta mobil veri kullanır. Ekran göstermek en çok kullanır. İkisi de mobil verideyken VPN onu aktarabilir: yine şifreli, yalnızca daha yavaş. Aynı Wi-Fi ağına dönünce Ferret kendiliğinden oraya geçer.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Bağlandığından beri VPN’inden kullanılan: $megabytes MB';
  }

  @override
  String get vpnSlow => 'Büyük dosyalar evdekinden uzun sürebilir.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac’in',
        'windows': 'Bu bilgisayarın',
        'phone': 'Bu telefonun',
        'tablet': 'Bu tabletin',
        'other': 'Bu bilgisayarın',
      },
    );
    return 'Bu, $device cihazından VPN adreslerini ister. $_temp0 kendi adresleri yalnızca bu anahtarı kendisi için açık tutan cihazlara gider.';
  }

  @override
  String get deviceReachedOverVpn => 'VPN’inle erişildi';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret $device cihazını VPN’inle de dener. VPN’in iki cihazda da açık olduğundan emin ol.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Evden uzakta mısın? $device de VPN’indeyse Ferret ona orada ulaşabilir.';
  }

  @override
  String get doctorFixReachOverVpn => 'VPN’inle eriş';

  @override
  String get iconDropChoose => 'Cihaz seç';

  @override
  String get iconDropShelf => 'Rafa koy';

  @override
  String get iconDropKept => 'Rafta';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name cihazına $count dosya gönderiliyor',
      one: '$name cihazına gönderiliyor',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Geri al';

  @override
  String get localNetworkTitle => 'Cihazlarını bul';

  @override
  String get localNetworkBody =>
      'Ferret bu Wi-Fi ağında kendi cihazlarını bulur ve onlarla konuşur. Android, herhangi bir uygulamadan önce sorar, bu yüzden Ferret’in onayına ihtiyacı var. Hiçbir şey ağından çıkmaz.';

  @override
  String get localNetworkAllow => 'İzin ver';

  @override
  String get localNetworkAllowTooltip =>
      'Ferret’in bu Wi-Fi ağındaki cihazlarına ulaşmasına izin ver';

  @override
  String get localNetworkBlocked =>
      'Android bir daha sormaz. Ayarlar’da İzinler’i, sonra Yakındaki cihazlar’ı aç ve İzin ver’i seç.';

  @override
  String get localNetworkOpenSettings => 'Ayarlar’ı aç';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Ferret’in Android Ayarları’ndaki sayfasını aç';

  @override
  String get doctorLocalNetwork =>
      'Ferret’in bu Wi-Fi ağına henüz izni yok, bu yüzden cihazlarını bulamıyor ya da onlara ulaşamıyor. Android, herhangi bir uygulamadan önce sorar.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret’in bu Wi-Fi ağına izni yok ve Android bir daha sormaz. Ayarlar’da İzinler’i, sonra Yakındaki cihazlar’ı aç ve İzin ver’i seç.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS yerel ağda Ferret’i engelliyor, bu yüzden cihazlarını bulamıyor ya da onlara ulaşamıyor. Sistem Ayarları’nı, sonra Gizlilik ve Güvenlik’i, sonra Yerel Ağ’ı aç ve Ferret’i aç.';

  @override
  String get doctorFixAllowLocalNetwork => 'Bu Wi-Fi ağına izin ver';

  @override
  String get localNetworkAskTitle => 'Bu Wi-Fi ağındaki cihazlarını bul';

  @override
  String get localNetworkAskBody =>
      'Ferret bu Wi-Fi ağında cihazlarını arar. iOS bir kez sorar.';

  @override
  String get localNetworkAskDetail =>
      'Hiçbir şey ağından çıkmaz ve Ferret yalnızca açıkken arar.';

  @override
  String get localNetworkAskContinue => 'Devam';

  @override
  String get localNetworkAskNotNow => 'Şimdi değil';

  @override
  String get localNetworkDeniedTitle => 'Ferret için Yerel Ağ kapalı';

  @override
  String get localNetworkDeniedBody =>
      'Bu yüzden Ferret cihazlarını bulamıyor ya da onlara ulaşamıyor. Ayarlar’da Ferret’i aç ve Yerel Ağ’ı aç.';

  @override
  String get doctorLocalNetworkIphone =>
      'Ferret için Yerel Ağ kapalı, bu yüzden cihazlarını bulamıyor ya da onlara ulaşamıyor. Ayarlar’da Ferret’i aç ve Yerel Ağ’ı aç.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'VPN’in ($name) her şeyi, tam burada $device için olanı bile taşıyor, bu yüzden Ferret ona ulaşamıyor. VPN uygulamasında yerel ağ erişimine izin ver (çoğu zaman “Yerel LAN erişimine izin ver” denir). İş bilgisayarındaysan BT ekibinden iste.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows güvenlik duvarı kurallarını eklemedi. Bunun için yönetici gerekir. İş bilgisayarındaysan BT ekibinden Ferret’e özel ağlarda izin vermesini iste: TCP 47640 ve 47642–47649, UDP 47641 ve 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows bu ağa Genel diyor, bu yüzden bu bilgisayarı diğer cihazlarından gizliyor. Kafede iyi. Evde ya da işte:\n1. Ağ ayarlarını aç’a tıkla, sonra Özellikler’e.\n2. Özel ağ’ı seç.\n3. Tekrar dene.';

  @override
  String get doctorFirewallBlocked =>
      'Bir Windows Güvenlik Duvarı kuralı Ferret’i engelliyor. Windows, ağ erişimi sorusunda biri İptal’e tıkladığında bir tane ekler.\n1. Güvenlik duvarından izin ver’e tıkla, Windows sorunca Evet’e tıkla.\n2. Tekrar dene.';

  @override
  String get doctorFixOpenNetworkSettings => 'Ağ ayarlarını aç';

  @override
  String get bootStarting => 'Ferret başlatılıyor…';

  @override
  String get bootFailedTitle => 'Ferret başlatılamadı';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'linux': 'bu bilgisayarı',
        'other': 'bu cihazı',
      },
    );
    return 'Hazırlanırken bir şeyler ters gitti. Tekrar dene. Devam ederse $_temp0 yeniden başlat.';
  }

  @override
  String get bootRetry => 'Tekrar dene';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'phone': 'Bu telefon',
        'tablet': 'Bu tablet',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0 artık yeni bir cihaz';
  }

  @override
  String movedBody(String names) {
    return 'Ferret başka bir bilgisayardan geldi. Cihazların ikisini karıştırmasın diye tekrar eşleştir: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Eskisi gitti mi? O zaman her cihaz Eskisini değiştir’i sunar ve ayarlarını korur.';

  @override
  String get movedDismiss => 'Anladım';

  @override
  String get doctorWsl =>
      'Ferret burada WSL içinde çalışıyor. WSL’in ağı, geri kalan her şey yolunda görünse bile cihazlarının birbirini bulmasını engeller. Diğer cihazından eşleştir ya da WSL’de yansıtılmış ağı aç.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Bağlı · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Bu Mac’in',
        'windows': 'Bu bilgisayarın',
        'phone': 'Bu telefonun',
        'tablet': 'Bu tabletin',
        'other': 'Bu bilgisayarın',
      },
    );
    return '$_temp0 adı da $name. Ayırt etmek için yeniden adlandır.';
  }

  @override
  String get activityClear => 'Temizle';

  @override
  String get activityUndo => 'Geri al';

  @override
  String get activityClearHint =>
      'Biten her şeyi kaldırır. Süren aramalar ve aktarımlar kalır.';

  @override
  String get settingsActivityShow => 'Etkinliği göster';

  @override
  String get settingsActivityShowBody =>
      'Cihazlarınla son olanlar, onların altında. Kapalıyken yalnızca şu an süren şeyler görünür, örneğin bir aktarım.';

  @override
  String get lockTitle => 'Ferret kilitli';

  @override
  String get lockBody => 'Ferret PIN’ini gir.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Kilidi açmak için Ferret’i menü çubuğundan aç.',
        'other': 'Kilidi açmak için Ferret’i bildirim alanından aç.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'Sil';

  @override
  String get lockUnlock => 'Kilidi aç';

  @override
  String get lockUnlocking => 'Kilit açılıyor…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yanlış PIN. Beklemeden önce $count deneme hakkın kaldı.',
      one: 'Yanlış PIN. Beklemeden önce 1 deneme hakkın kaldı.',
      zero: 'Yanlış PIN.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Çok fazla deneme. $time sonra tekrar dene.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Çok fazla deneme. $seconds saniye sonra tekrar dene.',
      one: 'Çok fazla deneme. 1 saniye sonra tekrar dene.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Çok fazla deneme. $minutes dakika sonra tekrar dene.',
      one: 'Çok fazla deneme. 1 dakika sonra tekrar dene.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Şimdi kilitle';

  @override
  String get menuUnlock => 'Ferret’in kilidini aç';

  @override
  String get lockedNoticeTitle => 'Yeni bir şey var';

  @override
  String get lockedNoticeBody => 'Görmek için Ferret’in kilidini aç.';

  @override
  String get appLockSection => 'Gizlilik';

  @override
  String get appLockTitle => 'Ferret’i PIN ile kilitle';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'telefonunu eline alan',
        'iOS': 'cihazını eline alan',
        'other': 'masana oturan',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Yalnızca telefonun kendi panosu yine gönderilebilir.',
        'iOS': ' Yalnızca cihazın kendi panosu yine gönderilebilir.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'telefonunun ekran kilidinden',
        'iOS': 'parolandan',
        'macOS': 'Mac parolandan',
        'windows': 'Windows oturum açma bilgilerinden',
        'other': 'bilgisayar parolandan',
      },
    );
    return 'Ferret açılırken ve her kilitlendiğinde kendi PIN’ini sorar; böylece $_temp0 biri hiçbir şey okuyamaz ya da gönderemez.$_temp1 Bu PIN, $_temp2 ayrıdır.';
  }

  @override
  String get appLockChange => 'PIN’i değiştir';

  @override
  String get appLockPinSaved => 'PIN kaydedildi';

  @override
  String get appLockPinChanged => 'PIN değiştirildi';

  @override
  String get appLockHidden => 'Gizliyken kilitle';

  @override
  String get appLockHiddenTooltip =>
      'Ferret kilitlenmeden önce ne kadar gizli kalabilir';

  @override
  String get appLockNever => 'Hiçbir zaman';

  @override
  String get appLockRightAway => 'Hemen';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '1 dakika',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'PIN seç';

  @override
  String get pinChooseBody => '4 ila 6 rakam, yalnızca Ferret için.';

  @override
  String get pinAgainTitle => 'PIN’i tekrar gir';

  @override
  String get pinMismatch => 'PIN’ler eşleşmedi. Yeniden bir PIN seç.';

  @override
  String get pinFormat => '4 ila 6 rakam kullan.';

  @override
  String get pinCurrentTitle => 'Geçerli PIN’ini gir';

  @override
  String get pinNewTitle => 'Yeni bir PIN seç';

  @override
  String get pinOffTitle => 'Kilidi kapatmak için PIN’ini gir';

  @override
  String get pinNext => 'İleri';

  @override
  String get pinSave => 'Kaydet';

  @override
  String get pinSaveFailed => 'PIN kaydedilemedi. Tekrar dene.';

  @override
  String get lockForgot => 'PIN’ini mi unuttun?';

  @override
  String get lockBroken =>
      'Ferret’in PIN’i okunamıyor. Baştan başlamak için “PIN’ini mi unuttun?” seçeneğini kullan.';

  @override
  String get lockStoreUnavailable => 'Ferret şu an PIN’ini okuyamıyor.';

  @override
  String get lockTryAgain => 'Tekrar dene';

  @override
  String get lockStoreError => 'PIN kontrol edilemedi. Tekrar dene.';

  @override
  String get forgotStartOverFailed => 'Baştan başlanamadı. Tekrar dene.';

  @override
  String get forgotTitle =>
      'Tüm cihazların eşleştirmesini kaldır ve baştan başla';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'bu telefondaki',
        'iOS': 'bu cihazdaki',
        'macOS': 'bu Mac’teki',
        'windows': 'bu bilgisayardaki',
        'other': 'bu bilgisayardaki',
      },
    );
    return 'Yakında telefon veya tablet yok mu? Baştan başla. Ferret tüm cihazların eşleştirmesini kaldırır ve $_temp0 mesajları, bildirimleri, pano geçmişini, Etkinlik listesini ve rafı temizler. Adı ve ayarları kalır. Ardından cihazlarını yeniden eşleştir.';
  }

  @override
  String get forgotAction => 'Baştan başla';

  @override
  String get forgotStarting => 'Baştan başlanıyor…';

  @override
  String get forgotConfirmTitle =>
      'Tüm cihazların eşleştirmesi kaldırılsın mı?';

  @override
  String get forgotConfirmBody =>
      'Tüm cihazların eşleştirmesini kaldırır ve buradaki mesajları, bildirimleri, pano geçmişini, Etkinlik listesini ve rafı siler. Bu işlem geri alınamaz.';

  @override
  String get forgotPageTitle => 'PIN’ini mi unuttun?';

  @override
  String get resetApproveBody =>
      'Telefonunda veya tabletinde onayladığında buradaki PIN kaldırılır. Cihazların ve Ferret’in sakladığı her şey olduğu gibi kalır.';

  @override
  String get forgotNoApprover =>
      'Onaylamak için Ferret’i eşleştirilmiş bir telefonda veya tablette aç.';

  @override
  String resetApproveOn(String device) {
    return '$device üzerinde onayla';
  }

  @override
  String resetWaiting(String device) {
    return '$device cihazına bak ve Onayla’ya dokun.';
  }

  @override
  String resetExpiresIn(String time) {
    return '$time sonra sona erer';
  }

  @override
  String resetDeclined(String device) {
    return '$device reddetti.';
  }

  @override
  String resetExpired(String device) {
    return '$device zamanında yanıt vermedi.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device bağlı değil.';
  }

  @override
  String resetCoolingDown(String time) {
    return '$time sonra tekrar dene.';
  }

  @override
  String get resetChooseBody =>
      'Ferret’in kilidi açıldı. Yeni bir PIN seç ya da kilidi kapalı bırakmak için iptal et.';

  @override
  String get resetLockOff =>
      'PIN’in sıfırlandığından beri kilit kapalı. Ayarlar’dan yeniden aç.';

  @override
  String resetAskTitle(String device) {
    return '$device üzerindeki Ferret PIN’i sıfırlansın mı?';
  }

  @override
  String get resetAskBody =>
      'Oradaki biri Ferret PIN’ini unuttuğunu söylüyor. Yalnızca sensen onayla.';

  @override
  String get resetApprove => 'Onayla';

  @override
  String get resetDecline => 'Reddet';

  @override
  String resetNoticeTitle(String device) {
    return '$device, Ferret PIN’ini sıfırlamak istiyor';
  }

  @override
  String get resetNoticeBody => 'Yanıtlamak için Ferret’i aç.';

  @override
  String resetDoneNotice(String device) {
    return '$device üzerinde Ferret’in kilidi açıldı';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'Yüz veya parmak izi',
      },
    );
    return '$_temp0 ile kilidi aç';
  }

  @override
  String get appLockBiometricsBody =>
      'PIN’in de her zaman çalışır. Ferret başladıktan sonra önce bir kez PIN’ini ister.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'Yüz veya parmak izi',
      },
    );
    return '$_temp0 kullan';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'yüz veya parmak izi',
      },
    );
    return 'PIN’ini bir kez gir, sonra $_temp0 yeniden çalışır.';
  }

  @override
  String get biometricReason => 'Ferret’in kilidini aç';

  @override
  String resetAuthReason(String device) {
    return '$device üzerinde Ferret kilidinin açılmasını onayla';
  }

  @override
  String get resetPinTitle => 'Onaylamak için bu cihazın Ferret PIN’ini gir';

  @override
  String get resetCannotTitle => 'Önce bir kilit ayarla';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablette',
        'other': 'telefonda',
      },
    );
    return 'Onaylamak için bu $_temp0 bir Ferret PIN’i ya da kendi ekran kilidi olmalı; böylece yalnızca sen evet diyebilirsin.';
  }

  @override
  String get resetCannotOk => 'Tamam';

  @override
  String resetTooOften(String device) {
    return '$device, Ferret PIN’ini sıfırlamak için çok sık istekte bulundu. İstekleri bir süre bekletilecek.';
  }

  @override
  String get appLockHelloPin => 'Windows Hello PIN’in de çalışır.';
}
