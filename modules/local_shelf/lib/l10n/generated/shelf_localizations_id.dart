// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class ShelfLocalizationsId extends ShelfLocalizations {
  ShelfLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Rak sementara';

  @override
  String get barEmpty => 'Letakkan di sini untuk disimpan dulu';

  @override
  String get barDropOver => 'Lepas untuk menyimpan';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item, disembunyikan',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Buka daftar';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seret semua $count keluar',
      one: 'Seret keluar',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Kosongkan';

  @override
  String get clearTooltip => 'Keluarkan semuanya dari rak';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kosongkan $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keluarkan semua $count dari rak. File tetap di tempatnya.',
      one: 'Keluarkan dari rak. File tetap di tempatnya.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get remove => 'Hapus';

  @override
  String removeTooltip(String name) {
    return 'Keluarkan $name dari rak';
  }

  @override
  String get quickLook => 'Quick Look';

  @override
  String get showInFinder => 'Tampilkan di Finder';

  @override
  String get copy => 'Salin';

  @override
  String get missing => 'Dipindahkan atau dihapus';

  @override
  String get kindFile => 'File';

  @override
  String get kindFolder => 'Folder';

  @override
  String get kindImage => 'Gambar';

  @override
  String get kindText => 'Teks';

  @override
  String get kindLink => 'Tautan';

  @override
  String get copiedHere => 'Disalin';

  @override
  String get droppedHere => 'Dilepas';

  @override
  String fromDevice(String name) {
    return 'Dari $name';
  }

  @override
  String get hiddenItem => 'Disembunyikan';

  @override
  String get empty => 'Belum ada apa pun di rak';

  @override
  String get emptyNote =>
      'Letakkan file, foto, teks, atau tautan di kotak di bagian bawah. Semuanya tetap di komputer ini.';

  @override
  String get hiddenNote =>
      'Disembunyikan selama pratinjau pribadi nonaktif di komputer ini.';

  @override
  String get dragNote =>
      'Seret apa pun keluar ke aplikasi lain, atau ke perangkat untuk mengirimnya. Spasi menampilkan pratinjau.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dipilih',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Simpan salinan';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Yang Anda salin di sini atau di perangkat lain juga masuk ke rak, sampai Anda menutup Ferret. Kata sandi tidak pernah.',
        'day': 'Yang Anda salin di sini atau di perangkat lain juga masuk ke rak, selama sehari. Kata sandi tidak pernah.',
        'other': 'Yang Anda salin di sini atau di perangkat lain juga masuk ke rak, selama 7 hari. Kata sandi tidak pernah.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Hanya yang Anda letakkan yang tersimpan di sini. Ferret tidak memantau papan klip Anda untuk rak.';

  @override
  String get copiesFor => 'Simpan selama';

  @override
  String get copiesForTooltip =>
      'Berapa lama salinan tetap di rak. Yang Anda letakkan tetap ada sampai Anda mengeluarkannya.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Sampai ditutup',
        'day': '1 hari',
        'other': '7 hari',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Sampai Anda menutup Ferret',
        'day': 'Selama sehari',
        'other': 'Selama 7 hari',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Menyimpan salinan';

  @override
  String get summaryDropped => 'Hanya yang Anda letakkan';

  @override
  String get back => 'Kembali';

  @override
  String get reachTitle => 'Saat Anda menyeret';

  @override
  String get springOpen => 'Buka saat diarahkan';

  @override
  String get springOpenBody =>
      'Tahan seretan di ikon bar menu dan Ferret terbuka dengan rak, setelah jeda spring-loading Mac Anda.';

  @override
  String get boxOnDrag => 'Kotak saat menyeret';

  @override
  String get boxOnDragBody =>
      'Rak kecil muncul di sisi layar saat Anda menyeret file atau foto. Tahan fn untuk melewatkannya sekali.';

  @override
  String get boxShows => 'Muncul';

  @override
  String get boxShowsTooltip =>
      'Kapan kotak muncul: saat seretan Anda mendekati sisi layar, atau begitu Anda mulai menyeret.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Di tepi',
        'other': 'Langsung',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Saat saya menyeret ke tepi',
        'other': 'Begitu saya menyeret',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Goyang untuk menampilkan';

  @override
  String get shakeBody =>
      'Goyangkan penunjuk saat menyeret dan rak muncul tepat di sebelahnya.';

  @override
  String get sensitivity => 'Sensitivitas';

  @override
  String get sensitivityTooltip =>
      'Seberapa kuat goyangan yang dibutuhkan. Tinggi butuh paling sedikit.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Rendah',
        'normal': 'Normal',
        'other': 'Tinggi',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Tahan ⇧ saja';

  @override
  String get shiftSummonsBody =>
      'Tahan ⇧ saat menyeret untuk memunculkan rak tanpa menggoyang.';

  @override
  String get ignoredTitle => 'Abaikan seretan dari';

  @override
  String get ignoredNone =>
      'Tidak ada aplikasi. Seretan dari semua aplikasi bisa memunculkan rak.';

  @override
  String get ignoredAdd => 'Tambah aplikasi';

  @override
  String get ignoredAddTooltip =>
      'Pilih aplikasi terbuka yang seretannya tidak pernah memunculkan rak.';

  @override
  String ignoredRemove(String app) {
    return 'Berhenti mengabaikan $app';
  }

  @override
  String get iconDropTitle => 'Meletakkan di ikon';

  @override
  String get iconDropTooltip =>
      'Yang terjadi saat Anda melepas di ikon bar menu tanpa menunggunya terbuka.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Perangkat terakhir',
        'shelf': 'Rak',
        'other': 'Tanya',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Kirim ke perangkat terakhir saya',
        'shelf': 'Taruh di rak',
        'other': 'Tanya setiap kali',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'File dikirim ke satu-satunya perangkat yang terhubung, atau yang terakhir Anda pakai, dengan waktu 3 detik untuk membatalkan. Teks dan tautan masuk ke rak.',
        'shelf': 'Semua yang Anda letakkan tetap di Mac ini, di rak.',
        'other': 'Ferret terbuka begitu seretan Anda sampai di ikon, jadi Anda memilih perangkat atau rak.',
      },
    );
    return '$_temp0';
  }
}
