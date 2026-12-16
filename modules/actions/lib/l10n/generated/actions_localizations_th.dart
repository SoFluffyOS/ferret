// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class ActionsLocalizationsTh extends ActionsLocalizations {
  ActionsLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'การดำเนินการบนคอมพิวเตอร์';

  @override
  String get dismiss => 'ปิด';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get allowOnce => 'อนุญาตครั้งเดียว';

  @override
  String get allowAlways => 'อนุญาตเสมอ';

  @override
  String get dontAllow => 'ไม่อนุญาต';

  @override
  String get actionLock => 'ล็อก';

  @override
  String get actionSleep => 'สลีป';

  @override
  String get actionRestart => 'รีสตาร์ท';

  @override
  String get actionShutDown => 'ปิดเครื่อง';

  @override
  String get actionMute => 'ปิดหรือเปิดเสียง';

  @override
  String get actionVolumeUp => 'เพิ่มระดับเสียง';

  @override
  String get actionVolumeDown => 'ลดระดับเสียง';

  @override
  String get actionVolume => 'ระดับเสียง';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อนุญาตให้ $device สั่งให้$_temp0สลีปหรือไม่';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อนุญาตให้ $device รีสตาร์ท$_temp0หรือไม่';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อนุญาตให้ $device ปิด$_temp0หรือไม่';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อนุญาตให้ $device เปลี่ยนระดับเสียงของ$_temp0หรือไม่';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อนุญาตให้ $device เรียกใช้ “$name” บน$_temp0หรือไม่';
  }

  @override
  String consentBody(String device) {
    return 'หากเลือกอนุญาตเสมอ $device จะทำสิ่งนี้ได้เลยโดยไม่ถามอีก คุณเปลี่ยนกลับได้ในหน้าของอุปกรณ์';
  }

  @override
  String get consentCountsDown =>
      'คุณมีเวลา 10 วินาทีในการยกเลิกก่อนที่จะเริ่มทำงาน';

  @override
  String get consentCommandLabel => 'คำสั่งที่จะทำงานคือ:';

  @override
  String consentCommandNotice(String command) {
    return 'จะเรียกใช้: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
    );
    return 'กำลังรีสตาร์ท$_temp0ใน $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
    );
    return 'กำลังปิด$_temp0ใน $_temp1';
  }

  @override
  String countdownBody(String device) {
    return '$device ขอให้ทำ บันทึกงานของคุณ หรือยกเลิก';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device กำลังรีสตาร์ท$_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device กำลังปิด$_temp0';
  }

  @override
  String get countdownNoticeBody => 'จะเริ่มทำงานใน 10 วินาที ยกเลิกเพื่อหยุด';

  @override
  String recordTitle(String action, String device) {
    return '$action ตามคำขอของ $device';
  }

  @override
  String get recordDone => 'เสร็จสิ้น';

  @override
  String get recordDenied => 'คุณไม่อนุญาต';

  @override
  String get recordNotAnswered => 'ไม่มีใครตอบที่เครื่องนี้';

  @override
  String get recordCancelled => 'ยกเลิกที่เครื่องนี้';

  @override
  String get recordFailed => 'ไม่สำเร็จ';

  @override
  String recordExitCode(int code) {
    return 'สิ้นสุดด้วยรหัส $code';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'หยุดแล้ว: ทำงานนานเกิน $seconds วินาที';
  }

  @override
  String get recordNotStarted => 'เริ่มไม่ได้ ตรวจสอบคำสั่งในการตั้งค่า';

  @override
  String get groupTitle => 'พลังงานและเสียง';

  @override
  String groupHint(String device) {
    return 'ครั้งแรก $device จะถามบนหน้าจอของตัวเอง';
  }

  @override
  String get groupYourActions => 'การดำเนินการของคุณ';

  @override
  String get restartEllipsis => 'รีสตาร์ท…';

  @override
  String get shutDownEllipsis => 'ปิดเครื่อง…';

  @override
  String confirmRestartTitle(String device) {
    return 'รีสตาร์ท $device หรือไม่';
  }

  @override
  String confirmRestartBody(String device) {
    return 'จะนับถอยหลัง 10 วินาทีก่อน และทุกคนที่ $device ยกเลิกได้ Ferret จะเชื่อมต่อใหม่เมื่อเครื่องเปิดอีกครั้ง';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'ปิด $device หรือไม่';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'จะนับถอยหลัง 10 วินาทีก่อน และทุกคนที่ $device ยกเลิกได้ เมื่อปิดเครื่องแล้ว Ferret จะเชื่อมต่อไม่ได้จนกว่าจะมีคนเปิดเครื่อง';
  }

  @override
  String outAsking(String device, String action) {
    return 'กำลังถาม $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'หากมีคำถาม ให้ตอบที่ $device';
  }

  @override
  String outCountingDown(String device) {
    return '$device กำลังนับถอยหลัง 10 วินาที';
  }

  @override
  String outSleep(String device) {
    return '$device กำลังสลีป';
  }

  @override
  String outRestart(String device) {
    return '$device กำลังรีสตาร์ท';
  }

  @override
  String outShutDown(String device) {
    return '$device กำลังปิดเครื่อง';
  }

  @override
  String outCustom(String device, String name) {
    return '$device เรียกใช้ “$name” แล้ว';
  }

  @override
  String outDenied(String device) {
    return '$device ไม่อนุญาต';
  }

  @override
  String outNotAnswered(String device) {
    return 'ไม่มีใครตอบที่ $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'คำถามจะค้างอยู่บนหน้าจอเป็นเวลา 1 นาที ลองอีกครั้งเมื่อมีคนอยู่ที่เครื่อง';

  @override
  String outBusy(String device) {
    return '$device กำลังทำตามคำขออื่นอยู่';
  }

  @override
  String outTurnedOff(String device) {
    return 'การดำเนินการปิดอยู่บน $device';
  }

  @override
  String get outTurnedOffDetail => 'เปิดที่เครื่องนั้น: การตั้งค่า → ควบคุม';

  @override
  String outUnknown(String device) {
    return '$device ไม่มีการดำเนินการนี้แล้ว';
  }

  @override
  String outFailed(String device) {
    return 'ไม่สำเร็จบน $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '“$name” สิ้นสุดด้วยรหัส $code บนเครื่องนั้น';
  }

  @override
  String outCancelled(String device) {
    return 'ยกเลิกบน $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '“$name” ทำงานนานเกินไปบน $device';
  }

  @override
  String get outTimedOutDetail => 'ถูกหยุดบนเครื่องนั้นแล้ว';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ให้อุปกรณ์ของคุณเรียกใช้การดำเนินการบน$_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'สลีป รีสตาร์ท ปิดเครื่อง ระดับเสียง และการดำเนินการของคุณเอง อุปกรณ์แต่ละเครื่องจะถามที่นี่ในครั้งแรก';

  @override
  String get settingsPerDevice =>
      'สิ่งที่อุปกรณ์ทำได้โดยไม่ต้องถามอยู่ในหน้าของอุปกรณ์นั้น';

  @override
  String get yourActionsTitle => 'การดำเนินการของคุณ';

  @override
  String get yourActionsEmpty =>
      'คำสั่ง สคริปต์ หรือคำสั่งลัดของคุณ ตั้งเป็นชื่อหนึ่ง อุปกรณ์ของคุณจะเห็นแค่ชื่อเท่านั้น';

  @override
  String get addAction => 'เพิ่มการดำเนินการ';

  @override
  String get editAction => 'แก้ไข';

  @override
  String get editNewTitle => 'การดำเนินการใหม่';

  @override
  String get editTitle => 'แก้ไขการดำเนินการ';

  @override
  String get editName => 'ชื่อ';

  @override
  String get editNameHint => 'ราตรีสวัสดิ์';

  @override
  String get editCommand => 'คำสั่ง สคริปต์ หรือคำสั่งลัด';

  @override
  String editCommandHelp(int seconds) {
    return 'ทำงานในนามของคุณและไม่ผ่านเชลล์ จึงใช้ไปป์หรือ && ไม่ได้ ให้ใส่ไว้ในสคริปต์แล้วระบุพาธของสคริปต์ จะหยุดหลังจาก $seconds วินาที';
  }

  @override
  String get editCommandChanged => 'คำสั่งใหม่จะถามอุปกรณ์ทุกเครื่องอีกครั้ง';

  @override
  String get save => 'บันทึก';

  @override
  String get remove => 'นำออก';

  @override
  String get historyTitle => 'การดำเนินการที่ทำบนเครื่องนี้';

  @override
  String get historyEmpty => 'ยังไม่มีการดำเนินการ';

  @override
  String get clearHistory => 'ล้างประวัติ';

  @override
  String get summaryOff => 'ปิด';

  @override
  String get summaryOn => 'ถามก่อน';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ของคุณเอง $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ล็อก$_temp0ได้ในแตะเดียว';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'สั่งให้$_temp0สลีปโดยไม่ต้องถาม';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'รีสตาร์ท$_temp0โดยไม่ต้องถาม';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ปิด$_temp0โดยไม่ต้องถาม';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เปลี่ยนระดับเสียงของ$_temp0โดยไม่ต้องถาม';
  }

  @override
  String permissionCustom(String name) {
    return 'เรียกใช้ “$name” โดยไม่ต้องถาม';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การดำเนินการ',
    );
    return '$_temp0 $device จะถามในครั้งแรก';
  }

  @override
  String healthRemoteOff(String device) {
    return 'การดำเนินการปิดอยู่บน $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'บน $device ให้เปิดการตั้งค่า → ควบคุม แล้วเปิดการดำเนินการบนคอมพิวเตอร์';
  }

  @override
  String get healthHostAsks => 'จะถามคุณที่นี่ในครั้งแรก';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'การดำเนินการปิดอยู่บน$_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'เปิดการดำเนินการบนคอมพิวเตอร์ในการตั้งค่า → ควบคุม';

  @override
  String get leaveTitle => 'ล็อกเมื่อโทรศัพท์ของคุณออกไป';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ล็อก$_temp0เมื่อ $device ออกไป';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return 'เมื่อ $device หลุดจาก Wi-Fi และหายไปนาน $_temp0';
  }

  @override
  String get leaveAfter => 'ล็อกหลังจาก';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'จะรอจนกว่าจะไม่มีใครแตะแป้นพิมพ์หรือเมาส์เป็นเวลา 1 นาที แล้วให้เวลาคุณ 10 วินาทีในการยกเลิก และจะไม่ปลดล็อกให้เด็ดขาด การหยุด Ferret ชั่วคราวบนโทรศัพท์ไม่นับว่าออกไป';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'จับคู่โทรศัพท์ Android เพื่อล็อก$_temp0เมื่อโทรศัพท์ออกไป iPhone ใช้ไม่ได้ เพราะ iOS หยุด Ferret ในพื้นหลัง จึงดูเหมือนหายไปตลอดเวลา';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
    );
    return 'กำลังล็อก$_temp0ใน $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device ออกไปแล้ว ยกเลิกหากคุณยังอยู่';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'กำลังล็อก$_temp0: $device ออกไปแล้ว';
  }

  @override
  String get leaveNoticeBody => 'ยกเลิกเพื่อไม่ให้ล็อก';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ล็อก$_temp0แล้ว: $device ออกไปแล้ว';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return 'หายไป $_temp0 และไม่มีใครอยู่ที่แป้นพิมพ์';
  }

  @override
  String leaveCancelled(String device) {
    return 'ไม่ได้ล็อกหลังจาก $device ออกไป';
  }

  @override
  String get leaveCancelledDetail => 'คุณยกเลิกการล็อก';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ล็อก$_temp0ไม่ได้หลังจาก $device ออกไป';
  }

  @override
  String get leaveFailedDetail => 'ระบบไม่อนุญาต ให้ล็อกด้วยตัวเอง';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return 'หลังจากออกไป $_temp0 เมื่อไม่มีใครอยู่ที่แป้นพิมพ์';
  }
}
