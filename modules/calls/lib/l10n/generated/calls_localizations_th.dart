// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class CallsLocalizationsTh extends CallsLocalizations {
  CallsLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'การโทร';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get unknownCaller => 'ผู้โทรที่ไม่รู้จัก';

  @override
  String incomingOn(String device) {
    return 'สายเรียกเข้าบน $device';
  }

  @override
  String callingOn(String device) {
    return 'กำลังโทรจาก $device';
  }

  @override
  String onCallOn(String device) {
    return 'กำลังสนทนาบน $device';
  }

  @override
  String onHoldOn(String device) {
    return 'พักสายบน $device';
  }

  @override
  String get answer => 'รับสาย';

  @override
  String get decline => 'ปฏิเสธ';

  @override
  String get hangUp => 'วางสาย';

  @override
  String activityRinging(String caller, String device) {
    return '$caller กำลังโทรหา $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'กำลังสนทนากับ $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'กำลังโทรหา $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'พักสายกับ $caller';
  }

  @override
  String get silence => 'ปิดเสียง';

  @override
  String get silenced => 'ปิดเสียงเรียกเข้าแล้ว';

  @override
  String audioStays(String device) {
    return 'เสียงยังอยู่ที่ $device ในตอนนี้ ให้คุยบน $device หรือหูฟังของเครื่อง';
  }

  @override
  String get outcomeNoCall => 'สายนั้นจบไปแล้ว';

  @override
  String outcomeDisabled(String device) {
    return 'การโทรปิดอยู่บน $device บน $device: Ferret → ทำได้มากขึ้น → การโทร';
  }

  @override
  String outcomePermission(String device) {
    return '$device ยังไม่ได้อนุญาต บน $device: Ferret → การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ แล้วอนุญาตภายใต้การโทร';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'Android เวอร์ชันบน $device ทำสิ่งนี้ไม่ได้';
  }

  @override
  String get outcomeInvalidNumber => 'ดูไม่เหมือนหมายเลขโทรศัพท์';

  @override
  String outcomeFailed(String device) {
    return '$device ทำไม่สำเร็จ ลองทำบน $device';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device ไม่ตอบสนอง ตรวจสอบว่าเชื่อมต่ออยู่';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'สายเรียกเข้า · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'สายบน $device';
  }

  @override
  String get noticeMissedTitle => 'สายที่ไม่ได้รับ';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'โทร…';

  @override
  String dialerTitle(String device) {
    return 'โทรจาก $device';
  }

  @override
  String get numberLabel => 'หมายเลขโทรศัพท์';

  @override
  String get numberHint => 'พิมพ์หมายเลขที่จะโทร';

  @override
  String get call => 'โทร';

  @override
  String callStarted(String device) {
    return '$device กำลังโทรออก เสียงยังอยู่ที่ $device ในตอนนี้';
  }

  @override
  String get dialSection => 'การโทรใหม่';

  @override
  String get recentCalls => 'การโทรล่าสุด';

  @override
  String get recentEmpty => 'ไม่มีการโทรล่าสุด';

  @override
  String get recentLoading => 'กำลังโหลดการโทรล่าสุด…';

  @override
  String logUnreachable(String device) {
    return '$device ไม่ตอบสนอง ตรวจสอบว่าเชื่อมต่ออยู่';
  }

  @override
  String logPermission(String device) {
    return '$device ไม่อนุญาตให้ Ferret อ่านการโทรล่าสุด บน $device: Ferret → การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ แล้วอนุญาตบันทึกการโทรภายใต้การโทร';
  }

  @override
  String logDisabled(String device) {
    return 'การโทรปิดอยู่บน $device บน $device: Ferret → ทำได้มากขึ้น → การโทร';
  }

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get typeIncoming => 'สายเข้า';

  @override
  String get typeOutgoing => 'สายออก';

  @override
  String get typeMissed => 'ไม่ได้รับ';

  @override
  String get typeRejected => 'ปฏิเสธ';

  @override
  String get privateNumber => 'หมายเลขส่วนตัว';

  @override
  String get explainer => 'ดูว่าใครโทรเข้ามา และรับสายได้จากคอมพิวเตอร์';

  @override
  String get explainerDetail =>
      'Android จะขอสิทธิ์โทรศัพท์ บันทึกการโทร และรายชื่อติดต่อ การโทรจะส่งไปยังอุปกรณ์ที่จับคู่ของคุณเองเท่านั้น เสียงยังอยู่ที่โทรศัพท์เครื่องนี้ในตอนนี้';

  @override
  String get turnOn => 'เปิด';

  @override
  String get turnOff => 'ปิด';

  @override
  String get setUp => 'ตั้งค่า';

  @override
  String get fix => 'แก้ไข';

  @override
  String get phoneHomePaused =>
      'การโทรเปิดอยู่ แต่ Ferret ยังมองไม่เห็นการโทรของโทรศัพท์เครื่องนี้';

  @override
  String get permissionOff => 'Ferret ยังมองไม่เห็นการโทร';

  @override
  String get permissionStillOff =>
      'ยังปิดอยู่ Android จะไม่ถามอีก ให้อนุญาตในการตั้งค่าของแอป';

  @override
  String get permissionHowTo =>
      'อนุญาตโทรศัพท์เพื่อให้ Ferret บอกคอมพิวเตอร์ของคุณเมื่อมีสายเข้า';

  @override
  String get permissionHowToSettings =>
      'ในการตั้งค่าของแอป ให้เปิดการอนุญาต แล้วเลือกโทรศัพท์ จากนั้นแตะอนุญาต ทำแบบเดียวกันกับบันทึกการโทรและรายชื่อติดต่อ';

  @override
  String get allow => 'อนุญาตการเข้าถึง';

  @override
  String get allowRest => 'อนุญาตส่วนที่เหลือ';

  @override
  String get openSettings => 'เปิดการตั้งค่าแอป';

  @override
  String get openSettingsFailed =>
      'เปิดการตั้งค่าไม่ได้ ให้เปิดการตั้งค่า Android แล้วไปที่แอป จากนั้น Ferret แล้วการอนุญาต';

  @override
  String get ready => 'คอมพิวเตอร์ของคุณเห็นการโทรของโทรศัพท์เครื่องนี้';

  @override
  String get capNumbers => 'ใครโทรเข้ามา และการโทรล่าสุด';

  @override
  String get capContacts => 'ชื่อและรูปภาพ';

  @override
  String get capAnswer => 'รับสาย ปฏิเสธ และวางสาย';

  @override
  String get capDial => 'เริ่มการโทรจากคอมพิวเตอร์';

  @override
  String get audioOnPhone => 'เสียงการโทรยังอยู่ที่โทรศัพท์เครื่องนี้ในตอนนี้';

  @override
  String get showIncoming => 'แสดงสายเรียกเข้า';

  @override
  String get showIncomingDetail =>
      'การแจ้งเตือนพร้อมปุ่มรับสายและปฏิเสธเมื่อโทรศัพท์ของคุณมีสายเข้า';

  @override
  String get settingsAudio =>
      'เสียงการโทรยังอยู่ที่โทรศัพท์ในตอนนี้ Ferret รับสายให้ ส่วนคุณคุยบนโทรศัพท์หรือหูฟัง';

  @override
  String healthNoAnswer(String device) {
    return '$device ไม่ตอบสนอง';
  }

  @override
  String healthOff(String device) {
    return 'ปิดอยู่บน $device';
  }

  @override
  String get healthNeedsPermission => 'Android ปิดการเข้าถึงของ Ferret';

  @override
  String healthLimited(String device) {
    return 'แสดงการโทร รับสายที่ $device';
  }

  @override
  String get healthOk => 'รับสายและปฏิเสธ';

  @override
  String get healthChecking => 'กำลังตรวจสอบ…';

  @override
  String healthOffHelp(String device) {
    return 'บน $device: Ferret → ทำได้มากขึ้น → การโทร';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'บน $device: เปิด Ferret แล้วแตะแก้ไข';
  }

  @override
  String get healthLocalOffHelp =>
      'บนโทรศัพท์เครื่องนี้: การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ → การโทร';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'บน $device: เปิด Ferret สายถัดไปจะแสดงที่นั่น';
  }

  @override
  String get settingsNeedsAccess => 'ต้องมีสิทธิ์เข้าถึง';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'ต้องมีสิทธิ์เข้าถึงบน $device';
  }

  @override
  String get healthLocalOff => 'ปิดอยู่บนโทรศัพท์เครื่องนี้';

  @override
  String get healthLocalNeedsPermission => 'Android ปิดการเข้าถึงของ Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'สายล่าสุดไปไม่ถึง $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device เห็นการโทรของโทรศัพท์เครื่องนี้';
  }

  @override
  String get callBack => 'โทรกลับ';
}
