// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class ScriptingLocalizationsId extends ScriptingLocalizations {
  ScriptingLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Skrip';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Pemberitahuan dari skrip di $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Izinkan skrip di $device menampilkan pemberitahuan di sini';
  }

  @override
  String get permissionDetail =>
      'Untuk ferret-cli notify. Nonaktif sampai Anda mengaktifkannya.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Skrip di $_temp0 bisa mengikuti apa yang dilakukan Ferret dengan ferret-cli watch, dan bereaksi lewat hook: file yang bisa dieksekusi dengan nama sesuai sebuah peristiwa, seperti device.connected, di folder di bawah.';
  }

  @override
  String get hooksFolder => 'Folder hook';

  @override
  String get hooksNone => 'Belum ada hook.';

  @override
  String hooksActive(String events) {
    return 'Hook yang berjalan: $events';
  }

  @override
  String get hooksPrivacy =>
      'Hook tidak pernah menerima teks salinan atau teks notifikasi, dan tidak menerima nama saat pratinjau dari perangkat itu nonaktif.';

  @override
  String get copyPath => 'Salin path';

  @override
  String get checkAgain => 'Periksa lagi';

  @override
  String failureTitle(String source) {
    return '$source tidak bisa melakukannya';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret tidak bisa menjangkau $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device tidak terhubung saat ini.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Tidak ada perangkat terpasang bernama $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Beberapa perangkat cocok dengan $device. Tulis lebih banyak dari namanya.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device belum menerima pemberitahuan dari skrip di sini.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device tidak punya tindakan dengan nama itu.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'Tidak ada yang diputar di $device.';
  }

  @override
  String failureLockOff(String device) {
    return '$device tidak mengizinkan ponsel ini menguncinya.';
  }

  @override
  String get failurePaused => 'Ferret dijeda.';

  @override
  String failureBusy(String device) {
    return '$device sedang sibuk. Coba lagi sebentar lagi.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device tidak bisa melakukannya.';
  }

  @override
  String get failureOther => 'Tidak berhasil. Periksa pengaturan tindakannya.';
}
