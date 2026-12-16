// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class IphoneLocalizationsId extends IphoneLocalizations {
  IphoneLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Sedang diputar di $device';
  }

  @override
  String pausedOn(String device) {
    return 'Dijeda di $device';
  }

  @override
  String get play => 'Putar';

  @override
  String get pause => 'Jeda';

  @override
  String get next => 'Berikutnya';

  @override
  String get previous => 'Sebelumnya';

  @override
  String get volumeUp => 'Volume naik';

  @override
  String get volumeDown => 'Volume turun';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device tidak menjawab. Dekatkan ke $_temp0, lalu coba lagi.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth nonaktif';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Aktifkan Bluetooth di $_temp0 untuk menampilkan notifikasi dan media iPhone Anda di sini.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret tidak bisa memakai Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan Bluetooth untuk Ferret di pengaturan privasi $_temp0, lalu coba lagi.';
  }

  @override
  String get problemNoDeviceTitle => 'Pilih iPhone Anda';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Pasangkan dengan $_temp0, lalu pilih di Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device tidak berbagi dengan $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Di $device: Pengaturan → Bluetooth, ketuk ⓘ di samping $_temp0, lalu aktifkan Bagikan Notifikasi Sistem. Tidak ada di sana? Pasangkan lagi.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Pengaturan Bluetooth';

  @override
  String get openFailed =>
      'Tidak bisa membuka pengaturan Bluetooth. Buka dari pengaturan sistem Anda.';

  @override
  String get setUp => 'Siapkan';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get settingsEnable => 'Hubungkan iPhone';

  @override
  String get settingsEnableBody =>
      'Menampilkan notifikasinya dan apa yang diputarnya, lewat Bluetooth. Tidak ada yang perlu diinstal di iPhone.';

  @override
  String get worksTitle => 'Yang berfungsi dengan iPhone';

  @override
  String get worksBody =>
      'Notifikasi begitu masuk, dengan Hapus, Jawab, dan Tolak. Putar, jeda, lewati, dan volume untuk apa pun yang diputar iPhone.';

  @override
  String get limitsTitle => 'Belum bisa';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Membaca dan mengirim pesan teks (SMS dan iMessage) serta menerima panggilan di $_temp0. Apple membatasi file, papan klip, dan Handoff hanya untuk perangkatnya sendiri.';
  }

  @override
  String get macNoteTitle => 'Beta di Mac';

  @override
  String get macNote =>
      'Hanya berfungsi selama macOS sendiri terhubung ke iPhone lewat Bluetooth, dan macOS mungkin menyimpan notifikasi iPhone untuk dirinya sendiri.';

  @override
  String get statusUnsupported =>
      'Komputer ini tidak punya Bluetooth LE, yang dibutuhkan untuk tautan iPhone.';

  @override
  String get statusNotConfigured =>
      'Versi Ferret ini tidak diizinkan memakai Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Menyambungkan ke $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Terhubung ke $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device di luar jangkauan. Ferret tersambung lagi saat perangkatnya kembali.';
  }

  @override
  String statusFailed(String device) {
    return 'Tidak bisa berkomunikasi dengan $device. Mencoba lagi sebentar lagi.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak tersedia di $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device di luar jangkauan';
  }

  @override
  String summaryNotShared(String device) {
    return '$device tidak berbagi';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device tidak membagikan notifikasinya. Di $device: Pengaturan → Bluetooth, ketuk ⓘ di samping $_temp0, lalu aktifkan Bagikan Notifikasi Sistem.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device tidak membagikan apa yang diputarnya ke $_temp0.';
  }

  @override
  String get setupTitle => 'Pasangkan iPhone Anda';

  @override
  String get setupStepUnlock =>
      'Di iPhone: buka kunci dan buka Pengaturan → Bluetooth. Biarkan layar itu tetap terbuka.';

  @override
  String get setupStepPairWindows =>
      'Di PC ini, buka pengaturan Bluetooth, pilih Tambah perangkat → Bluetooth dan pilih iPhone. Konfirmasi kodenya di kedua perangkat.';

  @override
  String get setupStepPairMac =>
      'Biarkan iPhone tetap masuk dan dekat dengan Mac ini dengan Bluetooth aktif, agar macOS tersambung ke iPhone.';

  @override
  String get setupStepPairLinux =>
      'Komputer ini sekarang muncul di iPhone di bawah Perangkat Lain. Ketuk di sana, dan konfirmasi kodenya di kedua perangkat.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Saat iPhone bertanya, izinkan untuk menampilkan notifikasi di $_temp0.';
  }

  @override
  String get setupStepChoose => 'Pilih iPhone di bawah.';

  @override
  String get devicesTitle => 'Perangkat terpasang';

  @override
  String get devicesEmpty => 'Belum ada iPhone terpasang yang ditemukan.';

  @override
  String get devicesRefresh => 'Cari lagi';

  @override
  String get deviceUse => 'Pakai';

  @override
  String get deviceConnected => 'Terhubung';

  @override
  String get deviceUnnamed => 'Perangkat tanpa nama';

  @override
  String get forget => 'Pakai iPhone lain';

  @override
  String get settingsNotifications => 'Tampilkan notifikasi';

  @override
  String get settingsNotificationsBody =>
      'Hanya yang baru. Yang sudah ada di iPhone tetap di sana.';

  @override
  String get settingsMedia => 'Kontrol media';

  @override
  String get settingsMediaBody =>
      'Kartu berisi apa yang diputar iPhone, beserta kontrolnya.';

  @override
  String get settingsHidePreviews => 'Sembunyikan isi notifikasi';

  @override
  String get settingsHidePreviewsBody =>
      'Hanya tampilkan aplikasinya, untuk saat orang lain bisa melihat layar Anda.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Notifikasi baru';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Hapus';

  @override
  String get actionAnswer => 'Jawab';

  @override
  String get actionDecline => 'Tolak';

  @override
  String get actionCallBack => 'Telepon balik';

  @override
  String get actionAccept => 'Terima';

  @override
  String actionFailedTitle(String device) {
    return '$device tidak menjawab';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Itu tidak sampai ke $device. Dekatkan ke $_temp0, lalu coba lagi.';
  }
}
