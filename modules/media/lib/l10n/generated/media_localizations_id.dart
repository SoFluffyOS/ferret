// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class MediaLocalizationsId extends MediaLocalizations {
  MediaLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Media';

  @override
  String nowPlayingOn(String device) {
    return 'Sedang diputar di $device';
  }

  @override
  String pausedOn(String device) {
    return 'Dijeda di $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app di $device';
  }

  @override
  String get settingsPauseOnCall => 'Jeda saat ada panggilan';

  @override
  String get settingsPauseOnCallBody =>
      'Menjeda yang diputar di perangkat ini saat panggilan berdering atau berlangsung, lalu memutarnya lagi sesudahnya.';

  @override
  String get play => 'Putar';

  @override
  String get pause => 'Jeda';

  @override
  String get next => 'Berikutnya';

  @override
  String get previous => 'Sebelumnya';

  @override
  String get continueHere => 'Lanjutkan di sini';

  @override
  String get continueOpening => 'Membuka…';

  @override
  String get continueFromStart => 'Dibuka dari awal';

  @override
  String continueNoLink(String app) {
    return 'Ini tidak bisa dibuka di sini. $app tidak membagikan tautannya.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Tidak ada aplikasi di sini yang bisa membukanya. Tetap diputar di $device.';
  }

  @override
  String playerGone(String device) {
    return 'Pemutar itu ditutup di $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device tidak menjawab. Di $device: buka Ferret, lalu coba lagi.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device berhenti membagikan medianya. Di $device: Pengaturan → Lanjutkan & media → Bagikan media saya.';
  }

  @override
  String get commandUnsupported => 'Pemutar ini tidak bisa melakukannya.';

  @override
  String commandFailed(String device) {
    return 'Pemutar di $device tidak merespons. Coba lagi.';
  }

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get settingsShare => 'Bagikan media saya';

  @override
  String get settingsShareBody =>
      'Perangkat Anda yang lain melihat apa yang diputar di sini dan bisa mengontrolnya.';

  @override
  String get settingsShowRemote => 'Tampilkan media dari perangkat lain';

  @override
  String get settingsShowRemoteBody =>
      'Apa yang diputar di perangkat Anda yang lain, dengan kontrol dan Lanjutkan di sini.';

  @override
  String get summaryShowsAndShares => 'Menampilkan dan membagikan yang diputar';

  @override
  String get summaryShows => 'Menampilkan yang diputar perangkat Anda';

  @override
  String get summaryShares => 'Membagikan yang diputar di sini';

  @override
  String get summaryOff => 'Nonaktif';

  @override
  String healthUnsupported(String name) {
    return 'Perlu pembaruan Ferret di $name';
  }

  @override
  String get healthShowsTheirs => 'Membagikan yang sedang diputar.';

  @override
  String get healthNothingPlaying => 'Tidak ada yang diputar saat ini';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'Mac ini',
        'android': 'ponsel ini',
        'ios': 'iPhone ini',
        'windows': 'PC ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$name melihat apa yang diputar di $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'Mac ini',
        'android': 'ponsel ini',
        'ios': 'iPhone ini',
        'windows': 'PC ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Membagikan yang sedang diputar. $name melihat apa yang diputar di $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'Mac ini',
        'android': 'ponsel ini',
        'ios': 'iPhone ini',
        'windows': 'PC ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Ferret tidak bisa melihat apa yang diputar di $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'Mac ini',
        'android': 'ponsel ini',
        'ios': 'iPhone ini',
        'windows': 'PC ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Nonaktif di $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'Mac ini',
        'android': 'ponsel ini',
        'ios': 'iPhone ini',
        'windows': 'PC ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak dibagikan dari $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Pengaturan → Lanjutkan & media → Tampilkan media dari perangkat lain';

  @override
  String get healthShareHelp =>
      'Pengaturan → Lanjutkan & media → Bagikan media saya';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Ferret butuh akses Notifikasi untuk melihat apa yang diputar di $_temp0. Ferret hanya membaca kontrol media di sini.';
  }

  @override
  String get accessMacos =>
      'macOS meminta sekali untuk mengizinkan Ferret mengontrol Musik dan Spotify.';

  @override
  String get accessDenied =>
      'Ferret belum bisa mengontrol Musik atau Spotify. Izinkan di Pengaturan Sistem, Privasi & Keamanan, Otomatisasi.';

  @override
  String get accessAllow => 'Izinkan akses';

  @override
  String get accessOpenSettings => 'Buka pengaturan';

  @override
  String get accessCheckAgain => 'Periksa lagi';

  @override
  String get limitMacos =>
      'Di Mac, Ferret melihat Musik dan Spotify. macOS tidak mengizinkan aplikasi melihat pemutar lain.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0 tidak mengizinkan aplikasi melihat apa yang diputar aplikasi lain. Anda tetap bisa melihat dan mengontrol media di perangkat Anda yang lain.';
  }

  @override
  String get limitWindows =>
      'Ferret melihat pemutar yang tampil di kontrol media Windows. Volume tetap di PC ini.';

  @override
  String get limitLinux =>
      'Ferret melihat pemutar yang mendukung MPRIS, yang dimiliki sebagian besar pemutar Linux.';

  @override
  String get back => 'Kembali';

  @override
  String get nowPlayingShort => 'Sedang diputar';

  @override
  String controlMediaOn(String device) {
    return 'Kontrol yang diputar di $device';
  }
}
