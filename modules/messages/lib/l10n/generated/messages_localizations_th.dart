// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class MessagesLocalizationsTh extends MessagesLocalizations {
  MessagesLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'ข้อความ';

  @override
  String cardTitle(String phone) {
    return 'ข้อความ · $phone';
  }

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get explainer => 'อ่านและตอบข้อความของคุณได้จากคอมพิวเตอร์';

  @override
  String get explainerDetail =>
      'Ferret อ่านข้อความบนโทรศัพท์เครื่องนี้และแสดงเฉพาะบนคอมพิวเตอร์ของคุณเองเท่านั้น ไม่มีอะไรออกนอกเครือข่ายของคุณ รายชื่อติดต่อช่วยให้การสนทนามีชื่อและรูปภาพ';

  @override
  String get rcsNote =>
      'แชทใน Google Messages (RCS ที่มีจุดแสดงการพิมพ์) แอปอื่นอ่านไม่ได้ แต่ยังส่งมาถึงคอมพิวเตอร์ของคุณเป็นการแจ้งเตือน และคุณตอบได้ที่นั่น';

  @override
  String get turnOn => 'เปิด';

  @override
  String get turnOff => 'ปิด';

  @override
  String get noTelephony =>
      'อุปกรณ์นี้ส่งหรือรับข้อความไม่ได้ จึงไม่มีอะไรให้แชร์';

  @override
  String get accessOff => 'การเข้าถึง SMS ปิดอยู่';

  @override
  String get accessStillOff =>
      'ยังปิดอยู่ อนุญาต SMS เพื่อให้ Ferret อ่านข้อความของคุณได้';

  @override
  String get accessHowTo =>
      'Ferret ต้องใช้ SMS เพื่ออ่านและส่งข้อความ และรายชื่อติดต่อเพื่อแสดงชื่อ';

  @override
  String get allowAccess => 'อนุญาตการเข้าถึง';

  @override
  String get accessBlocked =>
      'Android จะไม่ถามอีก เปิดการตั้งค่าของ Ferret แตะการอนุญาต แล้วอนุญาต SMS และรายชื่อติดต่อ';

  @override
  String get openAppSettings => 'เปิดการตั้งค่า';

  @override
  String get openSettingsFailed =>
      'เปิดการตั้งค่าไม่ได้ ให้เปิดการตั้งค่า Android → แอป → Ferret → การอนุญาต ด้วยตัวเอง';

  @override
  String get accessOn => 'คอมพิวเตอร์ของคุณอ่านและตอบข้อความได้';

  @override
  String get contactsOff =>
      'รายชื่อติดต่อปิดอยู่ การสนทนาจึงแสดงเป็นหมายเลขแทนชื่อ';

  @override
  String get sendOff => 'การส่งปิดอยู่ คำตอบจากคอมพิวเตอร์จึงจะไม่ถูกส่งออกไป';

  @override
  String get offerDescription => 'อ่านและตอบข้อความได้จากคอมพิวเตอร์';

  @override
  String get phoneCardNeedsAccess =>
      'ข้อความเปิดอยู่ แต่ Ferret ยังอ่านข้อความของโทรศัพท์เครื่องนี้ไม่ได้';

  @override
  String get fix => 'แก้ไข';

  @override
  String get setUp => 'ตั้งค่า';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้อความที่ยังไม่ได้อ่าน $count ข้อความ',
      zero: 'ไม่มีข้อความที่ยังไม่ได้อ่าน',
    );
    return '$_temp0';
  }

  @override
  String get open => 'เปิด';

  @override
  String get conversationsEmpty => 'ยังไม่มีการสนทนา';

  @override
  String statusOffline(String name) {
    return '$name ออฟไลน์ คุณอ่านข้อความที่บันทึกไว้ได้ และตอบได้เมื่อเครื่องกลับมา';
  }

  @override
  String statusChecking(String name) {
    return 'กำลังเชื่อมต่อกับ $name…';
  }

  @override
  String statusOff(String name) {
    return 'ข้อความปิดอยู่บน $name บน $name: Ferret → ทำได้มากขึ้น → ข้อความ';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret บน $name ยังอ่านข้อความไม่ได้ บน $name: เปิด Ferret แล้วอนุญาต SMS';
  }

  @override
  String statusUnreachable(String name) {
    return '$name ไม่ตอบสนอง บน $name: เปิด Ferret แล้วลองอีกครั้ง';
  }

  @override
  String get healthOk => 'ข้อความและการตอบกลับ';

  @override
  String healthOff(String name) {
    return 'ปิดอยู่บน $name';
  }

  @override
  String get healthNoAccess => 'Android ปิดการเข้าถึงของ Ferret';

  @override
  String get healthChecking => 'กำลังตรวจสอบ…';

  @override
  String healthOffHelp(String name) {
    return 'บน $name: Ferret → ทำได้มากขึ้น → ข้อความ';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'บน $name: เปิด Ferret แล้วอนุญาต SMS';
  }

  @override
  String get healthOffThisPhone => 'ปิดอยู่บนโทรศัพท์เครื่องนี้';

  @override
  String get healthOffThisPhoneHelp =>
      'บนโทรศัพท์เครื่องนี้: การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ → ข้อความ';

  @override
  String get settingsNeedsAccess => 'ต้องมีสิทธิ์เข้าถึง';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'ต้องมีสิทธิ์เข้าถึงบน $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name ไม่ตอบสนอง';
  }

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get syncing => 'กำลังซิงค์การสนทนาล่าสุด…';

  @override
  String get loadingOlder => 'กำลังโหลดข้อความเก่า…';

  @override
  String loadFailed(String name) {
    return 'โหลดข้อความจาก $name ไม่ได้';
  }

  @override
  String get pickConversation => 'เลือกการสนทนา';

  @override
  String get composerHint => 'ข้อความ';

  @override
  String get send => 'ส่ง';

  @override
  String composerOffline(String name) {
    return 'ตอบได้เมื่อ $name กลับมา';
  }

  @override
  String composerGroup(String name) {
    return 'ข้อความกลุ่มต้องใช้ MMS ซึ่งส่งได้เฉพาะแอปข้อความของ $name ให้ตอบบน $name';
  }

  @override
  String composerNoSend(String name) {
    return 'การส่งปิดอยู่บน $name บน $name: เปิด Ferret แล้วอนุญาต SMS เพื่อตอบจากที่นี่';
  }

  @override
  String get sending => 'กำลังส่ง…';

  @override
  String notSentBecause(String reason) {
    return 'ไม่ได้ส่ง $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name ไม่ได้เชื่อมต่ออยู่';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret ไม่ได้รับอนุญาตให้ส่งข้อความบน $name บน $name: เปิด Ferret แล้วอนุญาต SMS';
  }

  @override
  String get outcomeNoRecipient => 'การสนทนานี้ไม่มีผู้รับ';

  @override
  String outcomeGroup(String name) {
    return 'ส่งข้อความกลุ่มได้จาก $name เท่านั้น';
  }

  @override
  String outcomeNoService(String name) {
    return '$name ไม่มีสัญญาณ';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name ไม่ยืนยันทันเวลา ตรวจสอบการสนทนาบน $name ก่อนส่งอีกครั้ง';
  }

  @override
  String outcomeFailed(String name) {
    return '$name ส่งไม่ได้ ส่งอีกครั้ง หรือส่งจาก $name';
  }

  @override
  String get retrySend => 'ส่งอีกครั้ง';

  @override
  String get discard => 'ทิ้ง';

  @override
  String get kindFailed => 'ส่งไม่สำเร็จ';

  @override
  String get kindQueued => 'รอส่ง';

  @override
  String get kindOutbox => 'กำลังส่ง…';

  @override
  String get photo => 'รูปภาพ';

  @override
  String get video => 'วิดีโอ';

  @override
  String get audio => 'เสียง';

  @override
  String get contactCard => 'รายชื่อติดต่อ';

  @override
  String get attachment => 'ไฟล์แนบ';

  @override
  String attachmentFrom(String name) {
    return '$name: ไฟล์แนบ';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'วันนี้';

  @override
  String get yesterday => 'เมื่อวาน';

  @override
  String get you => 'คุณ';

  @override
  String imageFailed(String name) {
    return 'โหลดรูปภาพจาก $name ไม่ได้';
  }

  @override
  String get rcsComputerNote =>
      'แชท RCS ไม่แสดงที่นี่ แต่จะมาพร้อมการแจ้งเตือนของโทรศัพท์ ซึ่งคุณตอบได้';

  @override
  String get replyAction => 'ตอบกลับ';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'ข้อความใหม่บน $device';
  }

  @override
  String get markReadAction => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get replyFailedTitle => 'ไม่ได้ส่งคำตอบ';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใหม่ $count',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'แสดงข้อความใหม่เป็นการแจ้งเตือน';

  @override
  String get notifyDetail =>
      'พร้อมตอบกลับ เว้นแต่จะเปิดการสนทนานั้นอยู่ที่นี่แล้ว';

  @override
  String get forgetHistory => 'ลืมข้อความที่บันทึกไว้';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'Ferret เก็บข้อความล่าสุดไว้บน$_temp0 เพื่อให้แสดงได้ขณะที่โทรศัพท์ออฟไลน์';
  }

  @override
  String get forgetConfirmTitle => 'ลืมข้อความที่บันทึกไว้หรือไม่';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'การทำเช่นนี้จะลบข้อความที่บันทึกไว้บน$_temp0 โทรศัพท์ของคุณยังเก็บไว้ทั้งหมด';
  }

  @override
  String get forgetConfirm => 'ลืม';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get searchHint => 'ค้นหาชื่อ หมายเลข และข้อความ';

  @override
  String get searchNoMatch => 'ไม่มีการสนทนาที่ตรงกัน';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ค้นหาแล้ว $count การสนทนาบนคอมพิวเตอร์เครื่องนี้',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'ค้นหาย้อนหลังเพิ่ม';

  @override
  String get copyCode => 'คัดลอกรหัส';

  @override
  String get codeCopied => 'คัดลอกแล้ว';
}
