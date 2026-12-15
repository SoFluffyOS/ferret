// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class MediaLocalizationsTh extends MediaLocalizations {
  MediaLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'สื่อ';

  @override
  String nowPlayingOn(String device) {
    return 'กำลังเล่นบน $device';
  }

  @override
  String pausedOn(String device) {
    return 'หยุดชั่วคราวบน $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app บน $device';
  }

  @override
  String get settingsPauseOnCall => 'หยุดชั่วคราวระหว่างสาย';

  @override
  String get settingsPauseOnCallBody =>
      'หยุดสิ่งที่เล่นบนอุปกรณ์นี้ชั่วคราวขณะที่มีสายเรียกเข้าหรือกำลังสนทนา แล้วเล่นต่อเมื่อจบสาย';

  @override
  String get play => 'เล่น';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get next => 'ถัดไป';

  @override
  String get previous => 'ก่อนหน้า';

  @override
  String get continueHere => 'เล่นต่อที่นี่';

  @override
  String get continueOpening => 'กำลังเปิด…';

  @override
  String get continueFromStart => 'เปิดจากจุดเริ่มต้น';

  @override
  String continueNoLink(String app) {
    return 'เปิดที่นี่ไม่ได้ $app ไม่ได้แชร์ลิงก์ไว้';
  }

  @override
  String continueOpenFailed(String device) {
    return 'ไม่มีแอปในเครื่องนี้ที่เปิดได้ ยังคงเล่นต่อบน $device';
  }

  @override
  String playerGone(String device) {
    return 'เครื่องเล่นนั้นปิดไปแล้วบน $device';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device ไม่ตอบสนอง บน $device: เปิด Ferret แล้วลองอีกครั้ง';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device หยุดแชร์สื่อแล้ว บน $device: การตั้งค่า → ทำต่อและสื่อ → แชร์สื่อของฉัน';
  }

  @override
  String get commandUnsupported => 'เครื่องเล่นนี้ทำสิ่งนั้นไม่ได้';

  @override
  String commandFailed(String device) {
    return 'เครื่องเล่นบน $device ไม่ตอบสนอง ลองอีกครั้ง';
  }

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get settingsShare => 'แชร์สื่อของฉัน';

  @override
  String get settingsShareBody =>
      'อุปกรณ์เครื่องอื่นของคุณจะเห็นสิ่งที่เล่นที่นี่และควบคุมได้';

  @override
  String get settingsShowRemote => 'แสดงสื่อจากอุปกรณ์เครื่องอื่น';

  @override
  String get settingsShowRemoteBody =>
      'สิ่งที่เล่นบนอุปกรณ์เครื่องอื่นของคุณ พร้อมตัวควบคุมและเล่นต่อที่นี่';

  @override
  String get summaryShowsAndShares => 'แสดงและแชร์สิ่งที่เล่น';

  @override
  String get summaryShows => 'แสดงสิ่งที่อุปกรณ์ของคุณเล่น';

  @override
  String get summaryShares => 'แชร์สิ่งที่เล่นที่นี่';

  @override
  String get summaryOff => 'ปิด';

  @override
  String healthUnsupported(String name) {
    return 'ต้องอัปเดต Ferret บน $name';
  }

  @override
  String get healthShowsTheirs => 'แชร์สิ่งที่กำลังเล่น';

  @override
  String get healthNothingPlaying => 'ตอนนี้ไม่มีอะไรเล่นอยู่';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': ' Mac เครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'ios': ' iPhone เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return '$name เห็นสิ่งที่เล่นบน$_temp0';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': ' Mac เครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'ios': ' iPhone เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'แชร์สิ่งที่กำลังเล่น $name เห็นสิ่งที่เล่นบน$_temp0';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': ' Mac เครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'ios': ' iPhone เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'Ferret มองไม่เห็นสิ่งที่เล่นบน$_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': ' Mac เครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'ios': ' iPhone เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ปิดอยู่บน$_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': ' Mac เครื่องนี้',
        'android': 'โทรศัพท์เครื่องนี้',
        'ios': ' iPhone เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ไม่ได้แชร์จาก$_temp0';
  }

  @override
  String get healthShowHelp =>
      'การตั้งค่า → ทำต่อและสื่อ → แสดงสื่อจากอุปกรณ์เครื่องอื่น';

  @override
  String get healthShareHelp => 'การตั้งค่า → ทำต่อและสื่อ → แชร์สื่อของฉัน';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'Ferret ต้องมีการเข้าถึงการแจ้งเตือนเพื่อดูสิ่งที่เล่นบน$_temp0 โดยอ่านเฉพาะตัวควบคุมสื่อเท่านั้น';
  }

  @override
  String get accessMacos =>
      'macOS จะถามหนึ่งครั้งเพื่อให้ Ferret ควบคุม Music และ Spotify';

  @override
  String get accessDenied =>
      'Ferret ยังควบคุม Music หรือ Spotify ไม่ได้ อนุญาตในการตั้งค่าระบบ ความเป็นส่วนตัวและความปลอดภัย ระบบอัตโนมัติ';

  @override
  String get accessAllow => 'อนุญาตการเข้าถึง';

  @override
  String get accessOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get accessCheckAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String get limitMacos =>
      'บน Mac Ferret เห็น Music และ Spotify macOS ไม่อนุญาตให้แอปเห็นเครื่องเล่นอื่น';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0 ไม่อนุญาตให้แอปเห็นสิ่งที่แอปอื่นเล่น คุณยังดูและควบคุมสื่อบนอุปกรณ์เครื่องอื่นได้';
  }

  @override
  String get limitWindows =>
      'Ferret เห็นเครื่องเล่นที่แสดงในตัวควบคุมสื่อของ Windows ระดับเสียงจะอยู่บนพีซีเครื่องนี้';

  @override
  String get limitLinux =>
      'Ferret เห็นเครื่องเล่นที่รองรับ MPRIS ซึ่งเครื่องเล่นบน Linux ส่วนใหญ่รองรับ';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get nowPlayingShort => 'กำลังเล่น';

  @override
  String controlMediaOn(String device) {
    return 'ควบคุมสิ่งที่เล่นบน $device';
  }
}
