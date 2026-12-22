// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class MirroringLocalizationsId extends MirroringLocalizations {
  MirroringLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Layar';

  @override
  String get showScreen => 'Tampilkan layar';

  @override
  String windowTitle(String device) {
    return '$device — Layar';
  }

  @override
  String inWindowTitle(String device) {
    return 'Layar $device punya jendela sendiri';
  }

  @override
  String get bringToFront => 'Tampilkan di depan';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Lihat layar $device di $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device bertanya setiap kali, kecuali jika terhubung lewat kabel yang sudah Anda izinkan.';
  }

  @override
  String get stop => 'Hentikan';

  @override
  String get cancel => 'Batal';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get back => 'Kembali';

  @override
  String get dismiss => 'Tutup';

  @override
  String get fullScreen => 'Layar penuh';

  @override
  String get exitFullScreen => 'Keluar dari layar penuh';

  @override
  String requestingTitle(String device) {
    return 'Meminta izin $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Jawab di $device';
  }

  @override
  String waitingBody(String device) {
    return 'Di $device, pilih untuk membagikan seluruh layar, lalu Mulai.';
  }

  @override
  String startingTitle(String device) {
    return '$device mengizinkan';
  }

  @override
  String get startingBody => 'Menunggu gambar pertama…';

  @override
  String screenOffTitle(String device) {
    return 'Layar $device mati';
  }

  @override
  String screenOffBody(String device) {
    return 'Bangunkan $device untuk melihatnya lagi.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device menolak';
  }

  @override
  String endDeniedBody(String device) {
    return 'Seseorang mengetuk Batal di $device.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Tidak ada yang menjawab di $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'Pertanyaannya tetap muncul di $device selama satu menit. Bangunkan $device, lalu minta lagi.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device sedang membagikan layarnya';
  }

  @override
  String get endBusyBody =>
      'Ponsel hanya membagikan layarnya ke satu perangkat pada satu waktu. Hentikan yang lain dulu.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device tidak dapat membagikan layarnya';
  }

  @override
  String get endUnsupportedBody =>
      'Menampilkan layar memerlukan ponsel Android dengan Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Berbagi layar nonaktif di $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Di $device: buka Ferret → Pengaturan → Ke komputer Anda dan aktifkan Izinkan komputer saya meminta untuk melihat layar ini. Lalu buka $_temp0 di sana dan pastikan boleh meminta.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device tidak dapat menampilkan pertanyaan';
  }

  @override
  String endCannotAskBody(String device) {
    return 'Di $device: buka Ferret, atau izinkan notifikasinya. Lalu minta lagi.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device perlu Ferret yang lebih baru';
  }

  @override
  String endVersionBody(String device) {
    return 'Perbarui Ferret di $device, lalu coba lagi.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device tidak dapat mengirim gambar yang bisa ditampilkan $_temp0';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Perbarui Ferret di $device dan di $_temp0, lalu coba lagi.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device tidak terhubung';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Di $device: buka Ferret. Apakah satu Wi-Fi dengan $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device tidak menjawab';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'Di $device: buka Ferret. Lalu coba lagi.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Dihentikan di $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Seseorang mengetuk Hentikan di $device.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device berhenti berbagi';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android menghentikan berbagi saat $device terkunci, atau saat seseorang menghentikannya dari bar status. Buka kunci $device, lalu tampilkan lagi.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Koneksi ke $device terputus';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Pastikan $device menyala dan terhubung ke Wi-Fi yang sama dengan $_temp0.';
  }

  @override
  String get endFailedTitle => 'Gambar berhenti';

  @override
  String endFailedBody(String device) {
    return '$device tidak dapat merekam layarnya.';
  }

  @override
  String get endDecoderFailedTitle =>
      'Komputer ini tidak dapat menampilkan gambar';

  @override
  String endDecoderFailedBody(String device) {
    return 'Video dari $device tidak dapat diputar di sini.';
  }

  @override
  String get endDecoderMissingTitle => 'Komputer ini belum bisa memutar video';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Untuk menampilkan $device di sini, instal $package, lalu coba lagi.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Untuk menampilkan $device di sini, Windows memerlukan Media Feature Pack. Windows 11: Pengaturan → Sistem → Fitur opsional → Lihat fitur. Windows 10: Pengaturan → Aplikasi → Aplikasi & fitur → Fitur opsional → Tambahkan fitur. Instal, mulai ulang PC, lalu coba lagi.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds md';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terlewat',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Menampilkan layar $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Membagikan layar ke $device';
  }

  @override
  String sharingBody(String time) {
    return 'Semua yang ada di layar ini terlihat di sana. Sejak $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device ingin melihat layar ini';
  }

  @override
  String get askingBody =>
      'Jawab permintaan dari Android. Jika tidak muncul, ketuk notifikasi dari Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return '$device melihat layar $_temp0 selama $duration pada $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Anda melihat layar $device selama $duration pada $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds dtk',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => 'Ketuk untuk menjawab';

  @override
  String get noticeAskChannel => 'Permintaan berbagi layar';

  @override
  String get noticeSharingBody =>
      'Semua yang ada di layar ini terlihat di sana';

  @override
  String get noticeSharingChannel => 'Berbagi layar';

  @override
  String get settingsAllow =>
      'Izinkan komputer saya meminta untuk melihat layar ini';

  @override
  String get settingsAllowBody =>
      'Android bertanya setiap kali. Tidak ada yang dibagikan sebelum Anda mengizinkan.';

  @override
  String sharingTitleSound(String device) {
    return 'Membagikan layar dan suara ke $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Semua yang ada di layar ini terlihat di sana, beserta suaranya. Sejak $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Semua yang ada di layar ini terlihat di sana, beserta suaranya';

  @override
  String get settingsSendSound => 'Kirim suara juga';

  @override
  String get settingsSendSoundBody =>
      'Komputer yang menampilkan layar ini juga mendengar yang diputar: musik, video, game. Hanya saat layar dibagikan, dan tidak pernah mikrofon. Beberapa aplikasi memblokirnya dan tetap senyap.';

  @override
  String get settingsSendSoundPermission =>
      'Android menyebut izin ini “merekam audio” dan menaruhnya di bawah Mikrofon. Ferret hanya merekam suara yang diputar ponsel.';

  @override
  String get settingsSendSoundDenied =>
      'Android tidak mengizinkannya. Untuk mengubahnya, buka Ferret di setelan aplikasi Android, lalu Izin → Mikrofon.';

  @override
  String get settingsSendSoundUnsupported =>
      'Mengirim suara memerlukan Android 10 atau yang lebih baru.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Tablet ini',
        'other': 'Ponsel ini',
      },
    );
    return '$_temp0 tidak dapat merekam layarnya';
  }

  @override
  String get settingsHistoryTitle => 'Riwayat';

  @override
  String get settingsHistoryEmptyShared => 'Belum ada yang melihat layar ini.';

  @override
  String get clearHistory => 'Hapus riwayat';

  @override
  String get settingsPerDevice =>
      'Agar satu komputer berhenti meminta, buka komputernya dari Beranda.';

  @override
  String get summaryOff => 'Nonaktif';

  @override
  String get summaryAsks => 'Bertanya setiap kali';

  @override
  String get summaryCantCapture => 'Tidak dapat merekam';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Minta untuk melihat layar $_temp0';
  }

  @override
  String get permissionAskOff =>
      'Layar nonaktif untuk semua komputer. Aktifkan di Pengaturan → Ke komputer Anda.';

  @override
  String healthAsks(String device) {
    return 'Bertanya di $device setiap kali';
  }

  @override
  String get healthTryAgainHelp => 'Pilih Tampilkan layar untuk mencoba lagi.';

  @override
  String healthShareOff(String here) {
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
  String get healthShareOffHelp =>
      'Buka Pengaturan → Ke komputer Anda dan aktifkan Izinkan komputer saya meminta untuk melihat layar ini.';

  @override
  String healthShareBlocked(String device) {
    return 'Nonaktif untuk $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Aktifkan Minta untuk melihat layar $_temp0 untuk $device, di bagian bawah halaman ini.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Sedang melihat layar $_temp0';
  }

  @override
  String get healthShareAsks => 'Bertanya setiap kali';

  @override
  String get healthViewing => 'Menampilkan layarnya di sini';

  @override
  String healthTurnedOff(String device) {
    return 'Nonaktif di $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device tidak dapat membagikan layarnya';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device tidak dapat menampilkan pertanyaan';
  }

  @override
  String healthFailed(String device) {
    return '$device tidak dapat merekam layarnya';
  }

  @override
  String get healthDecoderFailed =>
      'Komputer ini tidak dapat menampilkan gambar';

  @override
  String get healthDecoderMissing =>
      'Komputer ini perlu dekoder video terlebih dahulu';

  @override
  String get targetCable => 'Kabel';

  @override
  String get targetWireless => 'Debug nirkabel';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Instal alat platform Android (termasuk adb) di $_temp0. Halaman ini lanjut dengan sendirinya.';
  }

  @override
  String get setupDownloadToolTitle => 'Dapatkan alat bantu Android';

  @override
  String get setupDownloadToolBody =>
      'Ferret mengunduh alat platform Android dari Google, sekitar 16 MB, sekali saja.';

  @override
  String get download => 'Unduh';

  @override
  String get downloading => 'Mengunduh…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Unduhan tidak selesai. Periksa koneksi internet $_temp0, lalu coba lagi.';
  }

  @override
  String get setupStartToolTitle => 'Jalankan alat bantu Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Ferret tidak diizinkan menjalankan adb di $_temp0. Buka Android Studio, atau jalankan adb start-server di Terminal. Halaman ini lanjut dengan sendirinya.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Ferret memerlukan izin Anda di $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan Ferret di bawah Jaringan Lokal dalam pengaturan privasi $_temp0.';
  }

  @override
  String get buttonBack => 'Kembali';

  @override
  String get buttonHome => 'Layar utama';

  @override
  String get buttonRecents => 'Terbaru';

  @override
  String get receiverAirplayTitle => 'Tampilkan layar iPhone dan iPad di sini';

  @override
  String get receiverAirplayBody =>
      'Komputer ini muncul di Pencerminan Layar di Pusat Kontrol iPhone. Anda akan ditanya sebelum apa pun ditampilkan.';

  @override
  String get receiverOtherTitle =>
      'Izinkan perangkat lain mengirim layarnya ke sini';

  @override
  String get receiverOtherBody =>
      'Anda akan ditanya sebelum apa pun ditampilkan.';

  @override
  String allowTitle(String device) {
    return '$device ingin menampilkan layarnya di sini';
  }

  @override
  String get allow => 'Tampilkan';

  @override
  String get dontAllow => 'Jangan izinkan';

  @override
  String get close => 'Tutup';

  @override
  String get showAgain => 'Tampilkan lagi';

  @override
  String get askAgain => 'Minta lagi';

  @override
  String askAgainIn(String time) {
    return 'Anda dapat meminta lagi dalam $time.';
  }

  @override
  String get how => 'Caranya';

  @override
  String get why => 'Mengapa?';

  @override
  String get wake => 'Bangunkan';

  @override
  String get notMine => 'Bukan saya';

  @override
  String get showIt => 'Tampilkan';

  @override
  String startingCableTitle(String device) {
    return 'Menampilkan $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'Tidak ada apa-apa di $device? Buka notifikasi dari Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android bertanya setiap kali. Ferret tidak dapat melewatinya, dan tidak akan melakukannya.';

  @override
  String timeLeft(String time) {
    return 'Sisa $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Menyambungkan ulang ke $device…';
  }

  @override
  String lostTitle(String device) {
    return '$device terputus';
  }

  @override
  String lostBody(String device) {
    return 'Ini berlanjut lagi saat $device kembali.';
  }

  @override
  String lostCableBody(String device) {
    return 'Colokkan $device kembali. Gambar akan berlanjut dengan sendirinya.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Ini mulai dengan sendirinya saat $device terhubung.';
  }

  @override
  String get orDivider => 'atau';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Colokkan $device ke $_temp0';
  }

  @override
  String get plugInBody => 'Anda juga dapat mengklik dan mengetik di dalamnya.';

  @override
  String get buttonRotate => 'Putar';

  @override
  String get buttonKeyboard => 'Keyboard';

  @override
  String get buttonScreenshot => 'Tangkapan layar';

  @override
  String screenshotSaved(String folder) {
    return 'Disimpan di $folder';
  }

  @override
  String get screenshotFailed => 'Tangkapan layar tidak dapat disimpan.';

  @override
  String get showInFinder => 'Tampilkan di Finder';

  @override
  String get showInFolder => 'Tampilkan di folder';

  @override
  String get buttonNotifications => 'Panel notifikasi';

  @override
  String get buttonVolumeUp => 'Besarkan volume';

  @override
  String get buttonVolumeDown => 'Kecilkan volume';

  @override
  String get buttonPower => 'Daya';

  @override
  String get more => 'Lainnya';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'klik kanan';

  @override
  String get keyMiddleClick => 'klik tengah';

  @override
  String get viewOnly => 'Hanya lihat';

  @override
  String viewOnlyBody(String device) {
    return '$device membagikan gambarnya, bukan kontrolnya. Untuk mengklik dan mengetik, colokkan dengan kabel.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'iPhone atau iPad membagikan gambarnya, bukan kontrolnya.';

  @override
  String get controlWithCable => 'Kontrol dengan kabel';

  @override
  String get viewOnlyToast => 'Hanya lihat.';

  @override
  String get keepToolbar => 'Biarkan bilah alat tetap terlihat';

  @override
  String get phoneScreenOff => 'Layar ponsel mati';

  @override
  String get soundTitle => 'Suara';

  @override
  String get soundDetailHere => 'Di sini';

  @override
  String get soundDetailThere => 'Di ponsel';

  @override
  String get soundDetailNone => 'Tidak ada';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Di $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'Di $device';
  }

  @override
  String get soundVolume => 'Volume';

  @override
  String soundMovesNote(String device) {
    return '$device menjadi senyap selama suaranya diputar di sini.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device tetap memutar suara juga: kecilkan volumenya agar hanya terdengar di sini. Aplikasi yang memblokir perekaman, seperti beberapa aplikasi video, tetap senyap.';
  }

  @override
  String soundNextTime(String device) {
    return '$device harus mengizinkan lagi, jadi suara mulai di lain waktu.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device tidak mengirim suaranya. Di ponsel, buka Ferret, lalu Pengaturan → Layar, dan aktifkan Kirim suara juga.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device tidak dapat mengirim suaranya. Itu memerlukan Android 11 atau yang lebih baru, dan layar yang tidak terkunci saat gambar dimulai.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device tidak dapat mengirim suaranya. Itu memerlukan Android 10 atau yang lebih baru dan Ferret terbaru di dalamnya.';
  }

  @override
  String soundFailed(String device) {
    return '$device tidak dapat merekam suaranya. Hentikan, lalu tampilkan layar lagi.';
  }

  @override
  String get soundNoOutput =>
      'Komputer ini tidak dapat memutar suara. Periksa output suaranya.';

  @override
  String get soundAirplay =>
      'Suara lewat AirPlay belum tersedia. Suara tetap di iPhone.';

  @override
  String get soundWaiting => 'Menunggu suara…';

  @override
  String get qualityGood => 'Baik';

  @override
  String get qualitySlow => 'Lambat';

  @override
  String get qualityPoor => 'Buruk';

  @override
  String get pictureTitle => 'Gambar';

  @override
  String pictureTooltip(String quality) {
    return 'Gambar: $quality';
  }

  @override
  String get presetAuto => 'Otomatis';

  @override
  String get presetAutoBody => 'Ferret menyesuaikan';

  @override
  String get presetSharp => 'Tajam';

  @override
  String get presetSharpBody => 'Ukuran penuh';

  @override
  String get presetFast => 'Cepat';

  @override
  String get presetFastBody => 'Lebih kecil, mulus';

  @override
  String get presetRestarts => 'Mengubahnya akan memulai ulang gambar.';

  @override
  String presetNextTime(String device) {
    return '$device harus mengizinkan lagi untuk perubahan, jadi berlaku di lain waktu.';
  }

  @override
  String get presetAirplay => 'iPhone yang menentukan kualitasnya.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Gambar dasar di $_temp0 untuk saat ini (sekitar 10 per detik).';
  }

  @override
  String get details => 'Detail';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Kabel';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Menampilkan lewat kabel sebagai gantinya.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Lewat kabel, $device tidak bertanya setiap kali. Lakukan ini hanya dengan ponsel Anda sendiri.';
  }

  @override
  String noticeSlow(String device) {
    return 'Koneksi ke $device lambat.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Koneksi ke $device lambat. Dekatkan ke Wi-Fi, atau colokkan dengan kabel.';
  }

  @override
  String get useFast => 'Pakai Cepat';

  @override
  String get textFieldHint => 'Ketik atau tempel, lalu tekan Enter';

  @override
  String get send => 'Kirim';

  @override
  String replaceTitle(String current, String next) {
    return 'Berhenti menampilkan $current dan tampilkan $next?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Tampilkan $device';
  }

  @override
  String leaveTitle(String device) {
    return 'Berhenti menampilkan $device?';
  }

  @override
  String get leaveBody =>
      'Meninggalkan halaman ini menghentikan berbagi di kedua perangkat.';

  @override
  String get keepShowing => 'Tetap tampilkan';

  @override
  String setupTitle(String device) {
    return 'Tampilkan $device dengan kabel';
  }

  @override
  String get setupSubtitle => 'Tidak perlu aplikasi di ponsel.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Colokkan ponsel ke $_temp0';
  }

  @override
  String get stepDebugging => 'Aktifkan debug USB';

  @override
  String get stepDebuggingOn => 'Di ponsel:';

  @override
  String get stepDebugging1 => 'Setelan → Tentang ponsel';

  @override
  String get stepDebugging2 => 'Ketuk Nomor build 7 kali';

  @override
  String get stepDebugging3 => 'Setelan → Sistem → Opsi developer → Debug USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, lainnya';

  @override
  String get brandsBody =>
      'Samsung: Nomor build ada di Tentang ponsel → Informasi perangkat lunak.\nXiaomi: ketuk versi OS, bukan Nomor build, dan aktifkan juga Debug USB (Pengaturan keamanan), atau klik tidak akan berfungsi.\nPonsel lain: cari Nomor build di Setelannya.';

  @override
  String get stepAllow => 'Ketuk Izinkan di ponsel';

  @override
  String stepAllowNamed(String device) {
    return 'Di $device: ketuk Izinkan. Centang Selalu izinkan dari komputer ini.';
  }

  @override
  String get setupWaiting => 'Menunggu ponsel…';

  @override
  String get setupCables =>
      'Banyak kabel hanya untuk mengisi daya. Coba kabel lain.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Setelah diizinkan, $_temp0 dapat melihat dan mengontrol ponsel tanpa bertanya. Lakukan ini hanya dengan ponsel Anda sendiri.';
  }

  @override
  String get setupUnsupported =>
      'Komputer ini tidak dapat menampilkan ponsel lewat kabel.';

  @override
  String airplayOn(String device) {
    return 'Di $device:';
  }

  @override
  String get airplayStep1 =>
      'Buka Pusat Kontrol (gesek ke bawah dari kanan atas)';

  @override
  String get airplayStep2 => 'Ketuk Pencerminan Layar';

  @override
  String airplayStep3(String computer) {
    return 'Pilih “$computer”';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Mendengarkan… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Hanya lihat. Tanpa suara. Beta: pembaruan iOS dapat merusaknya.';

  @override
  String get airplayMacTitle => 'Mac sudah bisa melakukannya';

  @override
  String airplayMacBody(String device) {
    return 'Di $device, pilih Mac ini di Pencerminan Layar, atau pakai Pencerminan iPhone.';
  }

  @override
  String get useFerretAnyway => 'Tetap pakai Ferret';

  @override
  String airplayConnecting(String device) {
    return '$device sedang terhubung';
  }

  @override
  String get airplayConnectingBody =>
      'Nama itu adalah nama yang dipakai perangkat tersebut. Izinkan hanya jika itu milik Anda.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak ada yang memilih $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret mendengarkan selama dua menit, lalu berhenti.';

  @override
  String get listenAgain => 'Dengarkan lagi';

  @override
  String viewingDetail(String time, String way) {
    return 'Sejak $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Meminta izin $device…';
  }

  @override
  String get lookForCableTitle => 'Cari ponsel di kabel';

  @override
  String get lookForCableBody =>
      'Menampilkan ponsel Android mana pun yang tercolok dengan debug USB aktif.';

  @override
  String get summaryCable => 'Mencari kabel';

  @override
  String sharingReconnecting(String device) {
    return '$device terputus. Tunggu sebentar sampai kembali.';
  }

  @override
  String get endStoppedHereTitle => 'Dihentikan';

  @override
  String endStoppedHereBody(String device) {
    return '$device tidak lagi membagikan layarnya.';
  }

  @override
  String get allowNoticeBody => 'Izinkan hanya jika itu milik Anda.';

  @override
  String get controlAsk => 'Kontrol';

  @override
  String get controlAsking => 'Meminta…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Di $device, ketuk Sekali atau Selalu agar $_temp0 dapat mengklik dan mengetik di sana.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Sekarang Anda dapat mengklik dan mengetik di $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device menolak kontrol. Anda masih dapat menonton.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Tidak ada yang menjawab di $device. Klik Kontrol untuk meminta lagi.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device menghentikan kontrol. Anda masih dapat menonton.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Untuk mengklik dan mengetik lewat Wi-Fi, aktifkan kontrol Ferret di $device: buka Ferret di sana, lalu Pengaturan → Ke komputer Anda.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Izinkan $computer mengontrol $phone saat menampilkan layarnya?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Izinkan $computer mengontrol $phone?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Selama menampilkan layar ini, $computer dapat mengetuk, menggesek, dan mengetik di sini, sampai Anda menghentikannya.';
  }

  @override
  String get controlAlways => 'Selalu';

  @override
  String get controlOnce => 'Sekali';

  @override
  String get controlNo => 'Tidak';

  @override
  String controlledTitle(String computer) {
    return 'Sedang dikontrol oleh $computer';
  }

  @override
  String get controlledBody =>
      'Dapat mengetuk dan mengetik di sini selama menampilkan layar ini.';

  @override
  String get controlStop => 'Hentikan kontrol';

  @override
  String get controlStopSharing => 'Hentikan berbagi';

  @override
  String get noticeControlChannel => 'Kontrol dari komputer';

  @override
  String get settingsControlTitle => 'Kontrol dari komputer';

  @override
  String get settingsControlPowerUps =>
      'Komputer yang menampilkan layar ini dapat mengetuk dan mengetik di sini, lewat Kemampuan tambahan. Komputer itu akan bertanya dulu.';

  @override
  String get settingsControlService =>
      'Kontrol Ferret aktif. Komputer yang menampilkan layar ini dapat mengetuk dan mengetik di sini setelah bertanya kepada Anda.';

  @override
  String get settingsControlOff =>
      'Agar komputer yang menampilkan layar ini dapat mengetuk dan mengetik di sini, aktifkan kontrol Ferret di setelan Aksesibilitas Android.';

  @override
  String get settingsControlTurnOn => 'Aktifkan kontrol Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Aktifkan kontrol…';

  @override
  String get settingsControlOpen => 'Setelan Aksesibilitas';

  @override
  String get settingsControlOpenShort => 'Buka setelan';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komputer mengontrol',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return '$_temp0 $_temp1 tanpa bertanya.';
  }

  @override
  String get settingsControlAskAgain => 'Tanya setiap kali';

  @override
  String get controlDisclosureTitle => 'Aktifkan kontrol Ferret?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Kontrol Ferret adalah layanan aksesibilitas Android. Dengannya, komputer yang Anda pasangkan dapat mengetuk, menggesek, menekan Kembali dan Layar utama, serta mengetik di $_temp0.\n\nIni hanya bekerja saat Anda menampilkan layar ini ke komputer tersebut dan sudah mengizinkan kontrol. Sebuah notifikasi menyatakannya sepanjang waktu, dengan tombol Hentikan.\n\nUntuk mengetik, layanan ini membaca kolom teks yang Anda ketik. Tidak membaca hal lain, tidak menyimpan apa pun, dan tidak mengirim apa pun ke mana pun.';
  }

  @override
  String get controlDisclosureSteps =>
      'Selanjutnya, di Aksesibilitas, ketuk Kontrol Ferret dan aktifkan.';

  @override
  String get controlDisclosureOpen => 'Buka setelan';

  @override
  String get notNow => 'Nanti saja';

  @override
  String useCamera(String device) {
    return 'Pakai kamera $device';
  }

  @override
  String get useCameraShort => 'Pakai kamera';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Kamera';
  }

  @override
  String get cameraSavePicture => 'Simpan gambar';

  @override
  String get cameraSwitch => 'Ganti kamera';

  @override
  String get cameraUseAgain => 'Pakai lagi';

  @override
  String get cameraPictureNote =>
      '720p pada 30 frame per detik, seperti webcam.';

  @override
  String cameraWaitingBody(String device) {
    return 'Di $device, ketuk Sekali atau Selalu untuk menyalakan kameranya.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Tidak ada apa-apa di $device? Buka Ferret di sana.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Seseorang mengetuk Tidak di $device.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device sedang sibuk';
  }

  @override
  String get cameraBusyBody =>
      'Layar atau kameranya sudah dipakai oleh suatu perangkat. Hentikan yang itu dulu.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device tidak dapat membagikan kameranya';
  }

  @override
  String get cameraUnsupportedBody =>
      'Memakai kamera ponsel memerlukan ponsel Android dengan Ferret terbaru.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'Kamera nonaktif di $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Di $device: buka Ferret → Pengaturan → Ke komputer Anda dan aktifkan Izinkan komputer saya meminta untuk memakai kamera ini. Lalu buka $_temp0 di sana dan pastikan boleh meminta.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device tidak dapat menyalakan kameranya';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'Di $device: buka Ferret dan izinkan kamera. Lalu minta lagi.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'Kamera $device mati.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device mematikan kameranya';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android menutup kamera, atau aplikasi lain mengambilnya. Pakai lagi saat $device siap.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device tidak dapat memulai kameranya.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Memakai kamera $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Anda memakai kamera $device selama $duration pada $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return '$device memakai kamera $_temp0 selama $duration pada $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Berhenti memakai kamera $device?';
  }

  @override
  String get cameraLeaveBody => 'Meninggalkan halaman ini mematikan kamera.';

  @override
  String get cameraKeep => 'Biarkan menyala';

  @override
  String cameraAskTitle(String computer) {
    return '$computer ingin memakai kamera Anda';
  }

  @override
  String get cameraAskBody =>
      'Komputer itu akan melihat lewat kamera dan mendengar lewat mikrofon, sampai Anda menghentikannya.';

  @override
  String cameraOnTitle(String computer) {
    return 'Kamera menyala untuk $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Komputer itu melihat dan mendengar lewat $_temp0. Sejak $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Komputer itu melihat lewat kamera $_temp0. Mikrofon mati. Sejak $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Komputer itu melihat dan mendengar lewat $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Komputer itu melihat lewat kamera $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Kamera untuk komputer';

  @override
  String get settingsCameraTitle => 'Kamera untuk komputer';

  @override
  String get settingsCameraAllow =>
      'Izinkan komputer saya meminta untuk memakai kamera ini';

  @override
  String get settingsCameraAllowBody =>
      'Anda menjawab Sekali, Selalu, atau Tidak. Notifikasi dengan tombol Hentikan tetap tampil selama kamera menyala.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komputer memakai kamera ini tanpa bertanya.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Minta untuk memakai kamera $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'Kamera nonaktif untuk semua komputer. Aktifkan di Pengaturan → Ke komputer Anda.';

  @override
  String get cameraTitle => 'Kamera';

  @override
  String displayUse(String device) {
    return 'Pakai $device sebagai layar';
  }

  @override
  String displayStopUsing(String device) {
    return 'Berhenti memakai $device sebagai layar';
  }

  @override
  String get displayUseShort => 'Pakai sebagai layar';

  @override
  String get displayStopShort => 'Hentikan layar';

  @override
  String displayAskingTitle(String device) {
    return 'Meminta $device menjadi layar…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Seseorang di $device harus mengizinkan di sana.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Membuat layar untuk $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device adalah layar untuk $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Sejak $time · Atur di Pengaturan Sistem → Layar';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device menolak menjadi layar',
        'timedOut': 'Tidak ada yang menjawab di $device',
        'busy': '$device sudah menjadi layar komputer lain',
        'unsupported':
            '$device belum dapat menjadi layar. Perbarui Ferret di sana.',
        'notConnected': '$device tidak terhubung',
        'noAnswer': '$device tidak menjawab',
        'cannotExtend': 'Mac ini tidak dapat membuat layar tambahan. Perlu macOS 12.3 atau yang lebih baru.',
        'needsScreenRecording':
            'Izinkan Ferret di Rekam Layar untuk memakai $device sebagai layar',
        'stoppedHere': 'Berhenti memakai $device sebagai layar',
        'stoppedThere': '$device berhenti menjadi layar',
        'lostConnection': '$device terputus, jadi layarnya hilang',
        'systemEnded': 'macOS mengakhiri layar di $device',
        'other': 'Layar di $device berhenti berfungsi',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Pengaturan Sistem → Privasi & Keamanan → Rekam Layar. Aktifkan Ferret, lalu keluar dan buka lagi. Sakelar berwarna abu-abu? Di Mac kantor, tim IT Anda yang menentukan.';

  @override
  String get displayOpenSettings => 'Buka Pengaturan';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'android': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$device ingin memakai $_temp0 sebagai layar';
  }

  @override
  String get displayAllowBody =>
      'Mouse dan keyboard Anda akan berfungsi di desktop-nya. Izinkan hanya jika itu milik Anda.';

  @override
  String get displayAllow => 'Izinkan';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'android': 'Ponsel ini',
        'tablet': 'Tablet ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 adalah layar $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Sejak $time · Esc keluar dari layar penuh';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Layar';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Menghubungkan ke $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device sedang membuat layar seukuran layar ini.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Layar $device';
  }

  @override
  String get displayEscHint => 'Esc keluar dari layar penuh';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'android': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device berhenti memakai $_temp0 sebagai layar',
        'stoppedHere': 'Berhenti menjadi layar $device',
        'lostConnection': '$device terputus',
        'noAnswer': '$device tidak mengirim layarnya',
        'denied': '$device menarik kembali tawarannya',
        'other': 'Layar $device berhenti berfungsi',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device belum dapat menerima klik Anda: izinkan Ferret di Aksesibilitas di sana.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Jari Anda akan berfungsi sebagai mouse-nya. Izinkan hanya jika itu milik Anda.';

  @override
  String displayShowingSince(String time) {
    return 'Sejak $time';
  }

  @override
  String get displayTouchHint =>
      'Ketuk untuk klik · Tahan untuk klik kanan · Dua jari untuk menggulir';

  @override
  String displayHandleLabel(String device) {
    return 'Tampilkan bar untuk layar $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'Berhenti menjadi layar $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'Jendelanya di layar ini kembali ke $device.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Berfungsi di pengujian kami, tetapi belum di cukup banyak perangkat nyata';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Tablet ini',
        'other': 'Ponsel ini',
      },
    );
    return '$_temp0 adalah layar $device';
  }

  @override
  String get displayingBody =>
      'Ketuk untuk melihatnya lagi. Berhenti sendiri setelah 10 menit di latar belakang.';

  @override
  String get desktop => 'Desktop';

  @override
  String get openAppShort => 'Buka aplikasi';

  @override
  String openAppOn(String device) {
    return 'Buka salah satu aplikasi $device di jendela';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Desktop';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key keluar dari layar penuh';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Cari aplikasi $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Terbuka di $device';
  }

  @override
  String get appKeepOnTop => 'Tetap di atas';

  @override
  String appMoveToPhone(String device) {
    return 'Pindahkan ke $device';
  }

  @override
  String get appOpenOwnWindow => 'Buka di jendelanya sendiri';

  @override
  String get appMoveToDesktop => 'Pindahkan ke Desktop';

  @override
  String get desktopFavourites => 'Favorit';

  @override
  String get desktopRecent => 'Terbaru';

  @override
  String get desktopAllApps => 'Semua aplikasi';

  @override
  String desktopNoResults(String query) {
    return 'Tidak ada aplikasi yang cocok dengan “$query”';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Pengaturan';

  @override
  String get desktopSettingsApp => 'Pengaturan Desktop';

  @override
  String get desktopWallpaperTracks => 'Jejak';

  @override
  String get desktopWallpaperPaws => 'Tapak';

  @override
  String get desktopWallpaperRelay => 'Relai';

  @override
  String get desktopWallpaperOled => 'Hitam (OLED)';

  @override
  String get desktopPhoneApps => 'Aplikasi ponsel';

  @override
  String get desktopAppSize => 'Ukuran aplikasi';

  @override
  String get desktopAppSizeKeywords =>
      'skala zoom lebih besar lebih kecil teks';

  @override
  String get desktopAppSizeNote =>
      'Aplikasi yang Anda buka mulai sekarang memakai ukuran baru.';

  @override
  String get desktopPictures => 'Gambar';

  @override
  String get desktopAddFavourite => 'Tambahkan ke favorit';

  @override
  String get desktopRemoveFavourite => 'Hapus dari favorit';

  @override
  String desktopLoading(String device) {
    return 'Mencari aplikasi $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Hubungkan $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Desktop membuka aplikasi ponsel lewat adb: kabel USB dengan debugging USB, atau debugging nirkabel di Wi-Fi yang sama.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Desktop memerlukan Android 10 atau yang lebih baru';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device memakai Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Tidak ada aplikasi';

  @override
  String desktopNoAppsBody(String device) {
    return 'Buka kunci $device lalu coba lagi.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device tidak bisa mengirim lebih banyak aplikasi sekaligus';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Tutup salah satu jendelanya untuk membuka $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app kembali di $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret tidak bisa menampilkannya di depan. Buka dari aplikasi terbaru di ponsel.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Aplikasi $device ada di Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Klik salah satu untuk membukanya di jendela, atau tekan $keys untuk mencari semuanya.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Klik salah satu untuk membukanya di jendela, atau cari semuanya dengan kaca pembesar.';

  @override
  String appOpening(String app) {
    return 'Membuka $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'Memindahkan $app dari $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app tetap di $device';
  }

  @override
  String get appStayedBody =>
      'Beberapa aplikasi hanya terbuka di layar ponsel itu sendiri. Dalam layar terpisah? Keluar lalu coba lagi.';

  @override
  String appLockedTitle(String device) {
    return 'Buka kunci $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app terbuka di sini begitu kuncinya dibuka.';
  }

  @override
  String get endPhoneLockedBody => 'Buka kuncinya, lalu coba lagi.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device tidak bisa mengirim $app';
  }

  @override
  String get appFailedBody => 'Coba lagi, atau mulai ulang ponsel.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device tidak terhubung lagi';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Hubungkan lagi, lalu buka $app lagi.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Tidak bisa melihat aplikasi $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Lepas untuk mengirim ke $device';
  }

  @override
  String get dropHoverAdb =>
      'Aplikasi (.apk) akan diinstal. File lain masuk ke Unduhan.';

  @override
  String get dropHoverFerret =>
      'File masuk ke tempat Ferret menyimpan yang diterimanya. Untuk menginstal aplikasi, colokkan kabel atau aktifkan Debug nirkabel.';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Menyalin $file ke $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menyalin $count file ke $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Mengirim $file ke $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengirim $count file ke $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Menyalin $app ke $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Menginstal $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Menginstal $app, $index dari $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Menginstal $app… Periksa $device, mungkin ada pertanyaan untuk Anda.';
  }

  @override
  String appInstalled(String app) {
    return '$app terinstal.';
  }

  @override
  String appUpdated(String app) {
    return '$app diperbarui.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi terinstal.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed aplikasi terinstal',
    );
    return '$_temp0, $failed gagal.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device punya $app versi lebih baru. Datanya mungkin tidak berfungsi dengan versi lama ini.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device tetap memakai $app versi lebih baru. Android hanya mengizinkan versi uji kembali ke versi lama.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app di $device berasal dari pihak lain. Copot dulu di sana untuk menginstal yang ini. Itu menghapus datanya, jadi cadangkan dulu.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Ruang di $device tidak cukup untuk $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app tidak dibuat untuk $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app memerlukan Android yang lebih baru.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device memblokir instalasi dari komputer.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Tidak dapat menginstal $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'Kata Android: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file ada di Unduhan di $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ada di Unduhan di $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret belum bisa menginstal file .$extension. File ini ada di Unduhan di $device.';
  }

  @override
  String get foldersNotYet => 'Folder belum bisa dikirim.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Tidak dapat mengirim $file ke $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tidak dapat mengirim $count file ke $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file ada di $device. Untuk menginstalnya dari sini, colokkan kabel atau aktifkan Debug nirkabel.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file terkirim ke $device.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file terkirim ke $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Coba saja';

  @override
  String get openApp => 'Buka';

  @override
  String get showDetails => 'Detail';

  @override
  String get showFailed => 'Lihat';

  @override
  String get sendFile => 'Kirim file…';

  @override
  String closeAppTitle(String app) {
    return 'Tutup $app?';
  }

  @override
  String closeAppBody(String device) {
    return 'Aplikasi juga ditutup di $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Tutup $app';
  }

  @override
  String get dontAskAgain => 'Jangan tanya lagi';

  @override
  String get forceStop => 'Paksa berhenti';

  @override
  String forceStopTitle(String app) {
    return 'Paksa hentikan $app?';
  }

  @override
  String forceStopBody(String device) {
    return 'Semua yang dilakukannya di $device berhenti, bahkan di latar belakang. Yang belum disimpan bisa hilang.';
  }

  @override
  String get desktopAskBeforeClosing => 'Tanya sebelum menutup aplikasi';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'tutup keluar hentikan konfirmasi jendela';

  @override
  String get desktopOpenInWindow => 'Buka di jendela';
}
