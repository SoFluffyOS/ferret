// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class RemoteInputLocalizationsTh extends RemoteInputLocalizations {
  RemoteInputLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'ควบคุม';

  @override
  String get useAsTouchpad => 'ควบคุม';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ให้ $device ควบคุม$_temp0ไหม';
  }

  @override
  String consentBody(String device) {
    return '$device จะเลื่อนตัวชี้ คลิก และพิมพ์ที่นี่ได้ จนกว่าคุณจะหยุด คุณจะเห็นตลอดเวลา';
  }

  @override
  String get allowOnce => 'อนุญาตครั้งเดียว';

  @override
  String get allowAlways => 'อนุญาตเสมอ';

  @override
  String get dontAllow => 'ไม่อนุญาต';

  @override
  String controlledBy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device กำลังควบคุม$_temp0';
  }

  @override
  String controlledSince(String time) {
    return 'ตั้งแต่ $time เลื่อนตัวชี้และพิมพ์ได้';
  }

  @override
  String get stop => 'หยุดการควบคุม';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device กำลังควบคุม$_temp0';
  }

  @override
  String get activityStop => 'หยุด';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ควบคุม$_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'นาน $minutes นาที',
      one: 'นาน 1 นาที',
      zero: 'นานไม่ถึงหนึ่งนาที',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'แตะหยุดการควบคุมเพื่อเอา$_temp0คืน';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ยังควบคุม$_temp0ไม่ได้';
  }

  @override
  String permissionBody(String device) {
    return 'อนุญาต Ferret ในการตั้งค่าการช่วยการเข้าถึง แล้วลองอีกครั้งบน $device';
  }

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get dismiss => 'ปิด';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
      one: '1 นาที',
      zero: 'ไม่ถึงหนึ่งนาที',
    );
    return '$device ควบคุม$_temp0เป็นเวลา $_temp1 เมื่อ $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ให้อุปกรณ์ของฉันควบคุม$_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'โทรศัพท์จะกลายเป็นทัชแพดและแป้นพิมพ์ หรือคอมพิวเตอร์อีกเครื่องให้ยืมของตัวเอง แต่ละเครื่องจะถามคุณก่อน';

  @override
  String get statusReadyQuartz => 'เปิดอยู่ ใช้สิทธิ์การช่วยการเข้าถึง';

  @override
  String get statusReadySendInput =>
      'เปิดอยู่ ควบคุมแอปที่ทำงานในฐานะผู้ดูแลระบบไม่ได้';

  @override
  String get statusReadyUinput => 'เปิดอยู่ ใช้อุปกรณ์อินพุตเสมือน';

  @override
  String get statusReadyXdotool =>
      'เปิดอยู่ ใช้ xdotool ซึ่งทำงานบน X11 เท่านั้น';

  @override
  String get statusReadyYdotool => 'เปิดอยู่ ใช้ ydotool';

  @override
  String get statusNeedsPermission => 'สิทธิ์การช่วยการเข้าถึงปิดอยู่';

  @override
  String get statusNeedsPermissionBody =>
      'macOS จะถามก่อนที่แอปใดจะเลื่อนตัวชี้หรือพิมพ์ได้ เปิด Ferret ในรายการ แล้วกลับมา สวิตช์เป็นสีเทา? บน Mac ที่ทำงาน ฝ่าย IT เป็นผู้กำหนด';

  @override
  String get allowAccess => 'อนุญาตการเข้าถึง';

  @override
  String get statusNoLinuxBackend => 'ยังควบคุมคอมพิวเตอร์เครื่องนี้ไม่ได้';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret ต้องมีสิทธิ์เขียนไปยัง /dev/uinput หรือ xdotool (X11) หรือ ydotool (Wayland) ติดตั้งอย่างใดอย่างหนึ่งด้วยตัวจัดการแพ็กเกจ แล้วตรวจสอบอีกครั้ง';

  @override
  String get statusYdotoolNotRunning =>
      'ติดตั้ง ydotool แล้ว แต่บริการยังไม่ทำงาน';

  @override
  String get statusYdotoolNotRunningBody =>
      'เริ่มบริการ ydotoold แล้วตรวจสอบอีกครั้ง';

  @override
  String get statusFailed => 'ยังไม่ได้ตรวจสอบ';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'Ferret ยังไม่ทราบว่าควบคุม$_temp0ได้หรือไม่ ตรวจสอบอีกครั้ง';
  }

  @override
  String get checkAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'หากต้องการให้โทรศัพท์หรือคอมพิวเตอร์เครื่องใดควบคุม$_temp0ได้โดยไม่ต้องถาม ให้เปิดเครื่องนั้นจากหน้าหลัก';
  }

  @override
  String get settingsHostTitle => 'ตัวชี้และแป้นพิมพ์';

  @override
  String get settingsTouchpadTitle => 'ทัชแพด';

  @override
  String get summaryOn => 'เปิด';

  @override
  String get summaryOff => 'ปิด';

  @override
  String get summaryNeedsAccess => 'ต้องการสิทธิ์';

  @override
  String get summaryUnavailable => 'ยังใช้ไม่ได้';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ควบคุม$_temp0ได้โดยไม่ต้องถาม';
  }

  @override
  String get permissionAlwaysDetail =>
      'คุณยังเห็นตลอดเวลา พร้อมปุ่มหยุดการควบคุม';

  @override
  String get permissionAlwaysOff =>
      'การควบคุมปิดอยู่ เปิดได้ในการตั้งค่า → ควบคุม';

  @override
  String get settingsHistoryTitle => 'ใครเคยควบคุม';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ยังไม่มีอุปกรณ์ใดควบคุม$_temp0';
  }

  @override
  String get clearHistory => 'ล้างประวัติ';

  @override
  String get settingsSpeed => 'ความเร็วทัชแพด';

  @override
  String get settingsSpeedBody =>
      'ตัวชี้เลื่อนไปไกลเท่าใดเมื่อขยับนิ้วในระยะเท่ากัน';

  @override
  String get settingsNaturalScroll => 'การเลื่อนแบบธรรมชาติ';

  @override
  String get settingsNaturalScrollBody =>
      'เลื่อนสองนิ้วขึ้นเพื่อเลื่อนลง เหมือนบนหน้าจอโทรศัพท์ของคุณ';

  @override
  String requesting(String device) {
    return 'กำลังถาม $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'กำลังรอ $device';
  }

  @override
  String waitingBody(String device) {
    return 'บน $device: คลิกอนุญาตครั้งเดียว เลือกอนุญาตเสมอเพื่อไม่ให้ถามอีก';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get touchpadHint =>
      'นิ้วเดียวเลื่อนตัวชี้ แตะเพื่อคลิก แตะค้างไว้เพื่อคลิกขวา สองนิ้วเลื่อนหน้า แตะแล้วลากเพื่อลาก';

  @override
  String get leftButton => 'คลิกซ้าย';

  @override
  String get rightButton => 'คลิกขวา';

  @override
  String get keyboardHint => 'พิมพ์ที่นี่';

  @override
  String get showKeyboard => 'แป้นพิมพ์';

  @override
  String get hideKeyboard => 'ซ่อนแป้นพิมพ์';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'ซ้าย';

  @override
  String get keyRight => 'ขวา';

  @override
  String get keyUp => 'ขึ้น';

  @override
  String get keyDown => 'ลง';

  @override
  String get mediaPrevious => 'ก่อนหน้า';

  @override
  String get mediaPlayPause => 'เล่นหรือหยุดชั่วคราว';

  @override
  String get mediaNext => 'ถัดไป';

  @override
  String get volumeDown => 'ลดเสียง';

  @override
  String get volumeMute => 'ปิดเสียง';

  @override
  String get volumeUp => 'เพิ่มเสียง';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device ปฏิเสธ';
  }

  @override
  String deniedTimeout(String device) {
    return 'ไม่มีใครตอบบน $device';
  }

  @override
  String deniedBusy(String device) {
    return 'ขณะนี้มีอุปกรณ์อื่นควบคุม $device อยู่';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device ต้องได้รับสิทธิ์การช่วยการเข้าถึงก่อน บน $device: เปิด Ferret แล้วอนุญาต',
        'linux':
            '$device ต้องมีสิทธิ์เขียนไปยัง /dev/uinput หรือ xdotool หรือ ydotool ก่อน บน $device: เปิด Ferret → การตั้งค่า → ควบคุม เพื่อดูว่าต้องใช้อะไร',
        'other':
            '$device ต้องได้รับอนุญาตให้เลื่อนตัวชี้และพิมพ์ก่อน บน $device: เปิด Ferret → การตั้งค่า → ควบคุม แล้วคลิกอนุญาตการเข้าถึง',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            'ยังควบคุม $device ไม่ได้ ต้องมีสิทธิ์เขียนไปยัง /dev/uinput หรือ xdotool หรือ ydotool บน $device: เปิด Ferret → การตั้งค่า → ควบคุม เพื่อดูว่าต้องใช้อะไร',
        'other':
            'ยังควบคุม $device ไม่ได้ บน $device: เปิด Ferret → การตั้งค่า → ควบคุม เพื่อดูสาเหตุ',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'การควบคุมปิดอยู่บน $device บน $device: เปิด Ferret → การตั้งค่า → ควบคุม แล้วเปิดใช้';
  }

  @override
  String deniedVersion(String device) {
    return '$device ใช้ Ferret เวอร์ชันเก่า อัปเดต Ferret บน $device แล้วลองอีกครั้ง';
  }

  @override
  String stoppedOnHost(String device) {
    return 'มีคนหยุดบน $device';
  }

  @override
  String get stoppedIdle => 'หยุดหลังจากไม่มีการป้อนข้อมูลเป็นเวลานาน';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$device ไม่อนุญาตให้$_temp0ควบคุมอีกต่อไป';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device เลื่อนตัวชี้หรือพิมพ์ไม่ได้อีกแล้ว บน $device: ตรวจสอบสิทธิ์การช่วยการเข้าถึง',
        'linux':
            '$device เลื่อนตัวชี้หรือพิมพ์ไม่ได้อีกแล้ว บน $device: เปิด Ferret → การตั้งค่า → ควบคุม แล้วตรวจสอบ /dev/uinput, xdotool หรือ ydotool',
        'other':
            '$device เลื่อนตัวชี้หรือพิมพ์ไม่ได้อีกแล้ว บน $device: เปิด Ferret → การตั้งค่า → ควบคุม เพื่อดูสาเหตุ',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'การเชื่อมต่อกับ $device ขาดหาย';
  }

  @override
  String unreachable(String device) {
    return '$device ไม่ตอบกลับ บน $device: เปิด Ferret';
  }

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String healthAsksFirst(String device) {
    return 'ถามบน $device ก่อน';
  }

  @override
  String healthAlways(String device) {
    return 'อนุญาตบน $device โดยไม่ต้องถาม';
  }

  @override
  String healthControlling(String device) {
    return 'กำลังควบคุม $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'บน $device: เปิด Ferret → การตั้งค่า → ควบคุม แล้วคลิกอนุญาตการเข้าถึง';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'บน $device: เปิด Ferret → การตั้งค่า → ควบคุม เพื่อดูว่าต้องใช้อะไร';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บน $device: เปิด Ferret → การตั้งค่า → ควบคุม แล้วเปิดให้อุปกรณ์ของฉันควบคุม$_temp0';
  }

  @override
  String healthVersion(String device) {
    return 'ต้องอัปเดต Ferret บน $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'บน $device: อัปเดต Ferret';
  }

  @override
  String healthNotAnswering(String device) {
    return 'ครั้งก่อน $device ไม่ตอบกลับ';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'บน $device: เปิด Ferret';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ถามก่อนควบคุม$_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ควบคุม$_temp0ได้โดยไม่ต้องถาม';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'กำลังควบคุม$_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ปิดอยู่บน$_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เปิดการตั้งค่า → ควบคุม แล้วเปิดให้อุปกรณ์ของฉันควบคุม$_temp0';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ต้องมีสิทธิ์การช่วยการเข้าถึงบน Mac เครื่องนี้',
        'windows': 'ต้องได้รับอนุญาตบนพีซีเครื่องนี้',
        'other': 'ต้องได้รับอนุญาตบนคอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'เปิดการตั้งค่า → ควบคุม แล้วคลิกอนุญาตการเข้าถึง';

  @override
  String get healthHostUnavailable => 'ยังควบคุมไม่ได้';

  @override
  String get healthHostUnavailableHelp =>
      'เปิดการตั้งค่า → ควบคุม เพื่อดูว่าต้องใช้อะไร';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ต้องมีสิทธิ์การช่วยการเข้าถึงบน $device',
        'linux': 'ต้องมี uinput, xdotool หรือ ydotool บน $device',
        'other': 'ต้องได้รับอนุญาตบน $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return 'ควบคุม $device ไม่ได้';
  }

  @override
  String healthTurnedOff(String device) {
    return 'ปิดอยู่บน $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ให้ $device ล็อก$_temp0ไหม';
  }

  @override
  String lockConsentBody(String device) {
    return '$device ขอล็อกหน้าจอตอนนี้ ถ้าอนุญาตเสมอ ครั้งหน้าจะล็อกทันที';
  }

  @override
  String lockDevice(String device) {
    return 'ล็อก $device';
  }

  @override
  String get lockShort => 'ล็อก';

  @override
  String lockAsking(String device) {
    return 'กำลังล็อก $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'หากมีคำถาม ให้ตอบบน $device';
  }

  @override
  String lockLocked(String device) {
    return 'ล็อก $device แล้ว';
  }

  @override
  String lockDenied(String device) {
    return '$device ปฏิเสธการล็อก';
  }

  @override
  String lockTimedOut(String device) {
    return '$device ไม่ตอบกลับ';
  }

  @override
  String get lockTimedOutDetail =>
      'ไม่มีใครตอบตกลงบนเครื่องนั้นทันเวลา หรือเครื่องออฟไลน์';

  @override
  String lockBusy(String device) {
    return '$device กำลังถามเกี่ยวกับอุปกรณ์อีกเครื่อง';
  }

  @override
  String lockTurnedOff(String device) {
    return 'การควบคุมปิดอยู่บน $device';
  }

  @override
  String get lockTurnedOffDetail => 'เปิดบนเครื่องนั้นในการตั้งค่า → ควบคุม';

  @override
  String lockFailed(String device) {
    return '$device ล็อกไม่ได้';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ล็อก$_temp0ได้โดยไม่ต้องถาม';
  }

  @override
  String get permissionLockDetail => 'ล็อกจากโทรศัพท์ โดยไม่ต้องถามที่นี่';

  @override
  String presentOn(String device) {
    return 'นำเสนอบน $device';
  }

  @override
  String get presentShort => 'นำเสนอ';

  @override
  String get presentTitle => 'การนำเสนอ';

  @override
  String get presentNext => 'ถัดไป';

  @override
  String get presentPrevious => 'ก่อนหน้า';

  @override
  String get presentBlackScreen => 'หน้าจอสีดำ';

  @override
  String get presentShowSlides => 'แสดงสไลด์';

  @override
  String get presentTimerHint => 'ตัวจับเวลาจะเริ่มพร้อมสไลด์แรก';

  @override
  String get presentRestartTimer => 'แตะที่เวลาเพื่อเริ่มใหม่';

  @override
  String get presentWorksWith =>
      'ใช้ได้กับ PowerPoint, Keynote, Google Slides และ PDF แบบเต็มหน้าจอ เหมือนรีโมตเลื่อนสไลด์';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ให้ $device ใช้$_temp0ด้วยแป้นพิมพ์และเมาส์ของตัวเองไหม';
  }

  @override
  String screenConsentBody(String device) {
    return 'เมื่อคุณสลับไปที่ $device แป้นพิมพ์และเมาส์ของเครื่องนั้นจะเลื่อนตัวชี้ คลิก และพิมพ์ที่นี่ได้ จนกว่าคุณจะหยุด คุณจะเห็นตลอดเวลา';
  }

  @override
  String get settingsScreenTitle => 'แป้นพิมพ์และเมาส์ชุดเดียว';

  @override
  String get shortcutScreenNext =>
      'แป้นพิมพ์และเมาส์ไปยังคอมพิวเตอร์เครื่องถัดไป';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'แป้นพิมพ์และเมาส์กลับมาที่$_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ใช้แป้นพิมพ์และเมาส์ของ$_temp0บนคอมพิวเตอร์เครื่องอื่นของฉัน';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next ส่งไปยังคอมพิวเตอร์เครื่องถัดไปที่เชื่อมต่ออยู่ $home เรียกกลับมา แต่ละเครื่องจะถามในครั้งแรก';
  }

  @override
  String get settingsScreenSwapMac => '⌘ เป็น Ctrl บน PC หรือคอมพิวเตอร์ Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl เป็น ⌘ บน Mac';

  @override
  String get settingsScreenSwapBody =>
      'คัดลอกและวางทำงานเหมือนกันทั้งสองเครื่อง ถ้าสลับ Ctrl กับ ⌘ ในการตั้งค่า macOS ไว้แล้ว ให้ปิดตัวเลือกนี้';

  @override
  String settingsScreenNext(String names, String next) {
    return 'เปิดอยู่ $next ไปที่ $names';
  }

  @override
  String get settingsScreenNoTarget =>
      'เปิดอยู่ ยังไม่มีคอมพิวเตอร์ให้สลับไป เปิด Ferret บนคอมพิวเตอร์อีกเครื่อง';

  @override
  String get settingsScreenAccess =>
      'ต้องใช้การตรวจสอบอินพุตและการช่วยการเข้าถึง';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เพื่อให้ Ferret ถือแป้นพิมพ์และตัวชี้ของ$_temp0ไว้ได้ขณะที่อยู่บนคอมพิวเตอร์อีกเครื่อง หากยังขึ้นข้อความนี้หลังอนุญาตทั้งสองอย่างแล้ว ให้ออกจาก Ferret แล้วเปิดใหม่';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'แอปอื่นใช้ $next หรือ $home อยู่ จึงไม่ถึง Ferret';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next ไปยังคอมพิวเตอร์เครื่องถัดไป $home กลับมาที่นี่';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$next บน$_temp0จะส่งแป้นพิมพ์และเมาส์ไปยังคอมพิวเตอร์เครื่องถัดไปที่เชื่อมต่ออยู่ ตามลำดับชื่อ กดซ้ำจนถึง $device $home เรียกกลับมา $device จะถามในครั้งแรก';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เปิดการตั้งค่า → ควบคุม แล้วเปิดใช้แป้นพิมพ์และเมาส์ของ$_temp0บนคอมพิวเตอร์เครื่องอื่นของฉัน';
  }

  @override
  String activityScreenAway(String device) {
    return 'แป้นพิมพ์และเมาส์อยู่บน $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home เรียกกลับมา';
  }

  @override
  String activityScreenAsking(String device) {
    return 'กำลังรอ $device อนุญาตแป้นพิมพ์และเมาส์ของคุณ';
  }

  @override
  String get screenBringBack => 'เรียกกลับมา';

  @override
  String get screenNoComputer => 'ไม่มีคอมพิวเตอร์ให้สลับไป';

  @override
  String get screenNoComputerBody =>
      'เชื่อมต่อ Mac, พีซี หรือคอมพิวเตอร์ Linux ที่มี Ferret ก่อน';

  @override
  String get screenNeedsAccess => 'Ferret ต้องการสิทธิ์สองอย่าง';

  @override
  String get screenNeedsAccessBody =>
      'อนุญาตการตรวจสอบอินพุตและการช่วยการเข้าถึงในการตั้งค่าระบบ → ความเป็นส่วนตัวและความปลอดภัย แล้วกด ⌃⌥→ อีกครั้ง สวิตช์เป็นสีเทา? บน Mac ที่ทำงาน ฝ่าย IT เป็นผู้กำหนด';

  @override
  String get settingsScreenAccessLinux => 'ต้องอ่านคีย์บอร์ดและเมาส์ได้';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret อ่านจาก /dev/input ซึ่งต้องอยู่ในกลุ่ม input เรียก sudo usermod -aG input \$USER ในเทอร์มินัล แล้วออกจากระบบและเข้าใหม่';

  @override
  String get screenNeedsAccessLinux => 'Ferret อ่านคีย์บอร์ดและเมาส์ไม่ได้';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'เรียก sudo usermod -aG input \$USER ในเทอร์มินัล ออกจากระบบและเข้าใหม่ แล้วกด $next อีกครั้ง';
  }

  @override
  String get screenSecureInput => 'ช่องรหัสผ่านเปิดอยู่';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ทำให้เสร็จหรือปิดช่องนั้น แล้วกด ⌃⌥→ อีกครั้ง ขณะที่ช่องเปิดอยู่ macOS จะซ่อนสิ่งที่คุณพิมพ์จาก Ferret แป้นพิมพ์ของคุณจึงอยู่บน$_temp0';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app กำลังถือแป้นพิมพ์ของคุณไว้';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'ออกจาก $app หรือปิดช่องรหัสผ่านของแอป แล้วกด ⌃⌥→ อีกครั้ง แอปเปิดการป้อนข้อมูลที่ปลอดภัยของ macOS ซึ่งซ่อนสิ่งที่คุณพิมพ์จาก Ferret';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ถือแป้นพิมพ์และเมาส์ของ$_temp0ไว้ไม่ได้';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'แป้นพิมพ์และเมาส์ของคุณกลับมาอยู่บน$_temp0แล้ว';
  }

  @override
  String screenDenied(String device) {
    return '$device ไม่รับแป้นพิมพ์และเมาส์ของคุณ';
  }

  @override
  String screenLost(String device) {
    return 'ขาดการเชื่อมต่อกับ $device';
  }

  @override
  String screenStopped(String device) {
    return '$device หยุดการใช้งาน';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'ใช้ได้ในการทดสอบของเรา แต่ยังไม่ได้ลองกับอุปกรณ์จริงมากพอ';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return 'ควบคุม $device ด้วยทัชแพดและแป้นพิมพ์';
  }
}
