// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class DropLocalizationsId extends DropLocalizations {
  DropLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'File';

  @override
  String get cardEmpty =>
      'Letakkan file di sini untuk mengirimnya ke perangkat Anda.';

  @override
  String get cardEmptyPhone =>
      'Kirim foto dan file ke perangkat Anda yang lain.';

  @override
  String get otherApps => 'Izinkan ponsel lain mengirim file kepada Anda';

  @override
  String get sendFiles => 'Kirim file';

  @override
  String activityFrom(String what, String device) {
    return '$what dari $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what ke $device';
  }

  @override
  String get activityText => 'Teks';

  @override
  String activitySavedTo(String folder) {
    return 'Disimpan di $folder';
  }

  @override
  String get activitySaved => 'Tersimpan';

  @override
  String get activitySent => 'Terkirim';

  @override
  String activityProgress(String done, String total) {
    return '$done dari $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done dari $total · sisa $eta';
  }

  @override
  String get activityWaiting => 'Menunggu jawaban…';

  @override
  String activityOffer(String device) {
    return '$device ingin mengirim';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Tampilkan di Finder';

  @override
  String get guestTitle => 'Terima file lewat Quick Share atau LocalSend';

  @override
  String get guestTitleLocalSend => 'Terima file lewat LocalSend';

  @override
  String get guestBody =>
      'Seseorang yang belum dipasangkan bisa mengirim satu file ke sini lewat Quick Share, LocalSend, atau Ferret. Mereka tidak bisa melihat hal lain di sini. Tertutup setelah 10 menit atau begitu file tiba.';

  @override
  String get guestBodyLocalSend =>
      'Seseorang yang belum dipasangkan bisa mengirim satu file ke sini lewat LocalSend atau Ferret. Mereka tidak bisa melihat hal lain di sini. Tertutup setelah 10 menit atau begitu file tiba.';

  @override
  String get guestBodyFerret =>
      'Seseorang yang belum dipasangkan bisa mengirim satu file ke sini lewat Ferret. Mereka tidak bisa melihat hal lain di sini. Tertutup setelah 10 menit atau begitu file tiba.';

  @override
  String get guestBodyQuickShare =>
      'Seseorang yang belum dipasangkan bisa mengirim satu file ke sini lewat Quick Share atau Ferret. Mereka tidak bisa melihat hal lain di sini. Tertutup setelah 10 menit atau begitu file tiba.';

  @override
  String get guestTitleQuickShare => 'Terima file lewat Quick Share';

  @override
  String get guestTitleFerret => 'Terima file lewat Ferret';

  @override
  String get guestAction => 'Izinkan sekali';

  @override
  String get guestWaiting =>
      'Terbuka untuk satu file dari tamu. Di perangkat mereka, pilih nama di bawah, dan Anda menyetujuinya lebih dulu. Ditutup begitu file tiba.';

  @override
  String get guestUnseen =>
      'Tidak muncul di perangkat mereka? Wi-Fi hotel dan tamu sering memisahkan perangkat. Coba hotspot ponsel.';

  @override
  String get clearFinished => 'Hapus yang selesai';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Teks';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Menunggu $device menerima…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device ingin mengirim ini';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'Ke $device · $done dari $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'Dari $device · $done dari $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/dtk';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/dtk · sisa $eta';
  }

  @override
  String get statusVerifying => 'Memeriksa file…';

  @override
  String statusSent(String device) {
    return 'Terkirim ke $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Tersimpan ✓ · dari $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'Dari $device';
  }

  @override
  String get statusCancelled => 'Dibatalkan';

  @override
  String get statusDeclined => 'Ditolak';

  @override
  String failureDeclined(String device) {
    return '$device menolak.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device tidak menjawab tepat waktu.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device offline. Dilanjutkan saat $device kembali.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device offline. Dilanjutkan saat $device kembali.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'Dijeda di $done dari $total. Dilanjutkan saat $device kembali.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Menunggu $device. Dilanjutkan begitu $device kembali.';
  }

  @override
  String noticePaused(String device) {
    return 'Dijeda dengan $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device tidak terhubung. Di $device: buka Ferret, lalu coba lagi di sini.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device perlu Ferret yang lebih baru untuk menerima file.';
  }

  @override
  String get failureStorage =>
      'Tidak bisa menyimpan file. Periksa ruang kosong dan folder penerimaan.';

  @override
  String failureStorageSending(String device) {
    return '$device tidak bisa menyimpan file. Mungkin ruangnya penuh.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Ruang tidak cukup untuk $name: butuh $needed, tersisa $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return 'Ruang di $device penuh: butuh $needed, tersisa $free';
  }

  @override
  String get actionStorageSettings => 'Buka Pengaturan';

  @override
  String get failureChecksum => 'File tiba dalam keadaan rusak.';

  @override
  String get failureSourceChanged =>
      'File berubah atau dipindahkan saat dikirim.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device membatalkan.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device kehilangan jejak transfer ini. Kirim lagi.';
  }

  @override
  String failureProtocol(String device) {
    return 'Ada yang salah dengan $device.';
  }

  @override
  String get actionOpen => 'Buka';

  @override
  String get actionReveal => 'Tampilkan di folder';

  @override
  String get actionRetry => 'Coba lagi';

  @override
  String get actionResume => 'Lanjutkan';

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionAccept => 'Terima';

  @override
  String get actionDecline => 'Tolak';

  @override
  String get actionCopy => 'Salin';

  @override
  String get actionDismiss => 'Tutup';

  @override
  String noticeSending(String device) {
    return 'Mengirim ke $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Menerima dari $device';
  }

  @override
  String noticeSent(String device) {
    return 'Terkirim ke $device';
  }

  @override
  String noticeText(String device) {
    return 'Teks dari $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Transfer dengan $device berhenti';
  }

  @override
  String noticeOffer(String device) {
    return '$device ingin mengirim sesuatu kepada Anda';
  }

  @override
  String get noticeNoDevice => 'Tidak ada perangkat tujuan';

  @override
  String get noticeNoDeviceBody =>
      'Buka Ferret di salah satu perangkat Anda, lalu coba lagi.';

  @override
  String get noticeNothing => 'Tidak ada yang dikirim';

  @override
  String get noticeNothingBody =>
      'Folder belum bisa dikirim. Pilih file di dalamnya.';

  @override
  String get pickerTitle => 'Kirim ke perangkat mana?';

  @override
  String get settingsReceiveFolder => 'Folder penerimaan';

  @override
  String get settingsChange => 'Ubah…';

  @override
  String get settingsUseDefault => 'Pakai default';

  @override
  String get settingsFolderName => 'Nama folder di Unduhan';

  @override
  String get settingsSave => 'Simpan';

  @override
  String get settingsAutoAccept => 'Terima dari perangkat saya';

  @override
  String get settingsAutoAcceptBody =>
      'File dari perangkat Anda yang dipasangkan langsung masuk ke folder penerimaan. Nonaktifkan untuk menyetujui satu per satu.';

  @override
  String failurePinRequired(String device) {
    return '$device meminta PIN. Tanyakan ke pemiliknya, lalu masukkan.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'PIN salah terlalu sering untuk $device. Tunggu sebentar, lalu coba lagi.';
  }

  @override
  String failureBusy(String device) {
    return '$device sedang sibuk dengan transfer lain. Coba lagi setelah selesai.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Tidak bisa menjangkau $device. Di $device: biarkan LocalSend terbuka, di Wi-Fi yang sama.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device bukan perangkat seperti yang diakuinya. Tidak ada yang terkirim.';
  }

  @override
  String get actionEnterPin => 'Masukkan PIN';

  @override
  String pinTitle(String device) {
    return 'PIN untuk $device';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'Kirim';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Sidik $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lainnya',
    );
    return '$names dan $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device tidak dipasangkan dengan Ferret. Terima hanya jika Anda memang menunggunya.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Mencari perangkat LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'Tidak ada perangkat LocalSend. Di perangkat lain: buka LocalSend, di Wi-Fi yang sama.';

  @override
  String get pickerNoDevices => 'Tidak ada perangkat Anda yang terhubung.';

  @override
  String get pickerSearchAgain => 'Cari lagi';

  @override
  String get pickerLinkTitle => 'Kirim tautan ke perangkat mana?';

  @override
  String get pickerOpenTitle => 'Atau buka di sana';

  @override
  String pickerOpenOn(String device) {
    return 'Buka di $device';
  }

  @override
  String noticeGone(String device) {
    return 'Tidak menemukan $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'Di $device: buka LocalSend, lalu kirim lagi.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Izinkan perangkat dengan aplikasi LocalSend mengirim ke sini.';

  @override
  String get receiveStarting => 'Mengaktifkan…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Terlihat sebagai $alias · sisa $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Terlihat sebagai $alias · tetap aktif';
  }

  @override
  String get receiveCannotListen =>
      'Tidak bisa dimulai. Firewall atau aplikasi lain mungkin memblokirnya.';

  @override
  String get receiveNoIdentity =>
      'Tidak bisa menyiapkan perangkat ini untuk LocalSend.';

  @override
  String get receiveTurnOn => 'Izinkan 10 menit';

  @override
  String get receiveTryAgain => 'Coba lagi';

  @override
  String get receiveStop => 'Hentikan';

  @override
  String get settingsLocalSend => 'Bekerja dengan LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Kirim file ke perangkat yang menjalankan aplikasi LocalSend, dan terima dari mereka saat Anda mengaktifkannya. Setiap file dari LocalSend bertanya dulu.';

  @override
  String get settingsReceiveAlways => 'Selalu terima dari LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Membuat perangkat ini tetap terlihat oleh perangkat LocalSend di jaringan Anda, juga setelah dimulai ulang. Jika nonaktif, terlihat selama 10 menit saat Anda memintanya.';

  @override
  String failureConnectionLost(String device) {
    return 'Koneksi ke $device terputus. Di $device: kirim lagi.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Ada yang salah dengan $device. Di $device: kirim lagi.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. Harus sama dengan yang ada di $device.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Kode $code. Harus sama dengan yang ada di $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Kode $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Pastikan $device menampilkan kode $code.';
  }

  @override
  String get pickerGuest => 'Ferret, belum dipasangkan';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Izinkan ponsel Android tanpa Ferret mengirim ke sini.';

  @override
  String get quickShareFinishing =>
      'Tidak lagi terlihat. Menyelesaikan transfer…';

  @override
  String get quickShareCannotAdvertise =>
      'Tidak bisa menjadi terlihat. Firewall atau VPN mungkin memblokirnya.';

  @override
  String get quickShareTurnOn => 'Tampilkan 10 menit';

  @override
  String get settingsQuickShare => 'Bekerja dengan Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Ponsel Android bisa mengirim file ke perangkat ini dengan Quick Share selama Anda membuatnya terlihat. Setiap file bertanya dulu.';

  @override
  String get healthOk => 'Belum ada yang terkirim';

  @override
  String healthArrive(String folder) {
    return 'Tiba di $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name menerima kiriman terakhir Anda';
  }

  @override
  String healthLastReceived(String name) {
    return 'Kiriman terakhir dari $name sudah tiba';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name menolak kiriman terakhir Anda';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Anda menolak kiriman terakhir dari $name';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name membatalkan transfer terakhir';
  }

  @override
  String get healthCancelledHere => 'Anda membatalkan transfer terakhir';

  @override
  String healthNoAnswerThere(String name) {
    return '$name tidak menjawab saat terakhir kali Anda mengirim';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Kiriman terakhir dari $name tidak diterima tepat waktu';
  }

  @override
  String get healthSendAgain => 'Kirim file lagi dari sini.';

  @override
  String healthSendAgainThere(String name) {
    return 'Di $name: kirim file lagi.';
  }

  @override
  String summaryFolder(String folder) {
    return 'Ke $folder';
  }

  @override
  String get summaryOff => 'Nonaktif';

  @override
  String get summaryAlwaysReceives => 'Selalu menerima';

  @override
  String get summaryReceivingNow => 'Sedang menerima';

  @override
  String get summaryReceivesOnAsk => 'Menerima saat Anda mengizinkan';

  @override
  String get summaryCannotReceive => 'Tidak bisa menerima saat ini';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds dtk',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours j',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return 'Letakkan file di sini untuk mengirimnya ke $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Pilih foto dan file untuk dikirim ke $device.';
  }

  @override
  String get filesChoose => 'Pilih file…';

  @override
  String filesOffline(String device) {
    return '$device tidak terhubung. Kirim file setelah terhubung.';
  }

  @override
  String get filesRecent => 'Terkirim dan diterima';

  @override
  String filesNone(String device) {
    return 'File yang Anda kirim ke $device, dan yang dikirimnya kepada Anda, tampil di sini.';
  }

  @override
  String get back => 'Kembali';

  @override
  String progressWeak(String progress) {
    return 'Sinyal lemah · $progress';
  }

  @override
  String get actionTryAll => 'Coba semua lagi';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret di $device terlalu lama untuk folder. Perbarui, atau kirim file-nya.';
  }

  @override
  String get actionSendLoose => 'Kirim file-nya';

  @override
  String get filesChooseFolder => 'Pilih folder…';

  @override
  String get sendFolder => 'Kirim folder';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total file',
      one: '1 file',
    );
    return '$done dari $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tautan atau file khusus dilewati',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'File › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad ini',
        'other': 'iPhone ini',
      },
    );
    return 'Biarkan Ferret terbuka di $_temp0 selama mereka mengirim.';
  }

  @override
  String get heldTitle => 'Kirim yang masuk saat Ferret terkunci?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dibagikan ke Ferret saat terkunci.',
      one: '1 item dibagikan ke Ferret saat terkunci.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Kirim';

  @override
  String get heldDiscard => 'Buang';
}
