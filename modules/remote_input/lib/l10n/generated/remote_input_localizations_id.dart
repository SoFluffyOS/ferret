// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class RemoteInputLocalizationsId extends RemoteInputLocalizations {
  RemoteInputLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Kontrol';

  @override
  String get useAsTouchpad => 'Kontrol';

  @override
  String get back => 'Kembali';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device mengontrol $_temp0?';
  }

  @override
  String consentBody(String device) {
    return '$device dapat menggerakkan penunjuk, mengklik, dan mengetik di sini sampai Anda menghentikannya. Anda akan melihatnya setiap saat.';
  }

  @override
  String get allowOnce => 'Izinkan sekali';

  @override
  String get allowAlways => 'Selalu izinkan';

  @override
  String get dontAllow => 'Jangan izinkan';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'Sejak $time. Dapat menggerakkan penunjuk dan mengetik.';
  }

  @override
  String get stop => 'Hentikan kontrol';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device sedang mengontrol $_temp0';
  }

  @override
  String get activityStop => 'Hentikan';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device mengontrol $_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Selama $minutes mnt',
      zero: 'Kurang dari semenit',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Ketuk Hentikan kontrol untuk mengambil alih $_temp0 kembali.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device belum dapat mengontrol $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Izinkan Ferret di pengaturan Aksesibilitas, lalu coba lagi di $device.';
  }

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get dismiss => 'Tutup';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
      zero: 'kurang dari semenit',
    );
    return '$device mengontrol $_temp0 selama $_temp1 pada $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan perangkat saya mengontrol $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Ponsel menjadi touchpad dan keyboard-nya, atau komputer lain meminjamkan miliknya. Setiap perangkat akan meminta izin Anda dulu.';

  @override
  String get statusReadyQuartz => 'Aktif. Memakai akses Aksesibilitas.';

  @override
  String get statusReadySendInput =>
      'Aktif. Aplikasi yang berjalan sebagai administrator tidak dapat dikontrol.';

  @override
  String get statusReadyUinput => 'Aktif. Memakai perangkat input virtual.';

  @override
  String get statusReadyXdotool =>
      'Aktif. Memakai xdotool, yang hanya berfungsi di X11.';

  @override
  String get statusReadyYdotool => 'Aktif. Memakai ydotool.';

  @override
  String get statusNeedsPermission => 'Akses Aksesibilitas nonaktif';

  @override
  String get statusNeedsPermissionBody =>
      'macOS bertanya dulu sebelum aplikasi apa pun boleh menggerakkan penunjuk atau mengetik. Aktifkan Ferret di daftar, lalu kembali ke sini. Sakelar berwarna abu-abu? Di Mac kantor, tim IT Anda yang menentukan.';

  @override
  String get allowAccess => 'Izinkan akses';

  @override
  String get statusNoLinuxBackend => 'Komputer ini belum dapat dikontrol';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret memerlukan akses tulis ke /dev/uinput, atau xdotool (X11) atau ydotool (Wayland). Instal salah satunya dengan pengelola paket Anda, lalu periksa lagi.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool sudah terinstal, tetapi layanannya tidak berjalan';

  @override
  String get statusYdotoolNotRunningBody =>
      'Jalankan layanan ydotoold, lalu periksa lagi.';

  @override
  String get statusFailed => 'Belum diperiksa';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Ferret belum tahu apakah boleh mengontrol $_temp0. Periksa lagi.';
  }

  @override
  String get checkAgain => 'Periksa lagi';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Agar satu ponsel atau komputer dapat mengontrol $_temp0 tanpa bertanya, buka perangkatnya dari Beranda.';
  }

  @override
  String get settingsHostTitle => 'Penunjuk dan keyboard';

  @override
  String get settingsTouchpadTitle => 'Touchpad';

  @override
  String get summaryOn => 'Aktif';

  @override
  String get summaryOff => 'Nonaktif';

  @override
  String get summaryNeedsAccess => 'Perlu akses';

  @override
  String get summaryUnavailable => 'Belum tersedia';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Kontrol $_temp0 tanpa bertanya';
  }

  @override
  String get permissionAlwaysDetail =>
      'Anda tetap melihatnya setiap saat, dengan Hentikan kontrol.';

  @override
  String get permissionAlwaysOff =>
      'Kontrol nonaktif. Aktifkan di Pengaturan → Kontrol.';

  @override
  String get settingsHistoryTitle => 'Siapa yang mengontrol';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Belum ada perangkat yang mengontrol $_temp0.';
  }

  @override
  String get clearHistory => 'Hapus riwayat';

  @override
  String get settingsSpeed => 'Kecepatan touchpad';

  @override
  String get settingsSpeedBody =>
      'Seberapa jauh penunjuk bergerak untuk gerakan jari yang sama.';

  @override
  String get settingsNaturalScroll => 'Gulir alami';

  @override
  String get settingsNaturalScrollBody =>
      'Gerakkan dua jari ke atas untuk menggulir ke bawah, seperti di layar ponsel Anda.';

  @override
  String requesting(String device) {
    return 'Meminta izin $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Menunggu $device';
  }

  @override
  String waitingBody(String device) {
    return 'Di $device: klik Izinkan sekali. Pilih Selalu izinkan agar tidak ditanya lagi.';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get touchpadHint =>
      'Satu jari menggerakkan penunjuk. Ketuk untuk mengklik, tahan untuk klik kanan. Dua jari untuk menggulir. Ketuk, lalu geser untuk menyeret.';

  @override
  String get leftButton => 'Klik kiri';

  @override
  String get rightButton => 'Klik kanan';

  @override
  String get keyboardHint => 'Ketik di sini';

  @override
  String get showKeyboard => 'Keyboard';

  @override
  String get hideKeyboard => 'Sembunyikan keyboard';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Kiri';

  @override
  String get keyRight => 'Kanan';

  @override
  String get keyUp => 'Atas';

  @override
  String get keyDown => 'Bawah';

  @override
  String get mediaPrevious => 'Sebelumnya';

  @override
  String get mediaPlayPause => 'Putar atau jeda';

  @override
  String get mediaNext => 'Berikutnya';

  @override
  String get volumeDown => 'Kecilkan volume';

  @override
  String get volumeMute => 'Bisukan';

  @override
  String get volumeUp => 'Besarkan volume';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device menolak.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Tidak ada yang menjawab di $device.';
  }

  @override
  String deniedBusy(String device) {
    return 'Perangkat lain sedang mengontrol $device.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device perlu akses Aksesibilitas dulu. Di $device: buka Ferret dan izinkan.',
        'linux':
            '$device perlu akses tulis ke /dev/uinput, atau xdotool atau ydotool, dulu. Di $device: buka Ferret → Pengaturan → Kontrol untuk melihat yang diperlukan.',
        'other':
            '$device perlu izin untuk menggerakkan penunjuk dan mengetik dulu. Di $device: buka Ferret → Pengaturan → Kontrol dan klik Izinkan akses.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device belum dapat dikontrol. Perlu akses tulis ke /dev/uinput, atau xdotool atau ydotool. Di $device: buka Ferret → Pengaturan → Kontrol untuk melihat yang mana.',
        'other':
            '$device belum dapat dikontrol. Di $device: buka Ferret → Pengaturan → Kontrol untuk melihat alasannya.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'Kontrol nonaktif di $device. Di $device: buka Ferret → Pengaturan → Kontrol dan aktifkan.';
  }

  @override
  String deniedVersion(String device) {
    return '$device memakai Ferret versi lama. Perbarui Ferret di $device, lalu coba lagi.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Seseorang menghentikannya di $device.';
  }

  @override
  String get stoppedIdle => 'Dihentikan karena lama tidak ada input.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return '$device tidak lagi mengizinkan $_temp0 mengontrolnya.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device tidak dapat lagi menggerakkan penunjuk atau mengetik. Di $device: periksa akses Aksesibilitas.',
        'linux':
            '$device tidak dapat lagi menggerakkan penunjuk atau mengetik. Di $device: buka Ferret → Pengaturan → Kontrol dan periksa /dev/uinput, xdotool, atau ydotool.',
        'other':
            '$device tidak dapat lagi menggerakkan penunjuk atau mengetik. Di $device: buka Ferret → Pengaturan → Kontrol untuk melihat alasannya.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Koneksi ke $device terputus.';
  }

  @override
  String unreachable(String device) {
    return '$device tidak menjawab. Di $device: buka Ferret.';
  }

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String healthAsksFirst(String device) {
    return 'Bertanya dulu di $device';
  }

  @override
  String healthAlways(String device) {
    return 'Diizinkan di $device tanpa bertanya';
  }

  @override
  String healthControlling(String device) {
    return 'Sedang mengontrol $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Di $device: buka Ferret → Pengaturan → Kontrol dan klik Izinkan akses.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'Di $device: buka Ferret → Pengaturan → Kontrol untuk melihat yang diperlukan.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Di $device: buka Ferret → Pengaturan → Kontrol dan aktifkan Izinkan perangkat saya mengontrol $_temp0.';
  }

  @override
  String healthVersion(String device) {
    return 'Perlu pembaruan Ferret di $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'Di $device: perbarui Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device tidak menjawab terakhir kali';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'Di $device: buka Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Bertanya dulu sebelum mengontrol $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Boleh mengontrol $_temp0 tanpa bertanya';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Sedang mengontrol $_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Nonaktif di $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Buka Pengaturan → Kontrol dan aktifkan Izinkan perangkat saya mengontrol $_temp0.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Perlu akses Aksesibilitas di Mac ini',
        'windows': 'Perlu izin di PC ini',
        'other': 'Perlu izin di komputer ini',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Buka Pengaturan → Kontrol dan klik Izinkan akses.';

  @override
  String get healthHostUnavailable => 'Belum dapat dikontrol';

  @override
  String get healthHostUnavailableHelp =>
      'Buka Pengaturan → Kontrol untuk melihat yang diperlukan.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Perlu akses Aksesibilitas di $device',
        'linux': 'Perlu uinput, xdotool, atau ydotool di $device',
        'other': 'Perlu izin di $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device tidak dapat dikontrol';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Nonaktif di $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device mengunci $_temp0?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device meminta untuk mengunci layar sekarang. Pilih Selalu izinkan, dan lain kali layar langsung terkunci.';
  }

  @override
  String lockDevice(String device) {
    return 'Kunci $device';
  }

  @override
  String get lockShort => 'Kunci';

  @override
  String lockAsking(String device) {
    return 'Mengunci $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Jika diminta, jawab di $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device terkunci';
  }

  @override
  String lockDenied(String device) {
    return '$device menolak untuk dikunci';
  }

  @override
  String lockTimedOut(String device) {
    return '$device tidak menjawab';
  }

  @override
  String get lockTimedOutDetail =>
      'Tidak ada yang mengizinkan tepat waktu, atau perangkat offline.';

  @override
  String lockBusy(String device) {
    return '$device sedang menanyakan perangkat lain';
  }

  @override
  String lockTurnedOff(String device) {
    return 'Kontrol nonaktif di $device';
  }

  @override
  String get lockTurnedOffDetail =>
      'Aktifkan di sana, di Pengaturan → Kontrol.';

  @override
  String lockFailed(String device) {
    return '$device tidak dapat dikunci';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Kunci $_temp0 tanpa bertanya';
  }

  @override
  String get permissionLockDetail =>
      'Kunci dari ponsel, tanpa pertanyaan di sini.';

  @override
  String presentOn(String device) {
    return 'Presentasi di $device';
  }

  @override
  String get presentShort => 'Presentasi';

  @override
  String get presentTitle => 'Presentasi';

  @override
  String get presentNext => 'Berikutnya';

  @override
  String get presentPrevious => 'Sebelumnya';

  @override
  String get presentBlackScreen => 'Layar hitam';

  @override
  String get presentShowSlides => 'Tampilkan slide';

  @override
  String get presentTimerHint => 'Pengatur waktu mulai dari slide pertama';

  @override
  String get presentRestartTimer => 'Ketuk waktu untuk mengulang';

  @override
  String get presentWorksWith =>
      'Berfungsi dengan PowerPoint, Keynote, Google Slides, dan PDF dalam layar penuh, seperti pointer presentasi.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Izinkan $device memakai $_temp0 dengan keyboard dan mouse-nya?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Saat Anda beralih di $device, keyboard dan mouse-nya menggerakkan penunjuk, mengklik, dan mengetik di sini sampai Anda menghentikannya. Anda akan melihatnya setiap saat.';
  }

  @override
  String get settingsScreenTitle => 'Satu keyboard dan mouse';

  @override
  String get shortcutScreenNext => 'Keyboard dan mouse ke komputer berikutnya';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Keyboard dan mouse kembali ke $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Pakai keyboard dan mouse $_temp0 di komputer saya yang lain';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next mengirimnya ke komputer terhubung berikutnya, $home mengembalikannya. Setiap komputer akan bertanya saat pertama kali.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ menjadi Ctrl di PC atau komputer Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl menjadi ⌘ di Mac';

  @override
  String get settingsScreenSwapBody =>
      'Salin dan tempel bekerja sama di keduanya. Sudah menukar Ctrl dan ⌘ di pengaturan macOS? Matikan ini.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Aktif. $next menuju $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Aktif. Belum ada komputer tujuan: buka Ferret di komputer Anda yang lain.';

  @override
  String get settingsScreenAccess => 'Perlu Pemantauan Input dan Aksesibilitas';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Agar Ferret dapat menahan tombol dan penunjuk $_temp0 saat sedang di komputer lain. Jika pesan ini tetap muncul setelah Anda mengizinkan keduanya, keluar lalu buka Ferret lagi.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Aplikasi lain memakai $next atau $home, sehingga tombol itu tidak sampai ke Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next ke komputer berikutnya, $home kembali ke sini';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$next di $_temp0 mengirim keyboard dan mouse-nya ke komputer terhubung berikutnya, berurutan menurut nama. Tekan lagi sampai tiba di $device. $home mengembalikannya. $device akan bertanya saat pertama kali.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Buka Pengaturan → Kontrol dan aktifkan Pakai keyboard dan mouse $_temp0 di komputer saya yang lain.';
  }

  @override
  String activityScreenAway(String device) {
    return 'Keyboard dan mouse di $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home mengembalikannya';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Menunggu $device mengizinkan keyboard dan mouse Anda';
  }

  @override
  String get screenBringBack => 'Kembalikan';

  @override
  String get screenNoComputer => 'Belum ada komputer tujuan';

  @override
  String get screenNoComputerBody =>
      'Hubungkan Mac, PC, atau komputer Linux dengan Ferret dulu.';

  @override
  String get screenNeedsAccess => 'Ferret memerlukan dua izin';

  @override
  String get screenNeedsAccessBody =>
      'Izinkan Pemantauan Input dan Aksesibilitas di Pengaturan Sistem → Privasi & Keamanan, lalu tekan ⌃⌥→ lagi. Sakelar berwarna abu-abu? Di Mac kantor, tim IT Anda yang menentukan.';

  @override
  String get settingsScreenAccessLinux => 'Perlu membaca keyboard dan mouse';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret membacanya dari /dev/input, yang memerlukan grup input. Jalankan sudo usermod -aG input \$USER di terminal, lalu keluar dan masuk lagi.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret tidak bisa membaca keyboard dan mouse';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Jalankan sudo usermod -aG input \$USER di terminal, keluar dan masuk lagi, lalu tekan $next lagi.';
  }

  @override
  String get screenSecureInput => 'Kolom kata sandi sedang terbuka';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Selesaikan atau tutup, lalu tekan ⌃⌥→ lagi. Selama terbuka, macOS menyembunyikan ketikan Anda dari Ferret, sehingga tombol Anda tetap di $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app sedang menahan tombol Anda';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Keluar dari $app atau tutup kolom kata sandinya, lalu tekan ⌃⌥→ lagi. Aplikasi itu mengaktifkan input aman macOS, yang menyembunyikan ketikan Anda dari Ferret.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Tidak dapat menahan keyboard dan mouse $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Keyboard dan mouse Anda kembali ke $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device tidak menerima keyboard dan mouse Anda';
  }

  @override
  String screenLost(String device) {
    return '$device terputus';
  }

  @override
  String screenStopped(String device) {
    return '$device menghentikannya';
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
  String controlWithTouchpad(String device) {
    return 'Kontrol $device dengan touchpad dan keyboard';
  }
}
