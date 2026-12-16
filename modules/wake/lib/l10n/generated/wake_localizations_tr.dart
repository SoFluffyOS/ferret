// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class WakeLocalizationsTr extends WakeLocalizations {
  WakeLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Uyandır';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get wakingButton => 'Uyandırılıyor…';

  @override
  String waking(String name) {
    return '$name uyandırılıyor… (en fazla bir dakika)';
  }

  @override
  String get didntWake => 'Uyanmadı';

  @override
  String get couldntSend => 'Uyandırma sinyali gönderilemedi';

  @override
  String get howToTurnOn => 'Wake-on-LAN nasıl açılır';

  @override
  String get howToTurnOnShort => 'Nasıl açılır';

  @override
  String get healthReady => 'Uykudan uyandırabilir';

  @override
  String get healthWiredUnknown => 'Kablosuyla uyandırmayı deneyebilir';

  @override
  String healthWiredOff(String name) {
    return '$name üzerinde Wake-on-LAN kapalı';
  }

  @override
  String get healthWifiOnly => 'Yalnızca Wi-Fi: uyanmayabilir';

  @override
  String healthHelp(String name) {
    return '$name üzerinde: Ferret → Ayarlar → Kontrol → Wake-on-LAN neyin açılacağını gösterir.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN, başka bir cihaz ağ üzerinden “sihirli paket” gönderdiğinde uyuyan bir bilgisayarı başlatır. Ferret, Uyandır’a dokunduğunda bir tane gönderir. Bilgisayarın buna önce, bir kez izin vermesi gerekir.';

  @override
  String helpToldTitle(String name) {
    return '$name Ferret’e ne söyledi';
  }

  @override
  String get helpThisComputer => 'Bu bilgisayar';

  @override
  String get cardWiredOn => 'Kablo · Wake-on-LAN açık';

  @override
  String get cardWiredOff => 'Kablo · Wake-on-LAN kapalı';

  @override
  String get cardWiredUnknown =>
      'Kablo · Wake-on-LAN’ın açık olup olmadığı anlaşılamıyor';

  @override
  String get cardWifi => 'Wi-Fi · az bilgisayar Wi-Fi ile uyanır';

  @override
  String get cardNone =>
      'Onu uyandıracak ağ kartı henüz yok. Üzerinde bir kez Ferret’i aç.';

  @override
  String get helpBestTitle => 'Ne işe yarar';

  @override
  String get helpBest =>
      'Yönlendiriciye bir kablo, kapalı değil uykuda olması ve aynı ağda başka bir cihazın olması. Wi-Fi’da çoğu bilgisayar hiç uyanmaz: kablo bunu güvenilir kılar.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Sistem Ayarları → Pil → Seçenekler → Ağ erişimi için uyandır (masaüstü Mac’te: Sistem Ayarları → Enerji). Wi-Fi’daki bir Mac, yalnızca aynı ağdaki Apple TV veya HomePod gibi bir Bonjour Uyku Vekili aracılığıyla uyanır.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Aygıt Yöneticisi → Ağ bağdaştırıcıları → Ethernet kartın → Özellikler.\n2. Güç Yönetimi: “Bu aygıtın bilgisayarı uyandırmasına izin ver” ve “Yalnızca sihirli paketin bilgisayarı uyandırmasına izin ver” seçeneklerini aç.\n3. Gelişmiş: “Sihirli Pakette Uyandır”ı Etkin yap.\n4. Kapalı durumdan uyandırmak için Hızlı başlatma’yı kapat: Denetim Masası → Güç Seçenekleri → Güç düğmelerinin yaptığı işi seçin.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Kart için aç: sudo ethtool -s enp3s0 wol g (“ip link” çıktısındaki kart adını kullan).\nYeniden başlatmadan sonra da kalması için: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle =>
      'BIOS veya UEFI (Windows ve Linux bilgisayarlar)';

  @override
  String get helpFirmware =>
      'Bilgisayar açılırken F2, Del veya F12’ye bas. “Wake on LAN”, “Power On by PCI-E” veya buna benzer bir ayarı aç, ağ kartının gücünü kesen “ErP” veya “Deep Sleep”i kapat.';

  @override
  String get helpIphoneTitle => 'iPhone’dan';

  @override
  String get helpIphone =>
      'iOS, uygulamaların ağda yayın yapmasına izin vermez, bu yüzden iPhone sihirli paketi kendi başına gönderemez. Ferret, açık olan başka bir cihazından (Mac, bilgisayar veya ev sunucusundaki ferret-cli) bunu senin yerine göndermesini ister.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return 'Cihazlarım $_temp0 uyandırabilsin';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return 'Eşleştirilmiş cihazlarına, yalnızca onlara, $_temp0 ağ kartı adresini (MAC) söyler; böylece onu uyandırabilirler.';
  }

  @override
  String get settingsRelay => 'Telefonlarım için bilgisayarları uyandır';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac',
        'windows': 'bu bilgisayar',
        'other': 'bu bilgisayar',
      },
    );
    return 'Telefonlarından biri istediğinde $_temp0, bu ağdaki başka bir bilgisayarına uyandırma sinyali gönderir.';
  }

  @override
  String get settingsReady => 'Hazır';

  @override
  String get settingsNotReady => 'Kapalı';

  @override
  String get settingsWifiOnly => 'Yalnızca Wi-Fi';
}
