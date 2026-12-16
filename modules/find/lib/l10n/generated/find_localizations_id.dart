// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class FindLocalizationsId extends FindLocalizations {
  FindLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Temukan';

  @override
  String get ring => 'Bunyikan';

  @override
  String get foundIt => 'Sudah ketemu';

  @override
  String get stop => 'Hentikan';

  @override
  String get ringAgain => 'Bunyikan lagi';

  @override
  String get dismiss => 'Tutup';

  @override
  String get done => 'Selesai';

  @override
  String get ringingTitle => 'Ferret berbunyi';

  @override
  String ringingBody(String name) {
    return '$name sedang mencari perangkat ini.';
  }

  @override
  String get ringingMuted => 'Perangkat ini disenyapkan, jadi hanya bergetar.';

  @override
  String get ringingHere => 'Perangkat ini berbunyi';

  @override
  String findDevice(String name) {
    return 'Temukan $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Meminta $name berbunyi…';
  }

  @override
  String outgoingRinging(String name) {
    return 'Membunyikan $name…';
  }

  @override
  String get outgoingRingingDetail =>
      'Berbunyi hingga 2 menit, atau sampai seseorang mengetuk Sudah ketemu.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name disenyapkan, jadi hanya bergetar. Di $name: buka Ferret → Pengaturan → Kontrol dan aktifkan Berbunyi saat senyap.';
  }

  @override
  String outgoingFound(String name) {
    return '$name sudah ketemu.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name berhenti berbunyi sendiri.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Berhenti membunyikan $name.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name dihentikan dari perangkat lain.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name tidak bisa memutar suara.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'Di $name: pastikan suaranya berfungsi. Lalu bunyikan lagi.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name tidak menjawab.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Pastikan $name menyala dan di Wi-Fi yang sama, lalu bunyikan lagi.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name belum bisa berbunyi.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Perbarui Ferret di $name, lalu bunyikan lagi.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Koneksi ke $name terputus.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name terus berbunyi hingga 2 menit, atau sampai seseorang mengetuk Sudah ketemu di sana.';
  }

  @override
  String get settingsRingOnSilent => 'Berbunyi saat senyap';

  @override
  String get settingsRingOnSilentAndroid =>
      'Berbunyi dengan volume penuh, bahkan saat senyap atau Jangan Ganggu. Volume kembali seperti semula sesudahnya.';

  @override
  String get settingsRingOnSilentMac =>
      'Menaikkan volume dan membatalkan bisu saat berbunyi, lalu mengembalikannya.';

  @override
  String get settingsFlashTorch => 'Kedipkan senter';

  @override
  String get settingsFlashTorchBody =>
      'Mengedipkan senter saat berbunyi, agar mudah terlihat di tempat gelap.';

  @override
  String get settingsDndOn => 'Berbunyi meski dalam mode Jangan Ganggu.';

  @override
  String get settingsDndOff => 'Akses Jangan Ganggu nonaktif';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Tanpa itu, $_temp0 berbunyi saat senyap tetapi tetap diam dalam mode Jangan Ganggu. Ketuk Izinkan di Setelan, cari Ferret di daftar, lalu aktifkan.';
  }

  @override
  String get settingsDndStillOff =>
      'Masih nonaktif. Cari Ferret di daftar, aktifkan, lalu kembali.';

  @override
  String get settingsAllow => 'Izinkan di Setelan';

  @override
  String get settingsOpenFailed =>
      'Tidak bisa membuka Setelan. Buka Setelan, lalu Notifikasi, lalu Akses Jangan Ganggu, dan aktifkan Ferret.';

  @override
  String get settingsFullScreenOff =>
      'Layar dering tidak bisa tampil di atas layar kunci';

  @override
  String get settingsFullScreenHowTo =>
      'Anda tetap mendengarnya dan mendapat notifikasi. Izinkan notifikasi layar penuh agar Sudah ketemu langsung terlihat.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad ini',
        'other': 'iPhone ini',
      },
    );
    return '$_temp0 berbunyi, bahkan saat senyap, hanya selama Ferret terbuka. iOS menghentikan aplikasi tak lama setelah keluar dari layar.';
  }

  @override
  String get settingsLimitDesktop =>
      'Berbunyi dengan volume saat ini. Biarkan suara tetap menyala agar terdengar.';

  @override
  String get settingsLimitNoPlayer =>
      'Pemutar suara tidak ditemukan, jadi komputer ini tidak bisa berbunyi. Instal pw-play, paplay, atau aplay.';

  @override
  String get settingsTestRing => 'Uji bunyi';

  @override
  String get settingsTestRingBody =>
      'Membunyikan perangkat ini selama 5 detik.';

  @override
  String get summaryOnSilent => 'Berbunyi saat senyap';

  @override
  String get summaryQuietOnSilent => 'Diam saat senyap';

  @override
  String get summaryQuietInDnd => 'Diam saat Jangan Ganggu';

  @override
  String get summaryCurrentVolume => 'Berbunyi dengan volume saat ini';

  @override
  String get summaryWhileOpen => 'Berbunyi selama Ferret terbuka';

  @override
  String get summaryCantRing => 'Belum bisa berbunyi';

  @override
  String healthChecking(String name) {
    return 'Memeriksa $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'Di $name: buka Ferret → Pengaturan → Kontrol dan ketuk Izinkan di Setelan di bawah Berbunyi saat senyap.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'Di $name: perbarui Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Berbunyi, bahkan saat senyap';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Berbunyi, diam saat senyap';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Berbunyi hanya selama Ferret terbuka di $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Jangan Ganggu membuat $name diam';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name tidak menjawab bunyi terakhir';
  }

  @override
  String healthNoSound(String name) {
    return '$name tidak bisa memutar suara terakhir kali';
  }

  @override
  String healthUnsupported(String name) {
    return 'Perlu pembaruan Ferret di $name';
  }

  @override
  String ringToFind(String name) {
    return 'Bunyikan $name untuk menemukannya';
  }
}
