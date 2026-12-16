// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class MessagesLocalizationsId extends MessagesLocalizations {
  MessagesLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Pesan';

  @override
  String cardTitle(String phone) {
    return 'Pesan · $phone';
  }

  @override
  String get back => 'Kembali';

  @override
  String get explainer => 'Baca dan balas pesan teks Anda dari komputer.';

  @override
  String get explainerDetail =>
      'Ferret membaca pesan teks di ponsel ini dan hanya menampilkannya di komputer Anda sendiri. Tidak ada yang keluar dari jaringan Anda. Kontak memberi nama dan foto pada percakapan.';

  @override
  String get rcsNote =>
      'Chat di Google Pesan (RCS, yang ada titik-titik mengetik) tidak bisa dibaca aplikasi lain. Chat itu tetap sampai ke komputer Anda sebagai notifikasi, dan Anda bisa membalasnya di sana.';

  @override
  String get turnOn => 'Aktifkan';

  @override
  String get turnOff => 'Nonaktifkan';

  @override
  String get noTelephony =>
      'Perangkat ini tidak bisa mengirim atau menerima pesan teks, jadi tidak ada yang bisa dibagikan.';

  @override
  String get accessOff => 'Akses SMS nonaktif';

  @override
  String get accessStillOff =>
      'Masih nonaktif. Izinkan SMS agar Ferret bisa membaca pesan teks Anda.';

  @override
  String get accessHowTo =>
      'Ferret butuh SMS untuk membaca dan mengirim pesan teks, dan Kontak untuk menampilkan nama.';

  @override
  String get allowAccess => 'Izinkan akses';

  @override
  String get accessBlocked =>
      'Android tidak akan bertanya lagi. Buka setelan Ferret, ketuk Izin, lalu izinkan SMS dan Kontak.';

  @override
  String get openAppSettings => 'Buka setelan';

  @override
  String get openSettingsFailed =>
      'Tidak bisa membuka Setelan. Buka sendiri Setelan Android → Aplikasi → Ferret → Izin.';

  @override
  String get accessOn =>
      'Komputer Anda bisa membaca dan membalas pesan teks Anda';

  @override
  String get contactsOff =>
      'Kontak nonaktif, jadi percakapan menampilkan nomor, bukan nama.';

  @override
  String get sendOff =>
      'Pengiriman nonaktif, jadi balasan dari komputer Anda tidak akan terkirim.';

  @override
  String get offerDescription =>
      'Baca dan balas pesan teks dari komputer Anda.';

  @override
  String get phoneCardNeedsAccess =>
      'Pesan aktif, tetapi Ferret belum bisa membaca pesan teks di ponsel ini.';

  @override
  String get fix => 'Perbaiki';

  @override
  String get setUp => 'Siapkan';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan teks belum dibaca',
      zero: 'Tidak ada pesan teks belum dibaca',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Buka';

  @override
  String get conversationsEmpty => 'Belum ada percakapan.';

  @override
  String statusOffline(String name) {
    return '$name offline. Anda bisa membaca pesan tersimpan dan membalas setelah $name kembali.';
  }

  @override
  String statusChecking(String name) {
    return 'Menyambungkan ke $name…';
  }

  @override
  String statusOff(String name) {
    return 'Pesan nonaktif di $name. Di $name: Ferret → Lainnya → Pesan.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret di $name belum bisa membaca pesan teks. Di $name: buka Ferret dan izinkan SMS.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name tidak menjawab. Di $name: buka Ferret, lalu coba lagi.';
  }

  @override
  String get healthOk => 'Pesan teks dan balasan';

  @override
  String healthOff(String name) {
    return 'Nonaktif di $name';
  }

  @override
  String get healthNoAccess => 'Android menonaktifkan akses Ferret';

  @override
  String get healthChecking => 'Memeriksa…';

  @override
  String healthOffHelp(String name) {
    return 'Di $name: Ferret → Lainnya → Pesan.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'Di $name: buka Ferret dan izinkan SMS.';
  }

  @override
  String get healthOffThisPhone => 'Nonaktif di ponsel ini';

  @override
  String get healthOffThisPhoneHelp =>
      'Di ponsel ini: Pengaturan → Ke komputer Anda → Pesan.';

  @override
  String get settingsNeedsAccess => 'Perlu akses';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Perlu akses di $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name tidak menjawab';
  }

  @override
  String get retry => 'Coba lagi';

  @override
  String get syncing => 'Menyinkronkan percakapan terbaru…';

  @override
  String get loadingOlder => 'Memuat pesan lama…';

  @override
  String loadFailed(String name) {
    return 'Tidak bisa memuat pesan teks dari $name.';
  }

  @override
  String get pickConversation => 'Pilih percakapan';

  @override
  String get composerHint => 'Pesan teks';

  @override
  String get send => 'Kirim';

  @override
  String composerOffline(String name) {
    return 'Balas setelah $name kembali.';
  }

  @override
  String composerGroup(String name) {
    return 'Pesan grup butuh MMS, yang hanya bisa dikirim aplikasi pesan di $name. Balas di $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'Pengiriman nonaktif di $name. Di $name: buka Ferret dan izinkan SMS untuk membalas dari sini.';
  }

  @override
  String get sending => 'Mengirim…';

  @override
  String notSentBecause(String reason) {
    return 'Tidak terkirim. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name tidak terhubung.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret tidak diizinkan mengirim pesan teks di $name. Di $name: buka Ferret dan izinkan SMS.';
  }

  @override
  String get outcomeNoRecipient =>
      'Percakapan ini tidak punya tujuan pengiriman.';

  @override
  String outcomeGroup(String name) {
    return 'Pesan grup hanya bisa dikirim dari $name.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name tidak ada sinyal.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name tidak mengonfirmasi tepat waktu. Periksa percakapan di $name sebelum mengirim lagi.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name tidak bisa mengirimnya. Kirim lagi, atau kirim dari $name.';
  }

  @override
  String get retrySend => 'Kirim lagi';

  @override
  String get discard => 'Buang';

  @override
  String get kindFailed => 'Tidak terkirim';

  @override
  String get kindQueued => 'Menunggu dikirim';

  @override
  String get kindOutbox => 'Mengirim…';

  @override
  String get photo => 'Foto';

  @override
  String get video => 'Video';

  @override
  String get audio => 'Audio';

  @override
  String get contactCard => 'Kontak';

  @override
  String get attachment => 'Lampiran';

  @override
  String attachmentFrom(String name) {
    return '$name: Lampiran';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Hari ini';

  @override
  String get yesterday => 'Kemarin';

  @override
  String get you => 'Anda';

  @override
  String imageFailed(String name) {
    return 'Tidak bisa memuat gambar dari $name.';
  }

  @override
  String get rcsComputerNote =>
      'Chat RCS tidak tampil di sini. Chat itu datang bersama notifikasi ponsel Anda, tempat Anda bisa membalasnya.';

  @override
  String get replyAction => 'Balas';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Pesan teks baru di $device';
  }

  @override
  String get markReadAction => 'Tandai sudah dibaca';

  @override
  String get replyFailedTitle => 'Balasan tidak terkirim';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baru',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Tampilkan pesan teks baru sebagai notifikasi';

  @override
  String get notifyDetail =>
      'Dengan Balas, kecuali percakapannya sudah terbuka di sini.';

  @override
  String get forgetHistory => 'Lupakan pesan tersimpan';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Ferret menyimpan pesan teks terbaru di $_temp0 agar tetap tampil saat ponsel offline.';
  }

  @override
  String get forgetConfirmTitle => 'Lupakan pesan tersimpan?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Ini menghapus pesan teks yang tersimpan di $_temp0. Ponsel Anda tetap menyimpan semuanya.';
  }

  @override
  String get forgetConfirm => 'Lupakan';

  @override
  String get cancel => 'Batal';

  @override
  String get searchHint => 'Cari nama, nomor, dan pesan teks';

  @override
  String get searchNoMatch => 'Tidak ada percakapan yang cocok.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memeriksa $count percakapan di komputer ini.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Cari lebih jauh ke belakang';

  @override
  String get copyCode => 'Salin kode';

  @override
  String get codeCopied => 'Tersalin';
}
