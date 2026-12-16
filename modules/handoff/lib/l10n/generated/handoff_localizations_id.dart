// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class HandoffLocalizationsId extends HandoffLocalizations {
  HandoffLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Lanjutkan';

  @override
  String get cardTitle => 'Lanjutkan';

  @override
  String continueFrom(String title, String device) {
    return 'Lanjutkan “$title” dari $device';
  }

  @override
  String get open => 'Buka';

  @override
  String get dismiss => 'Tutup';

  @override
  String get cancel => 'Batal';

  @override
  String get openFailed =>
      'Perangkat ini tidak bisa membukanya. Mungkin perlu aplikasi yang belum terpasang di sini.';

  @override
  String get openDeferred => 'Buka Ferret untuk melanjutkannya.';

  @override
  String get actionSendLink => 'Kirim tautan…';

  @override
  String get actionSendCurrentPage => 'Kirim halaman saat ini';

  @override
  String sendLinkTitle(String device) {
    return 'Kirim ke $device';
  }

  @override
  String get sendLinkLabel => 'Tautan atau teks';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Kirim';

  @override
  String get sendEmpty => 'Tidak ada yang dikirim. Tempel tautan atau teks.';

  @override
  String sendOpened(String device) {
    return 'Dibuka di $device';
  }

  @override
  String sendSuggested(String device) {
    return 'Di $device: ketuk notifikasi untuk membukanya.';
  }

  @override
  String sendFailed(String device) {
    return '$device tidak bisa membukanya. Mungkin perlu aplikasi yang belum terpasang di sana.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Tidak bisa menjangkau $device. Pastikan perangkatnya menyala dan di Wi-Fi yang sama.';
  }

  @override
  String get currentPageNone =>
      'Tidak ada halaman browser. Buka halaman di Safari atau browser Chromium, lalu coba lagi.';

  @override
  String get currentPageDenied =>
      'macOS memblokir Ferret membaca browser Anda. Izinkan di Pengaturan Sistem, Privasi & Keamanan, Otomatisasi.';

  @override
  String get currentPageFailed =>
      'Tidak bisa membaca halaman browser. Coba lagi, atau kirim tautannya dengan “Kirim tautan…”.';

  @override
  String get settingsPassive => 'Sarankan apa yang sedang saya lakukan';

  @override
  String get settingsPassiveBody =>
      'Perangkat Anda yang lain diam-diam menawarkan untuk melanjutkan halaman yang sedang Anda buka. Saran hilang setelah 5 menit.';

  @override
  String get settingsOpenAutomatically => 'Langsung buka tautan yang dikirim';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Jika nonaktif, kiriman ke sini menunggu di notifikasi sampai Anda membukanya.';

  @override
  String get settingsBrowserTab => 'Baca halaman browser saat ini';

  @override
  String get settingsBrowserTabBody =>
      'Menambahkan “Kirim halaman saat ini”, dan menyarankan halaman yang Anda tinggalkan. macOS bertanya sekali per browser.';

  @override
  String get settingsAssistantTitle => 'Lanjutkan dari aplikasi mana pun';

  @override
  String get settingsAssistantBody =>
      'Jadikan Ferret asisten digital Anda, lalu tekan lama tombol Layar utama (atau gesek ke atas dari sudut bawah) di layar mana pun untuk mengirimnya ke perangkat lain. Aktifkan “Gunakan teks dari layar” di halaman pengaturan yang sama.';

  @override
  String get settingsAssistantOn => 'Ferret adalah asisten Anda';

  @override
  String get settingsAssistantOff => 'Ferret belum menjadi asisten Anda';

  @override
  String get settingsAssistantOpen => 'Pengaturan asisten';

  @override
  String get settingsShareHint =>
      'Anda juga bisa membagikan tautan apa pun ke “Kirim dengan Ferret” dan memilih “Buka di…”.';

  @override
  String get summaryPassive => 'Menawarkan halaman yang sedang Anda buka';

  @override
  String get summarySendsOnly => 'Hanya yang Anda kirim';

  @override
  String get summaryBrowserOff => 'Nonaktif';

  @override
  String get summaryNoBrowser => 'Belum ada browser';

  @override
  String healthUnsupported(String name) {
    return 'Perlu pembaruan Ferret di $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Tautan dari $name langsung terbuka';
  }

  @override
  String healthWaits(String name) {
    return 'Tautan dari $name menunggu di notifikasi';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name tidak menerima tautan terakhir yang Anda kirim';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'Di $name: buka Ferret, lalu kirim tautannya lagi.';
  }

  @override
  String noticeTitle(String title) {
    return 'Lanjutkan “$title”';
  }

  @override
  String noticeFrom(String device) {
    return 'Dari $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Teks disalin dari $device';
  }

  @override
  String noticeSent(String device) {
    return 'Terkirim ke $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Tidak bisa mengirim ke $device';
  }

  @override
  String get noticeNotSentBody =>
      'Pastikan perangkatnya menyala dan di Wi-Fi yang sama, lalu bagikan lagi.';

  @override
  String get noticeNothingToSend =>
      'Tidak ada yang bisa dilanjutkan dari yang Anda bagikan.';

  @override
  String get pickDeviceTitle => 'Lanjutkan di';

  @override
  String get pickDeviceEmpty =>
      'Tidak ada perangkat yang terhubung saat ini. Buka Ferret di perangkat Anda yang lain, di Wi-Fi yang sama.';

  @override
  String get back => 'Kembali';

  @override
  String browserPairTitle(String browser) {
    return 'Izinkan $browser memakai Ferret?';
  }

  @override
  String browserPairBody(String code) {
    return 'Pastikan browser Anda menampilkan $code. Setelah itu, browser bisa mengirim tab ke perangkat Anda dan membuka halaman yang mereka kirim ke sini.';
  }

  @override
  String get browserPairAllow => 'Izinkan';

  @override
  String get browserPairDeny => 'Jangan izinkan';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Kode $code. Buka Ferret untuk mengizinkannya.';
  }

  @override
  String get settingsBrowserBridge => 'Ekstensi browser';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Memungkinkan ekstensi Ferret di Chrome, Edge, Brave, atau Firefox mengirim tab dan membuka halaman dari perangkat Anda. Hanya mendengarkan di $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Untuk menambahkan browser lain, pasangkan dari halaman pengaturan ekstensi.';

  @override
  String get browserBridgeFailed =>
      'Ferret tidak bisa memulai koneksi browser. Mungkin ada salinan Ferret lain yang berjalan: tutup, lalu coba lagi.';

  @override
  String get browserBridgeRetry => 'Coba lagi';

  @override
  String get browserClientsEmpty =>
      'Belum ada browser. Instal ekstensinya, buka pengaturannya, dan pilih “Pasangkan dengan Ferret”.';

  @override
  String get browserClientConnected => 'Terhubung';

  @override
  String get browserClientOffline => 'Tidak terhubung';

  @override
  String get browserClientRemove => 'Hapus';

  @override
  String continueUntitledFrom(String device) {
    return 'Lanjutkan dari $device';
  }

  @override
  String get settingsHistory => 'Riwayat';

  @override
  String get settingsHistoryBody =>
      'Apa yang Anda lanjutkan antarperangkat, disimpan di perangkat ini paling lama 30 hari.';

  @override
  String get settingsHistoryClear => 'Hapus';

  @override
  String healthLastOpenFailed(String name) {
    return '$name tidak bisa membuka tautan terakhir yang Anda kirim';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Tautannya menunggu di Aktivitas di $name, dengan Salin dan Buka.';
  }

  @override
  String get copy => 'Salin';

  @override
  String get copied => 'Tersalin';

  @override
  String activityReceived(String device) {
    return 'Dari $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Tidak bisa membuka yang dikirim $device';
  }

  @override
  String activitySent(String device) {
    return 'Terkirim ke $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device tidak bisa membukanya';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Tidak bisa membuka “$title”';
  }
}
