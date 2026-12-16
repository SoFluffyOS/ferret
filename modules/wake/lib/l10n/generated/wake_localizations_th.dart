// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class WakeLocalizationsTh extends WakeLocalizations {
  WakeLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'ปลุก';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get wakingButton => 'กำลังปลุก…';

  @override
  String waking(String name) {
    return 'กำลังปลุก $name… (นานถึง 1 นาที)';
  }

  @override
  String get didntWake => 'ปลุกไม่ขึ้น';

  @override
  String get couldntSend => 'ส่งสัญญาณปลุกไม่ได้';

  @override
  String get howToTurnOn => 'วิธีเปิด Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'วิธีเปิด';

  @override
  String get healthReady => 'ปลุกจากสลีปได้';

  @override
  String get healthWiredUnknown => 'ลองปลุกผ่านสายเคเบิลได้';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN ปิดอยู่บน $name';
  }

  @override
  String get healthWifiOnly => 'ใช้ Wi-Fi เท่านั้น อาจปลุกไม่ขึ้น';

  @override
  String healthHelp(String name) {
    return 'บน $name: Ferret → การตั้งค่า → ควบคุม → Wake-on-LAN จะบอกว่าต้องเปิดอะไร';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN ปลุกคอมพิวเตอร์ที่สลีปอยู่เมื่ออุปกรณ์เครื่องอื่นส่ง “แพ็กเก็ตมายากล” มาทางเครือข่าย Ferret จะส่งให้เมื่อคุณแตะปลุก คอมพิวเตอร์ต้องอนุญาตก่อนหนึ่งครั้ง';

  @override
  String helpToldTitle(String name) {
    return 'สิ่งที่ $name บอก Ferret';
  }

  @override
  String get helpThisComputer => 'คอมพิวเตอร์เครื่องนี้';

  @override
  String get cardWiredOn => 'สายเคเบิล · Wake-on-LAN เปิดอยู่';

  @override
  String get cardWiredOff => 'สายเคเบิล · Wake-on-LAN ปิดอยู่';

  @override
  String get cardWiredUnknown =>
      'สายเคเบิล · ไม่ทราบว่า Wake-on-LAN เปิดอยู่หรือไม่';

  @override
  String get cardWifi =>
      'Wi-Fi · มีคอมพิวเตอร์ไม่กี่เครื่องที่ปลุกผ่าน Wi-Fi ได้';

  @override
  String get cardNone =>
      'ยังไม่มีการ์ดเครือข่ายสำหรับปลุก เปิด Ferret บนเครื่องนั้นหนึ่งครั้ง';

  @override
  String get helpBestTitle => 'สิ่งที่ใช้ได้ผล';

  @override
  String get helpBest =>
      'สายเคเบิลต่อกับเราเตอร์ เครื่องที่สลีปอยู่ ไม่ใช่ปิดเครื่อง และมีอุปกรณ์อีกเครื่องของคุณอยู่ในเครือข่ายเดียวกัน คอมพิวเตอร์ส่วนใหญ่ปลุกผ่าน Wi-Fi ไม่ได้เลย สายเคเบิลทำให้ใช้งานได้แน่นอน';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'การตั้งค่าระบบ → แบตเตอรี่ → ตัวเลือก → ปลุกเพื่อเข้าถึงเครือข่าย (บน Mac เดสก์ท็อป: การตั้งค่าระบบ → พลังงาน) Mac ที่ใช้ Wi-Fi จะปลุกได้ผ่าน Bonjour Sleep Proxy เท่านั้น เช่น Apple TV หรือ HomePod ในเครือข่ายเดียวกัน';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. ตัวจัดการอุปกรณ์ → อะแดปเตอร์เครือข่าย → การ์ด Ethernet ของคุณ → คุณสมบัติ\n2. การจัดการพลังงาน: เปิด “อนุญาตให้อุปกรณ์นี้ปลุกคอมพิวเตอร์” และ “อนุญาตเฉพาะแพ็กเก็ตมายากลให้ปลุกคอมพิวเตอร์”\n3. ขั้นสูง: ตั้ง “Wake on Magic Packet” เป็น Enabled\n4. หากต้องการปลุกจากการปิดเครื่อง ให้ปิดการเริ่มต้นระบบแบบเร็ว: แผงควบคุม → ตัวเลือกด้านพลังงาน → เลือกการทำงานของปุ่มเปิด/ปิดเครื่อง';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'เปิดสำหรับการ์ด: sudo ethtool -s enp3s0 wol g (ใช้ชื่อการ์ดของคุณจาก “ip link”)\nคงไว้หลังรีสตาร์ท: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic';

  @override
  String get helpFirmwareTitle => 'BIOS หรือ UEFI (พีซี Windows และ Linux)';

  @override
  String get helpFirmware =>
      'กด F2, Del หรือ F12 ขณะที่พีซีเริ่มทำงาน เปิด “Wake on LAN”, “Power On by PCI-E” หรือการตั้งค่าที่คล้ายกัน และปิด “ErP” หรือ “Deep Sleep” ซึ่งตัดไฟไปยังการ์ดเครือข่าย';

  @override
  String get helpIphoneTitle => 'จาก iPhone';

  @override
  String get helpIphone =>
      'iOS ไม่อนุญาตให้แอปบรอดแคสต์บนเครือข่าย iPhone จึงส่งแพ็กเก็ตมายากลเองไม่ได้ Ferret จะขอให้อุปกรณ์เครื่องอื่นของคุณที่เปิดอยู่ เช่น Mac พีซี หรือ ferret-cli บนเซิร์ฟเวอร์ที่บ้าน ส่งให้แทน';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'ให้อุปกรณ์ของฉันปลุก$_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'บอกที่อยู่การ์ดเครือข่าย (MAC) ของ$_temp0แก่อุปกรณ์ที่จับคู่ของคุณเท่านั้น เพื่อให้ปลุกได้';
  }

  @override
  String get settingsRelay => 'ปลุกคอมพิวเตอร์ให้โทรศัพท์ของฉัน';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': ' Mac เครื่องนี้',
        'windows': 'พีซีเครื่องนี้',
        'other': 'คอมพิวเตอร์เครื่องนี้',
      },
    );
    return 'เมื่อโทรศัพท์เครื่องใดเครื่องหนึ่งของคุณขอ$_temp0จะส่งสัญญาณปลุกไปยังคอมพิวเตอร์เครื่องอื่นของคุณในเครือข่ายนี้';
  }

  @override
  String get settingsReady => 'พร้อม';

  @override
  String get settingsNotReady => 'ปิด';

  @override
  String get settingsWifiOnly => 'ใช้ Wi-Fi เท่านั้น';
}
