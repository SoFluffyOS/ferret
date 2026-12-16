// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class WakeLocalizationsId extends WakeLocalizations {
  WakeLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Bangunkan';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get wakingButton => 'Membangunkan…';

  @override
  String waking(String name) {
    return 'Membangunkan $name… (hingga semenit)';
  }

  @override
  String get didntWake => 'Tidak terbangun';

  @override
  String get couldntSend => 'Tidak bisa mengirim sinyal bangun';

  @override
  String get howToTurnOn => 'Cara mengaktifkan Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Cara mengaktifkan';

  @override
  String get healthReady => 'Bisa dibangunkan dari mode tidur';

  @override
  String get healthWiredUnknown => 'Bisa dicoba dibangunkan lewat kabelnya';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN nonaktif di $name';
  }

  @override
  String get healthWifiOnly => 'Hanya Wi-Fi: mungkin tidak terbangun';

  @override
  String healthHelp(String name) {
    return 'Di $name: Ferret → Pengaturan → Kontrol → Wake-on-LAN menunjukkan apa yang perlu diaktifkan.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN menyalakan komputer yang sedang tidur saat perangkat lain mengirimkan “magic packet” lewat jaringan. Ferret mengirimnya saat Anda mengetuk Bangunkan. Komputernya harus mengizinkannya dulu, sekali saja.';

  @override
  String helpToldTitle(String name) {
    return 'Yang disampaikan $name ke Ferret';
  }

  @override
  String get helpThisComputer => 'Komputer ini';

  @override
  String get cardWiredOn => 'Kabel · Wake-on-LAN aktif';

  @override
  String get cardWiredOff => 'Kabel · Wake-on-LAN nonaktif';

  @override
  String get cardWiredUnknown =>
      'Kabel · tidak diketahui apakah Wake-on-LAN aktif';

  @override
  String get cardWifi => 'Wi-Fi · sedikit komputer yang bangun lewat Wi-Fi';

  @override
  String get cardNone =>
      'Belum ada kartu jaringan untuk membangunkannya. Buka Ferret di sana sekali.';

  @override
  String get helpBestTitle => 'Yang berfungsi';

  @override
  String get helpBest =>
      'Kabel ke router, dalam keadaan tidur dan bukan mati, dan perangkat Anda yang lain di jaringan yang sama. Lewat Wi-Fi sebagian besar komputer tidak bisa bangun sama sekali: kabel membuatnya andal.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Pengaturan Sistem → Baterai → Opsi → Bangunkan untuk akses jaringan (di Mac desktop: Pengaturan Sistem → Energi). Mac di Wi-Fi hanya bangun lewat Bonjour Sleep Proxy, seperti Apple TV atau HomePod di jaringan yang sama.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Device Manager → Network adapters → kartu Ethernet Anda → Properties.\n2. Power Management: aktifkan “Allow this device to wake the computer” dan “Only allow a magic packet to wake the computer”.\n3. Advanced: atur “Wake on Magic Packet” ke Enabled.\n4. Agar bisa bangun dari kondisi mati, nonaktifkan Fast startup: Control Panel → Power Options → Choose what the power buttons do.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Aktifkan untuk kartunya: sudo ethtool -s enp3s0 wol g (pakai nama kartu Anda dari “ip link”).\nPertahankan setelah dimulai ulang: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS atau UEFI (PC Windows dan Linux)';

  @override
  String get helpFirmware =>
      'Tekan F2, Del, atau F12 saat PC menyala. Aktifkan “Wake on LAN”, “Power On by PCI-E”, atau pengaturan serupa, dan nonaktifkan “ErP” atau “Deep Sleep”, yang memutus daya ke kartu jaringan.';

  @override
  String get helpIphoneTitle => 'Dari iPhone';

  @override
  String get helpIphone =>
      'iOS tidak mengizinkan aplikasi melakukan broadcast di jaringan, jadi iPhone tidak bisa mengirim magic packet sendiri. Ferret meminta perangkat Anda yang lain yang menyala, seperti Mac, PC, atau ferret-cli di server rumah, untuk mengirimkannya.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan perangkat saya membangunkan $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Memberi tahu perangkat Anda yang dipasangkan, dan hanya mereka, alamat kartu jaringan (MAC) $_temp0, agar bisa membangunkannya.';
  }

  @override
  String get settingsRelay => 'Bangunkan komputer untuk ponsel saya';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Saat salah satu ponsel Anda memintanya, $_temp0 mengirim sinyal bangun ke komputer Anda yang lain di jaringan ini.';
  }

  @override
  String get settingsReady => 'Siap';

  @override
  String get settingsNotReady => 'Nonaktif';

  @override
  String get settingsWifiOnly => 'Hanya Wi-Fi';
}
