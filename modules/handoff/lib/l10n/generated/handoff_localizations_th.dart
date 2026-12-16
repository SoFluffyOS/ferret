// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class HandoffLocalizationsTh extends HandoffLocalizations {
  HandoffLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'ทำต่อ';

  @override
  String get cardTitle => 'ทำต่อ';

  @override
  String continueFrom(String title, String device) {
    return 'ทำ “$title” ต่อจาก $device';
  }

  @override
  String get open => 'เปิด';

  @override
  String get dismiss => 'ปิด';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get openFailed =>
      'อุปกรณ์นี้เปิดสิ่งนั้นไม่ได้ อาจต้องใช้แอปที่ยังไม่ได้ติดตั้งที่นี่';

  @override
  String get openDeferred => 'เปิด Ferret เพื่อทำต่อ';

  @override
  String get actionSendLink => 'ส่งลิงก์…';

  @override
  String get actionSendCurrentPage => 'ส่งหน้าปัจจุบัน';

  @override
  String sendLinkTitle(String device) {
    return 'ส่งถึง $device';
  }

  @override
  String get sendLinkLabel => 'ลิงก์หรือข้อความ';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'ส่ง';

  @override
  String get sendEmpty => 'ไม่มีอะไรให้ส่ง วางลิงก์หรือข้อความ';

  @override
  String sendOpened(String device) {
    return 'เปิดบน $device แล้ว';
  }

  @override
  String sendSuggested(String device) {
    return 'บน $device: แตะการแจ้งเตือนเพื่อเปิด';
  }

  @override
  String sendFailed(String device) {
    return '$device เปิดไม่ได้ อาจต้องใช้แอปที่ยังไม่ได้ติดตั้งที่เครื่องนั้น';
  }

  @override
  String sendUnreachable(String device) {
    return 'เชื่อมต่อ $device ไม่ได้ ตรวจสอบว่าเปิดเครื่องอยู่และใช้ Wi-Fi เดียวกัน';
  }

  @override
  String get currentPageNone =>
      'ไม่พบหน้าเบราว์เซอร์ เปิดหน้าเว็บใน Safari หรือเบราว์เซอร์ Chromium แล้วลองอีกครั้ง';

  @override
  String get currentPageDenied =>
      'macOS บล็อกไม่ให้ Ferret อ่านเบราว์เซอร์ของคุณ อนุญาตได้ในการตั้งค่าระบบ ความเป็นส่วนตัวและความปลอดภัย ระบบอัตโนมัติ';

  @override
  String get currentPageFailed =>
      'อ่านหน้าเบราว์เซอร์ไม่ได้ ลองอีกครั้ง หรือส่งลิงก์ด้วย “ส่งลิงก์…”';

  @override
  String get settingsPassive => 'แนะนำสิ่งที่ฉันกำลังทำ';

  @override
  String get settingsPassiveBody =>
      'อุปกรณ์เครื่องอื่นของคุณจะเสนอให้ทำหน้าที่คุณเปิดอยู่ต่ออย่างเงียบๆ คำแนะนำจะหายไปหลังจาก 5 นาที';

  @override
  String get settingsOpenAutomatically => 'เปิดลิงก์ที่ส่งมาทันที';

  @override
  String get settingsOpenAutomaticallyBody =>
      'หากปิด สิ่งที่ส่งมาที่นี่จะรออยู่ในการแจ้งเตือนจนกว่าคุณจะเปิด';

  @override
  String get settingsBrowserTab => 'อ่านหน้าเบราว์เซอร์ปัจจุบัน';

  @override
  String get settingsBrowserTabBody =>
      'เพิ่ม “ส่งหน้าปัจจุบัน” และแนะนำหน้าที่คุณเพิ่งออกจาก macOS จะถามหนึ่งครั้งต่อเบราว์เซอร์';

  @override
  String get settingsAssistantTitle => 'ทำต่อจากแอปใดก็ได้';

  @override
  String get settingsAssistantBody =>
      'ตั้ง Ferret เป็นผู้ช่วยดิจิทัลของคุณ แล้วแตะปุ่มโฮมค้างไว้ (หรือปัดขึ้นจากมุมด้านล่าง) บนหน้าจอใดก็ได้เพื่อส่งไปยังอุปกรณ์เครื่องอื่น เปิด “ใช้ข้อความจากหน้าจอ” ในหน้าการตั้งค่าเดียวกัน';

  @override
  String get settingsAssistantOn => 'Ferret เป็นผู้ช่วยของคุณแล้ว';

  @override
  String get settingsAssistantOff => 'Ferret ยังไม่ได้เป็นผู้ช่วยของคุณ';

  @override
  String get settingsAssistantOpen => 'การตั้งค่าผู้ช่วย';

  @override
  String get settingsShareHint =>
      'คุณยังแชร์ลิงก์ใดก็ได้ไปที่ “ส่งด้วย Ferret” แล้วเลือก “เปิดบน…”';

  @override
  String get summaryPassive => 'เสนอหน้าที่คุณเปิดอยู่';

  @override
  String get summarySendsOnly => 'เฉพาะสิ่งที่คุณส่ง';

  @override
  String get summaryBrowserOff => 'ปิด';

  @override
  String get summaryNoBrowser => 'ยังไม่มีเบราว์เซอร์';

  @override
  String healthUnsupported(String name) {
    return 'ต้องอัปเดต Ferret บน $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'ลิงก์จาก $name เปิดทันที';
  }

  @override
  String healthWaits(String name) {
    return 'ลิงก์จาก $name รออยู่ในการแจ้งเตือน';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name ไม่ได้รับลิงก์ที่คุณส่งล่าสุด';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'บน $name: เปิด Ferret แล้วส่งลิงก์อีกครั้ง';
  }

  @override
  String noticeTitle(String title) {
    return 'ทำ “$title” ต่อ';
  }

  @override
  String noticeFrom(String device) {
    return 'จาก $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'คัดลอกข้อความจาก $device แล้ว';
  }

  @override
  String noticeSent(String device) {
    return 'ส่งถึง $device แล้ว';
  }

  @override
  String noticeNotSent(String device) {
    return 'ส่งถึง $device ไม่ได้';
  }

  @override
  String get noticeNotSentBody =>
      'ตรวจสอบว่าเปิดเครื่องอยู่และใช้ Wi-Fi เดียวกัน แล้วแชร์อีกครั้ง';

  @override
  String get noticeNothingToSend => 'สิ่งที่คุณแชร์ไม่มีอะไรให้ทำต่อ';

  @override
  String get pickDeviceTitle => 'ทำต่อบน';

  @override
  String get pickDeviceEmpty =>
      'ตอนนี้ไม่มีอุปกรณ์เชื่อมต่ออยู่ เปิด Ferret บนอุปกรณ์เครื่องอื่นของคุณ ที่ใช้ Wi-Fi เดียวกัน';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String browserPairTitle(String browser) {
    return 'อนุญาตให้ $browser ใช้ Ferret หรือไม่';
  }

  @override
  String browserPairBody(String code) {
    return 'ตรวจสอบว่าเบราว์เซอร์ของคุณแสดง $code จากนั้นจะส่งแท็บไปยังอุปกรณ์ของคุณและเปิดหน้าที่ส่งมาที่นี่ได้';
  }

  @override
  String get browserPairAllow => 'อนุญาต';

  @override
  String get browserPairDeny => 'ไม่อนุญาต';

  @override
  String noticeBrowserPairBody(String code) {
    return 'รหัส $code เปิด Ferret เพื่ออนุญาต';
  }

  @override
  String get settingsBrowserBridge => 'ส่วนขยายเบราว์เซอร์';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ให้ส่วนขยาย Ferret ใน Chrome, Edge, Brave หรือ Firefox ส่งแท็บและเปิดหน้าจากอุปกรณ์ของคุณได้ โดยรับฟังเฉพาะบน$_temp0เท่านั้น';
  }

  @override
  String get browserBridgeListening =>
      'หากต้องการเพิ่มเบราว์เซอร์อื่น ให้จับคู่จากหน้าการตั้งค่าของส่วนขยาย';

  @override
  String get browserBridgeFailed =>
      'Ferret เริ่มการเชื่อมต่อเบราว์เซอร์ไม่ได้ อาจมี Ferret อีกชุดทำงานอยู่ ปิดชุดนั้นแล้วลองอีกครั้ง';

  @override
  String get browserBridgeRetry => 'ลองอีกครั้ง';

  @override
  String get browserClientsEmpty =>
      'ยังไม่มีเบราว์เซอร์ ติดตั้งส่วนขยาย เปิดการตั้งค่าของส่วนขยาย แล้วเลือก “จับคู่กับ Ferret”';

  @override
  String get browserClientConnected => 'เชื่อมต่อแล้ว';

  @override
  String get browserClientOffline => 'ไม่ได้เชื่อมต่อ';

  @override
  String get browserClientRemove => 'นำออก';

  @override
  String continueUntitledFrom(String device) {
    return 'ทำต่อจาก $device';
  }

  @override
  String get settingsHistory => 'ประวัติ';

  @override
  String get settingsHistoryBody =>
      'สิ่งที่คุณทำต่อระหว่างอุปกรณ์ เก็บไว้ในอุปกรณ์นี้นานสูงสุด 30 วัน';

  @override
  String get settingsHistoryClear => 'ล้าง';

  @override
  String healthLastOpenFailed(String name) {
    return '$name เปิดลิงก์ที่คุณส่งล่าสุดไม่ได้';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'ลิงก์รออยู่ในกิจกรรมบน $name พร้อมคัดลอกและเปิด';
  }

  @override
  String get copy => 'คัดลอก';

  @override
  String get copied => 'คัดลอกแล้ว';

  @override
  String activityReceived(String device) {
    return 'จาก $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'เปิดสิ่งที่ $device ส่งมาไม่ได้';
  }

  @override
  String activitySent(String device) {
    return 'ส่งถึง $device แล้ว';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device เปิดไม่ได้';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'เปิด “$title” ไม่ได้';
  }
}
