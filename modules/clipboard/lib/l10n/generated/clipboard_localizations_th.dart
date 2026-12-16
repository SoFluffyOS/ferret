// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class ClipboardLocalizationsTh extends ClipboardLocalizations {
  ClipboardLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'คลิปบอร์ด';

  @override
  String sentTo(String devices) {
    return 'ส่งไปยัง $devices แล้ว';
  }

  @override
  String get sentNowhere => 'คัดลอกที่นี่แล้ว ไม่มีอุปกรณ์เชื่อมต่ออยู่';

  @override
  String get sentWaiting => 'กำลังรออุปกรณ์เชื่อมต่อ';

  @override
  String sentWhenBack(String devices) {
    return 'ส่งไปยัง $devices แล้วเมื่อกลับมาออนไลน์';
  }

  @override
  String get skippedSensitive => 'ไม่ซิงค์: ระบุว่าเป็นข้อมูลส่วนตัว';

  @override
  String get skippedImagesOff => 'ไม่ซิงค์: ปิดรูปภาพอยู่';

  @override
  String get skippedTooLarge => 'ไม่ซิงค์: ใหญ่เกินไป';

  @override
  String writeFailed(String device) {
    return 'จาก $device ยังไม่อยู่ในคลิปบอร์ดนี้ แตะคัดลอก';
  }

  @override
  String activityCopiedOn(String device) {
    return 'คัดลอกบน $device';
  }

  @override
  String get activityNotSent => 'ไม่ได้ส่งคลิปบอร์ด';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => 'รูปภาพ';

  @override
  String get privateCleared => 'รายการส่วนตัว ล้างออกจากหน่วยความจำแล้ว';

  @override
  String get privateHidden => 'รายการส่วนตัว';

  @override
  String get copy => 'คัดลอก';

  @override
  String get copied => 'คัดลอกแล้ว';

  @override
  String get sendClipboard => 'ส่งคลิปบอร์ด';

  @override
  String get offerBackgroundSend =>
      'ส่งสิ่งที่คุณคัดลอกโดยอัตโนมัติ แม้อยู่ในพื้นหลัง';

  @override
  String get offerTurnOn => 'เปิด';

  @override
  String get offerTile =>
      'ส่งคลิปบอร์ดได้ในแตะเดียวจากไทล์ Ferret ในการตั้งค่าด่วน';

  @override
  String get offerAddTile => 'เพิ่มไทล์';

  @override
  String get resultSent => 'ส่งแล้ว';

  @override
  String get resultNothingToSend =>
      'คลิปบอร์ดว่างเปล่า หรือมีสิ่งอื่นที่ไม่ใช่ข้อความหรือรูปภาพ';

  @override
  String get resultDuplicate => 'ส่งไปแล้ว';

  @override
  String get resultSensitive =>
      'ไม่ได้ส่ง: แอปที่คุณคัดลอกมาระบุว่าเป็นข้อมูลส่วนตัว เปิดรวมรหัสผ่านในการตั้งค่า → คลิปบอร์ด เพื่อส่งรายการเหล่านี้';

  @override
  String get resultImagesOff =>
      'ไม่ได้ส่ง: ปิดรูปภาพอยู่ เปิดรูปภาพในการตั้งค่า → คลิปบอร์ด เพื่อส่ง';

  @override
  String get resultTooLarge => 'ไม่ได้ส่ง: ใหญ่เกินขีดจำกัดขนาด';

  @override
  String get resultNoDevices =>
      'ไม่มีอุปกรณ์เชื่อมต่ออยู่ เปิด Ferret บนอุปกรณ์เครื่องอื่นของคุณ ที่ใช้ Wi-Fi เดียวกัน';

  @override
  String get resultFailed =>
      'เชื่อมต่ออุปกรณ์ของคุณไม่ได้ ตรวจสอบว่าใช้ Wi-Fi เดียวกัน แล้วลองอีกครั้ง';

  @override
  String get summarySyncs => 'ซิงค์อัตโนมัติ';

  @override
  String get summarySends => 'ส่งอัตโนมัติ';

  @override
  String get summaryByHand => 'ส่งเอง';

  @override
  String get healthSyncs => 'ซิงค์อัตโนมัติ';

  @override
  String get healthByHand => 'ส่งเอง';

  @override
  String healthOnlyHereSends(String name) {
    return 'ส่งอัตโนมัติ ส่วน $name ส่งเอง';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name ส่งอัตโนมัติ ส่งเองจากเครื่องนี้';
  }

  @override
  String healthUnsupported(String name) {
    return 'ต้องอัปเดต Ferret บน $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'การส่งในพื้นหลังหยุดแล้ว: Shizuku หรือ root ไม่ได้เปิดอยู่ ตั้งค่าอีกครั้งในการตั้งค่า → ควบคุม → พลังพิเศษ';

  @override
  String get settingsAutoSend => 'ส่งอัตโนมัติ';

  @override
  String get settingsAutoSendBody =>
      'ส่งสิ่งที่คุณคัดลอกที่นี่ไปยังอุปกรณ์ที่เชื่อมต่ออยู่';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$_temp0อนุญาตเฉพาะสิ่งที่คัดลอกภายใน Ferret ส่วนที่เหลือให้ใช้ส่งคลิปบอร์ด';
  }

  @override
  String get settingsBackgroundSend => 'ส่งอัตโนมัติในพื้นหลัง';

  @override
  String get settingsBackgroundSendBody =>
      'ส่งข้อความที่คุณคัดลอกในแอปใดก็ได้ แม้ปิด Ferret อยู่ ใช้พลังพิเศษของคุณ (Shizuku หรือ root) รูปภาพยังต้องใช้ส่งคลิปบอร์ด';

  @override
  String get settingsWhyManual => 'ทำไมต้องส่งคลิปบอร์ด';

  @override
  String get settingsWhyManualAndroid =>
      'Android ไม่อนุญาตให้แอปอ่านคลิปบอร์ดในพื้นหลัง ให้คัดลอก แล้วแตะส่งคลิปบอร์ดใน Ferret ในการแจ้งเตือน หรือในไทล์การตั้งค่าด่วน';

  @override
  String get settingsWhyManualIos =>
      'iPhone อนุญาตให้แอปอ่านคลิปบอร์ดเฉพาะเมื่อคุณสั่งเท่านั้น ให้คัดลอก แล้วแตะส่งคลิปบอร์ด';

  @override
  String get settingsBackgroundSendLocked =>
      'ต้องใช้ Shizuku หรือ root ตั้งค่าอย่างใดอย่างหนึ่งในการตั้งค่า → ควบคุม → พลังพิเศษ';

  @override
  String get settingsAutoReceive => 'รับอัตโนมัติ';

  @override
  String get settingsAutoReceiveBody =>
      'วางสิ่งที่อุปกรณ์ของคุณส่งมาลงในคลิปบอร์ดนี้ทันที หากปิดอยู่ ให้แตะคัดลอกข้างรายการที่ส่งมา';

  @override
  String get settingsImages => 'รูปภาพ';

  @override
  String settingsImagesBody(int megabytes) {
    return 'ซิงค์รูปภาพที่คัดลอกขนาดไม่เกิน $megabytes MB';
  }

  @override
  String get settingsSensitive => 'รวมรหัสผ่าน';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return 'ปิดไว้ตามค่าเริ่มต้น: รหัสผ่านที่คัดลอกจะถูกข้าม หากเปิด จะซิงค์และล้างออกหลังจาก $_temp0';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ประวัติ $count รายการ เก็บไว้ในหน่วยความจำเท่านั้น',
      zero: 'ประวัติว่างเปล่า เก็บไว้ในหน่วยความจำเท่านั้น ไม่เก็บลงดิสก์',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'ล้างประวัติ';

  @override
  String get settingsWhyManualWayland =>
      'บน Wayland มีเพียงหน้าต่างที่อยู่ด้านหน้าเท่านั้นที่รู้เมื่อมีการคัดลอกใหม่ GNOME ไม่มีวิธีแก้ไขเรื่องนี้ Ferret จึงส่งสิ่งที่คุณคัดลอกเมื่อหน้าต่างกลับมาอยู่ด้านหน้าอีกครั้ง หรือเมื่อคุณเลือกส่งคลิปบอร์ดบนอุปกรณ์หรือในถาดระบบ บน KDE Plasma และ Sway ให้ติดตั้ง wl-clipboard (เวอร์ชัน 2.3 ขึ้นไปบน Plasma 6.5 ขึ้นไป) แล้ว Ferret จะคอยดูให้เอง';

  @override
  String get settingsAutoSendBodyWayland =>
      'บนเดสก์ท็อปนี้ สิ่งที่คัดลอกจะถูกส่งขณะที่หน้าต่าง Ferret อยู่ด้านหน้า ส่วนที่เหลือให้ใช้ส่งคลิปบอร์ด';

  @override
  String get recentClips => 'ที่คัดลอกล่าสุด';

  @override
  String get recentClipsMenu => 'ที่คัดลอกล่าสุด…';

  @override
  String get recentClipsEmpty =>
      'ยังไม่มีสิ่งที่คัดลอก สิ่งที่คุณคัดลอกที่นี่หรือบนอุปกรณ์ของคุณจะแสดงที่นี่';

  @override
  String get recentClipsNote =>
      '20 รายการล่าสุด เก็บไว้ในหน่วยความจำจนกว่าจะปิด Ferret รายการส่วนตัวจะไม่แสดงที่นี่';

  @override
  String recentClipsKeys(String keys) {
    return 'เปิดจากแอปใดก็ได้ด้วย $keys';
  }

  @override
  String recentFrom(String device) {
    return 'จาก $device';
  }

  @override
  String get recentCopiedHere => 'คัดลอกที่นี่';

  @override
  String get recentHidden =>
      'ตัวอย่างจากอุปกรณ์นี้ถูกซ่อนไว้ที่นี่ การคัดลอกยังใช้งานได้';

  @override
  String get recentClipsDrag => 'ลากรายการหนึ่งไปวางในแอปใดก็ได้';
}
