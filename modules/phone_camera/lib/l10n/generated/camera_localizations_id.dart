// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class CameraLocalizationsId extends CameraLocalizations {
  CameraLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get title => 'Kamera';

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get scanDocument => 'Pindai dokumen';

  @override
  String askPhotoTitle(String device) {
    return '$device meminta foto';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device meminta pindaian dokumen';
  }

  @override
  String get askBody =>
      'Tidak ada yang diambil sampai Anda menekan tombol rana.';

  @override
  String get askCapturing => 'Kamera terbuka.';

  @override
  String get askTakePhoto => 'Ambil foto';

  @override
  String get askScan => 'Pindai';

  @override
  String get askNotNow => 'Nanti saja';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet ini',
        'other': 'ponsel ini',
      },
    );
    return 'Ketuk untuk menjawab di $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'Menunggu foto dari $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Menunggu pindaian dari $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Ambil di $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Mengambil gambar dari $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Foto dari $device';
  }

  @override
  String activityScan(String device) {
    return 'Pindaian dari $device';
  }

  @override
  String get activityOnClipboard => 'Ada di papan klip Anda';

  @override
  String get activityInFolder => 'Ada di folder penerimaan Anda';

  @override
  String get copy => 'Salin';

  @override
  String get cancel => 'Batal';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String endDeclined(String device) {
    return '$device menjawab nanti saja';
  }

  @override
  String endCancelled(String device) {
    return 'Tidak ada gambar yang diambil di $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device tidak bisa mengambilnya';
  }

  @override
  String get endUnsupportedDetail =>
      'Tidak ada kamera yang bisa dibuka Ferret, atau tidak ada pemindai dokumen.';

  @override
  String endNoPermission(String device) {
    return 'Tidak ada akses kamera di $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Izinkan kamera untuk Ferret di pengaturan ponsel.';

  @override
  String endBusy(String device) {
    return 'Kamera di $device sudah terbuka';
  }

  @override
  String endOffline(String device) {
    return '$device tidak terhubung';
  }

  @override
  String endFailed(String device) {
    return 'Gambar dari $device tidak sampai';
  }

  @override
  String endExpired(String device) {
    return 'Tidak ada yang mengambil foto di $device';
  }
}
