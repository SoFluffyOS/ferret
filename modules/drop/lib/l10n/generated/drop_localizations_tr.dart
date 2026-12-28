// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class DropLocalizationsTr extends DropLocalizations {
  DropLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Dosyalar';

  @override
  String get cardEmpty => 'Cihazlarına göndermek için dosyaları buraya bırak.';

  @override
  String get cardEmptyPhone =>
      'Fotoğrafları ve dosyaları diğer cihazlarına gönder.';

  @override
  String get otherApps => 'Diğer telefonlar sana dosya gönderebilsin';

  @override
  String get sendFiles => 'Dosya gönder';

  @override
  String activityFrom(String what, String device) {
    return '$device cihazından $what';
  }

  @override
  String activityTo(String what, String device) {
    return '$device cihazına $what';
  }

  @override
  String get activityText => 'Metin';

  @override
  String activitySavedTo(String folder) {
    return '$folder klasörüne kaydedildi';
  }

  @override
  String get activitySaved => 'Kaydedildi';

  @override
  String get activitySent => 'Gönderildi';

  @override
  String activityProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done / $total · $eta kaldı';
  }

  @override
  String get activityWaiting => 'Yanıt bekleniyor…';

  @override
  String activityOffer(String device) {
    return '$device göndermek istiyor';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Finder’da göster';

  @override
  String get guestTitle => 'Quick Share veya LocalSend ile dosya al';

  @override
  String get guestTitleLocalSend => 'LocalSend ile dosya al';

  @override
  String get guestBody =>
      'Eşlenmemiş biri Quick Share, LocalSend veya Ferret ile buraya bir dosya gönderebilir. Burada başka bir şey göremez. 10 dakika sonra ya da dosya gelince kapanır.';

  @override
  String get guestBodyLocalSend =>
      'Eşlenmemiş biri LocalSend veya Ferret ile buraya bir dosya gönderebilir. Burada başka bir şey göremez. 10 dakika sonra ya da dosya gelince kapanır.';

  @override
  String get guestBodyFerret =>
      'Eşlenmemiş biri Ferret ile buraya bir dosya gönderebilir. Burada başka bir şey göremez. 10 dakika sonra ya da dosya gelince kapanır.';

  @override
  String get guestBodyQuickShare =>
      'Eşlenmemiş biri Quick Share veya Ferret ile buraya bir dosya gönderebilir. Burada başka bir şey göremez. 10 dakika sonra ya da dosya gelince kapanır.';

  @override
  String get guestTitleQuickShare => 'Quick Share ile dosya al';

  @override
  String get guestTitleFerret => 'Ferret ile dosya al';

  @override
  String get guestAction => 'Bir kez izin ver';

  @override
  String get guestWaiting =>
      'Bir misafirden tek dosya için açık. Kendi cihazında aşağıdaki adı seçer ve önce sen evet dersin. Dosya gelince kapanır.';

  @override
  String get guestUnseen =>
      'Onlarda görünmüyor mu? Otel ve misafir Wi-Fi ağları cihazları çoğu zaman birbirinden ayırır. Bir telefonun hotspot’unu dene.';

  @override
  String get clearFinished => 'Bitenleri temizle';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Metin';

  @override
  String statusWaitingOutgoing(String device) {
    return '$device cihazının kabul etmesi bekleniyor…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device bunu göndermek istiyor';
  }

  @override
  String statusSending(String device, String done, String total) {
    return '$device cihazına · $done / $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return '$device cihazından · $done / $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/sn';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/sn · $eta kaldı';
  }

  @override
  String get statusVerifying => 'Dosya denetleniyor…';

  @override
  String statusSent(String device) {
    return '$device cihazına gönderildi ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Kaydedildi ✓ · $device cihazından';
  }

  @override
  String statusTextReceived(String device) {
    return '$device cihazından';
  }

  @override
  String get statusCancelled => 'Vazgeçildi';

  @override
  String get statusDeclined => 'Reddedildi';

  @override
  String failureDeclined(String device) {
    return '$device reddetti.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device zamanında yanıt vermedi.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device çevrimdışı oldu. $device geri gelince devam eder.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device çevrimdışı oldu. $device geri gelince sürer.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return '$done / $total noktasında duraklatıldı. $device geri gelince sürer.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return '$device bekleniyor. $device geri gelir gelmez gider.';
  }

  @override
  String noticePaused(String device) {
    return '$device ile duraklatıldı';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device bağlı değil. $device üzerinde: Ferret’i aç, sonra buradan tekrar dene.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device cihazının dosya alabilmesi için daha yeni bir Ferret gerekiyor.';
  }

  @override
  String get failureStorage =>
      'Dosya kaydedilemedi. Boş alanı ve alma klasörünü kontrol et.';

  @override
  String failureStorageSending(String device) {
    return '$device dosyayı kaydedemedi. Yeri dolmuş olabilir.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return '$name için yeterli yer yok: $needed gerekiyor, $free boş';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device cihazında yer yok: $needed gerekiyor, $free boş';
  }

  @override
  String get actionStorageSettings => 'Ayarlar’ı aç';

  @override
  String get failureChecksum => 'Dosya hasarlı geldi.';

  @override
  String get failureSourceChanged =>
      'Dosya gönderilirken değişti veya taşındı.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device vazgeçti.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device bu aktarımı kaybetti. Tekrar gönder.';
  }

  @override
  String failureProtocol(String device) {
    return '$device ile bir şeyler ters gitti.';
  }

  @override
  String get actionOpen => 'Aç';

  @override
  String get actionReveal => 'Klasörde göster';

  @override
  String get actionRetry => 'Tekrar dene';

  @override
  String get actionResume => 'Sürdür';

  @override
  String get actionCancel => 'Vazgeç';

  @override
  String get actionAccept => 'Kabul et';

  @override
  String get actionDecline => 'Reddet';

  @override
  String get actionCopy => 'Kopyala';

  @override
  String get actionDismiss => 'Kapat';

  @override
  String noticeSending(String device) {
    return '$device cihazına gönderiliyor';
  }

  @override
  String noticeReceiving(String device) {
    return '$device cihazından alınıyor';
  }

  @override
  String noticeSent(String device) {
    return '$device cihazına gönderildi';
  }

  @override
  String noticeText(String device) {
    return '$device cihazından metin';
  }

  @override
  String noticeFailed(String device) {
    return '$device ile aktarım durdu';
  }

  @override
  String noticeOffer(String device) {
    return '$device sana bir şey göndermek istiyor';
  }

  @override
  String get noticeNoDevice => 'Gönderilecek cihaz yok';

  @override
  String get noticeNoDeviceBody =>
      'Cihazlarından birinde Ferret’i aç, sonra tekrar dene.';

  @override
  String get noticeNothing => 'Gönderilecek bir şey yok';

  @override
  String get noticeNothingBody =>
      'Klasörler henüz gönderilemiyor. Bunun yerine içindeki dosyaları seç.';

  @override
  String get pickerTitle => 'Hangi cihaza gönderilsin?';

  @override
  String get settingsReceiveFolder => 'Alma klasörü';

  @override
  String get settingsChange => 'Değiştir…';

  @override
  String get settingsUseDefault => 'Varsayılanı kullan';

  @override
  String get settingsFolderName => 'İndirilenler’deki klasör adı';

  @override
  String get settingsSave => 'Kaydet';

  @override
  String get settingsAutoAccept => 'Cihazlarımdan kabul et';

  @override
  String get settingsAutoAcceptBody =>
      'Eşleştirilmiş cihazlarından gelen dosyalar doğrudan alma klasörüne gider. Her birini onaylamak için bunu kapat.';

  @override
  String failurePinRequired(String device) {
    return '$device PIN istiyor. Sahibinden iste, sonra gir.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return '$device için çok fazla yanlış PIN girildi. Biraz bekle, sonra tekrar dene.';
  }

  @override
  String failureBusy(String device) {
    return '$device başka bir aktarımla meşgul. Bitince tekrar dene.';
  }

  @override
  String failureUnreachable(String device) {
    return '$device cihazına ulaşılamadı. $device üzerinde: LocalSend’i aynı Wi-Fi ağında açık tut.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device, söylediği cihaz değil. Hiçbir şey gönderilmedi.';
  }

  @override
  String get actionEnterPin => 'PIN gir';

  @override
  String pinTitle(String device) {
    return '$device için PIN';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'Gönder';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Parmak izi $fingerprint';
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
      other: '$count tane daha',
    );
    return '$names ve $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device, Ferret ile eşleştirilmemiş. Yalnızca bekliyorsan kabul et.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'LocalSend cihazları aranıyor…';

  @override
  String get pickerNoLocalSend =>
      'LocalSend cihazı bulunamadı. Diğer cihazda: LocalSend’i aynı Wi-Fi ağında aç.';

  @override
  String get pickerNoDevices => 'Hiçbir cihazın bağlı değil.';

  @override
  String get pickerSearchAgain => 'Tekrar ara';

  @override
  String get pickerLinkTitle => 'Bağlantı hangi cihaza gönderilsin?';

  @override
  String get pickerOpenTitle => 'Veya orada aç';

  @override
  String pickerOpenOn(String device) {
    return '$device üzerinde aç';
  }

  @override
  String noticeGone(String device) {
    return '$device bulunamadı';
  }

  @override
  String noticeGoneBody(String device) {
    return '$device üzerinde: LocalSend’i aç, sonra tekrar gönder.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'LocalSend uygulaması olan cihazlar buraya gönderebilsin.';

  @override
  String get receiveStarting => 'Açılıyor…';

  @override
  String receiveTimed(String alias, String time) {
    return '$alias adıyla görünür · $time kaldı';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return '$alias adıyla görünür · açık kalır';
  }

  @override
  String get receiveCannotListen =>
      'Başlatılamadı. Bir güvenlik duvarı veya başka bir uygulama engelliyor olabilir.';

  @override
  String get receiveNoIdentity => 'Bu cihaz LocalSend için hazırlanamadı.';

  @override
  String get receiveTurnOn => '10 dk izin ver';

  @override
  String get receiveTryAgain => 'Tekrar dene';

  @override
  String get receiveStop => 'Durdur';

  @override
  String get settingsLocalSend => 'LocalSend ile çalış';

  @override
  String get settingsLocalSendBody =>
      'LocalSend uygulaması çalışan cihazlara dosya gönder, açtığında onlardan al. LocalSend’den gelen her dosya önce sorar.';

  @override
  String get settingsReceiveAlways => 'LocalSend’den her zaman al';

  @override
  String get settingsReceiveAlwaysBody =>
      'Bu cihazı, yeniden başlatmadan sonra bile ağındaki LocalSend cihazlarına görünür tutar. Kapalıyken, sen isteyince 10 dakika görünür.';

  @override
  String failureConnectionLost(String device) {
    return '$device ile bağlantı koptu. $device üzerinde: tekrar gönder.';
  }

  @override
  String failureQuickShare(String device) {
    return '$device ile bir şeyler ters gitti. $device üzerinde: tekrar gönder.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. $device üzerindekiyle aynı olmalı.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Kod $code. $device üzerindekiyle aynı olmalı.';
  }

  @override
  String noticeCode(String code) {
    return 'Kod $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return '$device cihazının $code kodunu gösterdiğini kontrol edin.';
  }

  @override
  String get pickerGuest => 'Ferret, eşlenmemiş';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Ferret’i olmayan Android telefonlar buraya gönderebilsin.';

  @override
  String get quickShareFinishing =>
      'Artık görünür değil. Bir aktarım bitiriliyor…';

  @override
  String get quickShareCannotAdvertise =>
      'Görünür olunamadı. Bir güvenlik duvarı veya VPN engelliyor olabilir.';

  @override
  String get quickShareTurnOn => '10 dk göster';

  @override
  String get settingsQuickShare => 'Quick Share ile çalış';

  @override
  String get settingsQuickShareBody =>
      'Sen görünür yaptığın sürece Android telefonlar bu cihaza Quick Share ile dosya gönderebilir. Her dosya önce sorar.';

  @override
  String get healthOk => 'Henüz bir şey gönderilmedi';

  @override
  String healthArrive(String folder) {
    return '$folder klasörüne gelir';
  }

  @override
  String healthLastSent(String name) {
    return '$name, son gönderdiğini aldı';
  }

  @override
  String healthLastReceived(String name) {
    return '$name cihazının son gönderdiği geldi';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name, son gönderdiğini reddetti';
  }

  @override
  String healthDeclinedHere(String name) {
    return '$name cihazının son gönderdiğini reddettin';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name son aktarımdan vazgeçti';
  }

  @override
  String get healthCancelledHere => 'Son aktarımdan vazgeçtin';

  @override
  String healthNoAnswerThere(String name) {
    return '$name, son gönderişinde yanıt vermedi';
  }

  @override
  String healthNoAnswerHere(String name) {
    return '$name cihazının son gönderdiği zamanında kabul edilmedi';
  }

  @override
  String get healthSendAgain => 'Dosyaları buradan tekrar gönder.';

  @override
  String healthSendAgainThere(String name) {
    return '$name üzerinde: dosyaları tekrar gönder.';
  }

  @override
  String summaryFolder(String folder) {
    return '$folder klasörüne';
  }

  @override
  String get summaryOff => 'Kapalı';

  @override
  String get summaryAlwaysReceives => 'Her zaman alır';

  @override
  String get summaryReceivingNow => 'Şu an alıyor';

  @override
  String get summaryReceivesOnAsk => 'İzin verdiğinde alır';

  @override
  String get summaryCannotReceive => 'Şu an alamıyor';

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
      other: '$seconds sn',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours sa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return '$device cihazına göndermek için dosyaları buraya bırak.';
  }

  @override
  String filesPickToSend(String device) {
    return '$device cihazına göndermek için fotoğraf ve dosya seç.';
  }

  @override
  String get filesChoose => 'Dosya seç…';

  @override
  String filesOffline(String device) {
    return '$device bağlı değil. Bağlanınca ona dosya gönder.';
  }

  @override
  String get filesRecent => 'Gönderilen ve alınan';

  @override
  String filesNone(String device) {
    return '$device cihazına gönderdiğin ve onun sana gönderdiği dosyalar burada görünür.';
  }

  @override
  String get back => 'Geri';

  @override
  String progressWeak(String progress) {
    return 'Zayıf bağlantı · $progress';
  }

  @override
  String get actionTryAll => 'Hepsini tekrar dene';

  @override
  String failureFoldersUnsupported(String device) {
    return '$device cihazındaki Ferret klasörler için çok eski. Güncelle veya dosyaları gönder.';
  }

  @override
  String get actionSendLoose => 'Dosyaları gönder';

  @override
  String get filesChooseFolder => 'Klasör seç…';

  @override
  String get sendFolder => 'Klasör gönder';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total dosya',
      one: '1 dosya',
    );
    return '$done / $_temp0';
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
      other: '$count bağlantı veya özel dosya dışarıda bırakıldı',
      one: '1 bağlantı veya özel dosya dışarıda bırakıldı',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'Dosyalar › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu iPad’de',
        'other': 'bu iPhone’da',
      },
    );
    return 'Gönderirlerken Ferret’i $_temp0 açık tut.';
  }

  @override
  String get heldTitle => 'Ferret kilitliyken gelenler gönderilsin mi?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ferret kilitliyken onunla $count öğe paylaşıldı.',
      one: 'Ferret kilitliyken onunla 1 öğe paylaşıldı.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Gönder';

  @override
  String get heldDiscard => 'Sil';
}
