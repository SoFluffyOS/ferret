// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class PhotosLocalizationsTh extends PhotosLocalizations {
  PhotosLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'รูปภาพ';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get autoScreenshots => 'ภาพหน้าจอใหม่ส่งมาเอง';

  @override
  String autoScreenshotsBody(String device) {
    return 'ภาพหน้าจอที่คุณถ่ายบน $device ทุกภาพจะมาอยู่ที่นี่ขณะที่ Ferret ทำงานบนทั้งสองเครื่อง';
  }

  @override
  String get recent => 'ล่าสุด';

  @override
  String get select => 'เลือก';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึก $count รูปภาพ',
    );
    return '$_temp0';
  }

  @override
  String get save => 'บันทึก';

  @override
  String get saving => 'กำลังบันทึก…';

  @override
  String get openSaved => 'เปิด';

  @override
  String get revealSaved => 'แสดงในโฟลเดอร์';

  @override
  String get revealSavedFinder => 'แสดงใน Finder';

  @override
  String get saved => 'บันทึกในโฟลเดอร์สำหรับรับไฟล์ของคุณแล้ว';

  @override
  String get saveFailed => 'บันทึกไม่ได้ ลองอีกครั้ง';

  @override
  String limited(String device) {
    return '$device แชร์เฉพาะรูปภาพที่คุณเลือก';
  }

  @override
  String get allowMore => 'อนุญาตรูปภาพเพิ่ม';

  @override
  String loading(String device) {
    return 'กำลังโหลดรูปภาพจาก $device…';
  }

  @override
  String offline(String device) {
    return '$device ออฟไลน์ รูปภาพจะแสดงที่นี่เมื่อเครื่องกลับมา';
  }

  @override
  String unsupported(String device) {
    return '$device ต้องใช้ Ferret เวอร์ชันใหม่กว่าจึงจะแชร์รูปภาพได้';
  }

  @override
  String failed(String device) {
    return '$device ไม่ตอบสนอง';
  }

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String notAllowedTitle(String device) {
    return '$device ยังไม่ได้แชร์รูปภาพมาที่นี่';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'รูปภาพของคุณจะอยู่บนโทรศัพท์จนกว่าคุณจะอนุญาต บน $device ให้เปิด$_temp0ใน Ferret แล้วเปิดสวิตช์รูปภาพใต้สิ่งที่ใช้ได้';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret บน $device ยังมองไม่เห็นรูปภาพ';
  }

  @override
  String noPermissionBody(String device) {
    return 'โทรศัพท์ยังไม่ได้ให้สิทธิ์เข้าถึงรูปภาพแก่ Ferret อนุญาตบน $device';
  }

  @override
  String askOnDevice(String device) {
    return 'ถามบน $device';
  }

  @override
  String get askShort => 'ขอสิทธิ์เข้าถึง';

  @override
  String askedOnDevice(String device) {
    return 'มีการแจ้งเตือนรออยู่บน $device';
  }

  @override
  String unavailableTitle(String device) {
    return 'เปิด Ferret บน $device เพื่อดูรูปภาพ';
  }

  @override
  String unavailableBody(String device) {
    return '$device แชร์รูปภาพเฉพาะขณะที่ Ferret เปิดอยู่บนเครื่องนั้น';
  }

  @override
  String empty(String device) {
    return 'ยังไม่มีรูปภาพบน $device';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ตอนนี้รูปภาพจาก $device ถูกซ่อนบน$_temp0';
  }

  @override
  String kindPhoto(String date) {
    return 'รูปภาพ $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'ภาพหน้าจอ $date';
  }

  @override
  String kindVideo(String date) {
    return 'วิดีโอ $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังบันทึก $count รูปภาพจาก $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึก $count รูปภาพจาก $device แล้ว',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'ภาพหน้าจอจาก $device';
  }

  @override
  String activityFailed(String device) {
    return 'บันทึกรูปภาพจาก $device ไม่ได้';
  }

  @override
  String get activityInFolder => 'อยู่ในโฟลเดอร์สำหรับรับไฟล์ของคุณ';

  @override
  String failOffline(String device) {
    return '$device ออฟไลน์';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ไม่ได้แชร์รูปภาพกับ$_temp0';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret บน $device อ่านรูปภาพไม่ได้';
  }

  @override
  String failMissing(String device) {
    return 'รูปภาพเหล่านั้นไม่อยู่บน $device แล้ว';
  }

  @override
  String get failOther => 'การรับส่งหยุดลง ลองอีกครั้ง';

  @override
  String permissionLabel(String device) {
    return 'ให้ $device เห็นรูปภาพของคุณ';
  }

  @override
  String permissionDetail(String device) {
    return 'รูปภาพและภาพหน้าจอล่าสุด ขณะที่ Ferret ทำงานอยู่ $device ดูและบันทึกได้ แต่ลบไม่ได้เลย';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret เห็นเฉพาะรูปภาพที่คุณเลือก เปลี่ยนได้ในการตั้งค่า รูปภาพ';

  @override
  String get permissionDetailDenied =>
      'การเข้าถึงรูปภาพปิดอยู่สำหรับ Ferret เปิดได้ในการตั้งค่า รูปภาพ';

  @override
  String noticeAskTitle(String device) {
    return '$device ต้องการเห็นรูปภาพของคุณ';
  }

  @override
  String get noticeAskBody => 'แตะเพื่อเลือกสิ่งที่เห็นได้';

  @override
  String get settingsFull => 'Ferret เห็นรูปภาพทั้งหมดของคุณ';

  @override
  String get settingsLimited => 'Ferret เห็นเฉพาะรูปภาพที่คุณเลือก';

  @override
  String get settingsDenied => 'การเข้าถึงรูปภาพปิดอยู่สำหรับ Ferret';

  @override
  String get settingsNotAsked =>
      'Ferret จะขอสิทธิ์เข้าถึงรูปภาพเมื่อคุณแชร์รูปภาพกับคอมพิวเตอร์';

  @override
  String get settingsUnavailable => 'ตอนนี้อ่านรูปภาพไม่ได้';

  @override
  String get allowPhotos => 'อนุญาตรูปภาพ';

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get settingsPerDevice =>
      'เลือกคอมพิวเตอร์ที่เห็นรูปภาพของคุณได้ในหน้าของคอมพิวเตอร์แต่ละเครื่อง ใต้สิ่งที่ใช้ได้ จะไม่มีการลบอะไรจากที่นี่เลย';

  @override
  String settingsSharing(String devices) {
    return 'แชร์กับ: $devices';
  }

  @override
  String get settingsSharingNone => 'ไม่ได้แชร์กับคอมพิวเตอร์เครื่องใด';

  @override
  String get dragHint => 'ลากรูปภาพไปวางในแอปใดก็ได้';
}
