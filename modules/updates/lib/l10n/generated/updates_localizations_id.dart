// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class UpdatesLocalizationsId extends UpdatesLocalizations {
  UpdatesLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Pembaruan';

  @override
  String get checkSwitch => 'Periksa pembaruan';

  @override
  String get checkSwitchBody =>
      'Sehari sekali, Ferret menanyakan versi terbarunya ke GitHub. Tidak ada data tentang Anda atau perangkat Anda yang dikirim.';

  @override
  String get betaSwitch => 'Sertakan versi beta';

  @override
  String get betaSwitchBody =>
      'Coba yang berikutnya lebih dulu dari semua orang. Versi beta mungkin masih kasar.';

  @override
  String get checkNow => 'Periksa sekarang';

  @override
  String get checkNowTooltip =>
      'Tanyakan versi terbaru Ferret ke GitHub sekarang';

  @override
  String get checking => 'Memeriksa…';

  @override
  String upToDate(String version) {
    return 'Ferret $version adalah versi terbaru.';
  }

  @override
  String get checkFailed =>
      'Tidak bisa menjangkau GitHub. Coba lagi nanti. Di jaringan kantor, proxy atau firewall mungkin memblokirnya.';

  @override
  String statusOff(String version) {
    return 'Ferret tidak memeriksa pembaruan. Anda memakai $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version siap';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version telah rilis';
  }

  @override
  String youHave(String version) {
    return 'Anda memakai $version';
  }

  @override
  String get packageManager =>
      'Perbarui dengan package manager atau pusat perangkat lunak Anda.';

  @override
  String get manualInstall => 'Unduh dari situs web untuk menginstalnya.';

  @override
  String get install => 'Instal';

  @override
  String installTooltip(String version) {
    return 'Unduh, periksa, dan instal Ferret $version, lalu mulai ulang';
  }

  @override
  String get whatsNew => 'Yang baru';

  @override
  String whatsNewTitle(String version) {
    return 'Yang baru di Ferret $version';
  }

  @override
  String get noNotes => 'Versi ini tidak disertai catatan.';

  @override
  String get later => 'Nanti';

  @override
  String get close => 'Tutup';

  @override
  String get downloadPage => 'Halaman unduhan';

  @override
  String get downloadPageTooltip =>
      'Buka halaman unduhan Ferret di browser Anda';

  @override
  String downloading(int percent) {
    return 'Mengunduh… $percent%';
  }

  @override
  String get downloadingNoSize => 'Mengunduh…';

  @override
  String get verifying => 'Memeriksa unduhan…';

  @override
  String get installing => 'Menginstal…';

  @override
  String get restarting => 'Ferret akan dimulai ulang sebentar lagi.';

  @override
  String get cancel => 'Batal';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get notInstalled => 'Pembaruan tidak terinstal';

  @override
  String get downloadFailed =>
      'Unduhan tidak selesai. Periksa koneksi Anda dan coba lagi.';

  @override
  String get noFile => 'Rilis ini belum punya file untuk sistem ini.';

  @override
  String get checksumMissing =>
      'Rilis ini tidak mencantumkan checksum untuk file tersebut, jadi Ferret tidak bisa memeriksanya. Tidak ada yang diinstal.';

  @override
  String get checksumMismatch =>
      'Unduhan tidak cocok dengan checksum di GitHub, jadi mungkin rusak atau diubah. Tidak ada yang diinstal.';

  @override
  String get notSigned =>
      'Unduhan tidak ditandatangani dengan benar. Tidak ada yang diinstal.';

  @override
  String get wrongPublisher =>
      'Unduhan tidak ditandatangani oleh pengembang Ferret. Tidak ada yang diinstal.';

  @override
  String get notNotarized =>
      'Apple belum memeriksa unduhan ini (belum dinotarisasi). Tidak ada yang diinstal.';

  @override
  String get unsignedHere =>
      'Salinan Ferret ini tidak ditandatangani, jadi tidak bisa mengetahui siapa pembuat pembaruannya. Instal dari halaman unduhan.';

  @override
  String get installFailed =>
      'Ferret tidak bisa menginstal pembaruan. Instal dari halaman unduhan.';

  @override
  String get permissionTitle => 'Izinkan Ferret menginstal pembaruannya';

  @override
  String get permissionBody =>
      'Android bertanya sekali. Ferret hanya menginstal pembaruannya sendiri, yang diperiksa lebih dulu.';

  @override
  String get openSettings => 'Buka pengaturan';

  @override
  String get openSettingsTooltip =>
      'Buka sakelar Instal aplikasi tidak dikenal untuk Ferret di Android';

  @override
  String get confirmOnPhone => 'Konfirmasi pembaruan di perintah Android.';

  @override
  String get showPrompt => 'Tampilkan perintah';

  @override
  String get showPromptTooltip => 'Tampilkan lagi perintah instal Android';

  @override
  String get dragTitle => 'Seret Ferret ke Aplikasi';

  @override
  String get dragBody =>
      'Ferret tidak bisa menggantikan dirinya sendiri di folder itu tanpa administrator, jadi pembaruan yang sudah diperiksa dibuka di Finder.';

  @override
  String get openPlayStore => 'Buka Play Store';

  @override
  String get openPlayStoreTooltip => 'Perbarui Ferret di Play Store';

  @override
  String get playStoreInstall =>
      'Perbarui dari Google Play. Mungkin perlu sehari sampai muncul di sana.';
}
