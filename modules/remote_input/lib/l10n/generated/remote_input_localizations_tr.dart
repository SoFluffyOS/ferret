// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class RemoteInputLocalizationsTr extends RemoteInputLocalizations {
  RemoteInputLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Kontrol';

  @override
  String get useAsTouchpad => 'Kontrol';

  @override
  String get back => 'Geri';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 kontrol edebilsin mi?';
  }

  @override
  String consentBody(String device) {
    return '$device, sen durdurana kadar burada imleci hareket ettirebilir, tıklayabilir ve yazı yazabilir. Bunu baştan sona görürsün.';
  }

  @override
  String get allowOnce => 'Bir kez izin ver';

  @override
  String get allowAlways => 'Her zaman izin ver';

  @override
  String get dontAllow => 'İzin verme';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'Başlangıç: $time. İmleci hareket ettirebilir ve yazı yazabilir.';
  }

  @override
  String get stop => 'Kontrolü durdur';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 kontrol ediyor';
  }

  @override
  String get activityStop => 'Durdur';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 kontrol etti';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk süreyle',
      one: '1 dk süreyle',
      zero: '1 dakikadan kısa süre',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 geri almak için Kontrolü durdur’a dokun.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 henüz kontrol edemiyor';
  }

  @override
  String permissionBody(String device) {
    return 'Erişilebilirlik ayarlarında Ferret’e izin ver, sonra $device cihazında tekrar dene.';
  }

  @override
  String get openSettings => 'Ayarlar’ı aç';

  @override
  String get dismiss => 'Kapat';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
      one: '1 dk',
      zero: '1 dakikadan kısa',
    );
    return '$device, $_temp0 $_temp1 boyunca kontrol etti · $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Cihazlarım $_temp0 kontrol edebilsin';
  }

  @override
  String get settingsEnabledBody =>
      'Bir telefon onun dokunmatik yüzeyi ve klavyesi olur, ya da başka bir bilgisayar kendininkini ödünç verir. Her biri önce sana sorar.';

  @override
  String get statusReadyQuartz => 'Açık. Erişilebilirlik erişimini kullanır.';

  @override
  String get statusReadySendInput =>
      'Açık. Yönetici olarak çalışan uygulamalar kontrol edilemez.';

  @override
  String get statusReadyUinput => 'Açık. Sanal bir giriş cihazı kullanır.';

  @override
  String get statusReadyXdotool =>
      'Açık. xdotool kullanır, yalnızca X11’de çalışır.';

  @override
  String get statusReadyYdotool => 'Açık. ydotool kullanır.';

  @override
  String get statusNeedsPermission => 'Erişilebilirlik erişimi kapalı';

  @override
  String get statusNeedsPermissionBody =>
      'macOS, bir uygulamanın imleci hareket ettirmesine ya da yazı yazmasına izin vermeden önce sorar. Listede Ferret’i aç, sonra buraya dön. Anahtar gri mi? İş Mac’inde bunu BT ekibin belirler.';

  @override
  String get allowAccess => 'Erişime izin ver';

  @override
  String get statusNoLinuxBackend => 'Bu bilgisayar henüz kontrol edilemiyor';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret’in /dev/uinput için yazma erişimine ya da xdotool (X11) veya ydotool (Wayland) uygulamasına ihtiyacı var. Paket yöneticinle birini kur, sonra tekrar denetle.';

  @override
  String get statusYdotoolNotRunning => 'ydotool kurulu ama hizmeti çalışmıyor';

  @override
  String get statusYdotoolNotRunningBody =>
      'ydotoold hizmetini başlat, sonra tekrar denetle.';

  @override
  String get statusFailed => 'Henüz denetlenmedi';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Ferret, $_temp0 kontrol edip edemeyeceğini henüz bilmiyor. Tekrar denetle.';
  }

  @override
  String get checkAgain => 'Tekrar denetle';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Bir telefonun ya da bilgisayarın $_temp0 sormadan kontrol etmesine izin vermek için onu Ana sayfa’dan aç.';
  }

  @override
  String get settingsHostTitle => 'İmleç ve klavye';

  @override
  String get settingsTouchpadTitle => 'Dokunmatik yüzey';

  @override
  String get summaryOn => 'Açık';

  @override
  String get summaryOff => 'Kapalı';

  @override
  String get summaryNeedsAccess => 'Erişim gerekli';

  @override
  String get summaryUnavailable => 'Henüz kullanılamıyor';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 sormadan kontrol et';
  }

  @override
  String get permissionAlwaysDetail =>
      'Yine de Kontrolü durdur düğmesiyle baştan sona görürsün.';

  @override
  String get permissionAlwaysOff =>
      'Kontrol kapalı. Ayarlar → Kontrol bölümünden aç.';

  @override
  String get settingsHistoryTitle => 'Kimler kontrol etti';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Henüz hiçbir cihaz $_temp0 kontrol etmedi.';
  }

  @override
  String get clearHistory => 'Geçmişi temizle';

  @override
  String get settingsSpeed => 'Dokunmatik yüzey hızı';

  @override
  String get settingsSpeedBody =>
      'Aynı parmak hareketinde imlecin ne kadar ilerleyeceği.';

  @override
  String get settingsNaturalScroll => 'Doğal kaydırma';

  @override
  String get settingsNaturalScrollBody =>
      'İki parmağını yukarı kaydırınca sayfa aşağı iner, telefonunun ekranındaki gibi.';

  @override
  String requesting(String device) {
    return '$device cihazına soruluyor…';
  }

  @override
  String waitingTitle(String device) {
    return '$device cihazı bekleniyor';
  }

  @override
  String waitingBody(String device) {
    return '$device cihazında Bir kez izin ver’e tıkla. Her zaman izin ver’i seçersen bir daha sormaz.';
  }

  @override
  String get cancel => 'Vazgeç';

  @override
  String get touchpadHint =>
      'Bir parmak imleci oynatır. Tıklamak için dokun, sağ tıklamak için basılı tut. İki parmak kaydırır. Dokun, sonra kaydırarak sürükle.';

  @override
  String get leftButton => 'Sol tık';

  @override
  String get rightButton => 'Sağ tık';

  @override
  String get keyboardHint => 'Buraya yaz';

  @override
  String get showKeyboard => 'Klavye';

  @override
  String get hideKeyboard => 'Klavyeyi gizle';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Sol';

  @override
  String get keyRight => 'Sağ';

  @override
  String get keyUp => 'Yukarı';

  @override
  String get keyDown => 'Aşağı';

  @override
  String get mediaPrevious => 'Önceki';

  @override
  String get mediaPlayPause => 'Oynat veya duraklat';

  @override
  String get mediaNext => 'Sonraki';

  @override
  String get volumeDown => 'Sesi kıs';

  @override
  String get volumeMute => 'Sessiz';

  @override
  String get volumeUp => 'Sesi aç';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device reddetti.';
  }

  @override
  String deniedTimeout(String device) {
    return '$device cihazında kimse yanıt vermedi.';
  }

  @override
  String deniedBusy(String device) {
    return 'Şu an başka bir cihaz $device cihazını kontrol ediyor.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device cihazı önce Erişilebilirlik erişimi istiyor. $device cihazında Ferret’i açıp izin ver.',
        'linux':
            '$device cihazının önce /dev/uinput için yazma erişimine ya da xdotool veya ydotool’a ihtiyacı var. $device cihazında: Neye ihtiyaç olduğunu görmek için Ferret → Ayarlar → Kontrol’ü aç.',
        'other':
            '$device cihazının önce imleci hareket ettirmek ve yazı yazmak için izne ihtiyacı var. $device cihazında: Ferret → Ayarlar → Kontrol’ü açıp Erişime izin ver’e tıkla.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device henüz kontrol edilemiyor. /dev/uinput için yazma erişimine ya da xdotool veya ydotool’a ihtiyacı var. $device cihazında: hangisi gerektiğini görmek için Ferret → Ayarlar → Kontrol’ü aç.',
        'other':
            '$device henüz kontrol edilemiyor. $device cihazında: nedenini görmek için Ferret → Ayarlar → Kontrol’ü aç.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return '$device cihazında kontrol kapalı. $device cihazında: Ferret → Ayarlar → Kontrol bölümünü açıp kontrolü aç.';
  }

  @override
  String deniedVersion(String device) {
    return '$device cihazında Ferret’in eski bir sürümü çalışıyor. $device cihazında Ferret’i güncelle, sonra tekrar dene.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Biri $device cihazında durdurdu.';
  }

  @override
  String get stoppedIdle => 'Uzun süre giriş olmadığı için durduruldu.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tabletin',
        'other': 'bu telefonun',
      },
    );
    return '$device artık $_temp0 kendisini kontrol etmesine izin vermiyor.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device imleci artık hareket ettiremiyor ya da yazı yazamıyor. $device cihazında: Erişilebilirlik erişimine bak.',
        'linux':
            '$device imleci artık hareket ettiremiyor ya da yazı yazamıyor. $device cihazında: Ferret → Ayarlar → Kontrol’ü açıp /dev/uinput, xdotool veya ydotool’a bak.',
        'other':
            '$device imleci artık hareket ettiremiyor ya da yazı yazamıyor. $device cihazında: nedenini görmek için Ferret → Ayarlar → Kontrol’ü aç.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return '$device ile bağlantı koptu.';
  }

  @override
  String unreachable(String device) {
    return '$device yanıt vermedi. $device cihazında: Ferret’i aç.';
  }

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String healthAsksFirst(String device) {
    return 'Önce $device cihazında sorar';
  }

  @override
  String healthAlways(String device) {
    return '$device cihazında sormadan izinli';
  }

  @override
  String healthControlling(String device) {
    return 'Şu an $device cihazını kontrol ediyor';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '$device cihazında: Ferret → Ayarlar → Kontrol’ü açıp Erişime izin ver’e tıkla.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return '$device cihazında: neye ihtiyaç olduğunu görmek için Ferret → Ayarlar → Kontrol’ü aç.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device cihazında: Ferret → Ayarlar → Kontrol’ü açıp “Cihazlarım $_temp0 kontrol edebilsin” seçeneğini aç.';
  }

  @override
  String healthVersion(String device) {
    return '$device cihazında Ferret güncellemesi gerekli';
  }

  @override
  String healthVersionHelp(String device) {
    return '$device cihazında: Ferret’i güncelle.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device son seferde yanıt vermedi';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return '$device cihazında: Ferret’i aç.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 kontrol etmeden önce sorar';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 sormadan kontrol edebilir';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Şu an $_temp0 kontrol ediyor';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 kapalı';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Ayarlar → Kontrol’ü açıp “Cihazlarım $_temp0 kontrol edebilsin” seçeneğini aç.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Bu Mac’te Erişilebilirlik erişimi gerekli',
        'windows': 'Bu bilgisayarda izin gerekli',
        'other': 'Bu bilgisayarda izin gerekli',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Ayarlar → Kontrol’ü açıp Erişime izin ver’e tıkla.';

  @override
  String get healthHostUnavailable => 'Henüz kontrol edilemiyor';

  @override
  String get healthHostUnavailableHelp =>
      'Neye ihtiyaç olduğunu görmek için Ayarlar → Kontrol’ü aç.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device cihazında Erişilebilirlik erişimi gerekli',
        'linux': '$device cihazında uinput, xdotool veya ydotool gerekli',
        'other': '$device cihazında izin gerekli',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device kontrol edilemiyor';
  }

  @override
  String healthTurnedOff(String device) {
    return '$device cihazında kapalı';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 kilitleyebilsin mi?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device ekranı şimdi kilitlemek istiyor. Her zaman izin ver dersen bir dahaki sefere hemen kilitler.';
  }

  @override
  String lockDevice(String device) {
    return '$device cihazını kilitle';
  }

  @override
  String get lockShort => 'Kilitle';

  @override
  String lockAsking(String device) {
    return '$device kilitleniyor…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Sorarsa $device cihazında yanıtla.';
  }

  @override
  String lockLocked(String device) {
    return '$device kilitlendi';
  }

  @override
  String lockDenied(String device) {
    return '$device kilitlemeyi reddetti';
  }

  @override
  String lockTimedOut(String device) {
    return '$device yanıt vermedi';
  }

  @override
  String get lockTimedOutDetail =>
      'Orada zamanında kimse evet demedi ya da cihaz çevrimdışı oldu.';

  @override
  String lockBusy(String device) {
    return '$device başka bir cihaz hakkında soruyor';
  }

  @override
  String lockTurnedOff(String device) {
    return '$device cihazında kontrol kapalı';
  }

  @override
  String get lockTurnedOffDetail => 'Orada Ayarlar → Kontrol’den aç.';

  @override
  String lockFailed(String device) {
    return '$device kilitlenemedi';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 sormadan kilitle';
  }

  @override
  String get permissionLockDetail =>
      'Telefondan kilitle, burada soru sorulmaz.';

  @override
  String presentOn(String device) {
    return '$device cihazında sun';
  }

  @override
  String get presentShort => 'Sun';

  @override
  String get presentTitle => 'Sunum';

  @override
  String get presentNext => 'Sonraki';

  @override
  String get presentPrevious => 'Önceki';

  @override
  String get presentBlackScreen => 'Siyah ekran';

  @override
  String get presentShowSlides => 'Slaytları göster';

  @override
  String get presentTimerHint => 'Zamanlayıcı ilk slaytla başlar';

  @override
  String get presentRestartTimer => 'Baştan başlamak için süreye dokun';

  @override
  String get presentWorksWith =>
      'PowerPoint, Keynote, Google Slides ve PDF’lerle tam ekranda çalışır, tıpkı bir sunum kumandası gibi.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, kendi klavyesi ve faresiyle $_temp0 kullanabilsin mi?';
  }

  @override
  String screenConsentBody(String device) {
    return '$device cihazına geçtiğinde, onun klavyesi ve faresi sen durdurana kadar burada imleci hareket ettirir, tıklar ve yazı yazar. Bunu baştan sona görürsün.';
  }

  @override
  String get settingsScreenTitle => 'Tek klavye ve fare';

  @override
  String get shortcutScreenNext => 'Klavye ve fare bir sonraki bilgisayara';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’e',
        'windows': 'bu bilgisayara',
        'other': 'bu bilgisayara',
      },
    );
    return 'Klavye ve fare geri $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’in',
        'windows': 'Bu bilgisayarın',
        'other': 'Bu bilgisayarın',
      },
    );
    return '$_temp0 klavyesini ve faresini diğer bilgisayarlarımda kullan';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next onları bağlı olan sonraki bilgisayara gönderir, $home geri getirir. Her bilgisayar ilk seferde sorar.';
  }

  @override
  String get settingsScreenSwapMac => '⌘, PC veya Linux bilgisayarda Ctrl olur';

  @override
  String get settingsScreenSwapPc => 'Ctrl, Mac\'te ⌘ olur';

  @override
  String get settingsScreenSwapBody =>
      'Kopyalama ve yapıştırma ikisinde de aynı çalışır. Ctrl ile ⌘\'yi macOS ayarlarında zaten değiştirdiyseniz bunu kapatın.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Açık. $next şuraya geçer: $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Açık. Geçilecek bilgisayar henüz yok: diğer bilgisayarında Ferret’i aç.';

  @override
  String get settingsScreenAccess => 'Girdi İzleme ve Erişilebilirlik gerekli';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return 'Ferret’in, başka bir bilgisayardayken $_temp0 tuşlarını ve imlecini tutabilmesi için. İkisine de izin verdikten sonra bu mesaj kalıyorsa Ferret’ten çıkıp yeniden aç.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Başka bir uygulama $next veya $home tuşlarını kullanıyor, bu yüzden Ferret’e ulaşmıyorlar.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next sonraki bilgisayara, $home geri buraya';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 $next, klavyeyi ve fareyi isim sırasına göre bağlı sonraki bilgisayara gönderir. $device cihazına gelene kadar tekrar bas. $home onları geri getirir. $device ilk seferde sorar.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’in',
        'windows': 'Bu bilgisayarın',
        'other': 'Bu bilgisayarın',
      },
    );
    return 'Ayarlar → Kontrol’ü açıp “$_temp0 klavyesini ve faresini diğer bilgisayarlarımda kullan” seçeneğini aç.';
  }

  @override
  String activityScreenAway(String device) {
    return '$device cihazında klavye ve fare';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home geri getirir';
  }

  @override
  String activityScreenAsking(String device) {
    return '$device cihazının klavyene ve farene izin vermesi bekleniyor';
  }

  @override
  String get screenBringBack => 'Geri getir';

  @override
  String get screenNoComputer => 'Geçilecek bilgisayar yok';

  @override
  String get screenNoComputerBody =>
      'Önce Ferret ile bir Mac, PC ya da Linux bilgisayar bağla.';

  @override
  String get screenNeedsAccess => 'Ferret’in iki izne ihtiyacı var';

  @override
  String get screenNeedsAccessBody =>
      'Sistem Ayarları → Gizlilik ve Güvenlik bölümünde Girdi İzleme ve Erişilebilirlik’e izin ver, sonra ⌃⌥→ tuşlarına tekrar bas. Anahtar gri mi? İş Mac’inde bunu BT ekibin belirler.';

  @override
  String get settingsScreenAccessLinux =>
      'Klavyeyi ve fareyi okuyabilmesi gerekiyor';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret bunları /dev/input üzerinden okur ve bunun için input grubu gerekir. Bir terminalde sudo usermod -aG input \$USER komutunu çalıştırın, sonra oturumu kapatıp yeniden açın.';

  @override
  String get screenNeedsAccessLinux => 'Ferret klavyeyi ve fareyi okuyamıyor';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Bir terminalde sudo usermod -aG input \$USER komutunu çalıştırın, oturumu kapatıp yeniden açın, sonra $next tuşlarına yeniden basın.';
  }

  @override
  String get screenSecureInput => 'Bir parola alanı açık';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Onu bitir ya da kapat, sonra ⌃⌥→ tuşlarına tekrar bas. Açıkken macOS yazdıklarını Ferret’ten gizler, bu yüzden tuşların $_temp0 kalır.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app tuşlarını tutuyor';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return '$app uygulamasından çık ya da parola alanını kapat, sonra ⌃⌥→ tuşlarına tekrar bas. Uygulama, yazdıklarını Ferret’ten gizleyen macOS güvenli girişini açtı.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’in',
        'windows': 'Bu bilgisayarın',
        'other': 'Bu bilgisayarın',
      },
    );
    return '$_temp0 klavyesi ve faresi tutulamadı';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’e',
        'windows': 'bu bilgisayara',
        'other': 'bu bilgisayara',
      },
    );
    return 'Klavye ve fare $_temp0 geri döndü.';
  }

  @override
  String screenDenied(String device) {
    return '$device klavyeni ve fareni kabul etmedi';
  }

  @override
  String screenLost(String device) {
    return '$device bağlantısı koptu';
  }

  @override
  String screenStopped(String device) {
    return '$device durdurdu';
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
  String controlWithTouchpad(String device) {
    return '$device cihazını dokunmatik yüzey ve klavyeyle kontrol et';
  }
}
