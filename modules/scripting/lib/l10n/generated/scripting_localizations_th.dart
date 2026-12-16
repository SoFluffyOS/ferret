// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class ScriptingLocalizationsTh extends ScriptingLocalizations {
  ScriptingLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'สคริปต์';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'การแจ้งเตือนจากสคริปต์บน $device';
  }

  @override
  String permissionLabel(String device) {
    return 'ให้สคริปต์บน $device แสดงการแจ้งเตือนที่นี่';
  }

  @override
  String get permissionDetail =>
      'สำหรับ ferret-cli notify ปิดอยู่จนกว่าคุณจะเปิด';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'สคริปต์บน$_temp0ติดตามสิ่งที่ Ferret ทำได้ด้วย ferret-cli watch และตอบสนองได้ด้วยฮุก ซึ่งเป็นไฟล์ที่เรียกใช้งานได้ตั้งชื่อตามเหตุการณ์ เช่น device.connected ในโฟลเดอร์ด้านล่าง';
  }

  @override
  String get hooksFolder => 'โฟลเดอร์ฮุก';

  @override
  String get hooksNone => 'ยังไม่มีฮุก';

  @override
  String hooksActive(String events) {
    return 'ฮุกที่ทำงาน: $events';
  }

  @override
  String get hooksPrivacy =>
      'ฮุกจะไม่ได้รับข้อความที่คัดลอกหรือข้อความในการแจ้งเตือน และจะไม่ได้รับชื่อใดๆ ขณะที่ปิดตัวอย่างจากอุปกรณ์นั้น';

  @override
  String get copyPath => 'คัดลอกพาธ';

  @override
  String get checkAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String failureTitle(String source) {
    return '$source ทำสิ่งนั้นไม่ได้';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret เชื่อมต่อ $device ไม่ได้';
  }

  @override
  String failureNotConnected(String device) {
    return 'ตอนนี้ $device ไม่ได้เชื่อมต่ออยู่';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'ไม่มีอุปกรณ์ที่จับคู่ชื่อ $device';
  }

  @override
  String failureAmbiguous(String device) {
    return 'มีหลายอุปกรณ์ที่ตรงกับ $device ใช้ชื่อให้ยาวขึ้น';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device ยังไม่รับการแจ้งเตือนจากสคริปต์ที่นี่';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device ไม่มีการดำเนินการที่ใช้ชื่อนั้น';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'ไม่มีอะไรเล่นอยู่บน $device';
  }

  @override
  String failureLockOff(String device) {
    return '$device ไม่อนุญาตให้โทรศัพท์เครื่องนี้ล็อก';
  }

  @override
  String get failurePaused => 'Ferret หยุดชั่วคราวอยู่';

  @override
  String failureBusy(String device) {
    return '$device ไม่ว่าง ลองอีกครั้งในอีกสักครู่';
  }

  @override
  String failureNotSupported(String device) {
    return '$device ทำสิ่งนั้นไม่ได้';
  }

  @override
  String get failureOther => 'ไม่สำเร็จ ตรวจสอบการตั้งค่าของการดำเนินการ';
}
