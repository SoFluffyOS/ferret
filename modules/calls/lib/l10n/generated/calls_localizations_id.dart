// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class CallsLocalizationsId extends CallsLocalizations {
  CallsLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Panggilan';

  @override
  String get back => 'Kembali';

  @override
  String get unknownCaller => 'Penelepon tidak dikenal';

  @override
  String incomingOn(String device) {
    return 'Panggilan masuk di $device';
  }

  @override
  String callingOn(String device) {
    return 'Menelepon dari $device';
  }

  @override
  String onCallOn(String device) {
    return 'Sedang menelepon di $device';
  }

  @override
  String onHoldOn(String device) {
    return 'Ditahan di $device';
  }

  @override
  String get answer => 'Jawab';

  @override
  String get decline => 'Tolak';

  @override
  String get hangUp => 'Tutup telepon';

  @override
  String activityRinging(String caller, String device) {
    return '$caller menelepon $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'Sedang menelepon $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Menelepon $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'Ditahan bersama $caller';
  }

  @override
  String get silence => 'Senyapkan';

  @override
  String get silenced => 'Dering disenyapkan';

  @override
  String audioStays(String device) {
    return 'Untuk saat ini, audio tetap di $device. Bicaralah lewat $device atau headset-nya.';
  }

  @override
  String get outcomeNoCall => 'Panggilan itu sudah berakhir.';

  @override
  String outcomeDisabled(String device) {
    return 'Panggilan nonaktif di $device. Di $device: Ferret → Lainnya → Panggilan.';
  }

  @override
  String outcomePermission(String device) {
    return '$device belum mengizinkannya. Di $device: Ferret → Pengaturan → Ke komputer Anda, lalu izinkan di bawah Panggilan.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'Versi Android di $device tidak mendukung ini.';
  }

  @override
  String get outcomeInvalidNumber => 'Itu tidak tampak seperti nomor telepon.';

  @override
  String outcomeFailed(String device) {
    return '$device tidak bisa melakukannya. Coba langsung di $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device tidak menjawab. Pastikan perangkatnya terhubung.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Panggilan masuk · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Panggilan di $device';
  }

  @override
  String get noticeMissedTitle => 'Panggilan tak terjawab';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Telepon…';

  @override
  String dialerTitle(String device) {
    return 'Telepon dari $device';
  }

  @override
  String get numberLabel => 'Nomor telepon';

  @override
  String get numberHint => 'Ketik nomor yang akan dihubungi';

  @override
  String get call => 'Telepon';

  @override
  String callStarted(String device) {
    return '$device sedang menelepon. Untuk saat ini, audio tetap di $device.';
  }

  @override
  String get dialSection => 'Panggilan baru';

  @override
  String get recentCalls => 'Panggilan terbaru';

  @override
  String get recentEmpty => 'Belum ada panggilan terbaru.';

  @override
  String get recentLoading => 'Memuat panggilan terbaru…';

  @override
  String logUnreachable(String device) {
    return '$device tidak menjawab. Pastikan perangkatnya terhubung.';
  }

  @override
  String logPermission(String device) {
    return '$device tidak mengizinkan Ferret membaca panggilan terbarunya. Di $device: Ferret → Pengaturan → Ke komputer Anda, lalu izinkan Log panggilan di bawah Panggilan.';
  }

  @override
  String logDisabled(String device) {
    return 'Panggilan nonaktif di $device. Di $device: Ferret → Lainnya → Panggilan.';
  }

  @override
  String get retry => 'Coba lagi';

  @override
  String get typeIncoming => 'Masuk';

  @override
  String get typeOutgoing => 'Keluar';

  @override
  String get typeMissed => 'Tak terjawab';

  @override
  String get typeRejected => 'Ditolak';

  @override
  String get privateNumber => 'Nomor pribadi';

  @override
  String get explainer =>
      'Lihat siapa yang menelepon dan jawab dari komputer Anda.';

  @override
  String get explainerDetail =>
      'Android akan meminta izin Telepon, Log panggilan, dan Kontak. Panggilan hanya dikirim ke perangkat Anda sendiri yang dipasangkan. Untuk saat ini, audio tetap di ponsel ini.';

  @override
  String get turnOn => 'Aktifkan';

  @override
  String get turnOff => 'Nonaktifkan';

  @override
  String get setUp => 'Siapkan';

  @override
  String get fix => 'Perbaiki';

  @override
  String get phoneHomePaused =>
      'Panggilan aktif, tetapi Ferret belum bisa melihat panggilan di ponsel ini.';

  @override
  String get permissionOff => 'Ferret belum bisa melihat panggilan';

  @override
  String get permissionStillOff =>
      'Masih nonaktif. Android tidak akan bertanya lagi, jadi izinkan di setelan aplikasi.';

  @override
  String get permissionHowTo =>
      'Izinkan Telepon agar Ferret bisa memberi tahu komputer Anda saat ada panggilan masuk.';

  @override
  String get permissionHowToSettings =>
      'Di setelan aplikasi, buka Izin, lalu Telepon, lalu Izinkan. Lakukan hal yang sama untuk Log panggilan dan Kontak.';

  @override
  String get allow => 'Izinkan akses';

  @override
  String get allowRest => 'Izinkan sisanya';

  @override
  String get openSettings => 'Buka setelan aplikasi';

  @override
  String get openSettingsFailed =>
      'Tidak bisa membuka Setelan. Buka Setelan Android, lalu Aplikasi, lalu Ferret, lalu Izin.';

  @override
  String get ready => 'Komputer Anda melihat panggilan di ponsel ini';

  @override
  String get capNumbers => 'Siapa yang menelepon, dan panggilan terbaru';

  @override
  String get capContacts => 'Nama dan foto';

  @override
  String get capAnswer => 'Jawab, tolak, dan tutup telepon';

  @override
  String get capDial => 'Mulai panggilan dari komputer Anda';

  @override
  String get audioOnPhone =>
      'Untuk saat ini, audio panggilan tetap di ponsel ini.';

  @override
  String get showIncoming => 'Tampilkan panggilan masuk';

  @override
  String get showIncomingDetail =>
      'Notifikasi dengan tombol Jawab dan Tolak saat ponsel Anda berdering.';

  @override
  String get settingsAudio =>
      'Untuk saat ini, audio panggilan tetap di ponsel. Ferret menjawab panggilan; Anda berbicara lewat ponsel atau headset-nya.';

  @override
  String healthNoAnswer(String device) {
    return '$device tidak menjawab';
  }

  @override
  String healthOff(String device) {
    return 'Nonaktif di $device';
  }

  @override
  String get healthNeedsPermission => 'Android menonaktifkan akses Ferret';

  @override
  String healthLimited(String device) {
    return 'Menampilkan panggilan. Jawab di $device';
  }

  @override
  String get healthOk => 'Jawab dan tolak';

  @override
  String get healthChecking => 'Memeriksa…';

  @override
  String healthOffHelp(String device) {
    return 'Di $device: Ferret → Lainnya → Panggilan.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Di $device: buka Ferret dan ketuk Perbaiki.';
  }

  @override
  String get healthLocalOffHelp =>
      'Di ponsel ini: Pengaturan → Ke komputer Anda → Panggilan.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'Di $device: buka Ferret. Panggilan berikutnya akan tampil di sana.';
  }

  @override
  String get settingsNeedsAccess => 'Perlu akses';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Perlu akses di $device';
  }

  @override
  String get healthLocalOff => 'Nonaktif di ponsel ini';

  @override
  String get healthLocalNeedsPermission => 'Android menonaktifkan akses Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'Panggilan terakhir tidak sampai ke $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device melihat panggilan di ponsel ini';
  }

  @override
  String get callBack => 'Telepon balik';
}
