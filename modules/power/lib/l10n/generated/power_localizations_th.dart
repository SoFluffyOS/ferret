// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class PowerLocalizationsTh extends PowerLocalizations {
  PowerLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'พลังพิเศษ';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get settingsUnsupported =>
      'พลังพิเศษคือความสามารถเสริมสำหรับโทรศัพท์ Android ไม่มีอะไรต้องตั้งค่าที่นี่';

  @override
  String get settingsSummaryStandard =>
      'Ferret ทำงานเป็นแอปธรรมดา หากมี Shizuku หรือ root จะส่งคลิปบอร์ดของคุณในพื้นหลังได้ด้วย';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku เปิดอยู่ Ferret ส่งคลิปบอร์ดของคุณในพื้นหลังได้';

  @override
  String get settingsSummaryRoot =>
      'root เปิดอยู่ Ferret ส่งคลิปบอร์ดของคุณในพื้นหลังได้ แม้หลังรีสตาร์ท';

  @override
  String get settingsOpen => 'เปิดพลังพิเศษ';

  @override
  String get settingsShortStandard => 'ปิด';

  @override
  String get settingsShortShizuku => 'Shizuku เปิดอยู่';

  @override
  String get settingsShortRoot => 'root เปิดอยู่';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'สิ่งที่$_temp0ให้ Ferret ทำได้';
  }

  @override
  String get rungBasic => 'พื้นฐาน';

  @override
  String get rungNotifications => '+ การแจ้งเตือน';

  @override
  String get rungMessagesAndCalls => '+ ข้อความและการโทร';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ root';

  @override
  String get rungOn => 'เปิด';

  @override
  String get rungOff => 'ยังไม่ได้เปิด';

  @override
  String get perkFiles => 'ส่งและรับไฟล์';

  @override
  String get perkClipboardTap => 'ส่งคลิปบอร์ดของคุณด้วยการแตะ';

  @override
  String get perkHandoff => 'ทำหน้าเว็บต่อบนอุปกรณ์เครื่องอื่น';

  @override
  String get perkMedia => 'ควบคุมสิ่งที่กำลังเล่น';

  @override
  String get perkFind => 'ส่งเสียงที่อุปกรณ์ที่หายไป';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'ดูการแจ้งเตือนของ$_temp0บนอุปกรณ์เครื่องอื่นของคุณ';
  }

  @override
  String get perkReplies => 'ตอบกลับและปิดการแจ้งเตือนจากที่นั่น';

  @override
  String get perkMessages => 'อ่านและตอบข้อความจากคอมพิวเตอร์';

  @override
  String get perkCalls => 'ดูว่าใครโทรเข้ามา แล้วรับสายหรือปฏิเสธ';

  @override
  String get perkClipboardBackground =>
      'ส่งสิ่งที่คุณคัดลอกโดยอัตโนมัติ แม้อยู่ในพื้นหลัง';

  @override
  String get perkOneTapSetup =>
      'เปิดการเข้าถึงการแจ้งเตือนและการทำงานในพื้นหลังได้ในแตะเดียว';

  @override
  String get perkSameAsShizuku => 'ทุกอย่างที่ Shizuku เพิ่มให้';

  @override
  String get perkSurvivesRestart => 'ใช้งานต่อได้หลังโทรศัพท์รีสตาร์ท';

  @override
  String get notificationsOpenSettings => 'เปิดการเข้าถึงการแจ้งเตือน';

  @override
  String get notificationsOpenShort => 'เปิดการตั้งค่า';

  @override
  String get notificationsTurnOnNow => 'เปิดเลย';

  @override
  String get notificationsRestricted =>
      'หาก Android บอกว่าการตั้งค่าถูกจำกัด ให้เปิดข้อมูลแอป แตะจุดสามจุด แล้วเลือกอนุญาตการตั้งค่าที่จำกัด จากนั้นลองอีกครั้ง';

  @override
  String get appInfo => 'ข้อมูลแอป';

  @override
  String get messagesHint =>
      'Ferret จะขอสิทธิ์เหล่านี้เมื่อคุณเปิดข้อความหรือการโทร เผลอปฏิเสธไปใช่ไหม เปลี่ยนได้ในข้อมูลแอป';

  @override
  String get shizukuTitle => 'ตั้งค่า Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku เป็นแอปโอเพนซอร์สที่ใช้ได้ฟรี ช่วยให้ Ferret ทำสิ่งบางอย่างที่ Android สงวนไว้ให้ระบบ โดยไม่ต้อง root โทรศัพท์ของคุณ';

  @override
  String get stepInstallTitle => '1. ติดตั้ง Shizuku';

  @override
  String get stepInstallBody =>
      'รับจากเว็บไซต์ของ Shizuku หรือจาก F-Droid ก็ได้';

  @override
  String get stepInstallButton => 'รับ Shizuku';

  @override
  String get stepStartTitle => '2. เริ่ม Shizuku';

  @override
  String get stepStartBody =>
      'เปิด Shizuku แล้วทำตามขั้นตอนเริ่มต้น จากนั้นกลับมาที่นี่ Ferret จะตรวจสอบอีกครั้งเมื่อคุณกลับมา';

  @override
  String get stepStartButton => 'เปิด Shizuku';

  @override
  String get stepAllowTitle => '3. อนุญาต Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku จะถามว่า Ferret ใช้ได้หรือไม่ เลือกอนุญาตตลอดเวลา';

  @override
  String get stepAllowButton => 'อนุญาต Ferret';

  @override
  String get shizukuOn => 'Shizuku เปิดอยู่';

  @override
  String get shizukuOnBody =>
      'ขั้นต่อไป: เปิดส่งอัตโนมัติในพื้นหลังในการตั้งค่า → คลิปบอร์ด Shizuku จะหยุดเมื่อโทรศัพท์รีสตาร์ท ให้เริ่มใหม่จากแอป';

  @override
  String get stopUsingShizuku => 'เลิกใช้ Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku ไม่อนุญาต เปิด Shizuku อนุญาต Ferret ในรายการแอป แล้วลองอีกครั้ง';

  @override
  String get noticeShizukuNotOpened =>
      'เปิด Shizuku ไม่ได้ ตรวจสอบว่าติดตั้งไว้แล้ว';

  @override
  String get noticeLinkFailed =>
      'เปิดเบราว์เซอร์ไม่ได้ ค้นหา Shizuku บน F-Droid หรือ GitHub';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'Android ไม่รับการเปลี่ยนแปลง ลองอีกครั้ง หรือเปิดในการตั้งค่าของ$_temp0';
  }

  @override
  String get noticeRootRefused =>
      'การเข้าถึง root ถูกปฏิเสธ อนุญาต Ferret ในตัวจัดการ root ของคุณ แล้วลองอีกครั้ง';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'เปิดการตั้งค่าของ$_temp0ไม่ได้ ให้เปิดการตั้งค่า แล้วไปที่แอป จากนั้น Ferret';
  }

  @override
  String get batteryTitle => 'ให้ Ferret ทำงานในพื้นหลังต่อไป';

  @override
  String get batteryBody =>
      'ป้องกันไม่ให้ Android ทำให้ Ferret หลับ อุปกรณ์ของคุณจะเชื่อมต่ออยู่เสมอ';

  @override
  String get batteryOn => 'Ferret ทำงานในพื้นหลังได้';

  @override
  String get turnOn => 'เปิด';

  @override
  String get rootTitle => 'root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$_temp0ไม่ได้ root และไม่จำเป็นต้อง root เพราะ Shizuku เพิ่มฟีเจอร์เดียวกันให้';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'พบ root บน$_temp0';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'พบ root บน$_temp0 ($manager)';
  }

  @override
  String get rootWarning =>
      'root ให้แอปควบคุมโทรศัพท์ของคุณได้เต็มที่ เปิดเฉพาะเมื่อคุณ root โทรศัพท์เองเท่านั้น Ferret ใช้ root เฉพาะสิ่งที่ระบุไว้ข้างต้นและไม่ใช้อย่างอื่น และใช้เฉพาะขณะที่เปิดตัวเลือกนี้';

  @override
  String get useRoot => 'ใช้ root';

  @override
  String get rootPromptHint => 'ตัวจัดการ root ของคุณจะขอให้ยืนยัน';

  @override
  String get rootOn => 'root เปิดอยู่';

  @override
  String get stopUsingRoot => 'เลิกใช้ root';

  @override
  String get cardStartShizuku =>
      'เริ่ม Shizuku แล้ว Ferret จะส่งสิ่งที่คุณคัดลอกโดยอัตโนมัติ';

  @override
  String get cardAllowShizuku =>
      'อนุญาต Shizuku แล้ว Ferret จะส่งสิ่งที่คุณคัดลอกโดยอัตโนมัติ';

  @override
  String get cardShizukuStopped =>
      'Shizuku หยุดทำงาน คลิปบอร์ดในพื้นหลังจึงหยุดชั่วคราว Shizuku จะหยุดทุกครั้งที่โทรศัพท์รีสตาร์ท ให้เริ่มใหม่';

  @override
  String get cardShizukuRevoked =>
      'Shizuku ไม่อนุญาต Ferret แล้ว คลิปบอร์ดในพื้นหลังจึงหยุดชั่วคราว';

  @override
  String get cardUseRoot =>
      'ใช้ root แล้ว Ferret จะส่งสิ่งที่คุณคัดลอกโดยอัตโนมัติ';

  @override
  String get cardRootLost =>
      'การเข้าถึง root ถูกเพิกถอน คลิปบอร์ดในพื้นหลังจึงหยุดชั่วคราว';

  @override
  String get cardSetUp => 'เปิดพลังพิเศษ';

  @override
  String get cardAskAgain => 'ถามอีกครั้ง';
}
