// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class MirroringLocalizationsTh extends MirroringLocalizations {
  MirroringLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'หน้าจอ';

  @override
  String get showScreen => 'แสดงหน้าจอ';

  @override
  String windowTitle(String device) {
    return '$device — หน้าจอ';
  }

  @override
  String inWindowTitle(String device) {
    return 'หน้าจอของ $device มีหน้าต่างของตัวเอง';
  }

  @override
  String get bringToFront => 'นำมาไว้ด้านหน้า';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ดูหน้าจอของ $device บน$_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device จะถามคุณทุกครั้ง เว้นแต่จะเชื่อมต่อผ่านสายที่คุณอนุญาตไว้';
  }

  @override
  String get stop => 'หยุด';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get dismiss => 'ปิด';

  @override
  String get fullScreen => 'เต็มหน้าจอ';

  @override
  String get exitFullScreen => 'ออกจากโหมดเต็มหน้าจอ';

  @override
  String requestingTitle(String device) {
    return 'กำลังถาม $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'ตอบบน $device';
  }

  @override
  String waitingBody(String device) {
    return 'บน $device ให้เลือกแชร์ทั้งหน้าจอ แล้วเลือกเริ่ม';
  }

  @override
  String startingTitle(String device) {
    return '$device ตอบตกลงแล้ว';
  }

  @override
  String get startingBody => 'กำลังรอภาพแรก…';

  @override
  String screenOffTitle(String device) {
    return 'หน้าจอของ $device ปิดอยู่';
  }

  @override
  String screenOffBody(String device) {
    return 'ปลุก $device เพื่อดูอีกครั้ง';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device ปฏิเสธ';
  }

  @override
  String endDeniedBody(String device) {
    return 'มีคนแตะยกเลิกบน $device';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'ไม่มีใครตอบบน $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'คำถามจะอยู่บน $device หนึ่งนาที ปลุก $device แล้วถามอีกครั้ง';
  }

  @override
  String endBusyTitle(String device) {
    return '$device กำลังแชร์หน้าจออยู่แล้ว';
  }

  @override
  String get endBusyBody =>
      'โทรศัพท์แชร์หน้าจอกับอุปกรณ์ได้ทีละเครื่อง ให้หยุดเครื่องอื่นก่อน';

  @override
  String endUnsupportedTitle(String device) {
    return '$device แชร์หน้าจอไม่ได้';
  }

  @override
  String get endUnsupportedBody =>
      'การแสดงหน้าจอต้องใช้โทรศัพท์ Android ที่ติดตั้ง Ferret';

  @override
  String endTurnedOffTitle(String device) {
    return 'การแชร์หน้าจอปิดอยู่บน $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บน $device: เปิด Ferret → การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ แล้วเปิดให้คอมพิวเตอร์ของฉันขอดูหน้าจอนี้ได้ จากนั้นเปิด$_temp0บนเครื่องนั้น และตรวจสอบว่าขอได้';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device แสดงคำถามไม่ได้';
  }

  @override
  String endCannotAskBody(String device) {
    return 'บน $device: เปิด Ferret หรืออนุญาตการแจ้งเตือน แล้วถามอีกครั้ง';
  }

  @override
  String endVersionTitle(String device) {
    return '$device ต้องใช้ Ferret เวอร์ชันที่ใหม่กว่า';
  }

  @override
  String endVersionBody(String device) {
    return 'อัปเดต Ferret บน $device แล้วลองอีกครั้ง';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ส่งภาพที่$_temp0แสดงได้ไม่ได้';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อัปเดต Ferret บน $device และบน$_temp0 แล้วลองอีกครั้ง';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device ไม่ได้เชื่อมต่อ';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บน $device: เปิด Ferret ใช้ Wi-Fi เดียวกับ$_temp0หรือไม่';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device ไม่ตอบกลับ';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'บน $device: เปิด Ferret แล้วลองอีกครั้ง';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'หยุดบน $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'มีคนแตะหยุดบน $device';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device หยุดแชร์';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android จะหยุดแชร์เมื่อ $device ล็อก หรือเมื่อมีคนหยุดจากแถบสถานะ ปลดล็อก $device แล้วแสดงอีกครั้ง';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'การเชื่อมต่อกับ $device ขาดหาย';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ตรวจสอบว่า $device เปิดอยู่ และใช้ Wi-Fi เดียวกับ$_temp0';
  }

  @override
  String get endFailedTitle => 'ภาพหยุดลง';

  @override
  String endFailedBody(String device) {
    return '$device จับภาพหน้าจอไม่ได้';
  }

  @override
  String get endDecoderFailedTitle => 'คอมพิวเตอร์เครื่องนี้แสดงภาพไม่ได้';

  @override
  String endDecoderFailedBody(String device) {
    return 'วิดีโอจาก $device เล่นที่นี่ไม่ได้';
  }

  @override
  String get endDecoderMissingTitle =>
      'คอมพิวเตอร์เครื่องนี้ยังเล่นวิดีโอไม่ได้';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'หากต้องการแสดง $device ที่นี่ ให้ติดตั้ง $package แล้วลองอีกครั้ง';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'หากต้องการแสดง $device ที่นี่ Windows ต้องมี Media Feature Pack Windows 11: การตั้งค่า → ระบบ → คุณลักษณะเสริม → ดูคุณลักษณะ Windows 10: การตั้งค่า → แอป → แอปและฟีเจอร์ → ฟีเจอร์เสริม → เพิ่มฟีเจอร์ ติดตั้ง รีสตาร์ท PC แล้วลองอีกครั้ง';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds มิลลิวินาที';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ตกหล่น $count',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'กำลังแสดงหน้าจอของ $device';
  }

  @override
  String sharingTitle(String device) {
    return 'กำลังแชร์หน้าจอกับ $device';
  }

  @override
  String sharingBody(String time) {
    return 'ทุกอย่างบนหน้าจอนี้มองเห็นได้ที่นั่น ตั้งแต่ $time';
  }

  @override
  String askingTitle(String device) {
    return '$device ต้องการดูหน้าจอนี้';
  }

  @override
  String get askingBody =>
      'ตอบคำถามของ Android ถ้าไม่เห็น ให้แตะการแจ้งเตือนจาก Ferret';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$device ดูหน้าจอ$_temp0เป็นเวลา $duration เมื่อ $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'คุณดูหน้าจอของ $device เป็นเวลา $duration เมื่อ $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชม.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => 'แตะเพื่อตอบ';

  @override
  String get noticeAskChannel => 'คำขอแชร์หน้าจอ';

  @override
  String get noticeSharingBody => 'ทุกอย่างบนหน้าจอนี้มองเห็นได้ที่นั่น';

  @override
  String get noticeSharingChannel => 'การแชร์หน้าจอ';

  @override
  String get settingsAllow => 'ให้คอมพิวเตอร์ของฉันขอดูหน้าจอนี้';

  @override
  String get settingsAllowBody =>
      'Android จะถามคุณทุกครั้ง จะไม่มีการแชร์อะไรก่อนที่คุณจะตอบตกลง';

  @override
  String sharingTitleSound(String device) {
    return 'กำลังแชร์หน้าจอและเสียงกับ $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'ทุกอย่างบนหน้าจอนี้มองเห็นได้ที่นั่น พร้อมเสียง ตั้งแต่ $time';
  }

  @override
  String get noticeSharingBodySound =>
      'ทุกอย่างบนหน้าจอนี้มองเห็นได้ที่นั่น พร้อมเสียง';

  @override
  String get settingsSendSound => 'ส่งเสียงด้วย';

  @override
  String get settingsSendSoundBody =>
      'คอมพิวเตอร์ที่แสดงหน้าจอนี้จะได้ยินสิ่งที่หน้าจอเล่นด้วย เช่น เพลง วิดีโอ เกม เฉพาะตอนที่แชร์หน้าจอ และจะไม่ส่งเสียงจากไมโครโฟน บางแอปบล็อกการส่งเสียงนี้และจะไม่มีเสียง';

  @override
  String get settingsSendSoundPermission =>
      'Android เรียกสิทธิ์นี้ว่า “บันทึกเสียง” และจัดไว้ใต้ไมโครโฟน Ferret จับเฉพาะเสียงที่โทรศัพท์เล่น';

  @override
  String get settingsSendSoundDenied =>
      'Android ไม่อนุญาต หากต้องการเปลี่ยน ให้เปิด Ferret ในการตั้งค่าแอปของ Android แล้วไปที่สิทธิ์ → ไมโครโฟน';

  @override
  String get settingsSendSoundUnsupported =>
      'การส่งเสียงต้องใช้ Android 10 ขึ้นไป';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$_temp0จับภาพหน้าจอไม่ได้';
  }

  @override
  String get settingsHistoryTitle => 'ประวัติ';

  @override
  String get settingsHistoryEmptyShared => 'ยังไม่มีใครเคยดูหน้าจอนี้';

  @override
  String get clearHistory => 'ล้างประวัติ';

  @override
  String get settingsPerDevice =>
      'หากต้องการไม่ให้คอมพิวเตอร์เครื่องใดขอดู ให้เปิดเครื่องนั้นจากหน้าหลัก';

  @override
  String get summaryOff => 'ปิด';

  @override
  String get summaryAsks => 'ถามทุกครั้ง';

  @override
  String get summaryCantCapture => 'จับภาพไม่ได้';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'ขอดูหน้าจอ$_temp0';
  }

  @override
  String get permissionAskOff =>
      'หน้าจอปิดอยู่สำหรับคอมพิวเตอร์ทุกเครื่อง เปิดได้ในการตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ';

  @override
  String healthAsks(String device) {
    return 'ถามบน $device ทุกครั้ง';
  }

  @override
  String get healthTryAgainHelp => 'เลือกแสดงหน้าจอเพื่อลองอีกครั้ง';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'ปิดอยู่บน$_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'เปิดการตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ แล้วเปิดให้คอมพิวเตอร์ของฉันขอดูหน้าจอนี้';

  @override
  String healthShareBlocked(String device) {
    return 'ปิดอยู่สำหรับ $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'เปิดขอดูหน้าจอ$_temp0สำหรับ $device ที่อยู่ถัดลงไปในหน้านี้';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'กำลังดูหน้าจอ$_temp0อยู่';
  }

  @override
  String get healthShareAsks => 'ถามคุณทุกครั้ง';

  @override
  String get healthViewing => 'กำลังแสดงหน้าจอของเครื่องนั้นที่นี่';

  @override
  String healthTurnedOff(String device) {
    return 'ปิดอยู่บน $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device แชร์หน้าจอไม่ได้';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device แสดงคำถามไม่ได้';
  }

  @override
  String healthFailed(String device) {
    return '$device จับภาพหน้าจอไม่ได้';
  }

  @override
  String get healthDecoderFailed => 'คอมพิวเตอร์เครื่องนี้แสดงภาพไม่ได้';

  @override
  String get healthDecoderMissing =>
      'คอมพิวเตอร์เครื่องนี้ต้องมีตัวถอดรหัสวิดีโอก่อน';

  @override
  String get targetCable => 'สาย';

  @override
  String get targetWireless => 'การแก้ไขข้อบกพร่องผ่าน Wi-Fi';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ติดตั้งเครื่องมือแพลตฟอร์มของ Android (รวม adb ไว้ด้วย) บน$_temp0 หน้านี้จะไปต่อเอง';
  }

  @override
  String get setupDownloadToolTitle => 'รับเครื่องมือช่วยของ Android';

  @override
  String get setupDownloadToolBody =>
      'Ferret จะดาวน์โหลดเครื่องมือแพลตฟอร์มของ Android จาก Google ประมาณ 16 MB ครั้งเดียว';

  @override
  String get download => 'ดาวน์โหลด';

  @override
  String get downloading => 'กำลังดาวน์โหลด…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ดาวน์โหลดไม่เสร็จ ตรวจสอบการเชื่อมต่ออินเทอร์เน็ตของ$_temp0 แล้วลองอีกครั้ง';
  }

  @override
  String get setupStartToolTitle => 'เริ่มเครื่องมือช่วยของ Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'Ferret ไม่ได้รับอนุญาตให้เริ่ม adb บน$_temp0 ให้เปิด Android Studio หรือรัน adb start-server ในเทอร์มินัล หน้านี้จะไปต่อเอง';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'Ferret ต้องการให้คุณอนุญาตบน$_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'อนุญาต Ferret ใต้เครือข่ายในพื้นที่ในการตั้งค่าความเป็นส่วนตัวของ$_temp0';
  }

  @override
  String get buttonBack => 'ย้อนกลับ';

  @override
  String get buttonHome => 'หน้าหลัก';

  @override
  String get buttonRecents => 'ล่าสุด';

  @override
  String get receiverAirplayTitle => 'แสดงหน้าจอ iPhone และ iPad ที่นี่';

  @override
  String get receiverAirplayBody =>
      'คอมพิวเตอร์เครื่องนี้จะปรากฏใต้การสะท้อนหน้าจอในศูนย์ควบคุมของ iPhone ระบบจะถามคุณก่อนแสดงอะไรก็ตาม';

  @override
  String get receiverOtherTitle => 'ให้อุปกรณ์อื่นส่งหน้าจอมาที่นี่';

  @override
  String get receiverOtherBody => 'ระบบจะถามคุณก่อนแสดงอะไรก็ตาม';

  @override
  String allowTitle(String device) {
    return '$device ต้องการแสดงหน้าจอที่นี่';
  }

  @override
  String get allow => 'แสดง';

  @override
  String get dontAllow => 'ไม่อนุญาต';

  @override
  String get close => 'ปิด';

  @override
  String get showAgain => 'แสดงอีกครั้ง';

  @override
  String get askAgain => 'ถามอีกครั้ง';

  @override
  String askAgainIn(String time) {
    return 'คุณถามอีกครั้งได้ใน $time';
  }

  @override
  String get how => 'ทำอย่างไร';

  @override
  String get why => 'ทำไม';

  @override
  String get wake => 'ปลุก';

  @override
  String get notMine => 'ไม่ใช่ของฉัน';

  @override
  String get showIt => 'แสดง';

  @override
  String startingCableTitle(String device) {
    return 'กำลังแสดง $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'ไม่มีอะไรบน $device ใช่ไหม เปิดการแจ้งเตือนจาก Ferret';
  }

  @override
  String get waitingWhy => 'Android ถามทุกครั้ง Ferret ข้ามไม่ได้ และจะไม่ข้าม';

  @override
  String timeLeft(String time) {
    return 'เหลือ $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'กำลังเชื่อมต่อกับ $device อีกครั้ง…';
  }

  @override
  String lostTitle(String device) {
    return 'ขาดการเชื่อมต่อกับ $device';
  }

  @override
  String lostBody(String device) {
    return 'จะทำต่อโดยอัตโนมัติเมื่อ $device กลับมา';
  }

  @override
  String lostCableBody(String device) {
    return 'เสียบ $device กลับเข้าไปใหม่ ภาพจะกลับมาเอง';
  }

  @override
  String notConnectedWaits(String device) {
    return 'จะเริ่มเองเมื่อ $device เชื่อมต่อ';
  }

  @override
  String get orDivider => 'หรือ';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เสียบ $device เข้ากับ$_temp0';
  }

  @override
  String get plugInBody => 'คุณคลิกและพิมพ์บนเครื่องนั้นได้ด้วย';

  @override
  String get buttonRotate => 'หมุน';

  @override
  String get buttonKeyboard => 'แป้นพิมพ์';

  @override
  String get buttonScreenshot => 'ภาพหน้าจอ';

  @override
  String screenshotSaved(String folder) {
    return 'บันทึกไว้ที่ $folder';
  }

  @override
  String get screenshotFailed => 'บันทึกภาพหน้าจอไม่ได้';

  @override
  String get showInFinder => 'แสดงใน Finder';

  @override
  String get showInFolder => 'แสดงในโฟลเดอร์';

  @override
  String get buttonNotifications => 'แผงการแจ้งเตือน';

  @override
  String get buttonVolumeUp => 'เพิ่มเสียง';

  @override
  String get buttonVolumeDown => 'ลดเสียง';

  @override
  String get buttonPower => 'เปิด/ปิด';

  @override
  String get more => 'เพิ่มเติม';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'คลิกขวา';

  @override
  String get keyMiddleClick => 'คลิกกลาง';

  @override
  String get viewOnly => 'ดูอย่างเดียว';

  @override
  String viewOnlyBody(String device) {
    return '$device แชร์ภาพ ไม่ได้แชร์การควบคุม หากต้องการคลิกและพิมพ์ ให้เสียบสาย';
  }

  @override
  String get viewOnlyAirplayBody =>
      'iPhone หรือ iPad แชร์ภาพ ไม่ได้แชร์การควบคุม';

  @override
  String get controlWithCable => 'ควบคุมด้วยสาย';

  @override
  String get viewOnlyToast => 'ดูอย่างเดียว';

  @override
  String get keepToolbar => 'แสดงแถบเครื่องมือค้างไว้';

  @override
  String get phoneScreenOff => 'ปิดหน้าจอโทรศัพท์';

  @override
  String get soundTitle => 'เสียง';

  @override
  String get soundDetailHere => 'ที่นี่';

  @override
  String get soundDetailThere => 'บนโทรศัพท์';

  @override
  String get soundDetailNone => 'ไม่มี';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บน$_temp0';
  }

  @override
  String soundThere(String device) {
    return 'บน $device';
  }

  @override
  String get soundVolume => 'ระดับเสียง';

  @override
  String soundMovesNote(String device) {
    return '$device จะเงียบขณะเสียงเล่นที่นี่';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device ยังคงเล่นเสียงด้วย ให้ลดระดับเสียงของเครื่องนั้นเพื่อฟังที่นี่เท่านั้น แอปที่บล็อกการจับเสียง เช่น แอปวิดีโอบางแอป จะไม่มีเสียง';
  }

  @override
  String soundNextTime(String device) {
    return '$device ต้องตอบตกลงอีกครั้ง เสียงจึงจะเริ่มในครั้งหน้า';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device ไม่ได้ส่งเสียง บนโทรศัพท์ ให้เปิด Ferret แล้วไปที่การตั้งค่า → หน้าจอ และเปิดส่งเสียงด้วย';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device ส่งเสียงไม่ได้ ต้องใช้ Android 11 ขึ้นไป และปลดล็อกหน้าจอไว้ตอนที่เริ่มภาพ';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device ส่งเสียงไม่ได้ ต้องใช้ Android 10 ขึ้นไป และ Ferret เวอร์ชันล่าสุดบนเครื่องนั้น';
  }

  @override
  String soundFailed(String device) {
    return '$device จับเสียงไม่ได้ ให้หยุด แล้วแสดงหน้าจออีกครั้ง';
  }

  @override
  String get soundNoOutput =>
      'คอมพิวเตอร์เครื่องนี้เล่นเสียงไม่ได้ ตรวจสอบเอาต์พุตเสียง';

  @override
  String get soundAirplay =>
      'ยังไม่รองรับเสียงผ่าน AirPlay เสียงจะอยู่ที่ iPhone';

  @override
  String get soundWaiting => 'กำลังรอเสียง…';

  @override
  String get qualityGood => 'ดี';

  @override
  String get qualitySlow => 'ช้า';

  @override
  String get qualityPoor => 'แย่';

  @override
  String get pictureTitle => 'ภาพ';

  @override
  String pictureTooltip(String quality) {
    return 'ภาพ: $quality';
  }

  @override
  String get presetAuto => 'อัตโนมัติ';

  @override
  String get presetAutoBody => 'Ferret ปรับให้เอง';

  @override
  String get presetSharp => 'คมชัด';

  @override
  String get presetSharpBody => 'ขนาดเต็ม';

  @override
  String get presetFast => 'เร็ว';

  @override
  String get presetFastBody => 'เล็กกว่า ลื่นไหล';

  @override
  String get presetRestarts => 'การเปลี่ยนจะเริ่มภาพใหม่';

  @override
  String presetNextTime(String device) {
    return '$device ต้องตอบตกลงอีกครั้งเพื่อเปลี่ยน จึงจะมีผลในครั้งหน้า';
  }

  @override
  String get presetAirplay => 'iPhone เป็นผู้เลือกคุณภาพ';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ตอนนี้ใช้ภาพแบบพื้นฐานบน$_temp0 (ประมาณ 10 ภาพต่อวินาที)';
  }

  @override
  String get details => 'รายละเอียด';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'สาย';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'แสดงผ่านสายแทน';

  @override
  String noticeCableNoAsk(String device) {
    return 'เมื่อใช้สาย $device จะไม่ถามทุกครั้ง ทำแบบนี้กับโทรศัพท์ของคุณเองเท่านั้น';
  }

  @override
  String noticeSlow(String device) {
    return 'การเชื่อมต่อกับ $device ช้า';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'การเชื่อมต่อกับ $device ช้า ขยับเข้าใกล้ Wi-Fi หรือเสียบสาย';
  }

  @override
  String get useFast => 'ใช้โหมดเร็ว';

  @override
  String get textFieldHint => 'พิมพ์หรือวาง แล้วกด Enter';

  @override
  String get send => 'ส่ง';

  @override
  String replaceTitle(String current, String next) {
    return 'หยุดแสดง $current แล้วแสดง $next ไหม';
  }

  @override
  String replaceConfirm(String device) {
    return 'แสดง $device';
  }

  @override
  String leaveTitle(String device) {
    return 'หยุดแสดง $device ไหม';
  }

  @override
  String get leaveBody => 'การออกจากหน้านี้จะหยุดการแชร์บนทั้งสองเครื่อง';

  @override
  String get keepShowing => 'แสดงต่อ';

  @override
  String setupTitle(String device) {
    return 'แสดง $device ด้วยสาย';
  }

  @override
  String get setupSubtitle => 'ไม่ต้องใช้แอปบนโทรศัพท์';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เสียบโทรศัพท์เข้ากับ$_temp0';
  }

  @override
  String get stepDebugging => 'เปิดการแก้ไขข้อบกพร่อง USB';

  @override
  String get stepDebuggingOn => 'บนโทรศัพท์:';

  @override
  String get stepDebugging1 => 'การตั้งค่า → เกี่ยวกับโทรศัพท์';

  @override
  String get stepDebugging2 => 'แตะหมายเลขบิลด์ 7 ครั้ง';

  @override
  String get stepDebugging3 =>
      'การตั้งค่า → ระบบ → ตัวเลือกสำหรับนักพัฒนาซอฟต์แวร์ → การแก้ไขข้อบกพร่อง USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi และยี่ห้ออื่นๆ';

  @override
  String get brandsBody =>
      'Samsung: หมายเลขบิลด์อยู่ใต้เกี่ยวกับโทรศัพท์ → ข้อมูลซอฟต์แวร์\nXiaomi: แตะเวอร์ชัน OS แทนหมายเลขบิลด์ และเปิดการแก้ไขข้อบกพร่อง USB (การตั้งค่าความปลอดภัย) ด้วย ไม่เช่นนั้นการคลิกจะใช้ไม่ได้\nโทรศัพท์ยี่ห้ออื่น: ค้นหาหมายเลขบิลด์ในการตั้งค่า';

  @override
  String get stepAllow => 'แตะอนุญาตบนโทรศัพท์';

  @override
  String stepAllowNamed(String device) {
    return 'บน $device: แตะอนุญาต และทำเครื่องหมายอนุญาตจากคอมพิวเตอร์เครื่องนี้เสมอ';
  }

  @override
  String get setupWaiting => 'กำลังรอโทรศัพท์…';

  @override
  String get setupCables => 'สายหลายเส้นใช้ชาร์จได้อย่างเดียว ลองใช้เส้นอื่น';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เมื่ออนุญาตแล้ว$_temp0จะดูและควบคุมโทรศัพท์ได้โดยไม่ต้องถาม ทำแบบนี้กับโทรศัพท์ของคุณเองเท่านั้น';
  }

  @override
  String get setupUnsupported =>
      'คอมพิวเตอร์เครื่องนี้แสดงโทรศัพท์ผ่านสายไม่ได้';

  @override
  String airplayOn(String device) {
    return 'บน $device:';
  }

  @override
  String get airplayStep1 => 'เปิดศูนย์ควบคุม (ปัดลงจากมุมขวาบน)';

  @override
  String get airplayStep2 => 'แตะการสะท้อนหน้าจอ';

  @override
  String airplayStep3(String computer) {
    return 'เลือก “$computer”';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'กำลังรอการเชื่อมต่อ… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'ดูอย่างเดียว ไม่มีเสียง Beta: การอัปเดต iOS อาจทำให้ใช้งานไม่ได้';

  @override
  String get airplayMacTitle => 'Mac ทำสิ่งนี้ได้อยู่แล้ว';

  @override
  String airplayMacBody(String device) {
    return 'บน $device ให้เลือก Mac เครื่องนี้ใต้การสะท้อนหน้าจอ หรือใช้การสะท้อน iPhone';
  }

  @override
  String get useFerretAnyway => 'ใช้ Ferret ต่อไป';

  @override
  String airplayConnecting(String device) {
    return '$device กำลังเชื่อมต่อ';
  }

  @override
  String get airplayConnectingBody =>
      'ชื่อนี้คือชื่อที่อุปกรณ์เรียกตัวเอง ตอบตกลงเมื่อเป็นของคุณเท่านั้น';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ไม่มีใครเลือก$_temp0';
  }

  @override
  String get airplayTimedOutBody => 'Ferret รอฟังสองนาที แล้วหยุด';

  @override
  String get listenAgain => 'รอฟังอีกครั้ง';

  @override
  String viewingDetail(String time, String way) {
    return 'ตั้งแต่ $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'กำลังถาม $device…';
  }

  @override
  String get lookForCableTitle => 'ค้นหาโทรศัพท์ที่เสียบสาย';

  @override
  String get lookForCableBody =>
      'แสดงโทรศัพท์ Android ทุกเครื่องที่เสียบสายและเปิดการแก้ไขข้อบกพร่อง USB ไว้';

  @override
  String get summaryCable => 'ค้นหาสาย';

  @override
  String sharingReconnecting(String device) {
    return '$device หลุดการเชื่อมต่อ รอสักครู่ให้กลับมา';
  }

  @override
  String get endStoppedHereTitle => 'หยุดแล้ว';

  @override
  String endStoppedHereBody(String device) {
    return '$device ไม่ได้แชร์หน้าจออีกต่อไป';
  }

  @override
  String get allowNoticeBody => 'ตอบตกลงเมื่อเป็นของคุณเท่านั้น';

  @override
  String get controlAsk => 'ควบคุม';

  @override
  String get controlAsking => 'กำลังถาม…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บน $device ให้แตะครั้งเดียวหรือเสมอ เพื่อให้$_temp0คลิกและพิมพ์บนเครื่องนั้นได้';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'ตอนนี้คุณคลิกและพิมพ์บน $device ได้แล้ว';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device ปฏิเสธการควบคุม คุณยังดูได้อยู่';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'ไม่มีใครตอบบน $device คลิกควบคุมเพื่อถามอีกครั้ง';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device หยุดการควบคุม คุณยังดูได้อยู่';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'หากต้องการคลิกและพิมพ์ผ่าน Wi-Fi ให้เปิดการควบคุม Ferret บน $device: เปิด Ferret บนเครื่องนั้น แล้วไปที่การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'ให้ $computer ควบคุม $phone ขณะแสดงหน้าจอไหม';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'ให้ $computer ควบคุม $phone ไหม';
  }

  @override
  String controlAskBody(String computer) {
    return 'ขณะแสดงหน้าจอนี้ $computer จะแตะ ปัด และพิมพ์ที่นี่ได้ จนกว่าคุณจะหยุด';
  }

  @override
  String get controlAlways => 'เสมอ';

  @override
  String get controlOnce => 'ครั้งเดียว';

  @override
  String get controlNo => 'ไม่';

  @override
  String controlledTitle(String computer) {
    return '$computer กำลังควบคุมอยู่';
  }

  @override
  String get controlledBody => 'ขณะแสดงหน้าจอนี้ จะแตะและพิมพ์ที่นี่ได้';

  @override
  String get controlStop => 'หยุดการควบคุม';

  @override
  String get controlStopSharing => 'หยุดแชร์';

  @override
  String get noticeControlChannel => 'การควบคุมจากคอมพิวเตอร์';

  @override
  String get settingsControlTitle => 'การควบคุมจากคอมพิวเตอร์';

  @override
  String get settingsControlPowerUps =>
      'คอมพิวเตอร์ที่แสดงหน้าจอนี้จะแตะและพิมพ์ที่นี่ได้ ผ่านพลังพิเศษ โดยจะถามคุณก่อน';

  @override
  String get settingsControlService =>
      'การควบคุม Ferret เปิดอยู่ คอมพิวเตอร์ที่แสดงหน้าจอนี้จะแตะและพิมพ์ที่นี่ได้หลังจากถามคุณ';

  @override
  String get settingsControlOff =>
      'หากต้องการให้คอมพิวเตอร์ที่แสดงหน้าจอนี้แตะและพิมพ์ที่นี่ได้ ให้เปิดการควบคุม Ferret ในการตั้งค่าการช่วยเหลือพิเศษของ Android';

  @override
  String get settingsControlTurnOn => 'เปิดการควบคุม Ferret…';

  @override
  String get settingsControlTurnOnShort => 'เปิดการควบคุม…';

  @override
  String get settingsControlOpen => 'การตั้งค่าการช่วยเหลือพิเศษ';

  @override
  String get settingsControlOpenShort => 'เปิดการตั้งค่า';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เครื่อง',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'คอมพิวเตอร์ $_temp0ควบคุม$_temp1ได้โดยไม่ต้องถาม';
  }

  @override
  String get settingsControlAskAgain => 'ถามทุกครั้ง';

  @override
  String get controlDisclosureTitle => 'เปิดการควบคุม Ferret ไหม';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'การควบคุม Ferret เป็นบริการการช่วยเหลือพิเศษของ Android เมื่อเปิดใช้ คอมพิวเตอร์ที่คุณจับคู่ไว้จะแตะ ปัด กดย้อนกลับและหน้าหลัก และพิมพ์บน$_temp0ได้\n\nจะทำงานเฉพาะตอนที่คุณแสดงหน้าจอนี้ให้คอมพิวเตอร์เครื่องนั้นและตอบตกลงให้ควบคุม โดยจะมีการแจ้งเตือนพร้อมปุ่มหยุดตลอดเวลา\n\nในการพิมพ์ จะอ่านช่องข้อความที่คุณพิมพ์ ไม่อ่านอย่างอื่น ไม่เก็บอะไรไว้ และไม่ส่งไปที่ใด';
  }

  @override
  String get controlDisclosureSteps =>
      'จากนั้นในการช่วยเหลือพิเศษ ให้แตะการควบคุม Ferret แล้วเปิด';

  @override
  String get controlDisclosureOpen => 'เปิดการตั้งค่า';

  @override
  String get notNow => 'ไว้ทีหลัง';

  @override
  String useCamera(String device) {
    return 'ใช้กล้องของ $device';
  }

  @override
  String get useCameraShort => 'ใช้กล้อง';

  @override
  String cameraWindowTitle(String device) {
    return '$device — กล้อง';
  }

  @override
  String get cameraSavePicture => 'บันทึกภาพ';

  @override
  String get cameraSwitch => 'สลับกล้อง';

  @override
  String get cameraUseAgain => 'ใช้อีกครั้ง';

  @override
  String get cameraPictureNote => '720p 30 เฟรมต่อวินาที เหมือนเว็บแคม';

  @override
  String cameraWaitingBody(String device) {
    return 'บน $device ให้แตะครั้งเดียวหรือเสมอ เพื่อเปิดกล้อง';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'ไม่มีอะไรบน $device ใช่ไหม เปิด Ferret บนเครื่องนั้น';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'มีคนแตะไม่บน $device';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device ไม่ว่าง';
  }

  @override
  String get cameraBusyBody =>
      'หน้าจอหรือกล้องของเครื่องนั้นเปิดให้อุปกรณ์เครื่องหนึ่งอยู่แล้ว ให้หยุดเครื่องนั้นก่อน';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device แชร์กล้องไม่ได้';
  }

  @override
  String get cameraUnsupportedBody =>
      'การใช้กล้องของโทรศัพท์ต้องใช้โทรศัพท์ Android ที่ติดตั้ง Ferret เวอร์ชันล่าสุด';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'กล้องปิดอยู่บน $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บน $device: เปิด Ferret → การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ แล้วเปิดให้คอมพิวเตอร์ของฉันขอใช้กล้องนี้ได้ จากนั้นเปิด$_temp0บนเครื่องนั้น และตรวจสอบว่าขอได้';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device เปิดกล้องไม่ได้';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'บน $device: เปิด Ferret และอนุญาตกล้อง แล้วถามอีกครั้ง';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'กล้องของ $device ปิดอยู่';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device ปิดกล้อง';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android ปิดกล้อง หรือมีแอปอื่นใช้กล้องแทน ใช้อีกครั้งเมื่อ $device พร้อม';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device เริ่มกล้องไม่ได้';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'กำลังใช้กล้องของ $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'คุณใช้กล้องของ $device เป็นเวลา $duration เมื่อ $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$device ใช้กล้อง$_temp0เป็นเวลา $duration เมื่อ $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'หยุดใช้กล้องของ $device ไหม';
  }

  @override
  String get cameraLeaveBody => 'การออกจากหน้านี้จะปิดกล้อง';

  @override
  String get cameraKeep => 'เปิดไว้ต่อ';

  @override
  String cameraAskTitle(String computer) {
    return '$computer ต้องการใช้กล้องของคุณ';
  }

  @override
  String get cameraAskBody =>
      'จะมองเห็นผ่านกล้องและได้ยินผ่านไมโครโฟน จนกว่าคุณจะหยุด';

  @override
  String cameraOnTitle(String computer) {
    return 'เปิดกล้องให้ $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'มองเห็นและได้ยินผ่าน$_temp0 ตั้งแต่ $time';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'มองเห็นผ่านกล้องของ$_temp0 ไมโครโฟนปิดอยู่ ตั้งแต่ $time';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'มองเห็นและได้ยินผ่าน$_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'มองเห็นผ่านกล้องของ$_temp0';
  }

  @override
  String get noticeCameraChannel => 'กล้องสำหรับคอมพิวเตอร์';

  @override
  String get settingsCameraTitle => 'กล้องสำหรับคอมพิวเตอร์';

  @override
  String get settingsCameraAllow => 'ให้คอมพิวเตอร์ของฉันขอใช้กล้องนี้';

  @override
  String get settingsCameraAllowBody =>
      'คุณตอบครั้งเดียว เสมอ หรือไม่ การแจ้งเตือนพร้อมปุ่มหยุดจะแสดงอยู่ตลอดที่กล้องเปิด';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คอมพิวเตอร์ $count เครื่องใช้กล้องนี้ได้โดยไม่ต้องถาม',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'ขอใช้กล้องของ$_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'กล้องปิดอยู่สำหรับคอมพิวเตอร์ทุกเครื่อง เปิดได้ในการตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ';

  @override
  String get cameraTitle => 'กล้อง';

  @override
  String displayUse(String device) {
    return 'ใช้ $device เป็นจอภาพ';
  }

  @override
  String displayStopUsing(String device) {
    return 'เลิกใช้ $device เป็นจอภาพ';
  }

  @override
  String get displayUseShort => 'ใช้เป็นจอ';

  @override
  String get displayStopShort => 'หยุดใช้จอ';

  @override
  String displayAskingTitle(String device) {
    return 'กำลังขอให้ $device เป็นจอภาพ…';
  }

  @override
  String displayAskingBody(String device) {
    return 'ต้องมีคนบน $device ตอบตกลงที่นั่น';
  }

  @override
  String displayStartingTitle(String device) {
    return 'กำลังสร้างจอภาพให้ $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device เป็นจอภาพของ$_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'ตั้งแต่ $time · จัดเรียงได้ในการตั้งค่าระบบ → จอภาพ';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device ปฏิเสธการเป็นจอภาพ',
        'timedOut': 'ไม่มีใครตอบบน $device',
        'busy': '$device เป็นจอภาพของคอมพิวเตอร์เครื่องอื่นอยู่แล้ว',
        'unsupported':
            '$device ยังเป็นจอภาพไม่ได้ ให้อัปเดต Ferret บนเครื่องนั้น',
        'notConnected': '$device ไม่ได้เชื่อมต่อ',
        'noAnswer': '$device ไม่ตอบกลับ',
        'cannotExtend':
            'Mac เครื่องนี้สร้างจอภาพเพิ่มไม่ได้ ต้องใช้ macOS 12.3 ขึ้นไป',
        'needsScreenRecording':
            'อนุญาต Ferret ในการบันทึกหน้าจอเพื่อใช้ $device เป็นจอภาพ',
        'stoppedHere': 'เลิกใช้ $device เป็นจอภาพแล้ว',
        'stoppedThere': '$device เลิกเป็นจอภาพ',
        'lostConnection': 'ขาดการเชื่อมต่อกับ $device จอภาพจึงหายไป',
        'systemEnded': 'macOS ปิดจอภาพบน $device',
        'other': 'จอภาพบน $device หยุดทำงาน',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'การตั้งค่าระบบ → ความเป็นส่วนตัวและความปลอดภัย → การบันทึกหน้าจอ เปิด Ferret แล้วออกและเปิดใหม่ สวิตช์เป็นสีเทา? บน Mac ที่ทำงาน ฝ่าย IT เป็นผู้กำหนด';

  @override
  String get displayOpenSettings => 'เปิดการตั้งค่า';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$device ต้องการใช้$_temp0เป็นจอภาพ';
  }

  @override
  String get displayAllowBody =>
      'เมาส์และแป้นพิมพ์ของคุณจะใช้ได้บนเดสก์ท็อปของเครื่องนั้น อนุญาตเมื่อเป็นของคุณเท่านั้น';

  @override
  String get displayAllow => 'อนุญาต';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$_temp0เป็นจอภาพของ $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'ตั้งแต่ $time · กด Esc เพื่อออกจากโหมดเต็มหน้าจอ';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — จอภาพ';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'กำลังเชื่อมต่อกับ $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device กำลังสร้างจอภาพขนาดเท่าหน้าจอนี้';
  }

  @override
  String displayBarTitle(String device) {
    return 'จอภาพของ $device';
  }

  @override
  String get displayEscHint => 'กด Esc เพื่อออกจากโหมดเต็มหน้าจอ';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device เลิกใช้$_temp0เป็นจอภาพแล้ว',
        'stoppedHere': 'เลิกเป็นจอภาพของ $device แล้ว',
        'lostConnection': 'ขาดการเชื่อมต่อกับ $device',
        'noAnswer': '$device ไม่ได้ส่งจอภาพ',
        'denied': '$device ถอนข้อเสนอ',
        'other': 'จอภาพของ $device หยุดทำงาน',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device ยังรับการคลิกของคุณไม่ได้ ให้อนุญาต Ferret ในการช่วยการเข้าถึงบนเครื่องนั้น';
  }

  @override
  String get displayAllowBodyTouch =>
      'นิ้วของคุณจะทำหน้าที่เป็นเมาส์ อนุญาตเมื่อเป็นของคุณเท่านั้น';

  @override
  String displayShowingSince(String time) {
    return 'ตั้งแต่ $time';
  }

  @override
  String get displayTouchHint =>
      'แตะเพื่อคลิก · แตะค้างไว้เพื่อคลิกขวา · ใช้สองนิ้วเลื่อน';

  @override
  String displayHandleLabel(String device) {
    return 'แสดงแถบสำหรับจอภาพของ $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'เลิกเป็นจอภาพของ $device ไหม';
  }

  @override
  String displayStopBody(String device) {
    return 'หน้าต่างของเครื่องนั้นบนหน้าจอนี้จะกลับไปที่ $device';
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
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$_temp0เป็นจอภาพของ $device';
  }

  @override
  String get displayingBody =>
      'แตะเพื่อดูอีกครั้ง จะหยุดเองหลังอยู่เบื้องหลัง 10 นาที';

  @override
  String get desktop => 'เดสก์ท็อป';

  @override
  String get openAppShort => 'เปิดแอป';

  @override
  String openAppOn(String device) {
    return 'เปิดแอปของ $device ในหน้าต่าง';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — เดสก์ท็อป';
  }

  @override
  String desktopFullScreenHint(String key) {
    return 'กด $key เพื่อออกจากโหมดเต็มหน้าจอ';
  }

  @override
  String desktopSearchHint(String device) {
    return 'ค้นหาแอปของ $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'เปิดอยู่บน $device';
  }

  @override
  String get appKeepOnTop => 'แสดงไว้บนสุดเสมอ';

  @override
  String appMoveToPhone(String device) {
    return 'ย้ายไปที่ $device';
  }

  @override
  String get appOpenOwnWindow => 'เปิดในหน้าต่างของตัวเอง';

  @override
  String get appMoveToDesktop => 'ย้ายไปที่เดสก์ท็อป';

  @override
  String get desktopFavourites => 'รายการโปรด';

  @override
  String get desktopRecent => 'ล่าสุด';

  @override
  String get desktopAllApps => 'แอปทั้งหมด';

  @override
  String desktopNoResults(String query) {
    return 'ไม่มีแอปที่ตรงกับ “$query”';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'การตั้งค่า';

  @override
  String get desktopSettingsApp => 'การตั้งค่าเดสก์ท็อป';

  @override
  String get desktopWallpaperTracks => 'รอยเท้า';

  @override
  String get desktopWallpaperPaws => 'อุ้งเท้า';

  @override
  String get desktopWallpaperRelay => 'รีเลย์';

  @override
  String get desktopWallpaperOled => 'ดำ (OLED)';

  @override
  String get desktopPhoneApps => 'แอปในโทรศัพท์';

  @override
  String get desktopAppSize => 'ขนาดแอป';

  @override
  String get desktopAppSizeKeywords => 'สเกล ซูม ใหญ่ขึ้น เล็กลง ข้อความ';

  @override
  String get desktopAppSizeNote => 'แอปที่คุณเปิดต่อจากนี้จะใช้ขนาดใหม่';

  @override
  String get desktopPictures => 'รูปภาพ';

  @override
  String get desktopAddFavourite => 'เพิ่มในรายการโปรด';

  @override
  String get desktopRemoveFavourite => 'นำออกจากรายการโปรด';

  @override
  String desktopLoading(String device) {
    return 'กำลังดูแอปของ $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'เชื่อมต่อ $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'เดสก์ท็อปเปิดแอปของโทรศัพท์ผ่าน adb: สาย USB ที่เปิดการแก้ไขข้อบกพร่อง USB หรือการแก้ไขข้อบกพร่องแบบไร้สายใน Wi-Fi เดียวกัน';

  @override
  String get desktopNeedsAndroidTitle => 'เดสก์ท็อปต้องใช้ Android 10 ขึ้นไป';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device ใช้ Android $version';
  }

  @override
  String get desktopNoAppsTitle => 'ไม่พบแอป';

  @override
  String desktopNoAppsBody(String device) {
    return 'ปลดล็อก $device แล้วลองอีกครั้ง';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device ส่งแอปพร้อมกันมากกว่านี้ไม่ได้';
  }

  @override
  String desktopLimitBody(String app) {
    return 'ปิดหน้าต่างของมันหนึ่งหน้าต่างเพื่อเปิด $app';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app กลับไปที่ $device แล้ว';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret นำแอปขึ้นมาด้านหน้าไม่ได้ เปิดแอปจากแอปล่าสุดในโทรศัพท์';

  @override
  String desktopWelcomeTitle(String device) {
    return 'แอปของ $device อยู่ใน Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'คลิกแอปเพื่อเปิดในหน้าต่าง หรือกด $keys เพื่อค้นหาแอปทั้งหมด';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'คลิกแอปเพื่อเปิดในหน้าต่าง หรือค้นหาแอปทั้งหมดด้วยแว่นขยาย';

  @override
  String appOpening(String app) {
    return 'กำลังเปิด $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'กำลังย้าย $app จาก $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app ยังอยู่บน $device';
  }

  @override
  String get appStayedBody =>
      'บางแอปเปิดได้เฉพาะบนหน้าจอของโทรศัพท์เอง ใช้แยกหน้าจออยู่หรือไม่ ออกจากแยกหน้าจอแล้วลองอีกครั้ง';

  @override
  String appLockedTitle(String device) {
    return 'ปลดล็อก $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app จะเปิดที่นี่ทันทีที่ปลดล็อก';
  }

  @override
  String get endPhoneLockedBody => 'ปลดล็อกแล้วลองอีกครั้ง';

  @override
  String appFailedTitle(String device, String app) {
    return '$device ส่ง $app ไม่ได้';
  }

  @override
  String get appFailedBody => 'ลองอีกครั้ง หรือรีสตาร์ทโทรศัพท์';

  @override
  String appDisconnectedTitle(String device) {
    return '$device ไม่ได้เชื่อมต่อแล้ว';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'เชื่อมต่ออีกครั้ง แล้วเปิด $app ใหม่';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'ดูแอปของ $device ไม่ได้';
  }

  @override
  String dropHoverTitle(String device) {
    return 'ปล่อยเพื่อส่งไปยัง $device';
  }

  @override
  String get dropHoverAdb =>
      'แอป (.apk) จะได้รับการติดตั้ง ไฟล์อื่นจะไปอยู่ในดาวน์โหลด';

  @override
  String get dropHoverFerret =>
      'ไฟล์จะไปอยู่ที่ที่ Ferret เก็บไฟล์ที่ได้รับ หากต้องการติดตั้งแอป ให้เสียบสายหรือเปิดการแก้ไขข้อบกพร่องผ่าน Wi-Fi';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'กำลังคัดลอก $file ไปยัง $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังคัดลอก $count ไฟล์ไปยัง $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'กำลังส่ง $file ไปยัง $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังส่ง $count ไฟล์ไปยัง $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'กำลังคัดลอก $app ไปยัง $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'กำลังติดตั้ง $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'กำลังติดตั้ง $app ($index จาก $total)…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'กำลังติดตั้ง $app… ลองดูที่ $device อาจมีคำถามรออยู่';
  }

  @override
  String appInstalled(String app) {
    return 'ติดตั้ง $app แล้ว';
  }

  @override
  String appUpdated(String app) {
    return 'อัปเดต $app แล้ว';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ติดตั้ง $count แอปแล้ว',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: 'ติดตั้ง $installed แอปแล้ว',
    );
    return '$_temp0 อีก $failed แอปติดตั้งไม่ได้';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device มี $app เวอร์ชันที่ใหม่กว่า ข้อมูลของแอปอาจใช้กับเวอร์ชันเก่านี้ไม่ได้';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device ยังใช้ $app เวอร์ชันใหม่กว่าอยู่ Android อนุญาตให้ย้อนกลับเป็นเวอร์ชันเก่าได้เฉพาะบิลด์ทดสอบเท่านั้น';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app ใน $device มาจากผู้อื่น ถอนการติดตั้งในเครื่องนั้นก่อนเพื่อติดตั้งตัวนี้ การถอนการติดตั้งจะลบข้อมูลของแอป จึงควรสำรองข้อมูลไว้ก่อน';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'พื้นที่ใน $device ไม่พอสำหรับ $app';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app ไม่ได้สร้างมาสำหรับ $device';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app ต้องใช้ Android ที่ใหม่กว่านี้';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device บล็อกการติดตั้งจากคอมพิวเตอร์';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'ติดตั้ง $app ไม่ได้';
  }

  @override
  String appFailureCode(String code) {
    return 'Android แจ้งว่า: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file อยู่ในดาวน์โหลดบน $device';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์อยู่ในดาวน์โหลดบน $device',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret ยังติดตั้งไฟล์ .$extension ไม่ได้ ไฟล์อยู่ในดาวน์โหลดบน $device';
  }

  @override
  String get foldersNotYet => 'ยังส่งโฟลเดอร์ไม่ได้';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'ส่ง $file ไปยัง $device ไม่ได้';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ส่ง $count ไฟล์ไปยัง $device ไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file อยู่บน $device อยู่ในดาวน์โหลดบน $device หากต้องการติดตั้งจากที่นี่ ให้เสียบสายหรือเปิดการแก้ไขข้อบกพร่องผ่าน Wi-Fi';
  }

  @override
  String filesSent(String file, String device) {
    return 'ส่ง $file ไปยัง $device แล้ว';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ส่ง $count ไฟล์ไปยัง $device แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'ลองอยู่ดี';

  @override
  String get openApp => 'เปิด';

  @override
  String get showDetails => 'รายละเอียด';

  @override
  String get showFailed => 'แสดง';

  @override
  String get sendFile => 'ส่งไฟล์…';

  @override
  String closeAppTitle(String app) {
    return 'ปิด $app ไหม';
  }

  @override
  String closeAppBody(String device) {
    return 'แอปจะปิดบน $device ด้วย';
  }

  @override
  String closeAppNamed(String app) {
    return 'ปิด $app';
  }

  @override
  String get dontAskAgain => 'ไม่ต้องถามอีก';

  @override
  String get forceStop => 'บังคับหยุด';

  @override
  String forceStopTitle(String app) {
    return 'บังคับหยุด $app ไหม';
  }

  @override
  String forceStopBody(String device) {
    return 'ทุกอย่างที่แอปทำบน $device จะหยุด แม้ในเบื้องหลัง สิ่งที่ยังไม่ได้บันทึกอาจหายไป';
  }

  @override
  String get desktopAskBeforeClosing => 'ถามก่อนปิดแอป';

  @override
  String get desktopAskBeforeClosingKeywords => 'ปิด ออก หยุด ยืนยัน หน้าต่าง';

  @override
  String get desktopOpenInWindow => 'เปิดในหน้าต่าง';
}
