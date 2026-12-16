// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class IphoneLocalizationsTh extends IphoneLocalizations {
  IphoneLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'กำลังเล่นบน $device';
  }

  @override
  String pausedOn(String device) {
    return 'หยุดชั่วคราวบน $device';
  }

  @override
  String get play => 'เล่น';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get next => 'ถัดไป';

  @override
  String get previous => 'ก่อนหน้า';

  @override
  String get volumeUp => 'เพิ่มระดับเสียง';

  @override
  String get volumeDown => 'ลดระดับเสียง';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ไม่ตอบสนอง วางไว้ใกล้$_temp0 แล้วลองอีกครั้ง';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth ปิดอยู่';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เปิด Bluetooth บน$_temp0เพื่อรับการแจ้งเตือนและสื่อจาก iPhone ของคุณที่นี่';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret ใช้ Bluetooth ไม่ได้';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อนุญาต Bluetooth ให้ Ferret ในการตั้งค่าความเป็นส่วนตัวของ$_temp0 แล้วลองอีกครั้ง';
  }

  @override
  String get problemNoDeviceTitle => 'เลือก iPhone ของคุณ';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'จับคู่กับ$_temp0 แล้วเลือกใน Ferret';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ไม่ได้แชร์กับ$_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บน $device: การตั้งค่า → Bluetooth แตะ ⓘ ข้าง$_temp0 แล้วเปิดแชร์การแจ้งเตือนระบบ ไม่อยู่ในรายการใช่ไหม จับคู่อีกครั้ง';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'การตั้งค่า Bluetooth';

  @override
  String get openFailed =>
      'เปิดการตั้งค่า Bluetooth ไม่ได้ ให้เปิดจากการตั้งค่าระบบ';

  @override
  String get setUp => 'ตั้งค่า';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get settingsEnable => 'เชื่อมต่อ iPhone';

  @override
  String get settingsEnableBody =>
      'แสดงการแจ้งเตือนและสิ่งที่เล่นอยู่ผ่าน Bluetooth ไม่ต้องติดตั้งอะไรบน iPhone';

  @override
  String get worksTitle => 'สิ่งที่ใช้ได้กับ iPhone';

  @override
  String get worksBody =>
      'การแจ้งเตือนเมื่อมาถึง พร้อมล้าง รับสาย และปฏิเสธ เล่น หยุดชั่วคราว ข้าม และระดับเสียงสำหรับสิ่งที่ iPhone เล่นอยู่';

  @override
  String get limitsTitle => 'ยังไม่รองรับ';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'การอ่านและส่งข้อความ (SMS และ iMessage) และการรับสายบน$_temp0 Apple เก็บไฟล์ คลิปบอร์ด และ Handoff ไว้ใช้กับอุปกรณ์ของตัวเองเท่านั้น';
  }

  @override
  String get macNoteTitle => 'Beta บน Mac';

  @override
  String get macNote =>
      'ใช้ได้เฉพาะขณะที่ macOS เชื่อมต่อกับ iPhone ผ่าน Bluetooth อยู่ และ macOS อาจเก็บการแจ้งเตือนของ iPhone ไว้เอง';

  @override
  String get statusUnsupported =>
      'คอมพิวเตอร์เครื่องนี้ไม่มี Bluetooth LE ซึ่งการเชื่อมต่อ iPhone ต้องใช้';

  @override
  String get statusNotConfigured =>
      'Ferret เวอร์ชันนี้ไม่ได้รับอนุญาตให้ใช้ Bluetooth';

  @override
  String statusConnecting(String device) {
    return 'กำลังเชื่อมต่อกับ $device…';
  }

  @override
  String statusConnected(String device) {
    return 'เชื่อมต่อกับ $device แล้ว';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device อยู่ไกลเกินไป Ferret จะเชื่อมต่อใหม่เมื่อกลับมา';
  }

  @override
  String statusFailed(String device) {
    return 'สื่อสารกับ $device ไม่ได้ จะลองอีกครั้งในอีกสักครู่';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ใช้ไม่ได้บน$_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device อยู่ไกลเกินไป';
  }

  @override
  String summaryNotShared(String device) {
    return '$device ไม่ได้แชร์';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ไม่ได้แชร์การแจ้งเตือน บน $device: การตั้งค่า → Bluetooth แตะ ⓘ ข้าง$_temp0 แล้วเปิดแชร์การแจ้งเตือนระบบ';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ไม่ได้แชร์สิ่งที่เล่นอยู่กับ$_temp0';
  }

  @override
  String get setupTitle => 'จับคู่ iPhone ของคุณ';

  @override
  String get setupStepUnlock =>
      'บน iPhone: ปลดล็อกแล้วเปิดการตั้งค่า → Bluetooth เปิดหน้าจอนั้นค้างไว้';

  @override
  String get setupStepPairWindows =>
      'บนพีซีเครื่องนี้ เปิดการตั้งค่า Bluetooth เลือกเพิ่มอุปกรณ์ → Bluetooth แล้วเลือก iPhone ยืนยันรหัสบนทั้งสองเครื่อง';

  @override
  String get setupStepPairMac =>
      'ให้ iPhone ลงชื่อเข้าใช้ไว้และอยู่ใกล้ Mac เครื่องนี้โดยเปิด Bluetooth ไว้ เพื่อให้ macOS เชื่อมต่อกับ iPhone';

  @override
  String get setupStepPairLinux =>
      'ตอนนี้คอมพิวเตอร์เครื่องนี้จะแสดงบน iPhone ในอุปกรณ์อื่นๆ แตะที่เครื่องนี้บน iPhone แล้วยืนยันรหัสบนทั้งสองเครื่อง';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เมื่อ iPhone ถาม ให้อนุญาตให้แสดงการแจ้งเตือนบน$_temp0';
  }

  @override
  String get setupStepChoose => 'เลือก iPhone ด้านล่าง';

  @override
  String get devicesTitle => 'อุปกรณ์ที่จับคู่';

  @override
  String get devicesEmpty => 'ยังไม่พบ iPhone ที่จับคู่';

  @override
  String get devicesRefresh => 'ค้นหาอีกครั้ง';

  @override
  String get deviceUse => 'ใช้';

  @override
  String get deviceConnected => 'เชื่อมต่อแล้ว';

  @override
  String get deviceUnnamed => 'อุปกรณ์ที่ไม่มีชื่อ';

  @override
  String get forget => 'ใช้ iPhone เครื่องอื่น';

  @override
  String get settingsNotifications => 'แสดงการแจ้งเตือน';

  @override
  String get settingsNotificationsBody =>
      'เฉพาะรายการใหม่ สิ่งที่อยู่บน iPhone มาก่อนหน้านี้จะอยู่ที่เดิม';

  @override
  String get settingsMedia => 'ตัวควบคุมสื่อ';

  @override
  String get settingsMediaBody =>
      'การ์ดที่แสดงสิ่งที่ iPhone เล่นอยู่ พร้อมตัวควบคุม';

  @override
  String get settingsHidePreviews => 'ซ่อนข้อความในการแจ้งเตือน';

  @override
  String get settingsHidePreviewsBody =>
      'แสดงเฉพาะว่าเป็นแอปใด เหมาะเมื่อคนอื่นมองเห็นหน้าจอของคุณ';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'การแจ้งเตือนใหม่';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'ล้าง';

  @override
  String get actionAnswer => 'รับสาย';

  @override
  String get actionDecline => 'ปฏิเสธ';

  @override
  String get actionCallBack => 'โทรกลับ';

  @override
  String get actionAccept => 'ยอมรับ';

  @override
  String actionFailedTitle(String device) {
    return '$device ไม่ตอบสนอง';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'สิ่งนั้นไปไม่ถึง $device วางไว้ใกล้$_temp0 แล้วลองอีกครั้ง';
  }
}
