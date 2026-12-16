// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class PhotosLocalizationsId extends PhotosLocalizations {
  PhotosLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Foto';

  @override
  String get back => 'Kembali';

  @override
  String get autoScreenshots => 'Tangkapan layar baru tiba dengan sendirinya';

  @override
  String autoScreenshotsBody(String device) {
    return 'Setiap tangkapan layar yang Anda ambil di $device masuk ke sini selama Ferret berjalan di keduanya.';
  }

  @override
  String get recent => 'Terbaru';

  @override
  String get select => 'Pilih';

  @override
  String get cancel => 'Batal';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Simpan $count foto',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Simpan';

  @override
  String get saving => 'Menyimpan…';

  @override
  String get openSaved => 'Buka';

  @override
  String get revealSaved => 'Tampilkan di folder';

  @override
  String get revealSavedFinder => 'Tampilkan di Finder';

  @override
  String get saved => 'Tersimpan di folder penerimaan Anda.';

  @override
  String get saveFailed => 'Tidak bisa menyimpannya. Coba lagi.';

  @override
  String limited(String device) {
    return '$device hanya membagikan foto yang Anda pilih.';
  }

  @override
  String get allowMore => 'Izinkan lebih banyak foto';

  @override
  String loading(String device) {
    return 'Memuat foto dari $device…';
  }

  @override
  String offline(String device) {
    return '$device offline. Fotonya tampil di sini setelah $device kembali.';
  }

  @override
  String unsupported(String device) {
    return '$device perlu Ferret yang lebih baru untuk membagikan foto.';
  }

  @override
  String failed(String device) {
    return '$device tidak menjawab.';
  }

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String notAllowedTitle(String device) {
    return '$device belum membagikan fotonya ke sini';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Foto Anda tetap di ponsel sampai Anda mengizinkannya. Di $device, buka $_temp0 di Ferret dan aktifkan sakelar foto di bawah Yang dapat dipakai.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret di $device belum bisa melihat foto';
  }

  @override
  String noPermissionBody(String device) {
    return 'Ponsel belum memberi Ferret akses foto. Izinkan di $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Tanya di $device';
  }

  @override
  String get askShort => 'Minta akses';

  @override
  String askedOnDevice(String device) {
    return 'Sebuah notifikasi menunggu di $device.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Buka Ferret di $device untuk melihat foto';
  }

  @override
  String unavailableBody(String device) {
    return '$device membagikan foto hanya selama Ferret terbuka di sana.';
  }

  @override
  String empty(String device) {
    return 'Belum ada foto di $device.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return 'Foto dari $device sedang disembunyikan di $_temp0.';
  }

  @override
  String kindPhoto(String date) {
    return 'Foto, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Tangkapan layar, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Video, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menyimpan $count foto dari $device',
      one: 'Menyimpan foto dari $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto dari $device tersimpan',
      one: 'Foto dari $device tersimpan',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Tangkapan layar dari $device';
  }

  @override
  String activityFailed(String device) {
    return 'Tidak bisa menyimpan foto dari $device';
  }

  @override
  String get activityInFolder => 'Ada di folder penerimaan Anda';

  @override
  String failOffline(String device) {
    return '$device offline.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac ini',
        'windows': 'PC ini',
        'other': 'komputer ini',
      },
    );
    return '$device tidak membagikan foto ke $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret di $device tidak bisa membaca foto.';
  }

  @override
  String failMissing(String device) {
    return 'Foto-foto itu sudah tidak ada di $device.';
  }

  @override
  String get failOther => 'Transfer berhenti. Coba lagi.';

  @override
  String permissionLabel(String device) {
    return 'Izinkan $device melihat foto Anda';
  }

  @override
  String permissionDetail(String device) {
    return 'Foto dan tangkapan layar terbaru, selama Ferret berjalan. $device bisa melihat dan menyimpan, tidak pernah menghapus.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret hanya melihat foto yang Anda pilih. Ubah di Pengaturan, Foto.';

  @override
  String get permissionDetailDenied =>
      'Akses foto nonaktif untuk Ferret. Aktifkan di Pengaturan, Foto.';

  @override
  String noticeAskTitle(String device) {
    return '$device ingin melihat foto Anda';
  }

  @override
  String get noticeAskBody => 'Ketuk untuk memilih apa yang bisa dilihat.';

  @override
  String get settingsFull => 'Ferret bisa melihat semua foto Anda.';

  @override
  String get settingsLimited => 'Ferret hanya melihat foto yang Anda pilih.';

  @override
  String get settingsDenied => 'Akses foto nonaktif untuk Ferret.';

  @override
  String get settingsNotAsked =>
      'Ferret meminta akses foto saat Anda membagikan foto ke komputer.';

  @override
  String get settingsUnavailable => 'Foto tidak bisa dibaca saat ini.';

  @override
  String get allowPhotos => 'Izinkan foto';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get settingsPerDevice =>
      'Pilih komputer mana yang melihat foto Anda di halaman masing-masing komputer, di bawah Yang dapat dipakai. Tidak ada yang pernah dihapus dari sini.';

  @override
  String settingsSharing(String devices) {
    return 'Dibagikan ke: $devices';
  }

  @override
  String get settingsSharingNone => 'Tidak dibagikan ke komputer mana pun.';

  @override
  String get dragHint =>
      'Seret foto ke aplikasi mana pun untuk menjatuhkannya di sana.';
}
