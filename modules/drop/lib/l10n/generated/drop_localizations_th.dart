// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class DropLocalizationsTh extends DropLocalizations {
  DropLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get title => 'ไฟล์';

  @override
  String get cardEmpty => 'วางไฟล์ที่นี่เพื่อส่งไปยังอุปกรณ์ของคุณ';

  @override
  String get cardEmptyPhone => 'ส่งรูปภาพและไฟล์ไปยังอุปกรณ์เครื่องอื่นของคุณ';

  @override
  String get otherApps => 'ให้โทรศัพท์เครื่องอื่นส่งไฟล์ถึงคุณ';

  @override
  String get sendFiles => 'ส่งไฟล์';

  @override
  String activityFrom(String what, String device) {
    return '$what จาก $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what ถึง $device';
  }

  @override
  String get activityText => 'ข้อความ';

  @override
  String activitySavedTo(String folder) {
    return 'บันทึกไว้ใน $folder';
  }

  @override
  String get activitySaved => 'บันทึกแล้ว';

  @override
  String get activitySent => 'ส่งแล้ว';

  @override
  String activityProgress(String done, String total) {
    return '$done จาก $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done จาก $total · เหลืออีก $eta';
  }

  @override
  String get activityWaiting => 'กำลังรอคำตอบ…';

  @override
  String activityOffer(String device) {
    return '$device ต้องการส่ง';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'แสดงใน Finder';

  @override
  String get guestTitle => 'รับไฟล์ผ่าน Quick Share หรือ LocalSend';

  @override
  String get guestTitleLocalSend => 'รับไฟล์ผ่าน LocalSend';

  @override
  String get guestBody =>
      'คนที่ยังไม่ได้จับคู่ส่งไฟล์มาที่นี่ได้หนึ่งไฟล์ผ่าน Quick Share, LocalSend หรือ Ferret และจะไม่เห็นอย่างอื่นที่นี่ ปิดหลังจาก 10 นาทีหรือเมื่อไฟล์มาถึง';

  @override
  String get guestBodyLocalSend =>
      'คนที่ยังไม่ได้จับคู่ส่งไฟล์มาที่นี่ได้หนึ่งไฟล์ผ่าน LocalSend หรือ Ferret และจะไม่เห็นอย่างอื่นที่นี่ ปิดหลังจาก 10 นาทีหรือเมื่อไฟล์มาถึง';

  @override
  String get guestBodyFerret =>
      'คนที่ยังไม่ได้จับคู่ส่งไฟล์มาที่นี่ได้หนึ่งไฟล์ผ่าน Ferret และจะไม่เห็นอย่างอื่นที่นี่ ปิดหลังจาก 10 นาทีหรือเมื่อไฟล์มาถึง';

  @override
  String get guestBodyQuickShare =>
      'คนที่ยังไม่ได้จับคู่ส่งไฟล์มาที่นี่ได้หนึ่งไฟล์ผ่าน Quick Share หรือ Ferret และจะไม่เห็นอย่างอื่นที่นี่ ปิดหลังจาก 10 นาทีหรือเมื่อไฟล์มาถึง';

  @override
  String get guestTitleQuickShare => 'รับไฟล์ผ่าน Quick Share';

  @override
  String get guestTitleFerret => 'รับไฟล์ผ่าน Ferret';

  @override
  String get guestAction => 'อนุญาตครั้งเดียว';

  @override
  String get guestWaiting =>
      'เปิดรับ 1 ไฟล์จากแขก บนอุปกรณ์ของเขา ให้เลือกชื่อด้านล่าง และคุณต้องตอบรับก่อน ปิดเองเมื่อไฟล์มาถึง';

  @override
  String get guestUnseen =>
      'เขาไม่เห็นเครื่องของคุณใช่ไหม Wi-Fi ของโรงแรมและ Wi-Fi สำหรับแขกมักแยกอุปกรณ์ออกจากกัน ลองใช้ฮอตสปอตของโทรศัพท์';

  @override
  String get clearFinished => 'ล้างที่เสร็จแล้ว';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'ข้อความ';

  @override
  String statusWaitingOutgoing(String device) {
    return 'กำลังรอ $device ตอบรับ…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device ต้องการส่งสิ่งนี้';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'ถึง $device · $done จาก $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'จาก $device · $done จาก $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/วินาที';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/วินาที · เหลืออีก $eta';
  }

  @override
  String get statusVerifying => 'กำลังตรวจสอบไฟล์…';

  @override
  String statusSent(String device) {
    return 'ส่งถึง $device แล้ว ✓';
  }

  @override
  String statusReceived(String device) {
    return 'บันทึกแล้ว ✓ · จาก $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'จาก $device';
  }

  @override
  String get statusCancelled => 'ยกเลิกแล้ว';

  @override
  String get statusDeclined => 'ปฏิเสธแล้ว';

  @override
  String failureDeclined(String device) {
    return '$device ปฏิเสธ';
  }

  @override
  String failureTimedOut(String device) {
    return '$device ไม่ตอบภายในเวลาที่กำหนด';
  }

  @override
  String failureDisconnected(String device) {
    return '$device ออฟไลน์ จะทำต่อเมื่อ $device กลับมา';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device ออฟไลน์ จะส่งต่อเมื่อ $device กลับมา';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'หยุดชั่วคราวที่ $done จาก $total จะทำต่อเมื่อ $device กลับมา';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'กำลังรอ $device จะส่งทันทีที่ $device กลับมา';
  }

  @override
  String noticePaused(String device) {
    return 'หยุดชั่วคราวกับ $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device ไม่ได้เชื่อมต่ออยู่ บน $device: เปิด Ferret แล้วลองอีกครั้งที่นี่';
  }

  @override
  String failureUnsupported(String device) {
    return '$device ต้องใช้ Ferret เวอร์ชันใหม่กว่าจึงจะรับไฟล์ได้';
  }

  @override
  String get failureStorage =>
      'บันทึกไฟล์ไม่ได้ ตรวจสอบพื้นที่ว่างและโฟลเดอร์สำหรับรับไฟล์';

  @override
  String failureStorageSending(String device) {
    return '$device บันทึกไฟล์ไม่ได้ พื้นที่อาจเต็ม';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'พื้นที่ไม่พอสำหรับ $name: ต้องการ $needed เหลือ $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device พื้นที่เต็ม: ต้องการ $needed เหลือ $free';
  }

  @override
  String get actionStorageSettings => 'เปิดการตั้งค่า';

  @override
  String get failureChecksum => 'ไฟล์มาถึงโดยเสียหาย';

  @override
  String get failureSourceChanged => 'ไฟล์ถูกเปลี่ยนหรือย้ายระหว่างการส่ง';

  @override
  String failureCancelledByPeer(String device) {
    return '$device ยกเลิก';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device ไม่พบการส่งนี้แล้ว ส่งอีกครั้ง';
  }

  @override
  String failureProtocol(String device) {
    return 'เกิดข้อผิดพลาดกับ $device';
  }

  @override
  String get actionOpen => 'เปิด';

  @override
  String get actionReveal => 'แสดงในโฟลเดอร์';

  @override
  String get actionRetry => 'ลองอีกครั้ง';

  @override
  String get actionResume => 'ทำต่อ';

  @override
  String get actionCancel => 'ยกเลิก';

  @override
  String get actionAccept => 'ยอมรับ';

  @override
  String get actionDecline => 'ปฏิเสธ';

  @override
  String get actionCopy => 'คัดลอก';

  @override
  String get actionDismiss => 'ปิด';

  @override
  String noticeSending(String device) {
    return 'กำลังส่งถึง $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'กำลังรับจาก $device';
  }

  @override
  String noticeSent(String device) {
    return 'ส่งถึง $device แล้ว';
  }

  @override
  String noticeText(String device) {
    return 'ข้อความจาก $device';
  }

  @override
  String noticeFailed(String device) {
    return 'การส่งกับ $device หยุดลง';
  }

  @override
  String noticeOffer(String device) {
    return '$device ต้องการส่งบางอย่างให้คุณ';
  }

  @override
  String get noticeNoDevice => 'ไม่มีอุปกรณ์ที่จะส่งถึง';

  @override
  String get noticeNoDeviceBody =>
      'เปิด Ferret บนอุปกรณ์เครื่องใดเครื่องหนึ่งของคุณ แล้วลองอีกครั้ง';

  @override
  String get noticeNothing => 'ไม่มีอะไรให้ส่ง';

  @override
  String get noticeNothingBody =>
      'ยังส่งโฟลเดอร์ไม่ได้ ให้เลือกไฟล์ที่อยู่ข้างในแทน';

  @override
  String get pickerTitle => 'ส่งไปยังอุปกรณ์ใด';

  @override
  String get settingsReceiveFolder => 'โฟลเดอร์สำหรับรับไฟล์';

  @override
  String get settingsChange => 'เปลี่ยน…';

  @override
  String get settingsUseDefault => 'ใช้ค่าเริ่มต้น';

  @override
  String get settingsFolderName => 'ชื่อโฟลเดอร์ในดาวน์โหลด';

  @override
  String get settingsSave => 'บันทึก';

  @override
  String get settingsAutoAccept => 'ยอมรับจากอุปกรณ์ของฉัน';

  @override
  String get settingsAutoAcceptBody =>
      'ไฟล์จากอุปกรณ์ที่จับคู่ของคุณจะไปอยู่ในโฟลเดอร์สำหรับรับไฟล์ทันที ปิดตัวเลือกนี้เพื่อให้อนุมัติทีละไฟล์';

  @override
  String failurePinRequired(String device) {
    return '$device ขอ PIN ถามเจ้าของเครื่องแล้วป้อน PIN';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'ป้อน PIN ของ $device ผิดหลายครั้งเกินไป รอสักครู่แล้วลองอีกครั้ง';
  }

  @override
  String failureBusy(String device) {
    return '$device กำลังรับส่งไฟล์อื่นอยู่ ลองอีกครั้งเมื่อเสร็จ';
  }

  @override
  String failureUnreachable(String device) {
    return 'เชื่อมต่อ $device ไม่ได้ บน $device: เปิด LocalSend ค้างไว้ และใช้ Wi-Fi เดียวกัน';
  }

  @override
  String failureUntrusted(String device) {
    return '$device ไม่ใช่อุปกรณ์ที่ระบุไว้ ไม่มีอะไรถูกส่ง';
  }

  @override
  String get actionEnterPin => 'ป้อน PIN';

  @override
  String pinTitle(String device) {
    return 'PIN สำหรับ $device';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'ส่ง';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'ลายนิ้วมือ $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
    );
    return '$names และอีก $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device ไม่ได้จับคู่กับ Ferret ยอมรับเฉพาะเมื่อคุณรอรับอยู่';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'กำลังค้นหาอุปกรณ์ LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'ไม่พบอุปกรณ์ LocalSend บนอุปกรณ์เครื่องอื่น: เปิด LocalSend และใช้ Wi-Fi เดียวกัน';

  @override
  String get pickerNoDevices => 'ไม่มีอุปกรณ์ของคุณเชื่อมต่ออยู่';

  @override
  String get pickerSearchAgain => 'ค้นหาอีกครั้ง';

  @override
  String get pickerLinkTitle => 'ส่งลิงก์ไปยังอุปกรณ์ใด';

  @override
  String get pickerOpenTitle => 'หรือเปิดที่เครื่องนั้น';

  @override
  String pickerOpenOn(String device) {
    return 'เปิดบน $device';
  }

  @override
  String noticeGone(String device) {
    return 'ไม่พบ $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'บน $device: เปิด LocalSend แล้วส่งอีกครั้ง';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff => 'ให้อุปกรณ์ที่มีแอป LocalSend ส่งมาที่นี่';

  @override
  String get receiveStarting => 'กำลังเปิด…';

  @override
  String receiveTimed(String alias, String time) {
    return 'มองเห็นได้ในชื่อ $alias · เหลืออีก $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'มองเห็นได้ในชื่อ $alias · เปิดค้างไว้';
  }

  @override
  String get receiveCannotListen =>
      'เริ่มไม่ได้ ไฟร์วอลล์หรือแอปอื่นอาจกำลังบล็อกอยู่';

  @override
  String get receiveNoIdentity => 'เตรียมอุปกรณ์นี้สำหรับ LocalSend ไม่ได้';

  @override
  String get receiveTurnOn => 'อนุญาต 10 นาที';

  @override
  String get receiveTryAgain => 'ลองอีกครั้ง';

  @override
  String get receiveStop => 'หยุด';

  @override
  String get settingsLocalSend => 'ทำงานร่วมกับ LocalSend';

  @override
  String get settingsLocalSendBody =>
      'ส่งไฟล์ไปยังอุปกรณ์ที่ใช้แอป LocalSend และรับจากอุปกรณ์เหล่านั้นเมื่อคุณเปิดไว้ ทุกไฟล์จาก LocalSend จะถามก่อน';

  @override
  String get settingsReceiveAlways => 'รับจาก LocalSend เสมอ';

  @override
  String get settingsReceiveAlwaysBody =>
      'ทำให้อุปกรณ์นี้ยังมองเห็นได้สำหรับอุปกรณ์ LocalSend ในเครือข่ายของคุณ แม้หลังรีสตาร์ท หากปิด จะมองเห็นได้ 10 นาทีเมื่อคุณสั่ง';

  @override
  String failureConnectionLost(String device) {
    return 'การเชื่อมต่อกับ $device หลุด บน $device: ส่งอีกครั้ง';
  }

  @override
  String failureQuickShare(String device) {
    return 'เกิดข้อผิดพลาดกับ $device บน $device: ส่งอีกครั้ง';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin ต้องตรงกับที่แสดงบน $device';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'รหัส $code ต้องตรงกับรหัสบน $device';
  }

  @override
  String noticeCode(String code) {
    return 'รหัส $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'ตรวจสอบว่า $device แสดงรหัส $code';
  }

  @override
  String get pickerGuest => 'Ferret ยังไม่ได้จับคู่';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff => 'ให้โทรศัพท์ Android ที่ไม่มี Ferret ส่งมาที่นี่';

  @override
  String get quickShareFinishing => 'ไม่ปรากฏให้เห็นแล้ว กำลังส่งให้เสร็จ…';

  @override
  String get quickShareCannotAdvertise =>
      'ทำให้มองเห็นไม่ได้ ไฟร์วอลล์หรือ VPN อาจกำลังบล็อกอยู่';

  @override
  String get quickShareTurnOn => 'แสดง 10 นาที';

  @override
  String get settingsQuickShare => 'ทำงานร่วมกับ Quick Share';

  @override
  String get settingsQuickShareBody =>
      'โทรศัพท์ Android ส่งไฟล์มายังอุปกรณ์นี้ด้วย Quick Share ได้ขณะที่คุณทำให้มองเห็นได้ ทุกไฟล์จะถามก่อน';

  @override
  String get healthOk => 'ยังไม่ได้ส่งอะไร';

  @override
  String healthArrive(String folder) {
    return 'ไปอยู่ใน $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name ได้รับสิ่งที่คุณส่งล่าสุดแล้ว';
  }

  @override
  String healthLastReceived(String name) {
    return 'สิ่งที่ $name ส่งล่าสุดมาถึงแล้ว';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name ปฏิเสธสิ่งที่คุณส่งล่าสุด';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'คุณปฏิเสธสิ่งที่ $name ส่งล่าสุด';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name ยกเลิกการส่งล่าสุด';
  }

  @override
  String get healthCancelledHere => 'คุณยกเลิกการส่งล่าสุด';

  @override
  String healthNoAnswerThere(String name) {
    return '$name ไม่ตอบเมื่อคุณส่งครั้งล่าสุด';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'สิ่งที่ $name ส่งล่าสุดไม่ได้รับการยอมรับทันเวลา';
  }

  @override
  String get healthSendAgain => 'ส่งไฟล์อีกครั้งจากเครื่องนี้';

  @override
  String healthSendAgainThere(String name) {
    return 'บน $name: ส่งไฟล์อีกครั้ง';
  }

  @override
  String summaryFolder(String folder) {
    return 'ไปยัง $folder';
  }

  @override
  String get summaryOff => 'ปิด';

  @override
  String get summaryAlwaysReceives => 'รับเสมอ';

  @override
  String get summaryReceivingNow => 'กำลังรับ';

  @override
  String get summaryReceivesOnAsk => 'รับเมื่อคุณอนุญาต';

  @override
  String get summaryCannotReceive => 'รับไม่ได้ในขณะนี้';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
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
  String filesDropHere(String device) {
    return 'วางไฟล์ที่นี่เพื่อส่งไปยัง $device';
  }

  @override
  String filesPickToSend(String device) {
    return 'เลือกรูปภาพและไฟล์ที่จะส่งไปยัง $device';
  }

  @override
  String get filesChoose => 'เลือกไฟล์…';

  @override
  String filesOffline(String device) {
    return '$device ไม่ได้เชื่อมต่ออยู่ ส่งไฟล์ให้เมื่อเชื่อมต่อแล้ว';
  }

  @override
  String get filesRecent => 'ส่งและรับ';

  @override
  String filesNone(String device) {
    return 'ไฟล์ที่คุณส่งไปยัง $device และที่ $device ส่งมาให้คุณจะแสดงที่นี่';
  }

  @override
  String get back => 'ย้อนกลับ';

  @override
  String progressWeak(String progress) {
    return 'สัญญาณอ่อน · $progress';
  }

  @override
  String get actionTryAll => 'ลองทั้งหมดอีกครั้ง';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret บน $device เก่าเกินไปสำหรับโฟลเดอร์ อัปเดต หรือส่งเป็นไฟล์';
  }

  @override
  String get actionSendLoose => 'ส่งเป็นไฟล์';

  @override
  String get filesChooseFolder => 'เลือกโฟลเดอร์…';

  @override
  String get sendFolder => 'ส่งโฟลเดอร์';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ไฟล์',
    );
    return '$done จาก $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้ามลิงก์หรือไฟล์พิเศษ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'ไฟล์ › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': ' iPad เครื่องนี้',
        'other': ' iPhone เครื่องนี้',
      },
    );
    return 'เปิด Ferret ค้างไว้บน$_temp0ขณะที่เขาส่ง';
  }

  @override
  String get heldTitle => 'ส่งสิ่งที่เข้ามาขณะ Ferret ล็อกอยู่ไหม';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีการแชร์ $count รายการกับ Ferret ขณะที่ล็อกอยู่',
      one: 'มีการแชร์ 1 รายการกับ Ferret ขณะที่ล็อกอยู่',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'ส่ง';

  @override
  String get heldDiscard => 'ทิ้ง';
}
