// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class PowerLocalizationsId extends PowerLocalizations {
  PowerLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Kemampuan tambahan';

  @override
  String get back => 'Kembali';

  @override
  String get settingsUnsupported =>
      'Kemampuan tambahan adalah fitur ekstra untuk ponsel Android. Tidak ada yang perlu disiapkan di sini.';

  @override
  String get settingsSummaryStandard =>
      'Ferret berjalan sebagai aplikasi biasa. Dengan Shizuku atau root, Ferret juga bisa mengirim papan klip Anda di latar belakang.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku aktif. Ferret bisa mengirim papan klip Anda di latar belakang.';

  @override
  String get settingsSummaryRoot =>
      'Root aktif. Ferret bisa mengirim papan klip Anda di latar belakang, juga setelah dimulai ulang.';

  @override
  String get settingsOpen => 'Buka Kemampuan tambahan';

  @override
  String get settingsShortStandard => 'Nonaktif';

  @override
  String get settingsShortShizuku => 'Shizuku aktif';

  @override
  String get settingsShortRoot => 'Root aktif';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Yang diizinkan $_temp0 untuk Ferret';
  }

  @override
  String get rungBasic => 'Dasar';

  @override
  String get rungNotifications => '+ Notifikasi';

  @override
  String get rungMessagesAndCalls => '+ Pesan & panggilan';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Aktif';

  @override
  String get rungOff => 'Belum aktif';

  @override
  String get perkFiles => 'Kirim dan terima file';

  @override
  String get perkClipboardTap => 'Kirim papan klip dengan satu ketukan';

  @override
  String get perkHandoff => 'Lanjutkan halaman di perangkat lain';

  @override
  String get perkMedia => 'Kontrol yang sedang diputar';

  @override
  String get perkFind => 'Bunyikan perangkat yang hilang';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Lihat notifikasi $_temp0 di perangkat Anda yang lain';
  }

  @override
  String get perkReplies => 'Balas dan tutup notifikasi dari sana';

  @override
  String get perkMessages => 'Baca dan jawab pesan teks dari komputer Anda';

  @override
  String get perkCalls => 'Lihat siapa yang menelepon, lalu jawab atau tolak';

  @override
  String get perkClipboardBackground =>
      'Kirim apa yang Anda salin secara otomatis, juga di latar belakang';

  @override
  String get perkOneTapSetup =>
      'Aktifkan akses notifikasi dan jalankan di latar belakang dengan satu ketukan';

  @override
  String get perkSameAsShizuku => 'Semua yang ditambahkan Shizuku';

  @override
  String get perkSurvivesRestart =>
      'Tetap berfungsi setelah ponsel dimulai ulang';

  @override
  String get notificationsOpenSettings => 'Buka akses notifikasi';

  @override
  String get notificationsOpenShort => 'Buka pengaturan';

  @override
  String get notificationsTurnOnNow => 'Aktifkan sekarang';

  @override
  String get notificationsRestricted =>
      'Jika Android menyebut setelan ini dibatasi, buka Info aplikasi, ketuk tiga titik, dan pilih Izinkan setelan terbatas. Lalu coba lagi.';

  @override
  String get appInfo => 'Info aplikasi';

  @override
  String get messagesHint =>
      'Ferret meminta ini saat Anda mengaktifkan Pesan atau Panggilan. Tidak sengaja menolak? Ubah di Info aplikasi.';

  @override
  String get shizukuTitle => 'Siapkan Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku adalah aplikasi gratis dan open-source. Dengan Shizuku, Ferret bisa melakukan beberapa hal yang disimpan Android untuk sistem, tanpa me-root ponsel Anda.';

  @override
  String get stepInstallTitle => '1. Instal Shizuku';

  @override
  String get stepInstallBody =>
      'Dapatkan dari situs webnya. Tersedia juga di F-Droid.';

  @override
  String get stepInstallButton => 'Dapatkan Shizuku';

  @override
  String get stepStartTitle => '2. Jalankan Shizuku';

  @override
  String get stepStartBody =>
      'Buka Shizuku dan ikuti langkah Mulai-nya, lalu kembali ke sini. Ferret memeriksa lagi saat Anda kembali.';

  @override
  String get stepStartButton => 'Buka Shizuku';

  @override
  String get stepAllowTitle => '3. Izinkan Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku bertanya apakah Ferret boleh memakainya. Pilih Izinkan setiap saat.';

  @override
  String get stepAllowButton => 'Izinkan Ferret';

  @override
  String get shizukuOn => 'Shizuku aktif.';

  @override
  String get shizukuOnBody =>
      'Berikutnya: aktifkan Kirim otomatis di latar belakang di Pengaturan → Papan klip. Shizuku berhenti saat ponsel dimulai ulang; jalankan lagi dari aplikasinya.';

  @override
  String get stopUsingShizuku => 'Berhenti memakai Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku menolak. Buka Shizuku, izinkan Ferret di daftar aplikasinya, lalu coba lagi.';

  @override
  String get noticeShizukuNotOpened =>
      'Tidak bisa membuka Shizuku. Pastikan sudah terinstal.';

  @override
  String get noticeLinkFailed =>
      'Tidak bisa membuka browser. Cari Shizuku di F-Droid atau GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Android tidak menerima perubahan itu. Coba lagi, atau aktifkan di Setelan $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'Akses root ditolak. Izinkan Ferret di pengelola root Anda, lalu coba lagi.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Tidak bisa membuka Setelan $_temp0. Buka Setelan, lalu Aplikasi, lalu Ferret.';
  }

  @override
  String get batteryTitle => 'Biarkan Ferret berjalan di latar belakang';

  @override
  String get batteryBody =>
      'Mencegah Android menidurkan Ferret, agar perangkat Anda tetap terhubung.';

  @override
  String get batteryOn => 'Ferret boleh berjalan di latar belakang.';

  @override
  String get turnOn => 'Aktifkan';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Tablet ini',
        'other': 'Ponsel ini',
      },
    );
    return '$_temp0 tidak di-root, dan tidak perlu: Shizuku menambahkan fitur yang sama.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Root ditemukan di $_temp0.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Root ditemukan di $_temp0 ($manager).';
  }

  @override
  String get rootWarning =>
      'Root memberi aplikasi kendali penuh atas ponsel Anda. Aktifkan hanya jika Anda sendiri yang me-root ponsel ini. Ferret memakai root untuk yang tercantum di atas dan tidak lebih, dan hanya selama ini aktif.';

  @override
  String get useRoot => 'Pakai root';

  @override
  String get rootPromptHint => 'Pengelola root Anda akan meminta konfirmasi.';

  @override
  String get rootOn => 'Root aktif.';

  @override
  String get stopUsingRoot => 'Berhenti memakai root';

  @override
  String get cardStartShizuku =>
      'Jalankan Shizuku dan Ferret mengirim apa yang Anda salin secara otomatis.';

  @override
  String get cardAllowShizuku =>
      'Izinkan Shizuku dan Ferret mengirim apa yang Anda salin secara otomatis.';

  @override
  String get cardShizukuStopped =>
      'Shizuku berhenti, jadi papan klip di latar belakang dijeda. Shizuku berhenti setiap kali ponsel dimulai ulang. Jalankan lagi.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku tidak lagi mengizinkan Ferret, jadi papan klip di latar belakang dijeda.';

  @override
  String get cardUseRoot =>
      'Pakai root dan Ferret mengirim apa yang Anda salin secara otomatis.';

  @override
  String get cardRootLost =>
      'Akses root dicabut, jadi papan klip di latar belakang dijeda.';

  @override
  String get cardSetUp => 'Buka Kemampuan tambahan';

  @override
  String get cardAskAgain => 'Tanya lagi';
}
