// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class UpdatesLocalizationsTh extends UpdatesLocalizations {
  UpdatesLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'การอัปเดต';

  @override
  String get checkSwitch => 'ตรวจสอบการอัปเดต';

  @override
  String get checkSwitchBody =>
      'วันละครั้ง Ferret จะถาม GitHub ถึงเวอร์ชันล่าสุด โดยไม่ส่งข้อมูลใดๆ เกี่ยวกับคุณหรืออุปกรณ์ของคุณ';

  @override
  String get betaSwitch => 'รวมเวอร์ชัน Beta';

  @override
  String get betaSwitchBody =>
      'ลองสิ่งที่กำลังจะมาก่อนใคร เวอร์ชัน Beta อาจยังไม่สมบูรณ์';

  @override
  String get checkNow => 'ตรวจสอบเลย';

  @override
  String get checkNowTooltip => 'ถาม GitHub ถึงเวอร์ชันล่าสุดของ Ferret ตอนนี้';

  @override
  String get checking => 'กำลังตรวจสอบ…';

  @override
  String upToDate(String version) {
    return 'Ferret $version เป็นเวอร์ชันล่าสุดแล้ว';
  }

  @override
  String get checkFailed =>
      'เชื่อมต่อ GitHub ไม่ได้ ลองอีกครั้งภายหลัง บนเครือข่ายที่ทำงาน พร็อกซีหรือไฟร์วอลล์อาจบล็อกอยู่';

  @override
  String statusOff(String version) {
    return 'Ferret ไม่ได้ตรวจสอบการอัปเดต คุณใช้เวอร์ชัน $version';
  }

  @override
  String ready(String version) {
    return 'Ferret $version พร้อมแล้ว';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version ออกแล้ว';
  }

  @override
  String youHave(String version) {
    return 'คุณใช้เวอร์ชัน $version';
  }

  @override
  String get packageManager =>
      'อัปเดตด้วยตัวจัดการแพ็กเกจหรือศูนย์ซอฟต์แวร์ของคุณ';

  @override
  String get manualInstall => 'ดาวน์โหลดจากเว็บไซต์เพื่อติดตั้ง';

  @override
  String get install => 'ติดตั้ง';

  @override
  String installTooltip(String version) {
    return 'ดาวน์โหลด ตรวจสอบ และติดตั้ง Ferret $version แล้วรีสตาร์ท';
  }

  @override
  String get whatsNew => 'มีอะไรใหม่';

  @override
  String whatsNewTitle(String version) {
    return 'มีอะไรใหม่ใน Ferret $version';
  }

  @override
  String get noNotes => 'เวอร์ชันนี้ไม่มีบันทึกประจำรุ่น';

  @override
  String get later => 'ไว้ทีหลัง';

  @override
  String get close => 'ปิด';

  @override
  String get downloadPage => 'หน้าดาวน์โหลด';

  @override
  String get downloadPageTooltip =>
      'เปิดหน้าดาวน์โหลดของ Ferret ในเบราว์เซอร์ของคุณ';

  @override
  String downloading(int percent) {
    return 'กำลังดาวน์โหลด… $percent%';
  }

  @override
  String get downloadingNoSize => 'กำลังดาวน์โหลด…';

  @override
  String get verifying => 'กำลังตรวจสอบไฟล์ที่ดาวน์โหลด…';

  @override
  String get installing => 'กำลังติดตั้ง…';

  @override
  String get restarting => 'Ferret จะรีสตาร์ทในอีกสักครู่';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get notInstalled => 'ไม่ได้ติดตั้งการอัปเดต';

  @override
  String get downloadFailed =>
      'ดาวน์โหลดไม่เสร็จ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get noFile => 'รุ่นนี้ยังไม่มีไฟล์สำหรับระบบนี้';

  @override
  String get checksumMissing =>
      'รุ่นนี้ไม่ได้ระบุค่าเช็กซัมของไฟล์ Ferret จึงตรวจสอบไม่ได้ ไม่ได้ติดตั้งอะไร';

  @override
  String get checksumMismatch =>
      'ไฟล์ที่ดาวน์โหลดไม่ตรงกับเช็กซัมบน GitHub จึงอาจเสียหายหรือถูกแก้ไข ไม่ได้ติดตั้งอะไร';

  @override
  String get notSigned =>
      'ไฟล์ที่ดาวน์โหลดไม่ได้ลงนามอย่างถูกต้อง ไม่ได้ติดตั้งอะไร';

  @override
  String get wrongPublisher =>
      'ไฟล์ที่ดาวน์โหลดไม่ได้ลงนามโดยนักพัฒนา Ferret ไม่ได้ติดตั้งอะไร';

  @override
  String get notNotarized =>
      'Apple ยังไม่ได้ตรวจสอบไฟล์ที่ดาวน์โหลดนี้ (ไม่ได้ผ่านการรับรอง) ไม่ได้ติดตั้งอะไร';

  @override
  String get unsignedHere =>
      'Ferret ชุดนี้ไม่ได้ลงนาม จึงบอกไม่ได้ว่าใครสร้างการอัปเดต ให้ติดตั้งจากหน้าดาวน์โหลด';

  @override
  String get installFailed =>
      'Ferret ติดตั้งการอัปเดตไม่ได้ ให้ติดตั้งจากหน้าดาวน์โหลด';

  @override
  String get permissionTitle => 'อนุญาตให้ Ferret ติดตั้งการอัปเดตของตัวเอง';

  @override
  String get permissionBody =>
      'Android จะถามหนึ่งครั้ง Ferret ติดตั้งเฉพาะการอัปเดตของตัวเองที่ตรวจสอบแล้วเท่านั้น';

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get openSettingsTooltip =>
      'เปิดสวิตช์ติดตั้งแอปที่ไม่รู้จักของ Android สำหรับ Ferret';

  @override
  String get confirmOnPhone => 'ยืนยันการอัปเดตในหน้าต่างของ Android';

  @override
  String get showPrompt => 'แสดงหน้าต่างอีกครั้ง';

  @override
  String get showPromptTooltip => 'แสดงหน้าต่างติดตั้งของ Android อีกครั้ง';

  @override
  String get dragTitle => 'ลาก Ferret ไปที่แอปพลิเคชัน';

  @override
  String get dragBody =>
      'Ferret แทนที่ตัวเองในโฟลเดอร์นั้นไม่ได้หากไม่มีผู้ดูแลระบบ จึงเปิดการอัปเดตที่ตรวจสอบแล้วใน Finder ให้';

  @override
  String get openPlayStore => 'เปิด Play Store';

  @override
  String get openPlayStoreTooltip => 'อัปเดต Ferret ใน Play Store';

  @override
  String get playStoreInstall =>
      'อัปเดตจาก Google Play อาจใช้เวลาหนึ่งวันกว่าจะปรากฏที่นั่น';
}
