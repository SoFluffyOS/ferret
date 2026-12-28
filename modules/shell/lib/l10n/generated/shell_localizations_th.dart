// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class ShellLocalizationsTh extends ShellLocalizations {
  ShellLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'อุปกรณ์ของคุณ';

  @override
  String get homeNearby => 'ใกล้เคียง';

  @override
  String get homePairDevice => 'เพิ่มอุปกรณ์';

  @override
  String get deviceConnected => 'เชื่อมต่อแล้ว';

  @override
  String get deviceOffline => 'ไม่ได้เชื่อมต่อ';

  @override
  String get deviceReconnecting => 'กำลังเชื่อมต่ออีกครั้ง…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'เชื่อมต่อแล้ว · สัญญาณอ่อน';

  @override
  String get deviceNeedsAttention => 'เชื่อมต่อแล้ว แต่ต้องดำเนินการ';

  @override
  String get spokenOk => 'ตกลง';

  @override
  String get spokenOff => 'ปิด';

  @override
  String get spokenWarning => 'ต้องดำเนินการ';

  @override
  String get spokenProblem => 'มีปัญหา';

  @override
  String get spokenChecking => 'กำลังตรวจสอบ';

  @override
  String get deviceConnectsWhenOpen =>
      'เชื่อมต่อเมื่อเปิด Ferret บนเครื่องนั้น';

  @override
  String get pairTitle => 'เพิ่มอุปกรณ์';

  @override
  String get pairShowCode => 'จับคู่ด้วยรหัส QR';

  @override
  String get pairShowCodeShort => 'ใช้รหัส QR';

  @override
  String get pairEnterCode => 'วิธีอื่น';

  @override
  String get pairIphoneBody =>
      'คอมพิวเตอร์ของคุณจะปรากฏใต้ใกล้เคียงเมื่อเปิด Ferret บนทั้งสองเครื่อง ไม่เห็น? บนคอมพิวเตอร์ ให้เปิด Ferret คลิก + แล้วเลือกจับคู่ด้วยรหัส QR จากนั้นสแกนที่นี่ หรือสแกนด้วยแอปกล้อง';

  @override
  String get pairShowCodeBody =>
      'บนโทรศัพท์ ให้เปิด Ferret แล้วแตะ + จากนั้นเลือกจับคู่ด้วยรหัส QR';

  @override
  String get pairCopyLink => 'คัดลอกลิงก์';

  @override
  String get pairLinkCopied => 'คัดลอกแล้ว';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return 'หมดอายุใน $_temp0';
  }

  @override
  String get pairNewCode => 'รหัสใหม่';

  @override
  String get pairLinkLabel => 'วางลิงก์';

  @override
  String get pairLinkHint => 'วางลิงก์ ferret://pair';

  @override
  String get pairLinkInvalid => 'นี่ไม่ใช่ลิงก์จับคู่ของ Ferret';

  @override
  String get pairAddressLabel => 'ที่อยู่ของอุปกรณ์อีกเครื่อง';

  @override
  String get pairAddressHint => 'เช่น 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'ตรวจสอบว่าอุปกรณ์อีกเครื่องแสดงรหัสนี้ แล้วแตะจับคู่ที่เครื่องนั้น';

  @override
  String get pairWaiting => 'กำลังรออุปกรณ์อีกเครื่อง…';

  @override
  String pairSuccess(String device) {
    return 'จับคู่กับ $device แล้ว';
  }

  @override
  String get pairFailedUnreachable =>
      'เชื่อมต่ออุปกรณ์นั้นไม่ได้ ต่อทั้งสองเครื่องกับ Wi-Fi เดียวกัน แล้วลองอีกครั้ง';

  @override
  String get pairFailedUnreachableIphone =>
      'เชื่อมต่อคอมพิวเตอร์เครื่องนั้นไม่ได้ ตรวจสอบว่าทั้งสองเครื่องใช้ Wi-Fi เดียวกัน และว่า Ferret ได้รับอนุญาตให้ใช้เครือข่ายในพื้นที่ในการตั้งค่า';

  @override
  String get pairFailedRejected => 'อุปกรณ์อีกเครื่องเลือกไว้ทีหลัง';

  @override
  String get pairFailedExpired =>
      'รหัสนั้นหมดอายุแล้ว คลิกรหัสใหม่บนคอมพิวเตอร์ แล้วสแกนอีกครั้ง';

  @override
  String get pairFailedBadProof =>
      'รหัสไม่ตรงกัน จึงยังไม่ได้จับคู่ ลองอีกครั้งโดยอยู่ใกล้อุปกรณ์อีกเครื่อง';

  @override
  String get pairFailedWrongDevice =>
      'มีอุปกรณ์เครื่องอื่นตอบกลับ การจับคู่จึงหยุดลงเพื่อความปลอดภัยของคุณ';

  @override
  String get pairFailedTimedOut => 'อุปกรณ์อีกเครื่องไม่ตอบกลับ';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name ใช้ Ferret เวอร์ชันที่ใหม่กว่า อัปเดต Ferret บนเครื่องนี้ แล้วสแกนอีกครั้ง';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name ต้องใช้ Ferret เวอร์ชันที่ใหม่กว่า อัปเดตบนเครื่องนั้น แล้วแสดงรหัสอีกครั้ง';
  }

  @override
  String get pairFailedProtocol => 'การจับคู่หยุดลงก่อนเสร็จสิ้น ลองอีกครั้ง';

  @override
  String pairCodeSpoken(String digits) {
    return 'รหัส: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'จับคู่กับ $device ไหม';
  }

  @override
  String promptBody(String device) {
    return 'จับคู่เมื่อ $device แสดงรหัสเดียวกันเท่านั้น';
  }

  @override
  String get promptAccept => 'จับคู่';

  @override
  String get promptReject => 'ไว้ทีหลัง';

  @override
  String deviceIdLine(String id) {
    return 'รหัสอุปกรณ์ $id';
  }

  @override
  String get deviceActions => 'การดำเนินการ';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsThisDevice => 'อุปกรณ์เครื่องนี้';

  @override
  String get settingsPrivacy => 'ความเป็นส่วนตัว';

  @override
  String get settingsPrivacyBody =>
      'สิ่งที่คุณแชร์จะส่งไปยังอุปกรณ์ที่จับคู่ไว้เท่านั้น โดยตรงผ่านเครือข่ายของคุณ และเข้ารหัสแบบ end-to-end ไม่ต้องมีบัญชี ไม่ใช้คลาวด์ ไม่มีการเก็บข้อมูลการใช้งาน';

  @override
  String get settingsQuit => 'ออกจาก Ferret';

  @override
  String get settingsClose => 'ปิด Ferret';

  @override
  String get settingsCloseTip =>
      'ปิดหน้าจอนี้ Ferret จะทำงานต่อเบื้องหลัง อุปกรณ์ของคุณจึงยังเชื่อมต่ออยู่';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get menuOpen => 'เปิด Ferret';

  @override
  String get menuOpenWindow => 'เปิดหน้าต่าง Ferret';

  @override
  String get homeOpenWindow => 'เปิดหน้าต่าง Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'แสดงใน Dock เสมอ';

  @override
  String get settingsAlwaysInDockBody =>
      'เมื่อปิด Ferret จะอยู่ใน Dock เฉพาะตอนที่หน้าต่างเปิดอยู่';

  @override
  String get menuPair => 'เพิ่มอุปกรณ์…';

  @override
  String get menuSettings => 'การตั้งค่า…';

  @override
  String get menuQuit => 'ออกจาก Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · เชื่อมต่อกับ $device แล้ว';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เครื่อง',
    );
    return 'Ferret · เชื่อมต่อแล้ว $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · ไม่มีอุปกรณ์ที่เชื่อมต่อ';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · กำลังส่งไปยัง $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · กำลังรับจาก $device';
  }

  @override
  String get menubarTipSending => 'Ferret · กำลังส่ง';

  @override
  String get menubarTipReceiving => 'Ferret · กำลังรับ';

  @override
  String get menubarTipDone => 'Ferret · เสร็จสิ้น';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device ต้องการจับคู่';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device ต้องการส่งบางอย่างให้คุณ';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำขอ',
    );
    return 'Ferret · มี $_temp0รอคุณอยู่';
  }

  @override
  String get menubarTipPaused => 'Ferret · หยุดชั่วคราว';

  @override
  String get welcomeTitle => 'อุปกรณ์ของคุณ ทำงานร่วมกัน';

  @override
  String get welcomePrivacy =>
      'ไม่ต้องมีบัญชี ไม่ใช้คลาวด์ อยู่บนเครือข่ายของคุณเท่านั้น';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'เห็นล่าสุดเมื่อสักครู่';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return 'เห็นล่าสุดเมื่อ $_temp0ที่แล้ว';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
    );
    return 'เห็นล่าสุดเมื่อ $_temp0ที่แล้ว';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days วัน',
    );
    return 'เห็นล่าสุดเมื่อ $_temp0ที่แล้ว';
  }

  @override
  String get resume => 'ทำต่อ';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get pauseOneHour => 'หยุดการซิงค์ชั่วคราว 1 ชั่วโมง';

  @override
  String get pauseUntilTomorrow => 'หยุดการซิงค์ชั่วคราวจนถึงพรุ่งนี้';

  @override
  String get pauseUntilResume => 'หยุดการซิงค์ชั่วคราวจนกว่าฉันจะทำต่อ';

  @override
  String get doctorTitle => 'แก้ไขการเชื่อมต่อ';

  @override
  String doctorIntro(String device) {
    return 'กำลังตรวจสอบว่าทำไม $device จึงไม่เชื่อมต่อ';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac เครื่องนี้ใช้ Wi-Fi หรือสายอยู่',
        'windows': 'พีซีเครื่องนี้ใช้ Wi-Fi หรือสายอยู่',
        'phone': 'โทรศัพท์เครื่องนี้ใช้ Wi-Fi อยู่',
        'tablet': 'แท็บเล็ตเครื่องนี้ใช้ Wi-Fi อยู่',
        'other': 'คอมพิวเตอร์เครื่องนี้ใช้ Wi-Fi หรือสายอยู่',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0ไม่ได้เชื่อมต่อเครือข่าย เชื่อมต่อ Wi-Fi หรืออีเทอร์เน็ต';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0ใช้ข้อมูลมือถืออยู่ แต่ Ferret ต้องใช้ Wi-Fi ในการค้นหาอุปกรณ์ของคุณ ให้เชื่อมต่อ Wi-Fi เดียวกับอุปกรณ์เหล่านั้น';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0ใช้ข้อมูลมือถืออยู่ แต่ Ferret ต้องใช้ Wi-Fi ในการค้นหา $device ให้เชื่อมต่อ Wi-Fi เดียวกัน หรือเชื่อมต่อ $device ผ่าน VPN ของคุณเอง';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0ใช้ข้อมูลมือถืออยู่ Ferret จะลองเชื่อมต่อ $device ผ่าน VPN ของคุณ';
  }

  @override
  String doctorVpn(String name) {
    return 'VPN เปิดอยู่ ($name) ซึ่งอาจซ่อนอุปกรณ์บน Wi-Fi ของคุณ ให้อนุญาตการเข้าถึงเครือข่ายในพื้นที่ในแอป VPN หรือปิด VPN ถ้าเป็นคอมพิวเตอร์ที่ทำงาน ให้ถามฝ่าย IT';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret ใช้พอร์ต $port เพราะพอร์ตปกติถูกใช้อยู่ ไม่มีปัญหา';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ครั้งก่อน $device และ$_temp0ใช้ Wi-Fi เดียวกัน';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เห็น $device ล่าสุดบนเครือข่ายอื่น ($address) ให้ต่อ $device และ$_temp0กับ Wi-Fi เดียวกัน';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'กำลังเรียก $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device ตอบกลับแล้ว';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device ไม่ตอบกลับ';
  }

  @override
  String get doctorAcceptedRunning => 'กำลังเชื่อมต่อ…';

  @override
  String get doctorAcceptedOk => 'เชื่อมต่อแล้ว ทุกอย่างเรียบร้อย';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ตอบกลับ แต่ไม่รู้จัก$_temp0อีกต่อไป อาจเพราะถูกรีเซ็ตหรือติดตั้งใหม่ ให้จับคู่ใหม่อีกครั้ง';
  }

  @override
  String get doctorFixTryAgain => 'ลองอีกครั้ง';

  @override
  String get doctorFixConnectByAddress => 'เชื่อมต่อด้วยที่อยู่';

  @override
  String get doctorFixPairAgain => 'จับคู่ใหม่';

  @override
  String get doctorFixCopy => 'คัดลอกรายละเอียดเพื่อส่งให้ผู้ช่วยดู';

  @override
  String get connectTitle => 'เชื่อมต่อด้วยที่อยู่';

  @override
  String get connectBody =>
      'บนอุปกรณ์อีกเครื่อง ให้เปิด Ferret แล้วไปที่การตั้งค่าและขั้นสูง จากนั้นพิมพ์ที่อยู่ที่แสดงอยู่';

  @override
  String get stayTitle => 'คงการเชื่อมต่อไว้';

  @override
  String get stayBody =>
      'Android จะหยุดแอปที่ทำงานเบื้องหลังเพื่อประหยัดแบตเตอรี่ ขั้นตอนเหล่านี้ช่วยให้ Ferret เชื่อมต่ออยู่ตลอด ใช้แบตเตอรี่ประมาณ 1% ต่อวัน';

  @override
  String get stayNotifications =>
      'อนุญาตการแจ้งเตือนของ Ferret เพื่อให้ Android ปล่อยให้ Ferret ทำงานต่อ';

  @override
  String get stayNotificationsFix => 'อนุญาต';

  @override
  String get stayBattery =>
      'Android อาจหยุด Ferret ที่ทำงานเบื้องหลัง ให้ Ferret ทำงานต่อไป';

  @override
  String get stayBatteryFix => 'แก้ไข';

  @override
  String get stayRestricted =>
      'การใช้แบตเตอรี่ของ Ferret ตั้งเป็นจำกัด ดังนั้น Android จึงหยุด Ferret ทุกครั้งที่คุณออกจากแอป';

  @override
  String get stayRestrictedSteps =>
      'เปิดการใช้แบตเตอรี่ของแอป แล้วเลือกไม่จำกัด';

  @override
  String get stayRestrictedFix => 'แก้ไข';

  @override
  String get stayStepsXiaomi =>
      'การตั้งค่า → แอป → จัดการแอป → Ferret: เปิดเริ่มอัตโนมัติ และตั้งตัวประหยัดแบตเตอรี่เป็นไม่มีข้อจำกัด';

  @override
  String get stayStepsSamsung =>
      'การตั้งค่า → แบตเตอรี่ → ข้อจำกัดการใช้งานเบื้องหลัง → แอปที่ไม่เข้าสู่โหมดสลีป: เพิ่ม Ferret';

  @override
  String get stayStepsOneplus =>
      'การตั้งค่า → แอป → Ferret → การใช้แบตเตอรี่: เปิดอนุญาตกิจกรรมเบื้องหลัง จากนั้นล็อก Ferret ไว้ในมุมมองแอปล่าสุด';

  @override
  String get stayStepsHuawei =>
      'การตั้งค่า → แบตเตอรี่ → การเปิดแอป → Ferret: ปิดจัดการโดยอัตโนมัติ และเปิดสวิตช์ทั้งสามไว้';

  @override
  String get stayStepsOppo =>
      'การตั้งค่า → แอป → Ferret → การใช้แบตเตอรี่: เปิดอนุญาตกิจกรรมเบื้องหลัง และอนุญาตการเปิดอัตโนมัติ';

  @override
  String get stayStepsVivo =>
      'การตั้งค่า → แบตเตอรี่ → การจัดการการใช้พลังงานเบื้องหลัง → Ferret: อนุญาต และเปิดเริ่มอัตโนมัติให้ Ferret ด้วย';

  @override
  String stayMaker(String maker) {
    return 'โทรศัพท์ $maker ของคุณมีตัวประหยัดแบตเตอรี่ของตัวเองด้วย ให้อนุญาต Ferret ที่นั่น';
  }

  @override
  String get stayMakerFix => 'เปิดการตั้งค่า';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ครั้ง',
      one: '1 ครั้ง',
    );
    return 'วันนี้ Android หยุด Ferret $_temp0';
  }

  @override
  String stayBootAsk(String device) {
    return 'เริ่ม Ferret เมื่อ $device รีสตาร์ทไหม ถ้าไม่ Ferret จะเชื่อมต่ออีกครั้งเมื่อคุณเปิดเท่านั้น';
  }

  @override
  String get stayBootYes => 'ใช่';

  @override
  String get stayBootNotNow => 'ไว้ทีหลัง';

  @override
  String get settingsBackground => 'เบื้องหลัง';

  @override
  String get settingsKeepRunning => 'ทำงานต่อเบื้องหลัง';

  @override
  String get settingsKeepRunningBody =>
      'คงการเชื่อมต่อไว้เมื่อปิด Ferret โดยแสดงการแจ้งเตือนแบบเงียบ';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ต',
        'other': 'โทรศัพท์',
      },
    );
    return 'เริ่มเมื่อ$_temp0เปิดเครื่อง';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ส่ง $count ไฟล์ไปยัง…',
      one: 'ส่งไฟล์ไปยัง…',
      zero: 'ส่งไฟล์ไปยัง…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'วางเพื่อส่ง';

  @override
  String get dropTilePick => 'ส่งที่นี่';

  @override
  String get dropTileOffline => 'ออฟไลน์';

  @override
  String get dropAllDevices => 'อุปกรณ์ทั้งหมดของฉัน';

  @override
  String get dropNobody => 'ไม่มีอุปกรณ์ที่จะส่งไปได้';

  @override
  String get dropNobodyDetail => 'เปิด Ferret บนอุปกรณ์อีกเครื่องก่อน';

  @override
  String dropSendingTo(String name) {
    return 'กำลังส่งไปยัง $name';
  }

  @override
  String dropSentTo(String name) {
    return 'ส่งไปยัง $name แล้ว';
  }

  @override
  String dropFailedTo(String name) {
    return 'ส่งไปยัง $name ไม่ได้';
  }

  @override
  String get dropFailedDetail => 'ยังไม่ได้ส่งไฟล์ ลองอีกครั้งในอีกสักครู่';

  @override
  String get dropAllDevicesName => 'อุปกรณ์ทั้งหมดของฉัน';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count โฟลเดอร์',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files และ $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'ส่งข้อความไปยัง…';

  @override
  String get dropTitleLink => 'เปิดลิงก์บน…';

  @override
  String get dropKindText => 'ข้อความ ไปยังคลิปบอร์ดของเครื่องนั้น';

  @override
  String get dropKindLink => 'ลิงก์ เปิดบนเครื่องนั้น';

  @override
  String get dropTryAgain => 'ลองอีกครั้ง';

  @override
  String get dropResume => 'ทำต่อ';

  @override
  String get dropClose => 'ปิด';

  @override
  String get dropCancel => 'ยกเลิก';

  @override
  String get dropHide => 'ซ่อน';

  @override
  String dropSendTo(String name) {
    return 'ส่งไปยัง $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เครื่อง',
    );
    return 'ส่งไปยังอุปกรณ์ทั้ง $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'วางเพื่อส่งไปยัง $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name ออฟไลน์';
  }

  @override
  String get scanTitle => 'สแกนรหัส';

  @override
  String get scanBody =>
      'บนคอมพิวเตอร์ ให้เปิด Ferret แล้วเลือกจับคู่ด้วยรหัส QR จากนั้นหันกล้องไปที่รหัส';

  @override
  String get scanButton => 'สแกนรหัสบนคอมพิวเตอร์ของคุณ';

  @override
  String get scanButtonShort => 'สแกนรหัส';

  @override
  String get scanNotFerret =>
      'นี่ไม่ใช่รหัสของ Ferret บนคอมพิวเตอร์ ให้เปิด Ferret คลิก + แล้วเลือกจับคู่ด้วยรหัส QR';

  @override
  String get scanCameraOff =>
      'Ferret ใช้กล้องไม่ได้ อนุญาตในการตั้งค่า แล้วกลับมาที่นี่';

  @override
  String get offersTitle => 'ทำได้มากขึ้น';

  @override
  String get offersSubtitle => 'ฟีเจอร์เสริมที่คุณเปิดใช้ได้ ไม่บังคับทั้งหมด';

  @override
  String get offersNotNow => 'ไว้ทีหลัง';

  @override
  String get offersNotNowTooltip =>
      'ไว้ทีหลัง ทำได้มากขึ้นจะยังอยู่ในการตั้งค่า';

  @override
  String get offersAllOn =>
      'เปิดทุกอย่างที่นี่แล้ว ฟีเจอร์เสริมใหม่จะมาแสดงที่นี่';

  @override
  String get onboardNameLabel => 'ชื่ออุปกรณ์';

  @override
  String get settingsRename => 'เปลี่ยนชื่อ';

  @override
  String get settingsRenameTitle => 'ตั้งชื่ออุปกรณ์เครื่องนี้';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บัญชีอื่นบน$_temp0ก็ใช้ Ferret เช่นกัน แต่ละบัญชีมีอุปกรณ์ของตัวเอง';
  }

  @override
  String get thisDeviceOnlyMe => 'ฉันใช้คนเดียว';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'มีแค่ฉันที่ใช้$_temp0 ตัวอย่างจะแสดงอีกครั้ง เว้นแต่คุณปิดไว้สำหรับอุปกรณ์ใด และชื่อจะไม่มีชื่อบัญชี ถ้า Ferret ได้ยินจากบัญชีอื่นที่นี่ จะนับว่าใช้ร่วมกันอีกครั้ง';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'กำลังรับฟังที่พอร์ต $port: บัญชีอื่นใช้ $usual อยู่';
  }

  @override
  String get privateCoverBody => 'เปิด Ferret เพื่อดู';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ซ่อนอยู่บน$_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'แสดงตัวอย่างบน$_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'การแจ้งเตือน ข้อความ ผู้โทร และข้อความที่คัดลอกจาก $device จะแสดงบนหน้าจอนี้ เมื่อปิด Ferret จะบอกเพียงว่ามีบางอย่างเข้ามา และจะซ่อนเสมอเมื่อหน้าจอล็อกอยู่หรือมีบัญชีอื่นใช้งานอยู่';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ปิดไว้ก่อนที่นี่ เพราะบัญชีอื่นบน$_temp0ก็ใช้ Ferret';
  }

  @override
  String settingsAddress(String address) {
    return 'ที่อยู่: $address';
  }

  @override
  String get settingsAddressHint =>
      'ถ้าอุปกรณ์อื่นหาเครื่องนี้ไม่เจอ ให้เปิดเพิ่มอุปกรณ์บนเครื่องนั้น แล้วเลือกวิธีอื่น จากนั้นพิมพ์ที่อยู่นี้';

  @override
  String get deviceWhyLong => 'ทำไมจึงเชื่อมต่อไม่ได้';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'เปิดฮอตสปอตของโทรศัพท์เครื่องนี้ แล้วเชื่อมต่อจากอุปกรณ์อีกเครื่อง',
        'other': 'ลองใช้ฮอตสปอตของโทรศัพท์',
      },
    );
    return 'ดูเหมือน Wi-Fi นี้จะแยกอุปกรณ์ออกจากกัน $_temp0';
  }

  @override
  String get deviceWhyShort => 'แก้ไขการเชื่อมต่อ';

  @override
  String deviceWhatWorks(String device) {
    return 'สิ่งที่ใช้ได้กับ $device';
  }

  @override
  String get deviceDetails => 'รายละเอียด';

  @override
  String deviceForget(String device) {
    return 'เลิกจับคู่ $device';
  }

  @override
  String get deviceForgetShort => 'เลิกจับคู่';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'เลิกจับคู่ $device ไหม';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device และ$_temp0จะเลิกรู้จักกัน คุณจับคู่ใหม่ได้ทุกเมื่อ';
  }

  @override
  String get doctorTryAgainPrimary => 'ลองอีกครั้ง';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ลองทำดังนี้\n1. บน $device ให้เปิด Ferret\n2. ต่อ $device และ$_temp0กับ Wi-Fi เดียวกัน\n3. Wi-Fi สำหรับแขกและที่ทำงานมักแยกอุปกรณ์ออกจากกัน ลองใช้ Wi-Fi ที่บ้านหรือฮอตสปอตจากโทรศัพท์';
  }

  @override
  String get nearbyLooking => 'กำลังค้นหาอุปกรณ์อีกเครื่องของคุณ…';

  @override
  String get nearbyNone => 'ยังไม่พบอุปกรณ์';

  @override
  String get nearbyLookAgain => 'ค้นหาอีกครั้ง';

  @override
  String get nearbyPair => 'จับคู่';

  @override
  String nearbyPairWith(String name) {
    return 'จับคู่กับ $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'กำลังเชื่อมต่อกับ $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'ตรวจสอบว่า $device แสดงรหัสนี้';
  }

  @override
  String get nearbyTheyMatch => 'ตรงกัน';

  @override
  String nearbyTapThere(String device) {
    return 'บน $device ให้แตะจับคู่';
  }

  @override
  String nearbyWaiting(String device) {
    return 'กำลังรอ $device…';
  }

  @override
  String get nearbyTryAgain => 'ลองอีกครั้ง';

  @override
  String nearbyNoAnswer(String device) {
    return '$device ไม่ตอบกลับ';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device เลือกไว้ทีหลัง';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'เชื่อมต่อ $device ไม่ได้ ทั้งสองเครื่องใช้ Wi-Fi เดียวกันหรือไม่';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret ค้นหาอุปกรณ์ของคุณไม่ได้';

  @override
  String get nearbyBlockedBody =>
      'ระบบต้องการให้คุณอนุญาต ให้อนุญาต Ferret ใน ความเป็นส่วนตัวและความปลอดภัย → เครือข่ายในพื้นที่';

  @override
  String get nearbyOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get pairCantSeeSteps =>
      '1. เปิด Ferret บนอุปกรณ์อีกเครื่อง\n2. ต่อทั้งสองเครื่องกับ Wi-Fi เดียวกัน\n3. ยังไม่เจอ? ให้ตรวจสอบเครือข่ายของฉัน เพื่อดูสาเหตุ';

  @override
  String promptAlsoOne(String first) {
    return 'คุณจะเชื่อมต่อกับ $first ด้วย';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'คุณจะเชื่อมต่อกับ $first และ $second ด้วย';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เครื่อง',
    );
    return 'คุณจะเชื่อมต่อกับ $first, $second และอีก $_temp0ด้วย';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
    );
    return 'เหลืออีก $_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device ต้องการจับคู่';
  }

  @override
  String get promptNoticeBody => 'เปิด Ferret เพื่อเปรียบเทียบรหัส';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker ต้องการเพิ่ม $device ในอุปกรณ์ของคุณ';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อุปกรณ์นี้จะได้สิทธิ์เท่าที่ $asker ใช้ได้ที่นี่ ถ้าเลือกไว้ทีหลัง จะไม่เพิ่มลงใน$_temp0';
  }

  @override
  String get groupJoinAdd => 'เพิ่ม';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เพิ่ม $device ใน$_temp0';
  }

  @override
  String get groupJoinNotNow => 'ไว้ทีหลัง';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ไม่เพิ่ม $device ลงใน$_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$asker ต้องการนำ $device ออกจาก$_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'อุปกรณ์นี้ถูกนำออกจากอุปกรณ์ทั้งหมดของคุณที่นั่นแล้ว เลือกเก็บไว้เพื่อให้ยังจับคู่อยู่ที่นี่';

  @override
  String get groupRemove => 'นำออก';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'นำ $device ออกจาก$_temp0';
  }

  @override
  String get groupKeep => 'เก็บไว้';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'คง $device ไว้ในการจับคู่กับ$_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'เปิด Ferret เพื่อตอบ';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
    );
    return 'การเปลี่ยนแปลงอุปกรณ์ของคุณ $_temp0รอให้คุณดำเนินการ';
  }

  @override
  String devicePairedThrough(String device) {
    return 'จับคู่ผ่าน $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device เชื่อมต่อกับอุปกรณ์อื่นของคุณด้วย';
  }

  @override
  String get deviceForgetEverywhere => 'นำออกจากอุปกรณ์ทั้งหมดของฉัน';

  @override
  String get deviceForgetEverywhereShort => 'นำออกทุกเครื่อง';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เลิกจับคู่บน$_temp0เท่านั้น';
  }

  @override
  String get deviceForgetHereShort => 'เลิกจับคู่เฉพาะที่นี่';

  @override
  String get settingsSharePairings =>
      'จับคู่ครั้งเดียวสำหรับอุปกรณ์ทั้งหมดของฉัน';

  @override
  String get settingsSharePairingsBody =>
      'อุปกรณ์ที่คุณจับคู่ที่นี่จะเข้าร่วมกับอุปกรณ์อื่นของคุณด้วย เมื่อเครื่องใดเครื่องหนึ่งเพิ่มหรือนำอุปกรณ์ออก Ferret บนเครื่องนี้จะถามคุณก่อน';

  @override
  String get settingsAlwaysVisible => 'มองเห็นได้เสมอ';

  @override
  String get settingsAlwaysVisibleBody =>
      'แสดงอุปกรณ์เครื่องนี้บนทุก Wi-Fi เมื่อปิด จะแสดงเฉพาะที่ที่เคยพบอุปกรณ์ของคุณ หรือตอนที่คุณกำลังเพิ่มอุปกรณ์ ที่อื่นจะคอยรับฟังเท่านั้น และอุปกรณ์ของคุณยังหาเครื่องนี้เจอ';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'Wi-Fi นี้แยกอุปกรณ์ออกจากกัน ทำให้$_temp0เชื่อมต่อ $device ไม่ได้ Wi-Fi ในคาเฟ่ โรงแรม และสำหรับแขกมักเป็นแบบนี้ ให้ต่อทั้งสองเครื่องกับ Wi-Fi ที่บ้านหรือฮอตสปอตจากโทรศัพท์';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret ยังไม่ได้ยินอุปกรณ์เครื่องอื่นบนเครือข่ายนี้ ถ้าอุปกรณ์อีกเครื่องใช้ Wi-Fi เดียวกัน เครือข่ายนี้อาจแยกอุปกรณ์ออกจากกัน เหมือน Wi-Fi ในคาเฟ่ โรงแรม และสำหรับแขกที่มักเป็นแบบนั้น ให้ต่อทั้งสองเครื่องกับฮอตสปอตจากโทรศัพท์หรือเครือข่ายที่บ้าน';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ทุกอย่างบน$_temp0ดูปกติดี บน $device ให้เปิด Ferret';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'กำลังตรวจสอบเครือข่ายบน$_temp0';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ทุกอย่างบน$_temp0ดูปกติดี เปิด Ferret บนอุปกรณ์อีกเครื่องที่ใช้ Wi-Fi เดียวกัน';
  }

  @override
  String get connectAction => 'ลองที่อยู่นี้';

  @override
  String get settingsGroupClipboard => 'คลิปบอร์ด';

  @override
  String get settingsGroupFiles => 'ไฟล์';

  @override
  String get settingsGroupContinue => 'ทำต่อและสื่อ';

  @override
  String get settingsGroupFromPhone => 'จากโทรศัพท์ของคุณ';

  @override
  String get settingsGroupToComputer => 'ไปยังคอมพิวเตอร์ของคุณ';

  @override
  String get settingsGroupControl => 'ควบคุม';

  @override
  String get settingsGroupOtherApps => 'แอปอื่น';

  @override
  String get settingsOn => 'เปิด';

  @override
  String get settingsOff => 'ปิด';

  @override
  String settingsCountOn(int on, int total) {
    return 'เปิด $on จาก $total';
  }

  @override
  String settingsNamedOn(String names) {
    return 'เปิด $names';
  }

  @override
  String get settingsNeedsAttention => 'ต้องดำเนินการ';

  @override
  String get settingsAdvanced => 'ขั้นสูง';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsLanguageSystem => 'เหมือนระบบ';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'เมนู ไอคอนบนแถบเมนู และการแจ้งเตือนจะเปลี่ยนภาษาเมื่อเริ่ม Ferret ครั้งถัดไป',
        'other': 'เมนู ไอคอนบนถาดระบบ และการแจ้งเตือนจะเปลี่ยนภาษาเมื่อเริ่ม Ferret ครั้งถัดไป',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'เกี่ยวกับ · ความเป็นส่วนตัว';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'ซอฟต์แวร์เสรีภายใต้ GPL-3.0 โปรโตคอลก็เปิดเช่นกัน ภายใต้ MIT';

  @override
  String get settingsSponsor => 'สนับสนุน Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret ใช้ฟรี ถ้า Ferret ช่วยให้คุณประหยัดเวลา คุณสนับสนุนงานของเราได้บน GitHub';

  @override
  String get settingsDeviceIdLabel => 'รหัสอุปกรณ์';

  @override
  String get settingsAddressLabel => 'ที่อยู่';

  @override
  String get settingsCheckNetwork => 'ตรวจสอบเครือข่ายของฉัน';

  @override
  String get settingsNothingHere =>
      'ยังไม่มีอะไรให้ตั้งค่าที่นี่ จับคู่อุปกรณ์ก่อน';

  @override
  String get settingsShortcutTitle => 'เปิด Ferret ได้จากทุกที่';

  @override
  String get settingsClipsShortcutTitle => 'ที่คัดลอกล่าสุดจากทุกที่';

  @override
  String get settingsClipsShortcutBody =>
      'กดปุ่มเหล่านี้ในแอปใดก็ได้เพื่อดูสิ่งที่คุณคัดลอกล่าสุดบนอุปกรณ์ทุกเครื่อง';

  @override
  String get settingsShortcutBody =>
      'กดปุ่มเหล่านี้ในแอปใดก็ได้เพื่อเปิดหรือปิดเมนูของ Ferret';

  @override
  String get settingsShortcutOff => 'ปิด';

  @override
  String get settingsShortcutChange => 'เปลี่ยน';

  @override
  String get settingsShortcutTurnOff => 'ปิด';

  @override
  String get settingsShortcutTurnOn => 'เปิด';

  @override
  String get settingsShortcutRecording => 'กดปุ่มใหม่ กด Esc เพื่อยกเลิก';

  @override
  String get settingsShortcutTaken => 'macOS ไม่รับปุ่มเหล่านี้ ลองปุ่มอื่น';

  @override
  String deviceMay(String device) {
    return '$device ทำสิ่งเหล่านี้ได้';
  }

  @override
  String deviceMayFolded(String device) {
    return 'สิ่งที่ $device ทำได้';
  }

  @override
  String get deviceMayChange => 'เปลี่ยน';

  @override
  String get deviceHow => 'ทำอย่างไร';

  @override
  String get deviceFix => 'แก้ไข';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'จับคู่เมื่อ $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'ยังไม่มีอะไรให้แสดง เปิด Ferret ค้างไว้บน $device';
  }

  @override
  String get addDontSee => 'ไม่เห็นหรือ';

  @override
  String addShowsAs(String name) {
    return 'แสดงเป็น $name';
  }

  @override
  String get qrScanEnough =>
      'แค่สแกนก็พอ ด้วย Ferret หรือกล้องของโทรศัพท์ ไม่ต้องเปรียบเทียบรหัส';

  @override
  String get qrWaiting => 'กำลังรอโทรศัพท์ของคุณ…';

  @override
  String get otherShowQr => 'แสดงรหัส QR';

  @override
  String get otherLinkTitle => 'ด้วยลิงก์';

  @override
  String get otherLinkBody =>
      'คัดลอกลิงก์ของอุปกรณ์เครื่องนี้ไปเปิดบนอีกเครื่อง หรือวางลิงก์ของอีกเครื่องที่นี่';

  @override
  String get otherAddressTitle => 'ด้วยที่อยู่';

  @override
  String get otherAddressBody =>
      'สำหรับเครือข่ายที่ซ่อนอุปกรณ์จากกัน ที่อยู่อยู่ในการตั้งค่าของ Ferret ใต้ขั้นสูง บนอุปกรณ์อีกเครื่อง';

  @override
  String get otherPairLink => 'จับคู่ด้วยลิงก์';

  @override
  String get otherPairAddress => 'จับคู่ด้วยที่อยู่';

  @override
  String get homeMore => 'เพิ่มเติม';

  @override
  String get homeStatusPaused => 'หยุดชั่วคราว';

  @override
  String deviceAttention(String feature) {
    return 'เชื่อมต่อแล้ว · $feature: ต้องดำเนินการ';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เครื่อง',
    );
    return 'ออฟไลน์ $_temp0';
  }

  @override
  String get devicesShow => 'แสดง';

  @override
  String get devicesPin => 'ปักหมุดไว้ด้านบน';

  @override
  String get devicesUnpin => 'เลิกปักหมุด';

  @override
  String get devicePinned => 'ปักหมุดแล้ว';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เครื่องไม่พบมา 30 วัน',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'นำออก…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'นำ $names ออกจาก$_temp0ไหม';
  }

  @override
  String get devicesStaleConfirmBody =>
      'ไม่พบมา 30 วัน อุปกรณ์อื่นของคุณยังเก็บไว้ และคุณจับคู่ใหม่ได้ทุกเมื่อ';

  @override
  String get devicesStaleRemove => 'นำออก';

  @override
  String get deviceRename => 'เปลี่ยนชื่อ…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ชื่อบน$_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ใช้ชื่อนี้เฉพาะบน$_temp0เท่านั้น $device ยังใช้ชื่อของตัวเอง';
  }

  @override
  String get deviceRenameSave => 'บันทึก';

  @override
  String get deviceRenameReset => 'ใช้ชื่อของเครื่อง';

  @override
  String deviceSameName(String name) {
    return 'อุปกรณ์อีกเครื่องของคุณก็ชื่อ $name เช่นกัน ตั้งชื่อเครื่องนี้ให้จำได้ง่าย';
  }

  @override
  String deviceOwnName(String name) {
    return 'เรียกตัวเองว่า $name';
  }

  @override
  String get activityFilterAll => 'ทั้งหมด';

  @override
  String get sidebarFind => 'ค้นหาอุปกรณ์';

  @override
  String sidebarNoMatch(String query) {
    return 'ไม่มีอุปกรณ์ชื่อ “$query”';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ออฟไลน์ $count เครื่อง',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'ติดตั้ง Ferret บนอุปกรณ์อีกเครื่องด้วย แล้วเปิดใช้งาน อุปกรณ์จะแสดงที่นี่เมื่อทั้งสองเครื่องใช้ Wi-Fi เดียวกัน';

  @override
  String get emptyBodyIphone =>
      'ติดตั้ง Ferret บนคอมพิวเตอร์ของคุณด้วย แล้วเปิดใช้งาน คอมพิวเตอร์จะแสดงที่นี่เมื่อทั้งสองเครื่องใช้ Wi-Fi เดียวกัน';

  @override
  String get emptyCantSee => 'ไม่เห็นหรือ';

  @override
  String get emptyGetForComputer => 'รับ Ferret สำหรับคอมพิวเตอร์ของคุณ';

  @override
  String get welcomeNearbyBody =>
      'แตะจับคู่ข้างอุปกรณ์อีกเครื่องของคุณ ทำแค่ครั้งเดียว';

  @override
  String get nearbyNotTheOne =>
      'ไม่ใช่เครื่องที่ต้องการใช่ไหม เปิด Ferret บนอุปกรณ์อีกเครื่อง';

  @override
  String get activityTitle => 'กิจกรรม';

  @override
  String get activitySeeAll => 'ดูทั้งหมด';

  @override
  String get activityDismiss => 'ปิด';

  @override
  String get activityQuickLook => 'Quick Look';

  @override
  String get needsYouTitle => 'ต้องดำเนินการ';

  @override
  String get activityEmpty => 'ยังไม่มีอะไร ลองคัดลอกบางอย่างหรือส่งไฟล์';

  @override
  String get activityNow => 'ตอนนี้';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชม.',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'ลากไฟล์ไปที่อุปกรณ์เพื่อส่ง';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'เปิด Ferret ค้างไว้เพื่อซิงค์ มิฉะนั้น $_temp0 จะหยุดการทำงานของ Ferret';
  }

  @override
  String get footerNobody =>
      'ตอนนี้ไม่ได้เชื่อมต่อ เปิด Ferret บนอุปกรณ์อีกเครื่องที่ใช้ Wi-Fi เดียวกัน';

  @override
  String footerPausedUntil(String time) {
    return 'หยุดชั่วคราวจนถึง $time';
  }

  @override
  String get footerPaused => 'หยุดชั่วคราวจนกว่าคุณจะทำต่อ';

  @override
  String tipCopyHere(String device) {
    return 'ลองดู: คัดลอกบางอย่างที่นี่ แล้ววางบน $device';
  }

  @override
  String tipCopyThere(String device) {
    return 'ลองดู: คัดลอกบางอย่างบน $device แล้ววางที่นี่';
  }

  @override
  String get tipDone => 'เสร็จแล้ว';

  @override
  String get tipDrag => 'ลากไฟล์ไปที่ไอคอน Ferret บนแถบเมนูเพื่อส่ง';

  @override
  String get tipDismiss => 'เข้าใจแล้ว';

  @override
  String get tipPaste =>
      'เบื่อคำถามอนุญาตการวางไหม การตั้งค่า → Ferret → วางจากแอปอื่น → อนุญาต';

  @override
  String get tipPasteOpen => 'เปิดการตั้งค่า';

  @override
  String get doctorFirewall =>
      'ไฟร์วอลล์ของ Windows อาจบล็อก Ferret อยู่\n1. คลิกอนุญาตผ่านไฟร์วอลล์ แล้วคลิกใช่เมื่อ Windows ถาม\n2. ลองอีกครั้ง\nหรือคลิกเปิดไฟร์วอลล์ของ Windows จากนั้นคลิกเปลี่ยนการตั้งค่า แล้วทำเครื่องหมายที่ Ferret';

  @override
  String get doctorFixOpenFirewall => 'เปิดไฟร์วอลล์ของ Windows';

  @override
  String get sidebarHide => 'ซ่อนแถบด้านข้าง';

  @override
  String get sidebarShow => 'แสดงแถบด้านข้าง';

  @override
  String get activityPaneHide => 'ซ่อนกิจกรรม';

  @override
  String get activityPaneShow => 'แสดงกิจกรรม';

  @override
  String get sectionOverview => 'ภาพรวม';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'ไฟล์';

  @override
  String get menuView => 'มุมมอง';

  @override
  String get menuDevice => 'อุปกรณ์';

  @override
  String get menuWindow => 'หน้าต่าง';

  @override
  String get menuSendFiles => 'ส่งไฟล์…';

  @override
  String get menuSendClipboard => 'ส่งคลิปบอร์ด';

  @override
  String get menuTakePhoto => 'ถ่ายภาพ';

  @override
  String menuTakePhotoWith(String device) {
    return 'ถ่ายภาพด้วย $device';
  }

  @override
  String get menuCloseWindow => 'ปิดหน้าต่าง';

  @override
  String get menuShowSidebar => 'แสดงแถบด้านข้าง';

  @override
  String get menuHideSidebar => 'ซ่อนแถบด้านข้าง';

  @override
  String get menuBack => 'ย้อนกลับ';

  @override
  String get menuNextDevice => 'อุปกรณ์ถัดไป';

  @override
  String get menuPreviousDevice => 'อุปกรณ์ก่อนหน้า';

  @override
  String get menuFixConnection => 'แก้ไขการเชื่อมต่อ…';

  @override
  String get activityPaneNow => 'ตอนนี้';

  @override
  String activityPaneRecent(String device) {
    return 'ล่าสุดกับ $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'สิ่งที่คุณส่งและรับกับ $device จะแสดงที่นี่';
  }

  @override
  String get menuShowActivityPane => 'แสดงแผงกิจกรรม';

  @override
  String get menuHideActivityPane => 'ซ่อนแผงกิจกรรม';

  @override
  String get menuForgetDevice => 'เลิกจับคู่อุปกรณ์นี้…';

  @override
  String get activityOpen => 'เปิด';

  @override
  String sectionOffline(String device, String time) {
    return '$device ออฟไลน์ อัปเดตล่าสุด $time';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device ออฟไลน์ นี่คือสิ่งที่มีอยู่ล่าสุด';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall เปิดอยู่ และจะบล็อก Ferret จนกว่าคุณจะอนุญาต\n1. คลิกคัดลอกคำสั่ง\n2. วางในเทอร์มินัลแล้วป้อนรหัสผ่านของคุณ\n3. ลองอีกครั้ง';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'คัดลอกคำสั่ง';

  @override
  String get doctorFirewallAllowed =>
      'ไฟร์วอลล์ของ Windows อนุญาตให้ Ferret ผ่านบนเครือข่ายส่วนตัว ยังไม่เจอ? ตรวจสอบว่าเครือข่ายนี้ตั้งเป็นส่วนตัว: การตั้งค่า → เครือข่ายและอินเทอร์เน็ต → Wi-Fi ของคุณ';

  @override
  String get doctorFixAllowFirewall => 'อนุญาตผ่านไฟร์วอลล์';

  @override
  String get traySendClipboard => 'ส่งคลิปบอร์ดไปยังอุปกรณ์ของฉัน';

  @override
  String get trayStillRunningTitle => 'Ferret ยังทำงานอยู่';

  @override
  String get trayStillRunningBody =>
      'ดูได้ที่ถาดระบบข้างนาฬิกา ออกจากโปรแกรมได้จากเมนู';

  @override
  String get noticeChannelTransfers => 'การโอนย้าย';

  @override
  String get noticeChannelIncoming => 'จากอุปกรณ์ของคุณ';

  @override
  String get noticeChannelSuggestions => 'คำแนะนำให้ทำต่อ';

  @override
  String get noticeChannelFind => 'ค้นหา';

  @override
  String get noticeChannelProblems => 'ปัญหาการเชื่อมต่อ';

  @override
  String get settingsStartAtLoginDenied =>
      'เดสก์ท็อปของคุณไม่อนุญาต ให้อนุญาตให้ Ferret ทำงานเบื้องหลังในการตั้งค่าระบบ แล้วเปิดตัวเลือกนี้อีกครั้ง';

  @override
  String get settingsStartAtLogin => 'เริ่ม Ferret เมื่อฉันเข้าสู่ระบบ';

  @override
  String get settingsStartAtLoginNoTray =>
      'หน้าต่างจะเปิดเมื่อคุณเข้าสู่ระบบ เพราะเดสก์ท็อปนี้ไม่มีถาดระบบ อุปกรณ์ของคุณจะเชื่อมต่อก่อนที่คุณจะต้องใช้';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'เปิดบนแถบเมนู อุปกรณ์ของคุณจึงเชื่อมต่อก่อนที่คุณจะต้องใช้',
        'other': 'เริ่มบนถาดระบบ อุปกรณ์ของคุณจึงเชื่อมต่อก่อนที่คุณจะต้องใช้',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'ช่วยเหลือ';

  @override
  String get menuKeyboardShortcuts => 'คีย์ลัด';

  @override
  String get menuCheckNetwork => 'ตรวจสอบเครือข่ายของฉัน…';

  @override
  String get menuSponsor => 'สนับสนุน Ferret…';

  @override
  String get shortcutsTitle => 'คีย์ลัด';

  @override
  String get shortcutSections => 'ส่วนต่างๆ ของอุปกรณ์ที่เลือก';

  @override
  String get shortcutSidebar => 'แสดงหรือซ่อนรายการอุปกรณ์';

  @override
  String get shortcutActivityPane => 'แสดงหรือซ่อนแผงกิจกรรม';

  @override
  String get shortcutsInWindow => 'ในหน้าต่าง';

  @override
  String get shortcutsAnyApp => 'จากแอปใดก็ได้';

  @override
  String get shortcutRecentClips => 'ที่คัดลอกล่าสุด';

  @override
  String accessTitle(String device) {
    return 'สิ่งที่ $device ใช้ได้';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device เข้าถึง$_temp0ได้เฉพาะสิ่งที่เปิดไว้ที่นี่ โดยตรงผ่านเครือข่ายของคุณ ถ้าปิดสิ่งใด จะหยุดทันทีบนทั้งสองเครื่อง';
  }

  @override
  String accessOffline(String device) {
    return '$device ออฟไลน์ สิ่งที่คุณเปลี่ยนจะมีผลก่อนที่อุปกรณ์จะใช้งานอะไรได้อีก';
  }

  @override
  String get accessSummaryAll => 'เปิดทั้งหมด';

  @override
  String get accessSummaryNone => 'ปิดทั้งหมด';

  @override
  String accessSummarySome(int off, int total) {
    return 'ปิด $off จาก $total';
  }

  @override
  String get accessTurnAllOff => 'ปิดทั้งหมด';

  @override
  String get accessTurnAllOn => 'เปิดทั้งหมดอีกครั้ง';

  @override
  String accessForgetHint(String device) {
    return 'การปิดทั้งหมดจะยังคงจับคู่ $device ไว้ ถ้าไม่ต้องการให้เชื่อมต่อเลย ให้เลิกจับคู่ที่ด้านล่างของหน้านั้น';
  }

  @override
  String get accessClipboard => 'สิ่งที่คุณคัดลอก ทั้งสองทาง';

  @override
  String get accessDrop => 'ไฟล์และลิงก์ที่คุณส่ง ทั้งสองทาง';

  @override
  String get accessNotifications =>
      'การแจ้งเตือนของโทรศัพท์ รวมถึงการตอบกลับและการดำเนินการที่คุณส่งกลับ';

  @override
  String get accessMessages =>
      'ข้อความและชื่อรายชื่อติดต่อบนโทรศัพท์ และข้อความที่คุณส่งจากคอมพิวเตอร์';

  @override
  String get accessCalls =>
      'ใครกำลังโทรเข้า การโทรล่าสุด การรับสาย และการโทรออก';

  @override
  String get accessHandoff =>
      'หน้าหรือสิ่งที่คุณกำลังดูอยู่ เพื่อทำต่อบนอุปกรณ์อีกเครื่อง';

  @override
  String get accessMedia =>
      'สิ่งที่กำลังเล่น และการเล่น หยุดชั่วคราว และข้ามจากอุปกรณ์อีกเครื่อง';

  @override
  String get accessMirroring =>
      'การแสดงหน้าจอของโทรศัพท์ โดยจะทำหลังจากโทรศัพท์ตอบตกลงทุกครั้งเท่านั้น';

  @override
  String get accessRemoteInput =>
      'การเลื่อนตัวชี้และการพิมพ์ โดยจะทำหลังจากที่คุณอนุญาตเท่านั้น';

  @override
  String get accessFind => 'การทำให้อุปกรณ์ส่งเสียงเพื่อค้นหา';

  @override
  String get accessActions =>
      'สลีป รีสตาร์ท ปิดเครื่อง ระดับเสียง และการดำเนินการของคุณเอง โดยจะทำหลังจากที่คุณอนุญาตเท่านั้น';

  @override
  String menubarTipControlled(String device, String here) {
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
  String menubarTipScreenSeen(String device) {
    return '$device มองเห็นหน้าจอนี้ได้';
  }

  @override
  String get deviceUpdateThere => 'ต้องใช้ Ferret เวอร์ชันที่ใหม่กว่า';

  @override
  String get deviceUpdateHere => 'อัปเดต Ferret บนเครื่องนี้เพื่อเชื่อมต่อ';

  @override
  String updateThereTitle(String name) {
    return 'อัปเดต Ferret บน $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$name ใช้ Ferret เวอร์ชันเก่า ($version) ที่$_temp0ไม่สามารถสื่อสารด้วยได้อีกแล้ว ให้อัปเดตจากที่ที่คุณติดตั้งไว้ แล้วเปิดสักครั้ง ทั้งสองเครื่องจะเชื่อมต่อกันเองอีกครั้ง';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อัปเดต Ferret บน$_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$name ใช้ Ferret เวอร์ชันที่ใหม่กว่า ซึ่ง$_temp0ยังสื่อสารด้วยไม่ได้ ให้อัปเดต Ferret บนเครื่องนี้ แล้วทั้งสองเครื่องจะเชื่อมต่อกันเอง';
  }

  @override
  String get updateGet => 'รับการอัปเดต';

  @override
  String replaceTitle(String name) {
    return 'นี่คือ $name เครื่องใหม่ของคุณใช่ไหม';
  }

  @override
  String replaceBody(String old) {
    return 'ไม่พบ $old ตั้งแต่นั้น ถ้าแทนที่ เครื่องเก่าจะหายไปจากอุปกรณ์ทั้งหมดของคุณ ส่วนเครื่องนี้จะคงชื่อ การปักหมุด และสิ่งที่ใช้ได้ไว้';
  }

  @override
  String get replaceAction => 'แทนที่เครื่องเก่า';

  @override
  String get replaceKeepBoth => 'เก็บไว้ทั้งสอง';

  @override
  String whatsNewLine(String version) {
    return 'อัปเดตเป็น Ferret $version แล้ว';
  }

  @override
  String get whatsNewAction => 'มีอะไรใหม่';

  @override
  String get settingsTipsAgain => 'แสดงเคล็ดลับอีกครั้ง';

  @override
  String get settingsTipsAgainDetail =>
      'คำแนะนำสั้นๆ ที่ด้านบนของ Ferret เช่น วิธีคัดลอกข้ามเครื่อง';

  @override
  String get settingsTipsAgainDone => 'เคล็ดลับกลับมาแล้ว แสดงทีละข้อ';

  @override
  String get settingsPrivacyPerDevice =>
      'หากต้องการเลือกสิ่งที่อุปกรณ์แต่ละเครื่องใช้ได้ ให้เปิดอุปกรณ์นั้นแล้วดูใต้สิ่งที่ใช้ได้';

  @override
  String get deviceAway => 'เชื่อมต่อแล้ว · ล็อกอยู่';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ไม่มี Wi-Fi ที่ใช้ร่วมกัน? เปิดฮอตสปอตของ$phoneแล้วเชื่อมต่อจาก$_temp0 Ferret ใช้งานผ่านฮอตสปอตได้ และข้อมูลที่ส่งระหว่างอุปกรณ์ของคุณไม่ใช้ข้อมูลมือถือ';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'อุปกรณ์อีกเครื่อง',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ไม่มี Wi-Fi ที่ใช้ร่วมกัน? เปิดฮอตสปอตของโทรศัพท์แล้วเชื่อมต่อจาก$_temp0 Ferret ใช้งานผ่านฮอตสปอตได้ และข้อมูลที่ส่งระหว่างอุปกรณ์ของคุณไม่ใช้ข้อมูลมือถือ';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'ไม่มี Wi-Fi ที่ใช้ร่วมกัน? เปิดฮอตสปอตของโทรศัพท์เครื่องนี้แล้วเชื่อมต่อจาก $device Ferret ใช้งานผ่านฮอตสปอตได้ และข้อมูลที่ส่งระหว่างอุปกรณ์ของคุณไม่ใช้ข้อมูลมือถือ';
  }

  @override
  String webcamRow(String device) {
    return 'ใช้ $device เป็นเว็บแคม';
  }

  @override
  String webcamTitle(String device) {
    return '$device เป็นเว็บแคม';
  }

  @override
  String get webcamIntro =>
      'โทรศัพท์ Android หลายรุ่นที่ใช้ Android 14 ขึ้นไปเป็นเว็บแคม USB ได้ในตัวเอง ไม่ต้องใช้แอปหรือไดรเวอร์';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '1. เสียบ $device เข้ากับ$_temp0ด้วยสาย USB\n2. บน $device ให้ดึงลงจากด้านบนแล้วแตะการแจ้งเตือน USB\n3. เลือกเว็บแคม\n4. ในแอปวิดีโอ ให้เลือกโทรศัพท์เป็นกล้อง';
  }

  @override
  String webcamMissing(String device) {
    return 'ไม่มีเว็บแคมในรายการ? แปลว่า $device ยังไม่รองรับ โทรศัพท์ Pixel ตั้งแต่ Pixel 6 ขึ้นไปรองรับ';
  }

  @override
  String webcamOverWifi(String device) {
    return 'ไม่มีสาย? ใช้กล้องของ $device จะส่งภาพผ่าน Wi-Fi ไปยังหน้าต่าง Ferret แต่แอปวิดีโอยังเลือกใช้จากตรงนั้นไม่ได้';
  }

  @override
  String batteryLevel(String percent) {
    return 'แบตเตอรี่ $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'แบตเตอรี่ $percent กำลังชาร์จ';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device เหลือ $percent%';
  }

  @override
  String get lowBatteryBody => 'เสียบชาร์จเร็วๆ นี้เพื่อให้เชื่อมต่อต่อไปได้';

  @override
  String get settingsLowBattery => 'แจ้งเตือนแบตเตอรี่ต่ำ';

  @override
  String get settingsLowBatteryBody =>
      'แจ้งหนึ่งครั้งเมื่ออุปกรณ์ของคุณเหลือ 15%';

  @override
  String get vpnRow => 'เชื่อมต่อได้แม้อยู่นอกบ้าน';

  @override
  String vpnTitle(String device) {
    return 'เชื่อมต่อ $device ได้แม้อยู่นอกบ้าน';
  }

  @override
  String vpnIntro(String device) {
    return 'ไม่ได้ใช้ Wi-Fi เดียวกัน? ถ้า $device และเครื่องนี้อยู่บน VPN ของคุณเองทั้งคู่ เช่น Tailscale, ZeroTier หรือ WireGuard Ferret ก็เชื่อมต่อผ่าน VPN นั้นได้ ไม่ต้องมีบัญชี Ferret ไม่มีเซิร์ฟเวอร์ของ Ferret VPN เป็นของคุณเอง';
  }

  @override
  String vpnSwitch(String device) {
    return 'เชื่อมต่อ $device ผ่าน VPN ของคุณด้วย';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret จะลองเครือข่ายในพื้นที่ของคุณก่อนเสมอ เมื่อปิด จะไม่ออกนอกเครือข่ายนั้นเลย';

  @override
  String get vpnReachAt => 'เชื่อมต่อที่';

  @override
  String get vpnReachAtHint => '100.101.102.103 หรือ pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'บันทึกที่อยู่';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device แชร์ที่อยู่ VPN ของตัวเองแล้ว: $addresses ที่อยู่ด้านบนไม่จำเป็นต้องใส่';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device ยังไม่ได้แชร์ที่อยู่ VPN ของตัวเอง จะแชร์เมื่อเชื่อมต่อครั้งถัดไป หากอยู่บน VPN หรือจะพิมพ์ที่อยู่ของเครื่องนั้นด้านบนก็ได้';
  }

  @override
  String get vpnData =>
      'เมื่ออยู่นอก Wi-Fi ข้อมูลที่ส่งผ่าน VPN จะใช้ข้อมูลมือถือบนทุกเครื่องที่ใช้ VPN การแสดงหน้าจอใช้มากที่สุด ถ้าทั้งสองเครื่องใช้ข้อมูลมือถือ VPN อาจส่งต่อข้อมูลให้ ซึ่งยังเข้ารหัสอยู่ เพียงแต่ช้าลง เมื่อกลับมาใช้ Wi-Fi เดียวกัน Ferret จะสลับไปใช้ Wi-Fi เอง';

  @override
  String vpnDataUsed(String megabytes) {
    return 'ใช้ผ่าน VPN ของคุณตั้งแต่เชื่อมต่อ: $megabytes MB';
  }

  @override
  String get vpnSlow => 'ไฟล์ขนาดใหญ่อาจใช้เวลานานกว่าตอนอยู่บ้าน';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'การตั้งค่านี้จะขอที่อยู่ VPN จาก $device ส่วนที่อยู่ของ$_temp0เองจะส่งไปยังอุปกรณ์ที่เปิดตัวเลือกนี้ไว้เท่านั้น';
  }

  @override
  String get deviceReachedOverVpn => 'เชื่อมต่อผ่าน VPN ของคุณ';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret ลองเชื่อมต่อ $device ผ่าน VPN ของคุณด้วย ตรวจสอบว่า VPN เปิดอยู่บนทั้งสองเครื่อง';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'อยู่นอกบ้าน? ถ้า $device อยู่บน VPN ของคุณด้วย Ferret ก็เชื่อมต่อผ่าน VPN นั้นได้';
  }

  @override
  String get doctorFixReachOverVpn => 'เชื่อมต่อผ่าน VPN ของคุณ';

  @override
  String get iconDropChoose => 'เลือกอุปกรณ์';

  @override
  String get iconDropShelf => 'วางไว้ที่ที่พักไฟล์';

  @override
  String get iconDropKept => 'อยู่ที่ที่พักไฟล์';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังส่ง $count ไฟล์ไปยัง $name',
      one: 'กำลังส่งไปยัง $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'เลิกทำ';

  @override
  String get localNetworkTitle => 'ค้นหาอุปกรณ์ของคุณ';

  @override
  String get localNetworkBody =>
      'Ferret ค้นหาและสื่อสารกับอุปกรณ์ของคุณเองบน Wi-Fi นี้ Android จะถามก่อนที่แอปใดจะทำได้ Ferret จึงต้องให้คุณอนุญาต ไม่มีข้อมูลออกนอกเครือข่ายของคุณ';

  @override
  String get localNetworkAllow => 'อนุญาต';

  @override
  String get localNetworkAllowTooltip =>
      'ให้ Ferret เชื่อมต่ออุปกรณ์ของคุณบน Wi-Fi นี้';

  @override
  String get localNetworkBlocked =>
      'Android จะไม่ถามอีก ในการตั้งค่า ให้เปิดสิทธิ์ แล้วเปิดอุปกรณ์ใกล้เคียง และเลือกอนุญาต';

  @override
  String get localNetworkOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'เปิดหน้าของ Ferret ในการตั้งค่า Android';

  @override
  String get doctorLocalNetwork =>
      'Ferret ยังไม่ได้รับอนุญาตบน Wi-Fi นี้ จึงค้นหาหรือเชื่อมต่ออุปกรณ์ของคุณไม่ได้ Android จะถามก่อนที่แอปใดจะทำได้';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret ไม่ได้รับอนุญาตบน Wi-Fi นี้ และ Android จะไม่ถามอีก ในการตั้งค่า ให้เปิดสิทธิ์ แล้วเปิดอุปกรณ์ใกล้เคียง และเลือกอนุญาต';

  @override
  String get doctorLocalNetworkMac =>
      'macOS บล็อก Ferret บนเครือข่ายในพื้นที่ จึงค้นหาหรือเชื่อมต่ออุปกรณ์ของคุณไม่ได้ เปิดการตั้งค่าระบบ แล้วไปที่ความเป็นส่วนตัวและความปลอดภัย จากนั้นเลือกเครือข่ายในพื้นที่ และเปิด Ferret';

  @override
  String get doctorFixAllowLocalNetwork => 'อนุญาตบน Wi-Fi นี้';

  @override
  String get localNetworkAskTitle => 'ค้นหาอุปกรณ์ของคุณบน Wi-Fi นี้';

  @override
  String get localNetworkAskBody =>
      'Ferret ค้นหาอุปกรณ์ของคุณบน Wi-Fi นี้ iOS จะถามหนึ่งครั้ง';

  @override
  String get localNetworkAskDetail =>
      'ไม่มีข้อมูลออกนอกเครือข่ายของคุณ และ Ferret ค้นหาเฉพาะตอนที่เปิดอยู่';

  @override
  String get localNetworkAskContinue => 'ดำเนินการต่อ';

  @override
  String get localNetworkAskNotNow => 'ไว้ทีหลัง';

  @override
  String get localNetworkDeniedTitle =>
      'เครือข่ายในพื้นที่ปิดอยู่สำหรับ Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Ferret จึงค้นหาหรือเชื่อมต่ออุปกรณ์ของคุณไม่ได้ ในการตั้งค่า ให้เปิด Ferret แล้วเปิดเครือข่ายในพื้นที่';

  @override
  String get doctorLocalNetworkIphone =>
      'เครือข่ายในพื้นที่ปิดอยู่สำหรับ Ferret จึงค้นหาหรือเชื่อมต่ออุปกรณ์ของคุณไม่ได้ ในการตั้งค่า ให้เปิด Ferret แล้วเปิดเครือข่ายในพื้นที่';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'VPN ของคุณ ($name) ส่งข้อมูลทุกอย่างผ่านตัวเอง แม้แต่ข้อมูลที่ตั้งใจส่งไปยัง $device ที่อยู่ตรงนี้ Ferret จึงเชื่อมต่อไม่ได้ ในแอป VPN ให้อนุญาตการเข้าถึงเครือข่ายในพื้นที่ (มักเรียกว่า Allow local LAN access) ถ้าเป็นคอมพิวเตอร์ที่ทำงาน ให้ขอจากฝ่าย IT';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows ไม่ได้เพิ่มกฎไฟร์วอลล์ ต้องใช้ผู้ดูแลระบบ ถ้าเป็นพีซีที่ทำงาน ให้ขอฝ่าย IT อนุญาต Ferret บนเครือข่ายส่วนตัว: TCP 47640 และ 47642–47649, UDP 47641 และ 5353';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows เรียกเครือข่ายนี้ว่าสาธารณะ จึงซ่อนพีซีเครื่องนี้จากอุปกรณ์อื่นของคุณ ซึ่งดีเมื่ออยู่ในคาเฟ่ แต่ถ้าอยู่ที่บ้านหรือที่ทำงาน:\n1. คลิกเปิดการตั้งค่าเครือข่าย แล้วคลิกคุณสมบัติ\n2. เลือกเครือข่ายส่วนตัว\n3. ลองอีกครั้ง';

  @override
  String get doctorFirewallBlocked =>
      'กฎไฟร์วอลล์ของ Windows บล็อก Ferret อยู่ Windows จะเพิ่มกฎนี้เมื่อมีคนคลิกยกเลิกในคำถามเรื่องการเข้าถึงเครือข่าย\n1. คลิกอนุญาตผ่านไฟร์วอลล์ แล้วคลิกใช่เมื่อ Windows ถาม\n2. ลองอีกครั้ง';

  @override
  String get doctorFixOpenNetworkSettings => 'เปิดการตั้งค่าเครือข่าย';

  @override
  String get bootStarting => 'กำลังเริ่ม Ferret…';

  @override
  String get bootFailedTitle => 'Ferret เริ่มไม่ได้';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'linux': 'คอมพิวเตอร์เครื่องนี้',
        'other': 'อุปกรณ์เครื่องนี้',
      },
    );
    return 'เกิดข้อผิดพลาดระหว่างเตรียมการ ลองอีกครั้ง ถ้ายังเกิดซ้ำ ให้รีสตาร์ท$_temp0';
  }

  @override
  String get bootRetry => 'ลองอีกครั้ง';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0เป็นอุปกรณ์เครื่องใหม่แล้ว';
  }

  @override
  String movedBody(String names) {
    return 'Ferret ย้ายมาจากคอมพิวเตอร์เครื่องอื่น เพื่อไม่ให้อุปกรณ์ของคุณสับสนระหว่างสองเครื่อง ให้จับคู่ใหม่: $names';
  }

  @override
  String get movedReplaceHint =>
      'เครื่องเก่าไม่อยู่แล้วใช่ไหม แต่ละอุปกรณ์จะมีตัวเลือกแทนที่เครื่องเก่า และคงการตั้งค่าไว้';

  @override
  String get movedDismiss => 'เข้าใจแล้ว';

  @override
  String get doctorWsl =>
      'Ferret ทำงานอยู่ใน WSL ที่นี่ เครือข่ายของ WSL ทำให้อุปกรณ์ของคุณหากันไม่เจอ แม้ว่าทุกอย่างอื่นจะดูปกติ ให้จับคู่จากอุปกรณ์อีกเครื่อง หรือเปิดเครือข่ายแบบมิเรอร์ใน WSL';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'เชื่อมต่อแล้ว · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'phone': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0ก็ชื่อ $name เช่นกัน เปลี่ยนชื่อเพื่อให้แยกกันได้';
  }

  @override
  String get activityClear => 'ล้าง';

  @override
  String get activityUndo => 'เลิกทำ';

  @override
  String get activityClearHint =>
      'ล้างทุกอย่างที่จบแล้ว สายที่กำลังคุยและการส่งที่กำลังดำเนินอยู่จะยังอยู่';

  @override
  String get settingsActivityShow => 'แสดงกิจกรรม';

  @override
  String get settingsActivityShowBody =>
      'สิ่งที่เพิ่งเกิดขึ้นกับอุปกรณ์ของคุณ แสดงไว้ใต้อุปกรณ์ ถ้าปิด จะแสดงเฉพาะสิ่งที่กำลังเกิดขึ้น เช่น การส่งไฟล์';

  @override
  String get lockTitle => 'Ferret ถูกล็อกอยู่';

  @override
  String get lockBody => 'ป้อน PIN ของ Ferret';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'เปิด Ferret จากแถบเมนูเพื่อปลดล็อก',
        'other': 'เปิด Ferret จากถาดระบบเพื่อปลดล็อก',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'ลบ';

  @override
  String get lockUnlock => 'ปลดล็อก';

  @override
  String get lockUnlocking => 'กำลังปลดล็อก…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN ไม่ถูกต้อง ลองได้อีก $count ครั้งก่อนต้องรอ',
      one: 'PIN ไม่ถูกต้อง ลองได้อีก 1 ครั้งก่อนต้องรอ',
      zero: 'PIN ไม่ถูกต้อง',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'ลองหลายครั้งเกินไป ลองอีกครั้งใน $time';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'ลองหลายครั้งเกินไป ลองอีกครั้งใน $seconds วินาที',
      one: 'ลองหลายครั้งเกินไป ลองอีกครั้งใน 1 วินาที',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ลองหลายครั้งเกินไป ลองอีกครั้งใน $minutes นาที',
      one: 'ลองหลายครั้งเกินไป ลองอีกครั้งใน 1 นาที',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'ล็อกตอนนี้';

  @override
  String get menuUnlock => 'ปลดล็อก Ferret';

  @override
  String get lockedNoticeTitle => 'มีสิ่งใหม่';

  @override
  String get lockedNoticeBody => 'ปลดล็อก Ferret เพื่อดู';

  @override
  String get appLockSection => 'ความเป็นส่วนตัว';

  @override
  String get appLockTitle => 'ล็อก Ferret ด้วย PIN';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'หยิบโทรศัพท์ของคุณ',
        'iOS': 'หยิบอุปกรณ์ของคุณ',
        'other': 'นั่งที่โต๊ะของคุณ',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' ยกเว้นการส่งคลิปบอร์ดของโทรศัพท์เอง',
        'iOS': ' ยกเว้นการส่งคลิปบอร์ดของอุปกรณ์เอง',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'การล็อกหน้าจอโทรศัพท์',
        'iOS': 'รหัส',
        'macOS': 'รหัสผ่าน Mac',
        'windows': 'การลงชื่อเข้าใช้ Windows',
        'other': 'รหัสผ่านคอมพิวเตอร์',
      },
    );
    return 'Ferret จะขอ PIN ของตัวเองเมื่อเริ่มทำงานและทุกครั้งที่ล็อก เพื่อไม่ให้คนที่$_temp0อ่านหรือส่งอะไรได้$_temp1 PIN นี้แยกจาก$_temp2';
  }

  @override
  String get appLockChange => 'เปลี่ยน PIN';

  @override
  String get appLockPinSaved => 'บันทึก PIN แล้ว';

  @override
  String get appLockPinChanged => 'เปลี่ยน PIN แล้ว';

  @override
  String get appLockHidden => 'ล็อกเมื่อซ่อน';

  @override
  String get appLockHiddenTooltip => 'ซ่อน Ferret ไว้ได้นานเท่าไรก่อนที่จะล็อก';

  @override
  String get appLockNever => 'ไม่ล็อก';

  @override
  String get appLockRightAway => 'ทันที';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'ตั้ง PIN';

  @override
  String get pinChooseBody => 'ตัวเลข 4 ถึง 6 หลัก ใช้กับ Ferret เท่านั้น';

  @override
  String get pinAgainTitle => 'ป้อน PIN อีกครั้ง';

  @override
  String get pinMismatch => 'PIN ไม่ตรงกัน ตั้งใหม่อีกครั้ง';

  @override
  String get pinFormat => 'ใช้ตัวเลข 4 ถึง 6 หลัก';

  @override
  String get pinCurrentTitle => 'ป้อน PIN ปัจจุบัน';

  @override
  String get pinNewTitle => 'ตั้ง PIN ใหม่';

  @override
  String get pinOffTitle => 'ป้อน PIN เพื่อปิดการล็อก';

  @override
  String get pinNext => 'ถัดไป';

  @override
  String get pinSave => 'บันทึก';

  @override
  String get pinSaveFailed => 'บันทึก PIN ไม่ได้ ลองอีกครั้ง';

  @override
  String get lockForgot => 'ลืม PIN';

  @override
  String get lockBroken =>
      'อ่าน PIN ของ Ferret ไม่ได้ ใช้ “ลืม PIN” เพื่อเริ่มต้นใหม่';

  @override
  String get lockStoreUnavailable => 'ตอนนี้ Ferret อ่าน PIN ของคุณไม่ได้';

  @override
  String get lockTryAgain => 'ลองอีกครั้ง';

  @override
  String get lockStoreError => 'ตรวจสอบ PIN ไม่ได้ ลองอีกครั้ง';

  @override
  String get forgotStartOverFailed => 'เริ่มต้นใหม่ไม่ได้ ลองอีกครั้ง';

  @override
  String get forgotTitle => 'เลิกจับคู่อุปกรณ์ทั้งหมดและเริ่มต้นใหม่';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'โทรศัพท์เครื่องนี้',
        'iOS': 'อุปกรณ์เครื่องนี้',
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ไม่มีโทรศัพท์หรือแท็บเล็ตอยู่ใกล้ตัว? เริ่มต้นใหม่ Ferret จะเลิกจับคู่อุปกรณ์ทั้งหมด และล้างข้อความ การแจ้งเตือน ประวัติคลิปบอร์ด กิจกรรม และที่พักไฟล์บน$_temp0 ชื่อและการตั้งค่าจะยังอยู่ จากนั้นจับคู่อุปกรณ์ของคุณใหม่อีกครั้ง';
  }

  @override
  String get forgotAction => 'เริ่มต้นใหม่';

  @override
  String get forgotStarting => 'กำลังเริ่มต้นใหม่…';

  @override
  String get forgotConfirmTitle => 'เลิกจับคู่อุปกรณ์ทั้งหมดไหม';

  @override
  String get forgotConfirmBody =>
      'เลิกจับคู่อุปกรณ์ทั้งหมด และล้างข้อความ การแจ้งเตือน ประวัติคลิปบอร์ด กิจกรรม และที่พักไฟล์ที่นี่ ย้อนกลับไม่ได้';

  @override
  String get forgotPageTitle => 'ลืม PIN ใช่ไหม';

  @override
  String get resetApproveBody =>
      'อนุมัติบนโทรศัพท์หรือแท็บเล็ตของคุณ แล้ว PIN ที่นี่จะถูกลบออก อุปกรณ์และทุกอย่างที่ Ferret เก็บไว้จะยังอยู่ครบ';

  @override
  String get forgotNoApprover =>
      'เปิด Ferret บนโทรศัพท์หรือแท็บเล็ตที่จับคู่แล้ว แล้วอนุมัติจากที่นั่น';

  @override
  String resetApproveOn(String device) {
    return 'อนุมัติบน $device';
  }

  @override
  String resetWaiting(String device) {
    return 'ตรวจสอบ $device แล้วแตะอนุมัติ';
  }

  @override
  String resetExpiresIn(String time) {
    return 'หมดอายุใน $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device ปฏิเสธ';
  }

  @override
  String resetExpired(String device) {
    return '$device ไม่ตอบกลับภายในเวลาที่กำหนด';
  }

  @override
  String resetUnreachable(String device) {
    return '$device ไม่ได้เชื่อมต่ออยู่';
  }

  @override
  String resetCoolingDown(String time) {
    return 'ลองอีกครั้งใน $time';
  }

  @override
  String get resetChooseBody =>
      'ปลดล็อก Ferret แล้ว ตั้ง PIN ใหม่ หรือยกเลิกเพื่อปิดการล็อกไว้';

  @override
  String get resetLockOff =>
      'การล็อกปิดอยู่ตั้งแต่รีเซ็ต PIN ของคุณ เปิดอีกครั้งได้ในการตั้งค่า';

  @override
  String resetAskTitle(String device) {
    return 'รีเซ็ต PIN ของ Ferret บน $device ไหม';
  }

  @override
  String get resetAskBody =>
      'มีคนที่นั่นบอกว่าลืม PIN ของ Ferret อนุมัติเฉพาะเมื่อเป็นคุณเท่านั้น';

  @override
  String get resetApprove => 'อนุมัติ';

  @override
  String get resetDecline => 'ปฏิเสธ';

  @override
  String resetNoticeTitle(String device) {
    return '$device ขอรีเซ็ต PIN ของ Ferret';
  }

  @override
  String get resetNoticeBody => 'เปิด Ferret เพื่อตอบ';

  @override
  String resetDoneNotice(String device) {
    return 'ปลดล็อก Ferret บน $device แล้ว';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': ' Touch ID',
        'faceId': ' Face ID',
        'hello': ' Windows Hello',
        'other': 'ใบหน้าหรือลายนิ้วมือ',
      },
    );
    return 'ปลดล็อกด้วย$_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'PIN ก็ยังใช้ได้เสมอ หลังจาก Ferret เริ่มทำงาน จะขอ PIN หนึ่งครั้งก่อน';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': ' Touch ID',
        'faceId': ' Face ID',
        'hello': ' Windows Hello',
        'other': 'ใบหน้าหรือลายนิ้วมือ',
      },
    );
    return 'ใช้$_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': ' Touch ID ',
        'faceId': ' Face ID ',
        'hello': ' Windows Hello ',
        'other': 'ใบหน้าหรือลายนิ้วมือ',
      },
    );
    return 'ป้อน PIN หนึ่งครั้ง แล้ว$_temp0จะใช้ได้อีกครั้ง';
  }

  @override
  String get biometricReason => 'ปลดล็อก Ferret';

  @override
  String resetAuthReason(String device) {
    return 'อนุมัติการปลดล็อก Ferret บน $device';
  }

  @override
  String get resetPinTitle => 'ป้อน PIN ของ Ferret ในอุปกรณ์นี้เพื่ออนุมัติ';

  @override
  String get resetCannotTitle => 'ตั้งค่าการล็อกก่อน';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ต',
        'other': 'โทรศัพท์',
      },
    );
    return '$_temp0เครื่องนี้ต้องมี PIN ของ Ferret หรือการล็อกหน้าจอของตัวเองจึงจะอนุมัติได้ เพื่อให้มีแค่คุณที่ตอบตกลงได้';
  }

  @override
  String get resetCannotOk => 'ตกลง';

  @override
  String resetTooOften(String device) {
    return '$device ขอรีเซ็ต PIN ของ Ferret บ่อยเกินไป คำขอจากเครื่องนั้นจะต้องรอสักพัก';
  }

  @override
  String get appLockHelloPin => 'ใช้ PIN ของ Windows Hello ได้ด้วย';
}
