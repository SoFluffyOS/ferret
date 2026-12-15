// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class NotificationsLocalizationsId extends NotificationsLocalizations {
  NotificationsLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Notifikasi';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Menampilkan notifikasi $_temp0 di komputer Anda. Semua aplikasi ikut masuk, dan Anda bisa membisukan yang tidak diinginkan.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Lihat notifikasi $_temp0 di komputer Anda.';
  }

  @override
  String get explainerDetail =>
      'Hanya notifikasi baru. Langsung dikirim ke komputer Anda, tidak pernah lewat internet.';

  @override
  String get turnOn => 'Aktifkan';

  @override
  String get turnOff => 'Nonaktifkan';

  @override
  String get accessOn => 'Akses notifikasi aktif';

  @override
  String get accessOff => 'Akses notifikasi nonaktif';

  @override
  String get accessStillOff =>
      'Masih nonaktif. Aktifkan Ferret di layar Akses notifikasi, lalu kembali.';

  @override
  String get accessHowTo =>
      'Di layar berikutnya, aktifkan Ferret, lalu kembali ke sini.';

  @override
  String get openAccessSettings => 'Buka akses notifikasi';

  @override
  String get openAccessShort => 'Buka pengaturan';

  @override
  String get openSettingsFailed =>
      'Tidak bisa membuka Setelan. Buka sendiri Setelan → Notifikasi → Akses notifikasi.';

  @override
  String get restrictedTitle => 'Android memblokir setelan ini';

  @override
  String get restrictedBody =>
      'Android memblokirnya untuk aplikasi yang diinstal dari luar toko aplikasi. Izinkan sekali:';

  @override
  String get restrictedStepOne => 'Buka Info aplikasi.';

  @override
  String get restrictedStepTwo =>
      'Ketuk ⋮ di pojok atas, lalu Izinkan setelan terbatas.';

  @override
  String get restrictedStepThree => 'Kembali dan buka akses notifikasi lagi.';

  @override
  String get openAppInfo => 'Buka Info aplikasi';

  @override
  String get skipWhileUsing => 'Jeda saat saya memakai ponsel';

  @override
  String get skipWhileUsingDetail =>
      'Saat layar menyala dan tidak terkunci, Anda sudah melihatnya di sana.';

  @override
  String get chooseApps => 'Pilih aplikasi';

  @override
  String get appsAll => 'Semua aplikasi';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua aplikasi kecuali $count',
      zero: 'Semua aplikasi',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi',
      zero: 'Belum ada aplikasi dipilih',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Semua aplikasi';

  @override
  String get filterAllDetail =>
      'Notifikasi dari semua aplikasi masuk ke komputer Anda.';

  @override
  String get filterAllExcept => 'Semua aplikasi kecuali…';

  @override
  String get filterAllExceptDetail => 'Bisukan beberapa aplikasi yang berisik.';

  @override
  String get filterOnly => 'Hanya aplikasi ini…';

  @override
  String get filterOnlyDetail => 'Pilih beberapa aplikasi yang Anda mau.';

  @override
  String get filterBuiltIn =>
      'Notifikasi Ferret sendiri, kontrol musik, serta yang senyap atau sedang berlangsung selalu tetap di ponsel.';

  @override
  String get appPickerMuteHint =>
      'Matikan aplikasi yang tidak Anda inginkan di komputer.';

  @override
  String get appPickerOnlyHint =>
      'Aktifkan aplikasi yang Anda inginkan di komputer.';

  @override
  String get appPickerApps => 'Aplikasi, terbaru lebih dulu';

  @override
  String get selectAll => 'Pilih semua';

  @override
  String get selectNone => 'Batal pilih semua';

  @override
  String get appPickerTitle => 'Pilih aplikasi';

  @override
  String get appPickerSearch => 'Cari aplikasi';

  @override
  String get appPickerLoading => 'Mengambil daftar aplikasi…';

  @override
  String get appPickerEmpty => 'Tidak ada aplikasi yang cocok.';

  @override
  String appPickerFailed(String device) {
    return 'Tidak bisa mengambil aplikasi dari $device. Pastikan perangkatnya terhubung.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Tidak bisa menyimpan perubahan itu di $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get back => 'Kembali';

  @override
  String get noPhone =>
      'Hubungkan ponsel Android Anda untuk melihat notifikasinya di sini.';

  @override
  String phoneMirroring(String apps) {
    return 'Aktif · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Nonaktif di $device';
  }

  @override
  String get phoneAccessOff => 'Android menonaktifkan akses Ferret';

  @override
  String get phoneChecking => 'Memeriksa…';

  @override
  String phoneUnreachable(String device) {
    return '$device tidak menjawab';
  }

  @override
  String get homeEmpty =>
      'Belum ada notifikasi. Notifikasi baru dari ponsel Anda muncul di sini.';

  @override
  String homeEmptyFrom(String device) {
    return 'Belum ada notifikasi. Notifikasi baru dari $device muncul di sini.';
  }

  @override
  String get clearAll => 'Hapus semua';

  @override
  String get reply => 'Balas';

  @override
  String get dismiss => 'Tutup';

  @override
  String get offline => 'offline';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifikasi saat Anda pergi',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifikasi saat Anda pergi',
    );
    return '$_temp0, dari $apps';
  }

  @override
  String get replyFailedTitle => 'Balasan tidak terkirim';

  @override
  String replyFailedBody(String device) {
    return '$device offline atau notifikasinya sudah hilang. Balas di $device.';
  }

  @override
  String get setUp => 'Siapkan';

  @override
  String get fix => 'Perbaiki';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Akses notifikasi nonaktif di $_temp0, jadi komputer Anda tidak menerima notifikasi.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Aktifkan Notifikasi di $device untuk melihat notifikasinya di sini.';
  }

  @override
  String homeOffline(String device) {
    return '$device offline. Notifikasi tampil di sini saat perangkatnya kembali.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android menonaktifkan akses Ferret di $device. Di $device: buka Ferret dan ketuk Perbaiki.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device tidak menjawab. Di $device: buka Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Aktifkan Notifikasi di $device';
  }

  @override
  String howBody(String device) {
    return 'Di $device: Ferret → Lainnya → Notifikasi. Ferret meminta akses notifikasi, lalu notifikasi semua aplikasi tampil di sini.';
  }

  @override
  String get how => 'Bagaimana?';

  @override
  String get ok => 'Mengerti';

  @override
  String get settingsNeedsAccess => 'Perlu akses';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Perlu akses di $device';
  }

  @override
  String get settingsPerPhone =>
      'Semua aplikasi masuk kecuali Anda mengubahnya. Untuk membisukan aplikasi atau berhenti menampilkan ponsel di sini, buka ponselnya dari Beranda.';

  @override
  String get permissionShow => 'Tampilkan notifikasinya di sini';

  @override
  String get permissionHold => 'Tahan saat sedang dipakai';

  @override
  String get actionChooseApps => 'Pilih aplikasi notifikasi';

  @override
  String get actionChooseAppsShort => 'Pilih aplikasi';

  @override
  String get healthHiddenHere => 'Dinonaktifkan di sini';

  @override
  String get healthHiddenHelp =>
      'Aktifkan “Tampilkan notifikasinya di sini” di bawah.';

  @override
  String healthAccessHelp(String device) {
    return 'Di $device: buka Ferret dan ketuk Perbaiki.';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Nonaktif di $_temp0';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Di $_temp0: Pengaturan → Ke komputer Anda → Notifikasi.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifikasi dari $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Notifikasi baru dari $device';
  }

  @override
  String get hideCodes => 'Sembunyikan kode sekali pakai';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Kode masuk, bank, dan pengiriman tetap di $_temp0. Komputer menampilkan aplikasinya dan “Kode disembunyikan”.';
  }

  @override
  String get codeHidden => 'Kode disembunyikan. Buka di ponsel.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Lainnya dari $apps dan $others aplikasi lain.',
      zero: 'Lainnya dari $apps.',
    );
    return '$_temp0 Dibuat senyap di Ferret.';
  }

  @override
  String get replyHint => 'Balasan Anda';

  @override
  String get replySent => 'Terkirim';
}
