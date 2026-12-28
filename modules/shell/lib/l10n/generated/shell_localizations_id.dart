// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class ShellLocalizationsId extends ShellLocalizations {
  ShellLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Perangkat Anda';

  @override
  String get homeNearby => 'Di sekitar';

  @override
  String get homePairDevice => 'Tambahkan perangkat';

  @override
  String get deviceConnected => 'Terhubung';

  @override
  String get deviceOffline => 'Tidak terhubung';

  @override
  String get deviceReconnecting => 'Menyambungkan ulang…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Terhubung · sinyal lemah';

  @override
  String get deviceNeedsAttention => 'Terhubung, perlu perhatian';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Nonaktif';

  @override
  String get spokenWarning => 'Perlu perhatian';

  @override
  String get spokenProblem => 'Masalah';

  @override
  String get spokenChecking => 'Memeriksa';

  @override
  String get deviceConnectsWhenOpen => 'Terhubung saat Ferret dibuka di sana';

  @override
  String get pairTitle => 'Tambahkan perangkat';

  @override
  String get pairShowCode => 'Pasangkan dengan kode QR';

  @override
  String get pairShowCodeShort => 'Pakai kode QR';

  @override
  String get pairEnterCode => 'Cara lain';

  @override
  String get pairIphoneBody =>
      'Komputer Anda muncul di Di sekitar selama Ferret terbuka di keduanya. Tidak ada? Di komputer, buka Ferret, klik +, lalu Pasangkan dengan kode QR. Pindai di sini, atau dengan aplikasi Kamera.';

  @override
  String get pairShowCodeBody =>
      'Di ponsel, buka Ferret dan ketuk +, lalu Pasangkan dengan kode QR.';

  @override
  String get pairCopyLink => 'Salin tautan';

  @override
  String get pairLinkCopied => 'Tersalin';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
    );
    return 'Kedaluwarsa dalam $_temp0';
  }

  @override
  String get pairNewCode => 'Kode baru';

  @override
  String get pairLinkLabel => 'Tempel tautan';

  @override
  String get pairLinkHint => 'Tempel tautan ferret://pair';

  @override
  String get pairLinkInvalid => 'Itu bukan tautan pemasangan Ferret.';

  @override
  String get pairAddressLabel => 'Alamat perangkat lainnya';

  @override
  String get pairAddressHint => 'mis. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Pastikan perangkat Anda yang lain menampilkan kode ini, lalu ketuk Pasangkan di sana.';

  @override
  String get pairWaiting => 'Menunggu perangkat Anda yang lain…';

  @override
  String pairSuccess(String device) {
    return 'Terpasang dengan $device';
  }

  @override
  String get pairFailedUnreachable =>
      'Tidak dapat menjangkau perangkat itu. Hubungkan keduanya ke Wi-Fi yang sama, lalu coba lagi.';

  @override
  String get pairFailedUnreachableIphone =>
      'Tidak dapat menjangkau komputer itu. Pastikan keduanya di Wi-Fi yang sama, dan Ferret boleh memakai jaringan lokal di Pengaturan.';

  @override
  String get pairFailedRejected =>
      'Perangkat Anda yang lain menjawab nanti saja.';

  @override
  String get pairFailedExpired =>
      'Kode itu sudah kedaluwarsa. Klik Kode baru di komputer, lalu pindai lagi.';

  @override
  String get pairFailedBadProof =>
      'Kodenya tidak cocok, jadi tidak ada yang dipasangkan. Coba sekali lagi, dekat dengan perangkat lainnya.';

  @override
  String get pairFailedWrongDevice =>
      'Perangkat lain yang menjawab. Pemasangan dihentikan demi keamanan Anda.';

  @override
  String get pairFailedTimedOut => 'Perangkat Anda yang lain tidak menjawab.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name memakai Ferret yang lebih baru. Perbarui Ferret di sini, lalu pindai lagi.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name perlu Ferret yang lebih baru. Perbarui di sana, lalu tampilkan kodenya lagi.';
  }

  @override
  String get pairFailedProtocol =>
      'Pemasangan berhenti sebelum selesai. Coba lagi.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Kode: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Pasangkan dengan $device?';
  }

  @override
  String promptBody(String device) {
    return 'Pasangkan hanya jika $device menampilkan kode yang sama.';
  }

  @override
  String get promptAccept => 'Pasangkan';

  @override
  String get promptReject => 'Nanti saja';

  @override
  String deviceIdLine(String id) {
    return 'ID perangkat $id';
  }

  @override
  String get deviceActions => 'Tindakan';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsThisDevice => 'Perangkat ini';

  @override
  String get settingsPrivacy => 'Privasi';

  @override
  String get settingsPrivacyBody =>
      'Yang Anda bagikan hanya sampai ke perangkat yang Anda pasangkan, langsung di jaringan Anda, terenkripsi ujung ke ujung. Tanpa akun, tanpa cloud, tanpa telemetri.';

  @override
  String get settingsQuit => 'Keluar dari Ferret';

  @override
  String get settingsClose => 'Tutup Ferret';

  @override
  String get settingsCloseTip =>
      'Menutup layar ini. Ferret tetap berjalan di latar belakang, jadi perangkat Anda tetap terhubung.';

  @override
  String get back => 'Kembali';

  @override
  String get cancel => 'Batal';

  @override
  String get menuOpen => 'Buka Ferret';

  @override
  String get menuOpenWindow => 'Buka Jendela Ferret';

  @override
  String get homeOpenWindow => 'Buka jendela Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Selalu tampilkan di Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Jika nonaktif, Ferret ada di Dock hanya saat jendelanya terbuka.';

  @override
  String get menuPair => 'Tambahkan Perangkat…';

  @override
  String get menuSettings => 'Pengaturan…';

  @override
  String get menuQuit => 'Keluar dari Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Terhubung ke $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perangkat terhubung',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Tidak ada perangkat terhubung';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Mengirim ke $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Menerima dari $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Mengirim';

  @override
  String get menubarTipReceiving => 'Ferret · Menerima';

  @override
  String get menubarTipDone => 'Ferret · Selesai';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device ingin dipasangkan';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device ingin mengirim sesuatu kepada Anda';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count permintaan menunggu Anda',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Dijeda';

  @override
  String get welcomeTitle => 'Perangkat Anda, bekerja bersama';

  @override
  String get welcomePrivacy =>
      'Tanpa akun. Tanpa cloud. Tetap di jaringan Anda.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Terakhir terlihat baru saja';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
    );
    return 'Terakhir terlihat $_temp0 lalu';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
    );
    return 'Terakhir terlihat $_temp0 lalu';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari',
    );
    return 'Terakhir terlihat $_temp0 lalu';
  }

  @override
  String get resume => 'Lanjutkan';

  @override
  String get pause => 'Jeda';

  @override
  String get pauseOneHour => 'Jeda sinkronisasi selama 1 jam';

  @override
  String get pauseUntilTomorrow => 'Jeda sinkronisasi sampai besok';

  @override
  String get pauseUntilResume => 'Jeda sinkronisasi sampai saya lanjutkan';

  @override
  String get doctorTitle => 'Perbaiki koneksi';

  @override
  String doctorIntro(String device) {
    return 'Memeriksa mengapa $device tidak terhubung.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini terhubung ke Wi-Fi atau kabel',
        'windows': 'PC ini terhubung ke Wi-Fi atau kabel',
        'phone': 'Ponsel ini terhubung ke Wi-Fi',
        'tablet': 'Tablet ini terhubung ke Wi-Fi',
        'other': 'Komputer ini terhubung ke Wi-Fi atau kabel',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'Ponsel ini',
        'tablet': 'Tablet ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 tidak terhubung ke jaringan. Hubungkan ke Wi-Fi atau Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'Ponsel ini',
        'tablet': 'Tablet ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 memakai data seluler, dan Ferret memerlukan Wi-Fi untuk menemukan perangkat Anda. Sambungkan ke Wi-Fi yang sama dengan perangkat itu.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'Ponsel ini',
        'tablet': 'Tablet ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 memakai data seluler, dan Ferret memerlukan Wi-Fi untuk menemukan $device. Sambungkan ke Wi-Fi yang sama, atau jangkau $device lewat VPN Anda sendiri.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'Ponsel ini',
        'tablet': 'Tablet ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 memakai data seluler. Ferret akan mencoba $device lewat VPN Anda.';
  }

  @override
  String doctorVpn(String name) {
    return 'VPN sedang aktif ($name). VPN dapat menyembunyikan perangkat di Wi-Fi Anda. Izinkan akses jaringan lokal di aplikasi VPN, atau nonaktifkan. Di komputer kantor, tanyakan tim IT Anda.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret memakai port $port karena port yang biasa sudah terpakai. Tidak masalah.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$device dan $_temp0 berada di Wi-Fi yang sama terakhir kali';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$device terakhir terlihat di jaringan lain ($address). Hubungkan $device dan $_temp0 ke Wi-Fi yang sama.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Menghubungi $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device menjawab';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device tidak menjawab.';
  }

  @override
  String get doctorAcceptedRunning => 'Menghubungkan…';

  @override
  String get doctorAcceptedOk => 'Terhubung. Semuanya baik.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$device menjawab tetapi tidak lagi mengenali $_temp0. Mungkin sudah direset atau diinstal ulang. Pasangkan lagi.';
  }

  @override
  String get doctorFixTryAgain => 'Coba lagi';

  @override
  String get doctorFixConnectByAddress => 'Hubungkan lewat alamat';

  @override
  String get doctorFixPairAgain => 'Pasangkan lagi';

  @override
  String get doctorFixCopy => 'Salin detail untuk bantuan';

  @override
  String get connectTitle => 'Hubungkan lewat alamat';

  @override
  String get connectBody =>
      'Di perangkat lainnya, buka Ferret, lalu Pengaturan dan Lanjutan. Ketik alamat yang ditampilkan.';

  @override
  String get stayTitle => 'Tetap terhubung';

  @override
  String get stayBody =>
      'Android menghentikan aplikasi di latar belakang untuk menghemat baterai. Langkah-langkah ini menjaga Ferret tetap terhubung. Pemakaian baterainya sekitar 1% per hari.';

  @override
  String get stayNotifications =>
      'Izinkan notifikasi Ferret, agar Android membiarkannya tetap berjalan.';

  @override
  String get stayNotificationsFix => 'Izinkan';

  @override
  String get stayBattery =>
      'Android dapat menghentikan Ferret di latar belakang. Biarkan tetap berjalan.';

  @override
  String get stayBatteryFix => 'Perbaiki';

  @override
  String get stayRestricted =>
      'Penggunaan baterai untuk Ferret diatur ke Dibatasi, jadi Android menghentikan Ferret setiap kali Anda keluar dari aplikasi.';

  @override
  String get stayRestrictedSteps =>
      'Buka Penggunaan baterai aplikasi dan pilih Tidak dibatasi.';

  @override
  String get stayRestrictedFix => 'Perbaiki';

  @override
  String get stayStepsXiaomi =>
      'Setelan → Aplikasi → Kelola aplikasi → Ferret: aktifkan Mulai otomatis dan atur Penghemat baterai ke Tanpa batasan.';

  @override
  String get stayStepsSamsung =>
      'Setelan → Baterai → Batas penggunaan di latar belakang → Aplikasi yang tidak pernah tidur: tambahkan Ferret.';

  @override
  String get stayStepsOneplus =>
      'Setelan → Aplikasi → Ferret → Penggunaan baterai: aktifkan Izinkan aktivitas latar belakang. Lalu kunci Ferret di tampilan aplikasi terbaru.';

  @override
  String get stayStepsHuawei =>
      'Setelan → Baterai → Peluncuran aplikasi → Ferret: nonaktifkan Kelola otomatis dan biarkan ketiga sakelar tetap aktif.';

  @override
  String get stayStepsOppo =>
      'Setelan → Aplikasi → Ferret → Penggunaan baterai: aktifkan Izinkan aktivitas latar belakang dan Izinkan peluncuran otomatis.';

  @override
  String get stayStepsVivo =>
      'Setelan → Baterai → Pengelolaan konsumsi daya latar belakang → Ferret: izinkan. Aktifkan juga Mulai otomatis untuk Ferret.';

  @override
  String stayMaker(String maker) {
    return 'Ponsel $maker Anda juga punya penghemat baterai sendiri. Izinkan Ferret di sana.';
  }

  @override
  String get stayMakerFix => 'Buka setelan';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
    );
    return 'Android menghentikan Ferret $_temp0 hari ini.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Jalankan Ferret saat $device dimulai ulang? Jika tidak, Ferret baru terhubung lagi saat Anda membukanya.';
  }

  @override
  String get stayBootYes => 'Ya';

  @override
  String get stayBootNotNow => 'Nanti saja';

  @override
  String get settingsBackground => 'Latar belakang';

  @override
  String get settingsKeepRunning => 'Tetap berjalan di latar belakang';

  @override
  String get settingsKeepRunningBody =>
      'Tetap terhubung saat Ferret ditutup. Menampilkan notifikasi yang tenang.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet',
        'other': 'ponsel',
      },
    );
    return 'Jalankan saat $_temp0 menyala';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kirim $count file ke…',
      zero: 'Kirim file ke…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Lepas untuk mengirim';

  @override
  String get dropTilePick => 'Kirim ke sini';

  @override
  String get dropTileOffline => 'Offline';

  @override
  String get dropAllDevices => 'Semua perangkat saya';

  @override
  String get dropNobody => 'Tidak ada perangkat tujuan';

  @override
  String get dropNobodyDetail =>
      'Buka Ferret di perangkat Anda yang lain dulu.';

  @override
  String dropSendingTo(String name) {
    return 'Mengirim ke $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Terkirim ke $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Tidak dapat mengirim ke $name';
  }

  @override
  String get dropFailedDetail =>
      'File tidak terkirim. Coba lagi sebentar lagi.';

  @override
  String get dropAllDevicesName => 'semua perangkat saya';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folder',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files dan $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Kirim teks ke…';

  @override
  String get dropTitleLink => 'Buka tautan di…';

  @override
  String get dropKindText => 'Teks, ke papan kliknya';

  @override
  String get dropKindLink => 'Tautan, terbuka di sana';

  @override
  String get dropTryAgain => 'Coba lagi';

  @override
  String get dropResume => 'Lanjutkan';

  @override
  String get dropClose => 'Tutup';

  @override
  String get dropCancel => 'Batal';

  @override
  String get dropHide => 'Sembunyikan';

  @override
  String dropSendTo(String name) {
    return 'Kirim ke $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perangkat',
    );
    return 'Kirim ke semua $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Lepas untuk mengirim ke $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name offline';
  }

  @override
  String get scanTitle => 'Pindai kode';

  @override
  String get scanBody =>
      'Di komputer, buka Ferret dan pilih Pasangkan dengan kode QR. Lalu arahkan kamera ke kode itu.';

  @override
  String get scanButton => 'Pindai kode di komputer Anda';

  @override
  String get scanButtonShort => 'Pindai kode';

  @override
  String get scanNotFerret =>
      'Itu bukan kode Ferret. Di komputer, buka Ferret dan klik +, lalu Pasangkan dengan kode QR.';

  @override
  String get scanCameraOff =>
      'Ferret tidak dapat memakai kamera. Izinkan di Pengaturan, lalu kembali ke sini.';

  @override
  String get offersTitle => 'Lainnya';

  @override
  String get offersSubtitle =>
      'Tambahan yang bisa Anda aktifkan. Semuanya opsional.';

  @override
  String get offersNotNow => 'Nanti saja';

  @override
  String get offersNotNowTooltip =>
      'Nanti saja. Lainnya tetap ada di Pengaturan.';

  @override
  String get offersAllOn =>
      'Semuanya di sini sudah aktif. Tambahan baru muncul di sini.';

  @override
  String get onboardNameLabel => 'Nama perangkat';

  @override
  String get settingsRename => 'Ubah nama';

  @override
  String get settingsRenameTitle => 'Beri nama perangkat ini';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Akun lain di $_temp0 juga memakai Ferret. Masing-masing punya perangkatnya sendiri.';
  }

  @override
  String get thisDeviceOnlyMe => 'Hanya saya';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Hanya saya yang memakai $_temp0. Pratinjau tampil lagi kecuali Anda menonaktifkannya untuk suatu perangkat, dan nama tidak lagi memuat akun. Jika Ferret mendengar akun lain di sini, komputer ini dianggap dipakai bersama lagi.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Mendengarkan di port $port: akun lain memakai $usual.';
  }

  @override
  String get privateCoverBody => 'Buka Ferret untuk melihatnya.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Disembunyikan di $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tampilkan pratinjau di $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Notifikasi, pesan, penelepon, dan teks yang disalin dari $device tampil di layar ini. Jika nonaktif, Ferret hanya memberi tahu bahwa ada yang masuk. Semuanya selalu disembunyikan saat layar terkunci atau akun lain sedang aktif.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Awalnya nonaktif di sini, karena akun lain di $_temp0 memakai Ferret.';
  }

  @override
  String settingsAddress(String address) {
    return 'Alamat: $address';
  }

  @override
  String get settingsAddressHint =>
      'Jika perangkat lain tidak dapat menemukan perangkat ini: di perangkat itu, buka Tambahkan perangkat, lalu Cara lain, dan ketik alamat ini.';

  @override
  String get deviceWhyLong => 'Mengapa tidak terhubung?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Aktifkan hotspot ponsel ini dan sambungkan dari perangkat lainnya.',
        'other': 'Coba hotspot ponsel Anda.',
      },
    );
    return 'Wi-Fi ini sepertinya memisahkan perangkat satu sama lain. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Perbaiki koneksi';

  @override
  String deviceWhatWorks(String device) {
    return 'Yang berfungsi dengan $device';
  }

  @override
  String get deviceDetails => 'Detail';

  @override
  String deviceForget(String device) {
    return 'Lupakan $device';
  }

  @override
  String get deviceForgetShort => 'Lupakan';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Lupakan $device?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$device dan $_temp0 saling melupakan. Anda dapat memasangkannya lagi kapan saja.';
  }

  @override
  String get doctorTryAgainPrimary => 'Coba lagi';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Coba ini:\n1. Di $device, buka Ferret.\n2. Hubungkan $device dan $_temp0 ke Wi-Fi yang sama.\n3. Wi-Fi tamu dan kantor sering memisahkan perangkat. Coba Wi-Fi rumah atau hotspot ponsel.';
  }

  @override
  String get nearbyLooking => 'Mencari perangkat Anda yang lain…';

  @override
  String get nearbyNone => 'Belum ada perangkat ditemukan.';

  @override
  String get nearbyLookAgain => 'Cari lagi';

  @override
  String get nearbyPair => 'Pasangkan';

  @override
  String nearbyPairWith(String name) {
    return 'Pasangkan dengan $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Menghubungkan ke $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Pastikan $device menampilkan kode ini.';
  }

  @override
  String get nearbyTheyMatch => 'Cocok';

  @override
  String nearbyTapThere(String device) {
    return 'Di $device, ketuk Pasangkan.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Menunggu $device…';
  }

  @override
  String get nearbyTryAgain => 'Coba lagi';

  @override
  String nearbyNoAnswer(String device) {
    return '$device tidak menjawab.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device menjawab nanti saja.';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Tidak dapat menjangkau $device. Apakah keduanya di Wi-Fi yang sama?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret tidak dapat mencari perangkat Anda';

  @override
  String get nearbyBlockedBody =>
      'Sistem Anda memerlukan izin Anda. Izinkan Ferret di Privasi & Keamanan, Jaringan Lokal.';

  @override
  String get nearbyOpenSettings => 'Buka Pengaturan';

  @override
  String get pairCantSeeSteps =>
      '1. Buka Ferret di perangkat lainnya.\n2. Hubungkan keduanya ke Wi-Fi yang sama.\n3. Masih belum muncul? Periksa jaringan saya akan menjelaskan alasannya.';

  @override
  String promptAlsoOne(String first) {
    return 'Anda juga akan terhubung ke $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Anda juga akan terhubung ke $first dan $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lainnya',
    );
    return 'Anda juga akan terhubung ke $first, $second, dan $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Sisa $seconds detik',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device ingin dipasangkan';
  }

  @override
  String get promptNoticeBody => 'Buka Ferret untuk membandingkan kode.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker ingin menambahkan $device ke perangkat Anda';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Perangkat itu bisa memakai apa saja yang boleh dipakai $asker di sini. Pilih Nanti saja untuk tidak menambahkannya ke $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Tambahkan';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Tambahkan $device ke $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Nanti saja';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Jangan tambahkan $device ke $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$asker ingin menghapus $device dari $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Perangkat itu dihapus dari semua perangkat Anda di sana. Pilih Pertahankan agar tetap terpasang di sini.';

  @override
  String get groupRemove => 'Hapus';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Hapus $device dari $_temp0';
  }

  @override
  String get groupKeep => 'Pertahankan';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Pertahankan $device tetap terpasang dengan $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Buka Ferret untuk menjawab.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perubahan pada perangkat Anda memerlukan tindakan Anda',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Terpasang lewat $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device juga terhubung ke perangkat Anda yang lain.';
  }

  @override
  String get deviceForgetEverywhere => 'Hapus dari semua perangkat saya';

  @override
  String get deviceForgetEverywhereShort => 'Hapus di mana saja';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Lupakan hanya di $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Lupakan di sini saja';

  @override
  String get settingsSharePairings =>
      'Pasangkan sekali untuk semua perangkat saya';

  @override
  String get settingsSharePairingsBody =>
      'Perangkat yang Anda pasangkan di sini juga bergabung ke perangkat Anda yang lain. Saat salah satunya menambah atau menghapus perangkat, Ferret di sini bertanya kepada Anda dulu.';

  @override
  String get settingsAlwaysVisible => 'Selalu terlihat';

  @override
  String get settingsAlwaysVisibleBody =>
      'Tampilkan perangkat ini di setiap Wi-Fi. Jika nonaktif, perangkat ini hanya muncul di tempat ia pernah bertemu perangkat Anda, atau saat Anda menambahkan perangkat. Di tempat lain ia hanya mendengarkan, dan perangkat Anda tetap dapat menemukannya.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Wi-Fi ini memisahkan perangkat satu sama lain, jadi $_temp0 tidak dapat menjangkau $device. Wi-Fi kafe, hotel, dan tamu sering begini. Hubungkan keduanya ke Wi-Fi rumah atau hotspot ponsel Anda.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret belum mendengar perangkat lain di jaringan ini. Jika perangkat lainnya di Wi-Fi yang sama, jaringan ini mungkin memisahkan perangkat, seperti Wi-Fi kafe, hotel, dan tamu. Hubungkan keduanya ke hotspot ponsel Anda atau jaringan rumah.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Semuanya tampak baik di $_temp0. Di $device, buka Ferret.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Memeriksa jaringan di $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Semuanya tampak baik di $_temp0. Buka Ferret di perangkat Anda yang lain, di Wi-Fi yang sama.';
  }

  @override
  String get connectAction => 'Coba alamat ini';

  @override
  String get settingsGroupClipboard => 'Papan klip';

  @override
  String get settingsGroupFiles => 'File';

  @override
  String get settingsGroupContinue => 'Lanjutkan & media';

  @override
  String get settingsGroupFromPhone => 'Dari ponsel Anda';

  @override
  String get settingsGroupToComputer => 'Ke komputer Anda';

  @override
  String get settingsGroupControl => 'Kontrol';

  @override
  String get settingsGroupOtherApps => 'Aplikasi lain';

  @override
  String get settingsOn => 'Aktif';

  @override
  String get settingsOff => 'Nonaktif';

  @override
  String settingsCountOn(int on, int total) {
    return '$on dari $total aktif';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names aktif';
  }

  @override
  String get settingsNeedsAttention => 'Perlu perhatian';

  @override
  String get settingsAdvanced => 'Lanjutan';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageSystem => 'Sama dengan sistem';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Menu, ikon bar menu, dan notifikasi berganti saat Ferret dimulai berikutnya.',
        'other': 'Menu, ikon area notifikasi, dan notifikasi berganti saat Ferret dimulai berikutnya.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Tentang · Privasi';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Perangkat lunak bebas di bawah GPL-3.0. Protokolnya juga terbuka, di bawah MIT.';

  @override
  String get settingsSponsor => 'Sponsori Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret gratis. Jika menghemat waktu Anda, Anda dapat mensponsori pengerjaannya di GitHub.';

  @override
  String get settingsDeviceIdLabel => 'ID perangkat';

  @override
  String get settingsAddressLabel => 'Alamat';

  @override
  String get settingsCheckNetwork => 'Periksa jaringan saya';

  @override
  String get settingsNothingHere =>
      'Belum ada yang bisa diatur di sini. Pasangkan perangkat dulu.';

  @override
  String get settingsShortcutTitle => 'Buka Ferret dari mana saja';

  @override
  String get settingsClipsShortcutTitle => 'Salinan terbaru dari mana saja';

  @override
  String get settingsClipsShortcutBody =>
      'Tekan tombol ini di aplikasi mana pun untuk melihat hal-hal terakhir yang Anda salin, di perangkat mana pun.';

  @override
  String get settingsShortcutBody =>
      'Tekan tombol ini di aplikasi mana pun untuk membuka atau menutup menu Ferret.';

  @override
  String get settingsShortcutOff => 'Nonaktif';

  @override
  String get settingsShortcutChange => 'Ubah';

  @override
  String get settingsShortcutTurnOff => 'Nonaktifkan';

  @override
  String get settingsShortcutTurnOn => 'Aktifkan';

  @override
  String get settingsShortcutRecording =>
      'Tekan tombol baru. Esc untuk membatalkan.';

  @override
  String get settingsShortcutTaken =>
      'macOS tidak menerima tombol ini. Coba yang lain.';

  @override
  String deviceMay(String device) {
    return '$device boleh';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Yang boleh dilakukan $device';
  }

  @override
  String get deviceMayChange => 'Ubah';

  @override
  String get deviceHow => 'Caranya?';

  @override
  String get deviceFix => 'Perbaiki';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Terpasang pada $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Belum ada yang ditampilkan. Biarkan Ferret terbuka di $device.';
  }

  @override
  String get addDontSee => 'Tidak terlihat?';

  @override
  String addShowsAs(String name) {
    return 'Tampil sebagai $name';
  }

  @override
  String get qrScanEnough =>
      'Memindai saja sudah cukup, dengan Ferret atau kamera ponsel. Tidak ada kode untuk dibandingkan.';

  @override
  String get qrWaiting => 'Menunggu ponsel Anda…';

  @override
  String get otherShowQr => 'Tampilkan kode QR';

  @override
  String get otherLinkTitle => 'Dengan tautan';

  @override
  String get otherLinkBody =>
      'Salin tautan perangkat ini dan buka di perangkat lainnya, atau tempel tautan perangkat lainnya di sini.';

  @override
  String get otherAddressTitle => 'Dengan alamat';

  @override
  String get otherAddressBody =>
      'Untuk jaringan yang menyembunyikan perangkat satu sama lain. Alamatnya ada di Pengaturan Ferret, di bawah Lanjutan, di perangkat lainnya.';

  @override
  String get otherPairLink => 'Pasangkan dengan tautan';

  @override
  String get otherPairAddress => 'Pasangkan dengan alamat';

  @override
  String get homeMore => 'Lainnya';

  @override
  String get homeStatusPaused => 'Dijeda';

  @override
  String deviceAttention(String feature) {
    return 'Terhubung · $feature: perlu perhatian';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Tampilkan';

  @override
  String get devicesPin => 'Sematkan di Atas';

  @override
  String get devicesUnpin => 'Lepas Sematan';

  @override
  String get devicePinned => 'Disematkan';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tidak terlihat dalam 30 hari',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Hapus…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Hapus $names dari $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Tidak terlihat dalam 30 hari. Perangkat Anda yang lain tetap menyimpannya, dan Anda dapat memasangkannya lagi kapan saja.';

  @override
  String get devicesStaleRemove => 'Hapus';

  @override
  String get deviceRename => 'Ubah nama…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Nama di $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Hanya $_temp0 yang memakai nama ini. $device tetap memakai namanya sendiri.';
  }

  @override
  String get deviceRenameSave => 'Simpan';

  @override
  String get deviceRenameReset => 'Pakai namanya sendiri';

  @override
  String deviceSameName(String name) {
    return 'Perangkat Anda yang lain juga bernama $name. Beri perangkat ini nama yang mudah Anda kenali.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Menyebut dirinya $name';
  }

  @override
  String get activityFilterAll => 'Semua';

  @override
  String get sidebarFind => 'Cari perangkat';

  @override
  String sidebarNoMatch(String query) {
    return 'Tidak ada perangkat bernama “$query”';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Instal Ferret di perangkat Anda yang lain juga, lalu buka. Perangkat itu muncul di sini saat keduanya di Wi-Fi yang sama.';

  @override
  String get emptyBodyIphone =>
      'Instal Ferret di komputer Anda juga, lalu buka. Komputer itu muncul di sini saat keduanya di Wi-Fi yang sama.';

  @override
  String get emptyCantSee => 'Tidak terlihat?';

  @override
  String get emptyGetForComputer => 'Dapatkan Ferret untuk komputer Anda';

  @override
  String get welcomeNearbyBody =>
      'Ketuk Pasangkan di samping perangkat Anda yang lain. Cukup sekali.';

  @override
  String get nearbyNotTheOne =>
      'Bukan yang Anda cari? Buka Ferret di perangkat Anda yang lain.';

  @override
  String get activityTitle => 'Aktivitas';

  @override
  String get activitySeeAll => 'Lihat semua';

  @override
  String get activityDismiss => 'Tutup';

  @override
  String get activityQuickLook => 'Quick Look';

  @override
  String get needsYouTitle => 'Perlu tindakan Anda';

  @override
  String get activityEmpty => 'Belum ada. Salin sesuatu atau kirim file.';

  @override
  String get activityNow => 'sekarang';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count j',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hr',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Seret file ke perangkat untuk mengirim';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Biarkan Ferret terbuka untuk sinkronisasi. $_temp0 menjedanya jika tidak.';
  }

  @override
  String get footerNobody =>
      'Belum terhubung saat ini. Buka Ferret di perangkat Anda yang lain, di Wi-Fi yang sama.';

  @override
  String footerPausedUntil(String time) {
    return 'Dijeda sampai $time';
  }

  @override
  String get footerPaused => 'Dijeda sampai Anda melanjutkan';

  @override
  String tipCopyHere(String device) {
    return 'Coba: salin sesuatu di sini, lalu tempel di $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Coba: salin sesuatu di $device, lalu tempel di sini.';
  }

  @override
  String get tipDone => 'Itu saja.';

  @override
  String get tipDrag =>
      'Seret file ke ikon Ferret di bar menu untuk mengirimnya.';

  @override
  String get tipDismiss => 'Mengerti';

  @override
  String get tipPaste =>
      'Bosan dengan pertanyaan Izinkan Tempel? Pengaturan → Ferret → Tempel dari Apl Lain → Izinkan';

  @override
  String get tipPasteOpen => 'Buka Pengaturan';

  @override
  String get doctorFirewall =>
      'Windows Firewall mungkin memblokir Ferret.\n1. Klik Izinkan melalui firewall, lalu Ya saat Windows bertanya.\n2. Coba lagi.\nAtau klik Buka Windows Firewall, lalu Ubah pengaturan, dan centang Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Buka Windows Firewall';

  @override
  String get sidebarHide => 'Sembunyikan bar samping';

  @override
  String get sidebarShow => 'Tampilkan bar samping';

  @override
  String get activityPaneHide => 'Sembunyikan Aktivitas';

  @override
  String get activityPaneShow => 'Tampilkan Aktivitas';

  @override
  String get sectionOverview => 'Ringkasan';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'File';

  @override
  String get menuView => 'Tampilan';

  @override
  String get menuDevice => 'Perangkat';

  @override
  String get menuWindow => 'Jendela';

  @override
  String get menuSendFiles => 'Kirim File…';

  @override
  String get menuSendClipboard => 'Kirim Papan Klip';

  @override
  String get menuTakePhoto => 'Ambil Foto';

  @override
  String menuTakePhotoWith(String device) {
    return 'Ambil Foto dengan $device';
  }

  @override
  String get menuCloseWindow => 'Tutup Jendela';

  @override
  String get menuShowSidebar => 'Tampilkan Bar Samping';

  @override
  String get menuHideSidebar => 'Sembunyikan Bar Samping';

  @override
  String get menuBack => 'Kembali';

  @override
  String get menuNextDevice => 'Perangkat Berikutnya';

  @override
  String get menuPreviousDevice => 'Perangkat Sebelumnya';

  @override
  String get menuFixConnection => 'Perbaiki Koneksi…';

  @override
  String get activityPaneNow => 'Sekarang';

  @override
  String activityPaneRecent(String device) {
    return 'Terbaru dengan $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Yang Anda kirim dan terima dengan $device tampil di sini.';
  }

  @override
  String get menuShowActivityPane => 'Tampilkan Panel Aktivitas';

  @override
  String get menuHideActivityPane => 'Sembunyikan Panel Aktivitas';

  @override
  String get menuForgetDevice => 'Lupakan Perangkat Ini…';

  @override
  String get activityOpen => 'Buka';

  @override
  String sectionOffline(String device, String time) {
    return '$device offline. Terakhir diperbarui $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device offline. Ini yang ada di sini terakhir kali.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall aktif, dan memblokir Ferret sampai Anda mengizinkannya.\n1. Klik Salin perintah.\n2. Tempel di terminal dan masukkan kata sandi Anda.\n3. Coba lagi.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Salin perintah';

  @override
  String get doctorFirewallAllowed =>
      'Windows Firewall mengizinkan Ferret di jaringan pribadi. Masih tersembunyi? Pastikan jaringan ini diatur ke Pribadi: Pengaturan → Jaringan & internet → Wi-Fi Anda.';

  @override
  String get doctorFixAllowFirewall => 'Izinkan melalui firewall';

  @override
  String get traySendClipboard => 'Kirim papan klip ke perangkat saya';

  @override
  String get trayStillRunningTitle => 'Ferret masih berjalan';

  @override
  String get trayStillRunningBody =>
      'Temukan di area notifikasi, di samping jam. Keluar dari menunya.';

  @override
  String get noticeChannelTransfers => 'Transfer';

  @override
  String get noticeChannelIncoming => 'Dari perangkat Anda';

  @override
  String get noticeChannelSuggestions => 'Saran lanjutkan';

  @override
  String get noticeChannelFind => 'Temukan';

  @override
  String get noticeChannelProblems => 'Masalah koneksi';

  @override
  String get settingsStartAtLoginDenied =>
      'Desktop Anda menolak. Izinkan Ferret berjalan di latar belakang di pengaturan sistem, lalu aktifkan ini lagi.';

  @override
  String get settingsStartAtLogin => 'Jalankan Ferret saat saya masuk';

  @override
  String get settingsStartAtLoginNoTray =>
      'Jendelanya terbuka saat Anda masuk, karena desktop ini tidak punya area notifikasi. Perangkat Anda terhubung sebelum Anda membutuhkannya.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Ferret terbuka di bar menu, jadi perangkat Anda terhubung sebelum Anda membutuhkannya.',
        'other': 'Ferret dimulai di area notifikasi, jadi perangkat Anda terhubung sebelum Anda membutuhkannya.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Bantuan';

  @override
  String get menuKeyboardShortcuts => 'Pintasan Keyboard';

  @override
  String get menuCheckNetwork => 'Periksa Jaringan Saya…';

  @override
  String get menuSponsor => 'Sponsori Ferret…';

  @override
  String get shortcutsTitle => 'Pintasan keyboard';

  @override
  String get shortcutSections => 'Bagian dari perangkat yang dipilih';

  @override
  String get shortcutSidebar => 'Tampilkan atau sembunyikan daftar perangkat';

  @override
  String get shortcutActivityPane =>
      'Tampilkan atau sembunyikan panel Aktivitas';

  @override
  String get shortcutsInWindow => 'Di jendela';

  @override
  String get shortcutsAnyApp => 'Dari aplikasi mana pun';

  @override
  String get shortcutRecentClips => 'Salinan terbaru';

  @override
  String accessTitle(String device) {
    return 'Yang dapat dipakai $device';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$device menjangkau $_temp0 hanya lewat yang aktif di sini, langsung di jaringan Anda. Nonaktifkan satu, dan langsung berhenti, di kedua perangkat.';
  }

  @override
  String accessOffline(String device) {
    return '$device offline. Perubahan Anda berlaku sebelum perangkat itu dapat memakai apa pun lagi.';
  }

  @override
  String get accessSummaryAll => 'Semua aktif';

  @override
  String get accessSummaryNone => 'Semua nonaktif';

  @override
  String accessSummarySome(int off, int total) {
    return '$off dari $total nonaktif';
  }

  @override
  String get accessTurnAllOff => 'Nonaktifkan semuanya';

  @override
  String get accessTurnAllOn => 'Aktifkan semuanya kembali';

  @override
  String accessForgetHint(String device) {
    return 'Menonaktifkan semuanya membuat $device tetap terpasang. Agar tidak terhubung sama sekali, lupakan di bagian bawah halamannya.';
  }

  @override
  String get accessClipboard => 'Yang Anda salin, dua arah';

  @override
  String get accessDrop => 'File dan tautan yang Anda kirim, dua arah';

  @override
  String get accessNotifications =>
      'Notifikasi ponsel, beserta balasan dan tindakan yang Anda kirim kembali';

  @override
  String get accessMessages =>
      'Pesan teks dan nama kontak di ponsel, serta pesan teks yang Anda kirim dari komputer';

  @override
  String get accessCalls =>
      'Siapa yang menelepon, panggilan terbaru, menjawab dan melakukan panggilan';

  @override
  String get accessHandoff =>
      'Halaman atau hal yang sedang Anda buka, untuk dilanjutkan di perangkat lain';

  @override
  String get accessMedia =>
      'Yang sedang diputar, serta putar, jeda, dan lewati dari perangkat lain';

  @override
  String get accessMirroring =>
      'Menampilkan layar ponsel, setiap kali hanya setelah ponsel mengizinkan';

  @override
  String get accessRemoteInput =>
      'Menggerakkan penunjuk dan mengetik, hanya setelah Anda mengizinkan';

  @override
  String get accessFind => 'Membunyikan perangkat untuk menemukannya';

  @override
  String get accessActions =>
      'Tidur, mulai ulang, matikan, volume, dan tindakan Anda sendiri, masing-masing hanya setelah Anda mengizinkan';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device sedang mengontrol $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device dapat melihat layar ini';
  }

  @override
  String get deviceUpdateThere => 'Perlu Ferret yang lebih baru';

  @override
  String get deviceUpdateHere => 'Perbarui Ferret di sini untuk terhubung';

  @override
  String updateThereTitle(String name) {
    return 'Perbarui Ferret di $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$name memakai Ferret versi lama ($version) yang tidak dapat lagi berkomunikasi dengan $_temp0. Perbarui dari tempat Anda menginstalnya, lalu buka sekali. Keduanya akan terhubung lagi dengan sendirinya.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Perbarui Ferret di $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '$name memakai Ferret yang lebih baru yang belum dapat diajak berkomunikasi oleh $_temp0. Perbarui Ferret di sini, dan keduanya terhubung lagi dengan sendirinya.';
  }

  @override
  String get updateGet => 'Dapatkan pembaruan';

  @override
  String replaceTitle(String name) {
    return 'Apakah ini $name baru Anda?';
  }

  @override
  String replaceBody(String old) {
    return '$old belum terlihat sejak itu. Gantikan, dan perangkat lama dihapus dari semua perangkat Anda, sementara yang ini mempertahankan nama, sematan, dan apa yang boleh dipakainya.';
  }

  @override
  String get replaceAction => 'Ganti yang lama';

  @override
  String get replaceKeepBoth => 'Pertahankan keduanya';

  @override
  String whatsNewLine(String version) {
    return 'Diperbarui ke Ferret $version';
  }

  @override
  String get whatsNewAction => 'Yang baru';

  @override
  String get settingsTipsAgain => 'Tampilkan tips lagi';

  @override
  String get settingsTipsAgainDetail =>
      'Petunjuk singkat di bagian atas Ferret, seperti cara menyalin lintas perangkat.';

  @override
  String get settingsTipsAgainDone => 'Tips kembali, satu per satu.';

  @override
  String get settingsPrivacyPerDevice =>
      'Untuk memilih apa yang dapat dipakai satu perangkat, buka perangkat itu dan lihat di bawah Yang dapat dipakai.';

  @override
  String get deviceAway => 'Terhubung · terkunci';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak ada Wi-Fi bersama? Aktifkan hotspot $phone dan sambungkan dari $_temp0. Ferret berfungsi lewat hotspot itu, dan yang berpindah antar perangkat Anda tidak memakai data seluler.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'perangkat Anda yang lain',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak ada Wi-Fi bersama? Aktifkan hotspot ponsel Anda dan sambungkan dari $_temp0. Ferret berfungsi lewat hotspot itu, dan yang berpindah antar perangkat Anda tidak memakai data seluler.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Tidak ada Wi-Fi bersama? Aktifkan hotspot ponsel ini dan sambungkan dari $device. Ferret berfungsi lewat hotspot itu, dan yang berpindah antar perangkat Anda tidak memakai data seluler.';
  }

  @override
  String webcamRow(String device) {
    return 'Pakai $device sebagai webcam';
  }

  @override
  String webcamTitle(String device) {
    return '$device sebagai webcam';
  }

  @override
  String get webcamIntro =>
      'Banyak ponsel Android dengan Android 14 atau yang lebih baru dapat menjadi webcam USB dengan sendirinya. Tanpa aplikasi, tanpa driver.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return '1. Colokkan $device ke $_temp0 dengan kabel USB.\n2. Di $device, tarik ke bawah dari atas dan ketuk notifikasi USB.\n3. Pilih Webcam.\n4. Di aplikasi video Anda, pilih ponsel sebagai kamera.';
  }

  @override
  String webcamMissing(String device) {
    return 'Tidak ada Webcam di daftar itu? $device belum memilikinya. Ponsel Pixel mulai dari Pixel 6 sudah punya.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Tanpa kabel? Pakai kamera $device mengirimnya lewat Wi-Fi, ke jendela Ferret. Aplikasi video belum dapat memilihnya dari sana.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Baterai $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Baterai $percent, mengisi daya';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device tinggal $percent%';
  }

  @override
  String get lowBatteryBody => 'Segera colokkan agar tetap terhubung.';

  @override
  String get settingsLowBattery => 'Notifikasi baterai lemah';

  @override
  String get settingsLowBatteryBody =>
      'Memberi tahu sekali saat salah satu perangkat Anda turun ke 15%.';

  @override
  String get vpnRow => 'Akses dari luar rumah';

  @override
  String vpnTitle(String device) {
    return 'Jangkau $device dari luar rumah';
  }

  @override
  String vpnIntro(String device) {
    return 'Tidak di Wi-Fi yang sama? Jika $device dan perangkat ini sama-sama di VPN Anda sendiri, seperti Tailscale, ZeroTier, atau WireGuard, Ferret dapat menjangkaunya di sana. Tanpa akun Ferret, tanpa server Ferret: VPN-nya milik Anda.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Jangkau $device juga lewat VPN Anda';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret selalu mencoba jaringan lokal Anda dulu. Jika nonaktif, tidak pernah keluar dari sana.';

  @override
  String get vpnReachAt => 'Jangkau di';

  @override
  String get vpnReachAtHint => '100.101.102.103 atau pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Simpan alamat';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device membagikan alamat VPN-nya: $addresses. Alamat di atas bersifat opsional.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device belum membagikan alamat VPN-nya. Ia akan membagikannya saat terhubung berikutnya, jika ada di VPN. Atau ketik alamatnya di atas.';
  }

  @override
  String get vpnData =>
      'Di luar Wi-Fi, yang melewati VPN Anda memakai data seluler di setiap ujung yang memakainya. Menampilkan layar paling boros. Jika keduanya memakai data seluler, VPN mungkin meneruskannya: tetap terenkripsi, hanya lebih lambat. Kembali ke Wi-Fi yang sama, Ferret beralih ke sana dengan sendirinya.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Dipakai lewat VPN Anda sejak terhubung: $megabytes MB';
  }

  @override
  String get vpnSlow => 'File besar mungkin lebih lama daripada di rumah.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'ponsel ini',
        'tablet': 'tablet ini',
        'other': 'komputer ini',
      },
    );
    return 'Ini meminta alamat VPN dari $device. Alamat milik $_temp0 hanya diberikan ke perangkat yang sakelar ini aktif untuknya.';
  }

  @override
  String get deviceReachedOverVpn => 'Dijangkau lewat VPN Anda';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret juga mencoba $device lewat VPN Anda. Pastikan VPN aktif di kedua perangkat.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Di luar rumah? Jika $device juga ada di VPN Anda, Ferret dapat menjangkaunya di sana.';
  }

  @override
  String get doctorFixReachOverVpn => 'Jangkau lewat VPN Anda';

  @override
  String get iconDropChoose => 'Pilih perangkat';

  @override
  String get iconDropShelf => 'Taruh di rak sementara';

  @override
  String get iconDropKept => 'Di rak sementara';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengirim $count file ke $name',
      one: 'Mengirim ke $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Urungkan';

  @override
  String get localNetworkTitle => 'Temukan perangkat Anda';

  @override
  String get localNetworkBody =>
      'Ferret menemukan dan berkomunikasi dengan perangkat Anda sendiri di Wi-Fi ini. Android bertanya sebelum aplikasi mana pun boleh melakukannya, jadi Ferret memerlukan izin Anda. Tidak ada yang keluar dari jaringan Anda.';

  @override
  String get localNetworkAllow => 'Izinkan';

  @override
  String get localNetworkAllowTooltip =>
      'Izinkan Ferret menjangkau perangkat Anda di Wi-Fi ini';

  @override
  String get localNetworkBlocked =>
      'Android tidak akan bertanya lagi. Di Setelan, buka Izin, lalu Perangkat di sekitar, dan pilih Izinkan.';

  @override
  String get localNetworkOpenSettings => 'Buka Setelan';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Buka halaman Ferret di Setelan Android';

  @override
  String get doctorLocalNetwork =>
      'Ferret belum diizinkan di Wi-Fi ini, jadi tidak dapat menemukan atau menjangkau perangkat Anda. Android bertanya sebelum aplikasi mana pun boleh.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret tidak diizinkan di Wi-Fi ini, dan Android tidak akan bertanya lagi. Di Setelan, buka Izin, lalu Perangkat di sekitar, dan pilih Izinkan.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS memblokir Ferret di jaringan lokal, jadi tidak dapat menemukan atau menjangkau perangkat Anda. Buka Pengaturan Sistem, lalu Privasi & Keamanan, lalu Jaringan Lokal, dan aktifkan Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Izinkan di Wi-Fi ini';

  @override
  String get localNetworkAskTitle => 'Temukan perangkat Anda di Wi-Fi ini';

  @override
  String get localNetworkAskBody =>
      'Ferret mencari perangkat Anda di Wi-Fi ini. iOS bertanya sekali.';

  @override
  String get localNetworkAskDetail =>
      'Tidak ada yang keluar dari jaringan Anda, dan Ferret hanya mencari saat terbuka.';

  @override
  String get localNetworkAskContinue => 'Lanjutkan';

  @override
  String get localNetworkAskNotNow => 'Nanti saja';

  @override
  String get localNetworkDeniedTitle => 'Jaringan Lokal nonaktif untuk Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Jadi Ferret tidak dapat menemukan atau menjangkau perangkat Anda. Di Pengaturan, buka Ferret dan aktifkan Jaringan Lokal.';

  @override
  String get doctorLocalNetworkIphone =>
      'Jaringan Lokal nonaktif untuk Ferret, jadi tidak dapat menemukan atau menjangkau perangkat Anda. Di Pengaturan, buka Ferret dan aktifkan Jaringan Lokal.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'VPN Anda ($name) membawa semuanya, bahkan yang ditujukan untuk $device di sini, jadi Ferret tidak dapat menjangkaunya. Di aplikasi VPN, izinkan akses jaringan lokal (sering disebut Izinkan akses LAN lokal). Di komputer kantor, minta tim IT Anda.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows tidak menambahkan aturan firewall. Itu memerlukan administrator. Di PC kantor, minta tim IT Anda mengizinkan Ferret di jaringan pribadi: TCP 47640 dan 47642–47649, UDP 47641 dan 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows menyebut jaringan ini Publik, jadi PC ini disembunyikan dari perangkat Anda yang lain. Bagus di kafe. Di rumah atau di kantor:\n1. Klik Buka pengaturan jaringan, lalu Properti.\n2. Pilih Jaringan pribadi.\n3. Coba lagi.';

  @override
  String get doctorFirewallBlocked =>
      'Aturan Windows Firewall memblokir Ferret. Windows menambahkannya saat seseorang mengklik Batal pada pertanyaannya tentang akses jaringan.\n1. Klik Izinkan melalui firewall, lalu Ya saat Windows bertanya.\n2. Coba lagi.';

  @override
  String get doctorFixOpenNetworkSettings => 'Buka pengaturan jaringan';

  @override
  String get bootStarting => 'Memulai Ferret…';

  @override
  String get bootFailedTitle => 'Ferret tidak dapat dimulai';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'linux': 'komputer ini',
        'other': 'perangkat ini',
      },
    );
    return 'Ada yang salah saat Ferret bersiap. Coba lagi. Jika terus terjadi, mulai ulang $_temp0.';
  }

  @override
  String get bootRetry => 'Coba lagi';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'Ponsel ini',
        'tablet': 'Tablet ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 kini perangkat baru';
  }

  @override
  String movedBody(String names) {
    return 'Ferret ikut berpindah dari komputer lain. Agar perangkat Anda tidak tertukar, pasangkan lagi: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Yang lama sudah tidak ada? Setiap perangkat lalu menawarkan Ganti yang lama, dan mempertahankan pengaturannya.';

  @override
  String get movedDismiss => 'Mengerti';

  @override
  String get doctorWsl =>
      'Ferret berjalan di dalam WSL di sini. Jaringan WSL membuat perangkat Anda tidak dapat saling menemukan, meski yang lain tampak baik. Pasangkan dari perangkat Anda yang lain, atau aktifkan mirrored networking di WSL.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Terhubung · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'phone': 'Ponsel ini',
        'tablet': 'Tablet ini',
        'other': 'Komputer ini',
      },
    );
    return '$_temp0 juga bernama $name. Ubah namanya agar mudah dibedakan.';
  }

  @override
  String get activityClear => 'Kosongkan';

  @override
  String get activityUndo => 'Urungkan';

  @override
  String get activityClearHint =>
      'Menghapus semua yang sudah selesai. Panggilan dan transfer yang sedang berjalan tetap ada.';

  @override
  String get settingsActivityShow => 'Tampilkan Aktivitas';

  @override
  String get settingsActivityShowBody =>
      'Hal terbaru yang terjadi dengan perangkat Anda, di bawahnya. Jika dimatikan, hanya yang sedang berlangsung yang tampil, seperti transfer.';

  @override
  String get lockTitle => 'Ferret terkunci';

  @override
  String get lockBody => 'Masukkan PIN Ferret Anda.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Buka Ferret dari bar menu untuk membuka kunci.',
        'other': 'Buka Ferret dari area notifikasi untuk membuka kunci.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'Hapus';

  @override
  String get lockUnlock => 'Buka kunci';

  @override
  String get lockUnlocking => 'Membuka kunci…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN salah. Sisa $count percobaan sebelum harus menunggu.',
      one: 'PIN salah. Sisa 1 percobaan sebelum harus menunggu.',
      zero: 'PIN salah.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Terlalu banyak percobaan. Coba lagi dalam $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Terlalu banyak percobaan. Coba lagi dalam $seconds detik.',
      one: 'Terlalu banyak percobaan. Coba lagi dalam 1 detik.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Terlalu banyak percobaan. Coba lagi dalam $minutes menit.',
      one: 'Terlalu banyak percobaan. Coba lagi dalam 1 menit.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Kunci sekarang';

  @override
  String get menuUnlock => 'Buka kunci Ferret';

  @override
  String get lockedNoticeTitle => 'Ada yang baru';

  @override
  String get lockedNoticeBody => 'Buka kunci Ferret untuk melihatnya.';

  @override
  String get appLockSection => 'Privasi';

  @override
  String get appLockTitle => 'Kunci Ferret dengan PIN';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'memegang ponsel Anda',
        'iOS': 'memegang perangkat Anda',
        'other': 'duduk di meja Anda',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android':
            ' Hanya papan klip ponsel itu sendiri yang masih bisa dikirim.',
        'iOS':
            ' Hanya papan klip perangkat itu sendiri yang masih bisa dikirim.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'kunci layar ponsel Anda',
        'iOS': 'kode sandi Anda',
        'macOS': 'kata sandi Mac Anda',
        'windows': 'login Windows Anda',
        'other': 'kata sandi komputer Anda',
      },
    );
    return 'Ferret meminta PIN-nya sendiri saat dimulai dan setiap kali terkunci, agar orang yang $_temp0 tidak bisa membaca atau mengirim apa pun.$_temp1 PIN ini terpisah dari $_temp2.';
  }

  @override
  String get appLockChange => 'Ubah PIN';

  @override
  String get appLockPinSaved => 'PIN disimpan';

  @override
  String get appLockPinChanged => 'PIN diubah';

  @override
  String get appLockHidden => 'Kunci saat tersembunyi';

  @override
  String get appLockHiddenTooltip =>
      'Berapa lama Ferret boleh tersembunyi sebelum terkunci';

  @override
  String get appLockNever => 'Tidak pernah';

  @override
  String get appLockRightAway => 'Segera';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Pilih PIN';

  @override
  String get pinChooseBody => '4 sampai 6 angka, khusus untuk Ferret.';

  @override
  String get pinAgainTitle => 'Masukkan PIN lagi';

  @override
  String get pinMismatch => 'PIN tidak cocok. Pilih lagi.';

  @override
  String get pinFormat => 'Gunakan 4 sampai 6 angka.';

  @override
  String get pinCurrentTitle => 'Masukkan PIN saat ini';

  @override
  String get pinNewTitle => 'Pilih PIN baru';

  @override
  String get pinOffTitle => 'Masukkan PIN untuk mematikan kunci';

  @override
  String get pinNext => 'Lanjut';

  @override
  String get pinSave => 'Simpan';

  @override
  String get pinSaveFailed => 'PIN tidak dapat disimpan. Coba lagi.';

  @override
  String get lockForgot => 'Lupa PIN?';

  @override
  String get lockBroken =>
      'PIN Ferret tidak dapat dibaca. Gunakan “Lupa PIN?” untuk memulai dari awal.';

  @override
  String get lockStoreUnavailable =>
      'Ferret tidak dapat membaca PIN Anda saat ini.';

  @override
  String get lockTryAgain => 'Coba lagi';

  @override
  String get lockStoreError => 'PIN tidak dapat diperiksa. Coba lagi.';

  @override
  String get forgotStartOverFailed => 'Tidak dapat mulai dari awal. Coba lagi.';

  @override
  String get forgotTitle => 'Lupakan semua perangkat dan mulai dari awal';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'ponsel ini',
        'iOS': 'perangkat ini',
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak ada ponsel atau tablet di dekat Anda? Mulai dari awal. Ferret melupakan semua perangkat dan menghapus pesan teks, notifikasi, riwayat papan klip, Aktivitas, dan rak sementara di $_temp0. Nama dan pengaturannya tetap ada. Setelah itu, pasangkan lagi perangkat Anda.';
  }

  @override
  String get forgotAction => 'Mulai dari awal';

  @override
  String get forgotStarting => 'Memulai dari awal…';

  @override
  String get forgotConfirmTitle => 'Lupakan semua perangkat?';

  @override
  String get forgotConfirmBody =>
      'Melupakan semua perangkat dan menghapus pesan teks, notifikasi, riwayat papan klip, Aktivitas, dan rak sementara di sini. Tindakan ini tidak dapat diurungkan.';

  @override
  String get forgotPageTitle => 'Lupa PIN Anda?';

  @override
  String get resetApproveBody =>
      'Setujui di ponsel atau tablet Anda, dan PIN di sini akan dihapus. Perangkat Anda dan semua yang disimpan Ferret tetap ada.';

  @override
  String get forgotNoApprover =>
      'Buka Ferret di ponsel atau tablet yang terpasang untuk menyetujui dari sana.';

  @override
  String resetApproveOn(String device) {
    return 'Setujui di $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Periksa $device dan ketuk Setujui.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Kedaluwarsa dalam $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device menolak.';
  }

  @override
  String resetExpired(String device) {
    return '$device tidak menjawab tepat waktu.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device tidak terhubung.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Coba lagi dalam $time.';
  }

  @override
  String get resetChooseBody =>
      'Kunci Ferret sudah dibuka. Pilih PIN baru, atau batalkan agar kunci tetap mati.';

  @override
  String get resetLockOff =>
      'Kunci nonaktif sejak PIN Anda direset. Aktifkan lagi di Pengaturan.';

  @override
  String resetAskTitle(String device) {
    return 'Reset PIN Ferret di $device?';
  }

  @override
  String get resetAskBody =>
      'Seseorang di sana mengatakan lupa PIN Ferret. Setujui hanya jika itu Anda.';

  @override
  String get resetApprove => 'Setujui';

  @override
  String get resetDecline => 'Tolak';

  @override
  String resetNoticeTitle(String device) {
    return '$device meminta reset PIN Ferret';
  }

  @override
  String get resetNoticeBody => 'Buka Ferret untuk menjawab.';

  @override
  String resetDoneNotice(String device) {
    return 'Kunci Ferret di $device sudah dibuka';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'wajah atau sidik jari',
      },
    );
    return 'Buka kunci dengan $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'PIN Anda juga selalu bisa dipakai. Setelah Ferret dimulai, PIN diminta sekali terlebih dahulu.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'wajah atau sidik jari',
      },
    );
    return 'Gunakan $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'wajah atau sidik jari Anda',
      },
    );
    return 'Masukkan PIN Anda sekali, lalu $_temp0 bisa dipakai lagi.';
  }

  @override
  String get biometricReason => 'Buka kunci Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Setujui membuka kunci Ferret di $device';
  }

  @override
  String get resetPinTitle =>
      'Masukkan PIN Ferret perangkat ini untuk menyetujui';

  @override
  String get resetCannotTitle => 'Atur kunci terlebih dahulu';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet',
        'other': 'ponsel',
      },
    );
    return 'Untuk menyetujui, $_temp0 ini memerlukan PIN Ferret atau kunci layarnya sendiri, agar hanya Anda yang bisa menyetujui.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$device terlalu sering meminta reset PIN Ferret. Permintaannya ditunda sebentar.';
  }

  @override
  String get appLockHelloPin => 'PIN Windows Hello Anda juga bisa digunakan.';
}
