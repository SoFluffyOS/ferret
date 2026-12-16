// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class ClipboardLocalizationsId extends ClipboardLocalizations {
  ClipboardLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Papan klip';

  @override
  String sentTo(String devices) {
    return 'Terkirim ke $devices';
  }

  @override
  String get sentNowhere =>
      'Disalin di sini, tidak ada perangkat yang terhubung';

  @override
  String get sentWaiting => 'Menunggu perangkat terhubung';

  @override
  String sentWhenBack(String devices) {
    return 'Terkirim ke $devices saat tersambung kembali';
  }

  @override
  String get skippedSensitive => 'Tidak disinkronkan: ditandai pribadi';

  @override
  String get skippedImagesOff => 'Tidak disinkronkan: gambar nonaktif';

  @override
  String get skippedTooLarge => 'Tidak disinkronkan: terlalu besar';

  @override
  String writeFailed(String device) {
    return 'Dari $device, belum ada di papan klip ini. Ketuk Salin.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Disalin di $device';
  }

  @override
  String get activityNotSent => 'Papan klip tidak terkirim';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => 'Gambar';

  @override
  String get privateCleared => 'Item pribadi, dihapus dari memori';

  @override
  String get privateHidden => 'Item pribadi';

  @override
  String get copy => 'Salin';

  @override
  String get copied => 'Tersalin';

  @override
  String get sendClipboard => 'Kirim papan klip';

  @override
  String get offerBackgroundSend =>
      'Kirim apa yang Anda salin secara otomatis, bahkan di latar belakang.';

  @override
  String get offerTurnOn => 'Aktifkan';

  @override
  String get offerTile =>
      'Kirim papan klip dengan satu ketukan dari kartu Ferret di Setelan Cepat.';

  @override
  String get offerAddTile => 'Tambah kartu';

  @override
  String get resultSent => 'Terkirim.';

  @override
  String get resultNothingToSend =>
      'Papan klip kosong, atau berisi sesuatu selain teks atau gambar.';

  @override
  String get resultDuplicate => 'Sudah terkirim.';

  @override
  String get resultSensitive =>
      'Tidak terkirim: aplikasi tempat Anda menyalin menandainya sebagai pribadi. Aktifkan Sertakan kata sandi di Pengaturan → Papan klip untuk mengirimnya.';

  @override
  String get resultImagesOff =>
      'Tidak terkirim: gambar nonaktif. Aktifkan Gambar di Pengaturan → Papan klip untuk mengirimnya.';

  @override
  String get resultTooLarge => 'Tidak terkirim: melebihi batas ukuran.';

  @override
  String get resultNoDevices =>
      'Tidak ada perangkat yang terhubung. Buka Ferret di perangkat Anda yang lain, di Wi-Fi yang sama.';

  @override
  String get resultFailed =>
      'Tidak bisa menjangkau perangkat Anda. Pastikan semuanya di Wi-Fi yang sama, lalu coba lagi.';

  @override
  String get summarySyncs => 'Sinkron otomatis';

  @override
  String get summarySends => 'Kirim otomatis';

  @override
  String get summaryByHand => 'Kirim manual';

  @override
  String get healthSyncs => 'Sinkron otomatis';

  @override
  String get healthByHand => 'Kirim manual';

  @override
  String healthOnlyHereSends(String name) {
    return 'Mengirim otomatis. $name mengirim manual.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name mengirim otomatis. Kirim manual dari sini.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Perlu pembaruan Ferret di $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Pengiriman di latar belakang berhenti: Shizuku atau root tidak lagi aktif. Siapkan lagi di Pengaturan → Kontrol → Kemampuan tambahan.';

  @override
  String get settingsAutoSend => 'Kirim otomatis';

  @override
  String get settingsAutoSendBody =>
      'Kirim apa yang Anda salin di sini ke perangkat Anda yang terhubung.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Tablet ini',
        'other': 'Ponsel ini',
      },
    );
    return '$_temp0 hanya mengizinkannya untuk salinan yang dibuat di dalam Ferret. Gunakan Kirim papan klip untuk yang lain.';
  }

  @override
  String get settingsBackgroundSend => 'Kirim otomatis di latar belakang';

  @override
  String get settingsBackgroundSendBody =>
      'Kirim teks yang Anda salin di aplikasi mana pun, juga saat Ferret ditutup. Memakai kemampuan tambahan Anda (Shizuku atau root). Gambar tetap perlu Kirim papan klip.';

  @override
  String get settingsWhyManual => 'Mengapa Kirim papan klip?';

  @override
  String get settingsWhyManualAndroid =>
      'Android tidak mengizinkan aplikasi membaca papan klip Anda di latar belakang. Salin, lalu ketuk Kirim papan klip di Ferret, di notifikasinya, atau di kartu Setelan Cepat.';

  @override
  String get settingsWhyManualIos =>
      'iPhone hanya mengizinkan aplikasi membaca papan klip Anda saat Anda memintanya. Salin, lalu ketuk Kirim papan klip.';

  @override
  String get settingsBackgroundSendLocked =>
      'Perlu Shizuku atau root. Siapkan salah satunya di Pengaturan → Kontrol → Kemampuan tambahan.';

  @override
  String get settingsAutoReceive => 'Terima otomatis';

  @override
  String get settingsAutoReceiveBody =>
      'Taruh apa yang dikirim perangkat Anda langsung di papan klip ini. Jika nonaktif, ketuk Salin di samping yang masuk.';

  @override
  String get settingsImages => 'Gambar';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Sinkronkan gambar yang disalin hingga $megabytes MB.';
  }

  @override
  String get settingsSensitive => 'Sertakan kata sandi';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
    );
    return 'Nonaktif secara default: kata sandi yang disalin dilewati. Jika aktif, kata sandi disinkronkan dan dihapus setelah $_temp0.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item di riwayat, hanya di memori.',
      zero: 'Riwayat kosong. Hanya disimpan di memori, tidak pernah di disk.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Hapus riwayat';

  @override
  String get settingsWhyManualWayland =>
      'Di Wayland, hanya jendela yang ada di depan yang tahu ada salinan baru. GNOME tidak punya cara untuk mengatasinya, jadi Ferret mengirim apa yang Anda salin begitu jendelanya kembali di depan, atau saat Anda memilih Kirim papan klip di sebuah perangkat atau di area notifikasi. Di KDE Plasma dan Sway, instal wl-clipboard (2.3 atau lebih baru di Plasma 6.5 dan setelahnya) dan Ferret memantaunya sendiri.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Di desktop ini, salinan terkirim saat jendela Ferret ada di depan. Gunakan Kirim papan klip untuk yang lain.';

  @override
  String get recentClips => 'Salinan terbaru';

  @override
  String get recentClipsMenu => 'Salinan terbaru…';

  @override
  String get recentClipsEmpty =>
      'Belum ada yang disalin. Yang Anda salin di sini atau di perangkat Anda akan muncul di sini.';

  @override
  String get recentClipsNote =>
      '20 terakhir, disimpan di memori sampai Ferret ditutup. Item pribadi tidak pernah muncul di sini.';

  @override
  String recentClipsKeys(String keys) {
    return 'Buka ini dari aplikasi mana pun dengan $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'Dari $device';
  }

  @override
  String get recentCopiedHere => 'Disalin di sini';

  @override
  String get recentHidden =>
      'Pratinjau dari perangkat ini disembunyikan di sini. Salin tetap berfungsi.';

  @override
  String get recentClipsDrag =>
      'Seret salah satunya ke aplikasi mana pun untuk menjatuhkannya di sana.';
}
