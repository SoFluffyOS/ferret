// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class CameraLocalizationsTh extends CameraLocalizations {
  CameraLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'กล้อง';

  @override
  String get takePhoto => 'ถ่ายรูป';

  @override
  String get scanDocument => 'สแกนเอกสาร';

  @override
  String askPhotoTitle(String device) {
    return '$device ต้องการรูปภาพ';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device ต้องการให้สแกนเอกสาร';
  }

  @override
  String get askBody => 'จะไม่มีการถ่ายจนกว่าคุณจะกดชัตเตอร์';

  @override
  String get askCapturing => 'กล้องเปิดอยู่';

  @override
  String get askTakePhoto => 'ถ่ายรูป';

  @override
  String get askScan => 'สแกน';

  @override
  String get askNotNow => 'ไว้ทีหลัง';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'แตะเพื่อตอบบน$_temp0';
  }

  @override
  String activityWaiting(String device) {
    return 'กำลังรอรูปภาพจาก $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'กำลังรอการสแกนจาก $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'ถ่ายที่ $device';
  }

  @override
  String activityReceiving(String device) {
    return 'กำลังรับรูปภาพจาก $device';
  }

  @override
  String activityPhoto(String device) {
    return 'รูปภาพจาก $device';
  }

  @override
  String activityScan(String device) {
    return 'การสแกนจาก $device';
  }

  @override
  String get activityOnClipboard => 'อยู่ในคลิปบอร์ดของคุณ';

  @override
  String get activityInFolder => 'อยู่ในโฟลเดอร์สำหรับรับไฟล์ของคุณ';

  @override
  String get copy => 'คัดลอก';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String endDeclined(String device) {
    return '$device ตอบว่าไว้ทีหลัง';
  }

  @override
  String endCancelled(String device) {
    return 'ไม่ได้ถ่ายรูปบน $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device ทำสิ่งนั้นไม่ได้';
  }

  @override
  String get endUnsupportedDetail =>
      'ไม่มีกล้องที่ Ferret เปิดได้ หรือไม่มีตัวสแกนเอกสาร';

  @override
  String endNoPermission(String device) {
    return 'ไม่มีสิทธิ์เข้าถึงกล้องบน $device';
  }

  @override
  String get endNoPermissionDetail =>
      'อนุญาตกล้องให้ Ferret ในการตั้งค่าของโทรศัพท์';

  @override
  String endBusy(String device) {
    return 'กล้องบน $device เปิดอยู่แล้ว';
  }

  @override
  String endOffline(String device) {
    return '$device ไม่ได้เชื่อมต่ออยู่';
  }

  @override
  String endFailed(String device) {
    return 'รูปภาพจาก $device ไม่มาถึง';
  }

  @override
  String endExpired(String device) {
    return 'ไม่มีใครถ่ายรูปบน $device';
  }
}
