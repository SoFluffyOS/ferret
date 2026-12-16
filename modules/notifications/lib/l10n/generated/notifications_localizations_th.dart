// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class NotificationsLocalizationsTh extends NotificationsLocalizations {
  NotificationsLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'การแจ้งเตือน';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'แสดงการแจ้งเตือนของ$_temp0บนคอมพิวเตอร์ของคุณ ทุกแอปจะส่งมา และคุณปิดเสียงแอปที่ไม่ต้องการได้';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'ดูการแจ้งเตือนของ$_temp0บนคอมพิวเตอร์ของคุณ';
  }

  @override
  String get explainerDetail =>
      'เฉพาะการแจ้งเตือนใหม่ ส่งตรงไปยังคอมพิวเตอร์ของคุณ ไม่ผ่านอินเทอร์เน็ต';

  @override
  String get turnOn => 'เปิด';

  @override
  String get turnOff => 'ปิด';

  @override
  String get accessOn => 'การเข้าถึงการแจ้งเตือนเปิดอยู่';

  @override
  String get accessOff => 'การเข้าถึงการแจ้งเตือนปิดอยู่';

  @override
  String get accessStillOff =>
      'ยังปิดอยู่ เปิด Ferret ในหน้าการเข้าถึงการแจ้งเตือน แล้วกลับมา';

  @override
  String get accessHowTo => 'ในหน้าถัดไป ให้เปิด Ferret แล้วกลับมาที่นี่';

  @override
  String get openAccessSettings => 'เปิดการเข้าถึงการแจ้งเตือน';

  @override
  String get openAccessShort => 'เปิดการตั้งค่า';

  @override
  String get openSettingsFailed =>
      'เปิดการตั้งค่าไม่ได้ ให้เปิดการตั้งค่า → การแจ้งเตือน → การเข้าถึงการแจ้งเตือน ด้วยตัวเอง';

  @override
  String get restrictedTitle => 'Android บล็อกการตั้งค่านี้';

  @override
  String get restrictedBody =>
      'Android บล็อกสำหรับแอปที่ติดตั้งจากภายนอกร้านแอป อนุญาตได้ครั้งเดียว:';

  @override
  String get restrictedStepOne => 'เปิดข้อมูลแอป';

  @override
  String get restrictedStepTwo =>
      'แตะ ⋮ ที่มุมด้านบน แล้วแตะอนุญาตการตั้งค่าที่จำกัด';

  @override
  String get restrictedStepThree =>
      'กลับมาแล้วเปิดการเข้าถึงการแจ้งเตือนอีกครั้ง';

  @override
  String get openAppInfo => 'เปิดข้อมูลแอป';

  @override
  String get skipWhileUsing => 'หยุดชั่วคราวขณะที่ฉันใช้โทรศัพท์';

  @override
  String get skipWhileUsingDetail =>
      'เมื่อหน้าจอเปิดและปลดล็อกอยู่ คุณเห็นการแจ้งเตือนบนโทรศัพท์อยู่แล้ว';

  @override
  String get chooseApps => 'เลือกแอป';

  @override
  String get appsAll => 'ทุกแอป';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุกแอปยกเว้น $count แอป',
      zero: 'ทุกแอป',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แอป',
      zero: 'ยังไม่ได้เลือกแอป',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'ทุกแอป';

  @override
  String get filterAllDetail =>
      'การแจ้งเตือนของทุกแอปจะส่งมายังคอมพิวเตอร์ของคุณ';

  @override
  String get filterAllExcept => 'ทุกแอปยกเว้น…';

  @override
  String get filterAllExceptDetail => 'ปิดเสียงแอปที่แจ้งเตือนบ่อยไม่กี่แอป';

  @override
  String get filterOnly => 'เฉพาะแอปเหล่านี้…';

  @override
  String get filterOnlyDetail => 'เลือกแอปที่คุณต้องการไม่กี่แอป';

  @override
  String get filterBuiltIn =>
      'การแจ้งเตือนของ Ferret เอง ตัวควบคุมเพลง และการแจ้งเตือนแบบเงียบหรือที่ค้างอยู่ จะอยู่บนโทรศัพท์เสมอ';

  @override
  String get appPickerMuteHint => 'ปิดแอปที่คุณไม่ต้องการบนคอมพิวเตอร์';

  @override
  String get appPickerOnlyHint => 'เปิดแอปที่คุณต้องการบนคอมพิวเตอร์';

  @override
  String get appPickerApps => 'แอป เรียงจากล่าสุด';

  @override
  String get selectAll => 'เลือกทั้งหมด';

  @override
  String get selectNone => 'ไม่เลือกเลย';

  @override
  String get appPickerTitle => 'เลือกแอป';

  @override
  String get appPickerSearch => 'ค้นหาแอป';

  @override
  String get appPickerLoading => 'กำลังรับรายการแอป…';

  @override
  String get appPickerEmpty => 'ไม่มีแอปที่ตรงกัน';

  @override
  String appPickerFailed(String device) {
    return 'รับรายการแอปจาก $device ไม่ได้ ตรวจสอบว่าเชื่อมต่ออยู่';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'บันทึกการเปลี่ยนแปลงนั้นบน $device ไม่ได้';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get noPhone =>
      'เชื่อมต่อโทรศัพท์ Android ของคุณเพื่อดูการแจ้งเตือนที่นี่';

  @override
  String phoneMirroring(String apps) {
    return 'เปิด · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'ปิดอยู่บน $device';
  }

  @override
  String get phoneAccessOff => 'Android ปิดการเข้าถึงของ Ferret';

  @override
  String get phoneChecking => 'กำลังตรวจสอบ…';

  @override
  String phoneUnreachable(String device) {
    return '$device ไม่ตอบสนอง';
  }

  @override
  String get homeEmpty =>
      'ยังไม่มีการแจ้งเตือน การแจ้งเตือนใหม่จากโทรศัพท์ของคุณจะแสดงที่นี่';

  @override
  String homeEmptyFrom(String device) {
    return 'ยังไม่มีการแจ้งเตือน การแจ้งเตือนใหม่จาก $device จะแสดงที่นี่';
  }

  @override
  String get clearAll => 'ล้างทั้งหมด';

  @override
  String get reply => 'ตอบกลับ';

  @override
  String get dismiss => 'ปิด';

  @override
  String get offline => 'ออฟไลน์';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การแจ้งเตือนขณะที่ไม่อยู่',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การแจ้งเตือนขณะที่ไม่อยู่',
    );
    return '$_temp0 จาก $apps';
  }

  @override
  String get replyFailedTitle => 'ไม่ได้ส่งคำตอบ';

  @override
  String replyFailedBody(String device) {
    return '$device ออฟไลน์ หรือการแจ้งเตือนหายไปแล้ว ให้ตอบบน $device';
  }

  @override
  String get setUp => 'ตั้งค่า';

  @override
  String get fix => 'แก้ไข';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'การเข้าถึงการแจ้งเตือนปิดอยู่บน$_temp0 คอมพิวเตอร์ของคุณจึงไม่ได้รับการแจ้งเตือน';
  }

  @override
  String homeTurnOn(String device) {
    return 'เปิดการแจ้งเตือนบน $device เพื่อดูการแจ้งเตือนของเครื่องนั้นที่นี่';
  }

  @override
  String homeOffline(String device) {
    return '$device ออฟไลน์ การแจ้งเตือนจะแสดงที่นี่เมื่อเครื่องกลับมา';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android ปิดการเข้าถึงของ Ferret บน $device บน $device: เปิด Ferret แล้วแตะแก้ไข';
  }

  @override
  String homeUnreachable(String device) {
    return '$device ไม่ตอบสนอง บน $device: เปิด Ferret';
  }

  @override
  String howTitle(String device) {
    return 'เปิดการแจ้งเตือนบน $device';
  }

  @override
  String howBody(String device) {
    return 'บน $device: Ferret → ทำได้มากขึ้น → การแจ้งเตือน Ferret จะขอการเข้าถึงการแจ้งเตือน จากนั้นการแจ้งเตือนของทุกแอปจะแสดงที่นี่';
  }

  @override
  String get how => 'ทำอย่างไร';

  @override
  String get ok => 'เข้าใจแล้ว';

  @override
  String get settingsNeedsAccess => 'ต้องมีสิทธิ์เข้าถึง';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'ต้องมีสิทธิ์เข้าถึงบน $device';
  }

  @override
  String get settingsPerPhone =>
      'ทุกแอปจะส่งมา เว้นแต่คุณเปลี่ยน หากต้องการปิดเสียงแอปหรือหยุดแสดงโทรศัพท์เครื่องหนึ่งที่นี่ ให้เปิดโทรศัพท์เครื่องนั้นจากหน้าแรก';

  @override
  String get permissionShow => 'แสดงการแจ้งเตือนของเครื่องนี้ที่นี่';

  @override
  String get permissionHold => 'พักไว้ขณะที่กำลังใช้งานเครื่อง';

  @override
  String get actionChooseApps => 'เลือกแอปที่จะแจ้งเตือน';

  @override
  String get actionChooseAppsShort => 'เลือกแอป';

  @override
  String get healthHiddenHere => 'ปิดอยู่ที่นี่';

  @override
  String get healthHiddenHelp =>
      'เปิด “แสดงการแจ้งเตือนของเครื่องนี้ที่นี่” ด้านล่าง';

  @override
  String healthAccessHelp(String device) {
    return 'บน $device: เปิด Ferret แล้วแตะแก้ไข';
  }

  @override
  String healthOffThisPhone(String here) {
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
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'บน$_temp0: การตั้งค่า → ไปยังคอมพิวเตอร์ของคุณ → การแจ้งเตือน';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การแจ้งเตือนจาก $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'การแจ้งเตือนใหม่จาก $device';
  }

  @override
  String get hideCodes => 'ซ่อนรหัสผ่านแบบใช้ครั้งเดียว';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'แท็บเล็ตเครื่องนี้',
        'other': 'โทรศัพท์เครื่องนี้',
      },
    );
    return 'รหัสลงชื่อเข้าใช้ รหัสธนาคาร และรหัสการจัดส่งจะอยู่บน$_temp0 คอมพิวเตอร์จะแสดงแอปและ “ซ่อนรหัสแล้ว”';
  }

  @override
  String get codeHidden => 'ซ่อนรหัสแล้ว เปิดดูบนโทรศัพท์';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'อีกจาก $apps และอีก $others แอป',
      zero: 'อีกจาก $apps',
    );
    return '$_temp0 Ferret ทำให้เงียบไว้';
  }

  @override
  String get replyHint => 'คำตอบของคุณ';

  @override
  String get replySent => 'ส่งแล้ว';
}
