// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class FindLocalizationsTh extends FindLocalizations {
  FindLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'ค้นหา';

  @override
  String get ring => 'ส่งเสียง';

  @override
  String get foundIt => 'เจอแล้ว';

  @override
  String get stop => 'หยุด';

  @override
  String get ringAgain => 'ส่งเสียงอีกครั้ง';

  @override
  String get dismiss => 'ปิด';

  @override
  String get done => 'เสร็จสิ้น';

  @override
  String get ringingTitle => 'Ferret กำลังส่งเสียง';

  @override
  String ringingBody(String name) {
    return '$name กำลังหาอุปกรณ์เครื่องนี้';
  }

  @override
  String get ringingMuted => 'อุปกรณ์นี้ปิดเสียงอยู่ จึงสั่นอย่างเดียว';

  @override
  String get ringingHere => 'อุปกรณ์นี้กำลังส่งเสียง';

  @override
  String findDevice(String name) {
    return 'ค้นหา $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'กำลังขอให้ $name ส่งเสียง…';
  }

  @override
  String outgoingRinging(String name) {
    return 'กำลังส่งเสียงที่ $name…';
  }

  @override
  String get outgoingRingingDetail =>
      'ส่งเสียงนานสูงสุด 2 นาที หรือจนกว่าจะมีคนแตะเจอแล้ว';

  @override
  String outgoingRingingMuted(String name) {
    return '$name ปิดเสียงอยู่ จึงสั่นอย่างเดียว บน $name: เปิด Ferret → การตั้งค่า → ควบคุม แล้วเปิดส่งเสียงแม้ปิดเสียง';
  }

  @override
  String outgoingFound(String name) {
    return 'เจอ $name แล้ว';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name หยุดส่งเสียงเอง';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'หยุดส่งเสียงที่ $name แล้ว';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name ถูกหยุดจากอุปกรณ์เครื่องอื่น';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name เล่นเสียงไม่ได้';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'บน $name: ตรวจสอบว่าเสียงใช้งานได้ แล้วส่งเสียงอีกครั้ง';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name ไม่ตอบสนอง';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'ตรวจสอบว่า $name เปิดอยู่และใช้ Wi-Fi เดียวกัน แล้วส่งเสียงอีกครั้ง';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name ยังส่งเสียงไม่ได้';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'อัปเดต Ferret บน $name แล้วส่งเสียงอีกครั้ง';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'การเชื่อมต่อกับ $name หลุด';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name จะส่งเสียงต่อไปนานสูงสุด 2 นาที หรือจนกว่าจะมีคนแตะเจอแล้วที่เครื่องนั้น';
  }

  @override
  String get settingsRingOnSilent => 'ส่งเสียงแม้ปิดเสียง';

  @override
  String get settingsRingOnSilentAndroid =>
      'ส่งเสียงดังเต็มที่ แม้ปิดเสียงหรืออยู่ในโหมดห้ามรบกวน แล้วระดับเสียงจะกลับเป็นเหมือนเดิม';

  @override
  String get settingsRingOnSilentMac =>
      'เพิ่มระดับเสียงและเปิดเสียงขณะส่งเสียง แล้วคืนค่าเดิม';

  @override
  String get settingsFlashTorch => 'กะพริบไฟฉาย';

  @override
  String get settingsFlashTorchBody =>
      'กะพริบไฟฉายขณะส่งเสียง เพื่อให้เห็นเครื่องในที่มืด';

  @override
  String get settingsDndOn => 'ส่งเสียงได้แม้อยู่ในโหมดห้ามรบกวน';

  @override
  String get settingsDndOff => 'การเข้าถึงโหมดห้ามรบกวนปิดอยู่';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'หากไม่เปิด$_temp0จะส่งเสียงเมื่อปิดเสียง แต่จะเงียบในโหมดห้ามรบกวน แตะอนุญาตในการตั้งค่า หา Ferret ในรายการ แล้วเปิด';
  }

  @override
  String get settingsDndStillOff =>
      'ยังปิดอยู่ หา Ferret ในรายการ เปิด แล้วกลับมา';

  @override
  String get settingsAllow => 'อนุญาตในการตั้งค่า';

  @override
  String get settingsOpenFailed =>
      'เปิดการตั้งค่าไม่ได้ ให้เปิดการตั้งค่า แล้วไปที่การแจ้งเตือน จากนั้นการเข้าถึงโหมดห้ามรบกวน แล้วเปิด Ferret';

  @override
  String get settingsFullScreenOff => 'หน้าจอส่งเสียงแสดงทับหน้าจอล็อคไม่ได้';

  @override
  String get settingsFullScreenHowTo =>
      'คุณยังได้ยินเสียงและได้รับการแจ้งเตือนอยู่ อนุญาตการแจ้งเตือนแบบเต็มหน้าจอเพื่อเห็นเจอแล้วทันที';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad เครื่องนี้',
        'other': 'iPhone เครื่องนี้',
      },
    );
    return '$_temp0ส่งเสียงได้ แม้ปิดเสียง เฉพาะขณะที่ Ferret เปิดอยู่ เพราะ iOS หยุดแอปไม่นานหลังจากที่ออกจากหน้าจอ';
  }

  @override
  String get settingsLimitDesktop =>
      'ส่งเสียงตามระดับเสียงปัจจุบัน เปิดเสียงไว้เพื่อให้ได้ยิน';

  @override
  String get settingsLimitNoPlayer =>
      'ไม่พบโปรแกรมเล่นเสียง คอมพิวเตอร์เครื่องนี้จึงส่งเสียงไม่ได้ ติดตั้ง pw-play, paplay หรือ aplay';

  @override
  String get settingsTestRing => 'ทดสอบเสียง';

  @override
  String get settingsTestRingBody => 'ส่งเสียงที่อุปกรณ์นี้ 5 วินาที';

  @override
  String get summaryOnSilent => 'ส่งเสียงแม้ปิดเสียง';

  @override
  String get summaryQuietOnSilent => 'เงียบเมื่อปิดเสียง';

  @override
  String get summaryQuietInDnd => 'เงียบในโหมดห้ามรบกวน';

  @override
  String get summaryCurrentVolume => 'ส่งเสียงตามระดับเสียงปัจจุบัน';

  @override
  String get summaryWhileOpen => 'ส่งเสียงขณะที่ Ferret เปิดอยู่';

  @override
  String get summaryCantRing => 'ยังส่งเสียงไม่ได้';

  @override
  String healthChecking(String name) {
    return 'กำลังตรวจสอบ $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'บน $name: เปิด Ferret → การตั้งค่า → ควบคุม แล้วแตะอนุญาตในการตั้งค่า ใต้ส่งเสียงแม้ปิดเสียง';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'บน $name: อัปเดต Ferret';
  }

  @override
  String healthLoud(String name) {
    return 'ส่งเสียงได้ แม้ปิดเสียง';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'ส่งเสียงได้ แต่เงียบเมื่อปิดเสียง';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'ส่งเสียงเฉพาะขณะที่ Ferret เปิดอยู่บน $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'โหมดห้ามรบกวนทำให้ $name เงียบ';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name ไม่ตอบสนองต่อการส่งเสียงครั้งล่าสุด';
  }

  @override
  String healthNoSound(String name) {
    return '$name เล่นเสียงไม่ได้ในครั้งล่าสุด';
  }

  @override
  String healthUnsupported(String name) {
    return 'ต้องอัปเดต Ferret บน $name';
  }

  @override
  String ringToFind(String name) {
    return 'ส่งเสียงที่ $name เพื่อค้นหา';
  }
}
