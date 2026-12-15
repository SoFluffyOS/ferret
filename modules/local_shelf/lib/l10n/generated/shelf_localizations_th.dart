// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class ShelfLocalizationsTh extends ShelfLocalizations {
  ShelfLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'ที่พักไฟล์';

  @override
  String get barEmpty => 'วางที่นี่เพื่อเก็บไว้ใช้ทีหลัง';

  @override
  String get barDropOver => 'วางเพื่อเก็บไว้';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ ซ่อนอยู่',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'เปิดรายการ';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลากทั้ง $count รายการออก',
      one: 'ลากออก',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทั้งหมด $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'ล้าง';

  @override
  String get clearTooltip => 'นำทุกอย่างออกจากที่พักไฟล์';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ล้าง $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำทั้ง $count รายการออกจากที่พักไฟล์ ไฟล์ยังอยู่ที่เดิม',
      one: 'นำออกจากที่พักไฟล์ ไฟล์ยังอยู่ที่เดิม',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get remove => 'นำออก';

  @override
  String removeTooltip(String name) {
    return 'นำ $name ออกจากที่พักไฟล์';
  }

  @override
  String get quickLook => 'Quick Look';

  @override
  String get showInFinder => 'แสดงใน Finder';

  @override
  String get copy => 'คัดลอก';

  @override
  String get missing => 'ถูกย้ายหรือลบแล้ว';

  @override
  String get kindFile => 'ไฟล์';

  @override
  String get kindFolder => 'โฟลเดอร์';

  @override
  String get kindImage => 'รูปภาพ';

  @override
  String get kindText => 'ข้อความ';

  @override
  String get kindLink => 'ลิงก์';

  @override
  String get copiedHere => 'คัดลอกแล้ว';

  @override
  String get droppedHere => 'วางแล้ว';

  @override
  String fromDevice(String name) {
    return 'จาก $name';
  }

  @override
  String get hiddenItem => 'ซ่อนอยู่';

  @override
  String get empty => 'ยังไม่มีอะไรในที่พักไฟล์';

  @override
  String get emptyNote =>
      'วางไฟล์ รูปภาพ ข้อความ หรือลิงก์ลงในกล่องด้านล่าง ทั้งหมดจะอยู่บนคอมพิวเตอร์เครื่องนี้เท่านั้น';

  @override
  String get hiddenNote =>
      'ซ่อนอยู่ขณะที่ปิดตัวอย่างส่วนตัวบนคอมพิวเตอร์เครื่องนี้';

  @override
  String get dragNote =>
      'ลากอะไรก็ได้ออกไปยังแอปอื่น หรือไปที่อุปกรณ์เพื่อส่ง กดสเปซบาร์เพื่อดูตัวอย่าง';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกแล้ว $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'เก็บสำเนา';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'สิ่งที่คุณคัดลอกที่นี่หรือบนอุปกรณ์เครื่องอื่นจะอยู่ในที่พักไฟล์ด้วย จนกว่าจะปิด Ferret ส่วนรหัสผ่านจะไม่ถูกเก็บ',
        'day': 'สิ่งที่คุณคัดลอกที่นี่หรือบนอุปกรณ์เครื่องอื่นจะอยู่ในที่พักไฟล์ด้วยเป็นเวลา 1 วัน ส่วนรหัสผ่านจะไม่ถูกเก็บ',
        'other': 'สิ่งที่คุณคัดลอกที่นี่หรือบนอุปกรณ์เครื่องอื่นจะอยู่ในที่พักไฟล์ด้วยเป็นเวลา 7 วัน ส่วนรหัสผ่านจะไม่ถูกเก็บ',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'เฉพาะสิ่งที่คุณวางเท่านั้นที่จะอยู่ที่นี่ Ferret จะไม่คอยดูคลิปบอร์ดของคุณเพื่อใส่ในที่พักไฟล์';

  @override
  String get copiesFor => 'เก็บไว้';

  @override
  String get copiesForTooltip =>
      'ระยะเวลาที่สำเนาอยู่ในที่พักไฟล์ สิ่งที่คุณวางจะอยู่จนกว่าคุณจะนำออก';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'จนกว่าจะปิด',
        'day': '1 วัน',
        'other': '7 วัน',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'จนกว่าจะปิด Ferret',
        'day': '1 วัน',
        'other': '7 วัน',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'เก็บสำเนา';

  @override
  String get summaryDropped => 'เฉพาะสิ่งที่คุณวาง';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get reachTitle => 'ขณะที่คุณลาก';

  @override
  String get springOpen => 'เปิดเมื่อชี้ค้าง';

  @override
  String get springOpenBody =>
      'ลากค้างไว้บนไอคอนแถบเมนู แล้ว Ferret จะเปิดพร้อมที่พักไฟล์ หลังจากหน่วงเวลาตามที่ Mac ของคุณตั้งไว้';

  @override
  String get boxOnDrag => 'กล่องขณะลาก';

  @override
  String get boxOnDragBody =>
      'ที่พักไฟล์เล็กๆ จะเลื่อนออกมาที่ขอบหน้าจอขณะที่คุณลากไฟล์หรือรูปภาพ กด fn ค้างไว้เพื่อข้ามหนึ่งครั้ง';

  @override
  String get boxShows => 'แสดง';

  @override
  String get boxShowsTooltip =>
      'เวลาที่กล่องเลื่อนออกมา: เมื่อตัวที่ลากเข้าใกล้ขอบหน้าจอ หรือทันทีที่เริ่มลาก';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'ที่ขอบ',
        'other': 'ทันที',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'เมื่อฉันลากไปที่ขอบ',
        'other': 'ทันทีที่ฉันลาก',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'เขย่าเพื่อแสดง';

  @override
  String get shakeBody => 'เขย่าตัวชี้ขณะลาก แล้วที่พักไฟล์จะปรากฏขึ้นข้างๆ';

  @override
  String get sensitivity => 'ความไว';

  @override
  String get sensitivityTooltip =>
      'ต้องเขย่าแรงแค่ไหน ค่าสูงต้องเขย่าน้อยที่สุด';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'ต่ำ',
        'normal': 'ปกติ',
        'other': 'สูง',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'กด ⇧ ค้างแทน';

  @override
  String get shiftSummonsBody =>
      'กด ⇧ ค้างไว้ขณะลากเพื่อเรียกที่พักไฟล์โดยไม่ต้องเขย่า';

  @override
  String get ignoredTitle => 'ไม่สนใจการลากจาก';

  @override
  String get ignoredNone => 'ไม่มีแอป การลากจากทุกแอปเรียกที่พักไฟล์ได้';

  @override
  String get ignoredAdd => 'เพิ่มแอป';

  @override
  String get ignoredAddTooltip =>
      'เลือกแอปที่เปิดอยู่ ซึ่งการลากจากแอปนั้นจะไม่เรียกที่พักไฟล์';

  @override
  String ignoredRemove(String app) {
    return 'เลิกไม่สนใจ $app';
  }

  @override
  String get iconDropTitle => 'การวางบนไอคอน';

  @override
  String get iconDropTooltip =>
      'สิ่งที่เกิดขึ้นเมื่อคุณปล่อยบนไอคอนแถบเมนูโดยไม่รอให้เปิด';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'เครื่องล่าสุด',
        'shelf': 'ที่พักไฟล์',
        'other': 'ถามก่อน',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'ส่งไปยังเครื่องล่าสุดของฉัน',
        'shelf': 'ใส่ในที่พักไฟล์',
        'other': 'ถามทุกครั้ง',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'ไฟล์จะไปยังอุปกรณ์เครื่องเดียวที่เชื่อมต่ออยู่ หรือเครื่องที่คุณใช้ล่าสุด และมีเวลา 3 วินาทีให้เลิกทำ ส่วนข้อความและลิงก์จะอยู่ในที่พักไฟล์',
        'shelf': 'ทุกอย่างที่คุณวางจะอยู่บน Mac เครื่องนี้ในที่พักไฟล์',
        'other': 'Ferret จะเปิดทันทีที่ตัวที่ลากถึงไอคอน เพื่อให้คุณเลือกอุปกรณ์หรือที่พักไฟล์',
      },
    );
    return '$_temp0';
  }
}
