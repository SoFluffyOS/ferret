// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class ActionsLocalizationsId extends ActionsLocalizations {
  ActionsLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Tindakan komputer';

  @override
  String get dismiss => 'Tutup';

  @override
  String get cancel => 'Batal';

  @override
  String get allowOnce => 'Izinkan sekali';

  @override
  String get allowAlways => 'Selalu izinkan';

  @override
  String get dontAllow => 'Jangan izinkan';

  @override
  String get actionLock => 'Kunci';

  @override
  String get actionSleep => 'Tidur';

  @override
  String get actionRestart => 'Mulai ulang';

  @override
  String get actionShutDown => 'Matikan';

  @override
  String get actionMute => 'Bisukan atau bunyikan';

  @override
  String get actionVolumeUp => 'Volume naik';

  @override
  String get actionVolumeDown => 'Volume turun';

  @override
  String get actionVolume => 'Volume';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device menidurkan $_temp0?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device memulai ulang $_temp0?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device mematikan $_temp0?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device mengubah volume $_temp0?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device menjalankan “$name” di $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Pilih Selalu izinkan, dan lain kali $device melakukannya tanpa bertanya. Anda bisa mencabutnya di halamannya.';
  }

  @override
  String get consentCountsDown =>
      'Anda punya 10 detik untuk membatalkan sebelum itu terjadi.';

  @override
  String get consentCommandLabel => 'Yang dijalankan persis ini:';

  @override
  String consentCommandNotice(String command) {
    return 'Menjalankan: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds detik',
    );
    return 'Memulai ulang $_temp0 dalam $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds detik',
    );
    return 'Mematikan $_temp0 dalam $_temp1';
  }

  @override
  String countdownBody(String device) {
    return '$device yang memintanya. Simpan pekerjaan Anda, atau batalkan.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device memulai ulang $_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device mematikan $_temp0';
  }

  @override
  String get countdownNoticeBody =>
      'Terjadi dalam 10 detik. Batalkan untuk menghentikannya.';

  @override
  String recordTitle(String action, String device) {
    return '$action, diminta oleh $device';
  }

  @override
  String get recordDone => 'Selesai';

  @override
  String get recordDenied => 'Anda menolaknya.';

  @override
  String get recordNotAnswered => 'Tidak ada yang menjawab di sini.';

  @override
  String get recordCancelled => 'Dibatalkan di sini.';

  @override
  String get recordFailed => 'Tidak berhasil.';

  @override
  String recordExitCode(int code) {
    return 'Berakhir dengan kode $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Dihentikan: berjalan lebih dari $seconds detik.';
  }

  @override
  String get recordNotStarted =>
      'Tidak bisa dimulai. Periksa perintahnya di Pengaturan.';

  @override
  String get groupTitle => 'Daya dan suara';

  @override
  String groupHint(String device) {
    return 'Pertama kali, $device bertanya di layarnya sendiri.';
  }

  @override
  String get groupYourActions => 'Tindakan Anda';

  @override
  String get restartEllipsis => 'Mulai ulang…';

  @override
  String get shutDownEllipsis => 'Matikan…';

  @override
  String confirmRestartTitle(String device) {
    return 'Mulai ulang $device?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Hitung mundur 10 detik dulu, dan siapa pun di $device bisa membatalkannya. Ferret tersambung lagi begitu $device menyala kembali.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'Matikan $device?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Hitung mundur 10 detik dulu, dan siapa pun di $device bisa membatalkannya. Setelah mati, Ferret tidak bisa menjangkaunya sampai seseorang menyalakannya.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Bertanya ke $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Jika ada pertanyaan, jawab di $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device menghitung mundur 10 detik dulu.';
  }

  @override
  String outSleep(String device) {
    return '$device akan tidur';
  }

  @override
  String outRestart(String device) {
    return '$device sedang memulai ulang';
  }

  @override
  String outShutDown(String device) {
    return '$device sedang mati';
  }

  @override
  String outCustom(String device, String name) {
    return '$device menjalankan “$name”';
  }

  @override
  String outDenied(String device) {
    return '$device menolak';
  }

  @override
  String outNotAnswered(String device) {
    return 'Tidak ada yang menjawab di $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'Pertanyaan tetap tampil di layarnya selama semenit. Coba lagi saat ada orang di sana.';

  @override
  String outBusy(String device) {
    return '$device sedang sibuk dengan permintaan lain';
  }

  @override
  String outTurnedOff(String device) {
    return 'Tindakan nonaktif di $device';
  }

  @override
  String get outTurnedOffDetail => 'Aktifkan di sana: Pengaturan → Kontrol.';

  @override
  String outUnknown(String device) {
    return '$device tidak lagi memiliki tindakan itu';
  }

  @override
  String outFailed(String device) {
    return 'Tidak berhasil di $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '“$name” berakhir dengan kode $code di sana.';
  }

  @override
  String outCancelled(String device) {
    return 'Dibatalkan di $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '“$name” berjalan terlalu lama di $device';
  }

  @override
  String get outTimedOutDetail => 'Dihentikan di sana.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Biarkan perangkat Anda menjalankan tindakan di $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Tidur, mulai ulang, matikan, volume, dan tindakan Anda sendiri. Setiap perangkat bertanya di sini saat pertama kali.';

  @override
  String get settingsPerDevice =>
      'Apa yang boleh dilakukan perangkat tanpa bertanya ada di halamannya.';

  @override
  String get yourActionsTitle => 'Tindakan Anda';

  @override
  String get yourActionsEmpty =>
      'Perintah, skrip, atau pintasan Anda, dengan sebuah nama. Perangkat Anda hanya melihat namanya.';

  @override
  String get addAction => 'Tambah tindakan';

  @override
  String get editAction => 'Ubah';

  @override
  String get editNewTitle => 'Tindakan baru';

  @override
  String get editTitle => 'Ubah tindakan';

  @override
  String get editName => 'Nama';

  @override
  String get editNameHint => 'Selamat malam';

  @override
  String get editCommand => 'Perintah, skrip, atau pintasan';

  @override
  String editCommandHelp(int seconds) {
    return 'Dijalankan sebagai Anda, tanpa shell: tanpa pipa, tanpa &&. Taruh itu di dalam skrip dan berikan path-nya. Dihentikan setelah $seconds detik.';
  }

  @override
  String get editCommandChanged =>
      'Perintah baru akan menanyakan lagi ke semua perangkat.';

  @override
  String get save => 'Simpan';

  @override
  String get remove => 'Hapus';

  @override
  String get historyTitle => 'Tindakan yang dijalankan di sini';

  @override
  String get historyEmpty => 'Belum ada yang dijalankan.';

  @override
  String get clearHistory => 'Hapus riwayat';

  @override
  String get summaryOff => 'Nonaktif';

  @override
  String get summaryOn => 'Bertanya dulu';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count milik Anda',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Kunci $_temp0 dengan satu ketukan';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidurkan $_temp0 tanpa bertanya';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Mulai ulang $_temp0 tanpa bertanya';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Matikan $_temp0 tanpa bertanya';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Ubah volume $_temp0 tanpa bertanya';
  }

  @override
  String permissionCustom(String name) {
    return 'Jalankan “$name” tanpa bertanya';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tindakan',
    );
    return '$_temp0. $device bertanya saat pertama kali.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Tindakan nonaktif di $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'Di $device, buka Pengaturan → Kontrol dan aktifkan Tindakan komputer.';
  }

  @override
  String get healthHostAsks => 'Bertanya di sini saat pertama kali';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tindakan nonaktif di $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Aktifkan Tindakan komputer di Pengaturan → Kontrol.';

  @override
  String get leaveTitle => 'Kunci saat ponsel menjauh';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Kunci $_temp0 saat $device menjauh';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    return 'Saat $device terputus dari Wi-Fi dan tidak kembali selama $_temp0.';
  }

  @override
  String get leaveAfter => 'Kunci setelah';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Menunggu sampai tidak ada yang menyentuh keyboard atau mouse selama semenit, lalu memberi Anda 10 detik untuk membatalkan. Tidak pernah membuka kunci. Menjeda Ferret di ponsel tidak dianggap menjauh.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Pasangkan ponsel Android untuk mengunci $_temp0 saat ponselnya menjauh. iPhone tidak bisa: iOS menghentikan Ferret di latar belakang, jadi iPhone akan selalu tampak pergi.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds detik',
    );
    return 'Mengunci $_temp0 dalam $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device menjauh. Batalkan jika Anda masih di sini.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Mengunci $_temp0: $device menjauh';
  }

  @override
  String get leaveNoticeBody => 'Batalkan agar tetap tidak terkunci.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 dikunci: $device menjauh';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    return 'Pergi selama $_temp0, tanpa ada orang di keyboard';
  }

  @override
  String leaveCancelled(String device) {
    return 'Tetap tidak terkunci setelah $device menjauh';
  }

  @override
  String get leaveCancelledDetail => 'Anda membatalkan penguncian';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak bisa mengunci $_temp0 setelah $device menjauh';
  }

  @override
  String get leaveFailedDetail => 'Sistem menolaknya. Kunci secara manual.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    return 'Setelah menjauh $_temp0, saat tidak ada orang di keyboard';
  }
}
