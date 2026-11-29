// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class CallsLocalizationsTr extends CallsLocalizations {
  CallsLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Aramalar';

  @override
  String get back => 'Geri';

  @override
  String get unknownCaller => 'Bilinmeyen arayan';

  @override
  String incomingOn(String device) {
    return '$device üzerinde gelen arama';
  }

  @override
  String callingOn(String device) {
    return '$device üzerinden arama';
  }

  @override
  String onCallOn(String device) {
    return '$device üzerinde görüşmede';
  }

  @override
  String onHoldOn(String device) {
    return '$device üzerinde beklemede';
  }

  @override
  String get answer => 'Yanıtla';

  @override
  String get decline => 'Reddet';

  @override
  String get hangUp => 'Kapat';

  @override
  String activityRinging(String caller, String device) {
    return '$caller, $device cihazını arıyor';
  }

  @override
  String activityOnCall(String caller) {
    return '$caller ile görüşmede';
  }

  @override
  String activityDialing(String caller) {
    return '$caller aranıyor';
  }

  @override
  String activityOnHold(String caller) {
    return '$caller ile beklemede';
  }

  @override
  String get silence => 'Sesi kapat';

  @override
  String get silenced => 'Zil sesi kapatıldı';

  @override
  String audioStays(String device) {
    return 'Ses şimdilik $device üzerinde kalır. $device veya kulaklığıyla konuş.';
  }

  @override
  String get outcomeNoCall => 'Bu arama zaten bitti.';

  @override
  String outcomeDisabled(String device) {
    return '$device üzerinde aramalar kapalı. $device üzerinde: Ferret → Daha fazlası → Aramalar.';
  }

  @override
  String outcomePermission(String device) {
    return '$device buna henüz izin vermedi. $device üzerinde: Ferret → Ayarlar → Bilgisayarına, sonra Aramalar altından izin ver.';
  }

  @override
  String outcomeUnsupported(String device) {
    return '$device cihazının Android sürümü bunu yapamıyor.';
  }

  @override
  String get outcomeInvalidNumber => 'Bu bir telefon numarasına benzemiyor.';

  @override
  String outcomeFailed(String device) {
    return '$device bunu yapamadı. $device üzerinden dene.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device yanıt vermedi. Bağlı olduğundan emin ol.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Gelen arama · $device';
  }

  @override
  String privateCallCover(String device) {
    return '$device üzerinde arama';
  }

  @override
  String get noticeMissedTitle => 'Cevapsız arama';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Ara…';

  @override
  String dialerTitle(String device) {
    return '$device üzerinden ara';
  }

  @override
  String get numberLabel => 'Telefon numarası';

  @override
  String get numberHint => 'Aranacak numarayı yaz';

  @override
  String get call => 'Ara';

  @override
  String callStarted(String device) {
    return '$device arıyor. Ses şimdilik $device üzerinde kalır.';
  }

  @override
  String get dialSection => 'Yeni arama';

  @override
  String get recentCalls => 'Son aramalar';

  @override
  String get recentEmpty => 'Son arama yok.';

  @override
  String get recentLoading => 'Son aramalar yükleniyor…';

  @override
  String logUnreachable(String device) {
    return '$device yanıt vermedi. Bağlı olduğundan emin ol.';
  }

  @override
  String logPermission(String device) {
    return '$device, Ferret’in son aramalarını okumasına izin vermiyor. $device üzerinde: Ferret → Ayarlar → Bilgisayarına, sonra Aramalar altında Arama kayıtları’na izin ver.';
  }

  @override
  String logDisabled(String device) {
    return '$device üzerinde aramalar kapalı. $device üzerinde: Ferret → Daha fazlası → Aramalar.';
  }

  @override
  String get retry => 'Tekrar dene';

  @override
  String get typeIncoming => 'Gelen';

  @override
  String get typeOutgoing => 'Giden';

  @override
  String get typeMissed => 'Cevapsız';

  @override
  String get typeRejected => 'Reddedildi';

  @override
  String get privateNumber => 'Gizli numara';

  @override
  String get explainer => 'Kimin aradığını gör ve bilgisayarından yanıtla.';

  @override
  String get explainerDetail =>
      'Android senden Telefon, Arama kayıtları ve Kişiler için izin ister. Aramalar yalnızca eşleştirdiğin kendi cihazlarına gider. Ses şimdilik bu telefonda kalır.';

  @override
  String get turnOn => 'Aç';

  @override
  String get turnOff => 'Kapat';

  @override
  String get setUp => 'Ayarla';

  @override
  String get fix => 'Düzelt';

  @override
  String get phoneHomePaused =>
      'Aramalar açık ama Ferret bu telefonun aramalarını henüz göremiyor.';

  @override
  String get permissionOff => 'Ferret aramaları henüz göremiyor';

  @override
  String get permissionStillOff =>
      'Hâlâ kapalı. Android bir daha sormaz, o yüzden uygulamanın ayarlarından izin ver.';

  @override
  String get permissionHowTo =>
      'Bir arama geldiğinde Ferret’in bilgisayarına haber verebilmesi için Telefon iznini ver.';

  @override
  String get permissionHowToSettings =>
      'Uygulamanın ayarlarında İzinler’i, sonra Telefon’u aç ve İzin ver’i seç. Arama kayıtları ve Kişiler için de aynısını yap.';

  @override
  String get allow => 'Erişime izin ver';

  @override
  String get allowRest => 'Kalanlara izin ver';

  @override
  String get openSettings => 'Uygulama ayarlarını aç';

  @override
  String get openSettingsFailed =>
      'Ayarlar açılamadı. Android Ayarlar’ı, sonra Uygulamalar’ı, Ferret’i ve İzinler’i aç.';

  @override
  String get ready => 'Bilgisayarların bu telefonun aramalarını görüyor';

  @override
  String get capNumbers => 'Kimin aradığı ve son aramalar';

  @override
  String get capContacts => 'Adlar ve fotoğraflar';

  @override
  String get capAnswer => 'Yanıtla, reddet ve kapat';

  @override
  String get capDial => 'Bilgisayarından arama başlat';

  @override
  String get audioOnPhone => 'Arama sesi şimdilik bu telefonda kalır.';

  @override
  String get showIncoming => 'Gelen aramaları göster';

  @override
  String get showIncomingDetail =>
      'Telefonun çaldığında Yanıtla ve Reddet düğmeli bir bildirim.';

  @override
  String get settingsAudio =>
      'Arama sesi şimdilik telefonda kalır. Aramayı Ferret yanıtlar; sen telefonda veya kulaklığıyla konuşursun.';

  @override
  String healthNoAnswer(String device) {
    return '$device yanıt vermedi';
  }

  @override
  String healthOff(String device) {
    return '$device üzerinde kapalı';
  }

  @override
  String get healthNeedsPermission => 'Android, Ferret’in erişimini kapattı';

  @override
  String healthLimited(String device) {
    return 'Aramaları gösterir. $device üzerinde yanıtla';
  }

  @override
  String get healthOk => 'Yanıtla ve reddet';

  @override
  String get healthChecking => 'Denetleniyor…';

  @override
  String healthOffHelp(String device) {
    return '$device üzerinde: Ferret → Daha fazlası → Aramalar.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '$device üzerinde: Ferret’i açıp Düzelt’e dokun.';
  }

  @override
  String get healthLocalOffHelp =>
      'Bu telefonda: Ayarlar → Bilgisayarına → Aramalar.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return '$device üzerinde: Ferret’i aç. Sonraki arama orada görünür.';
  }

  @override
  String get settingsNeedsAccess => 'Erişim gerekli';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$device üzerinde erişim gerekli';
  }

  @override
  String get healthLocalOff => 'Bu telefonda kapalı';

  @override
  String get healthLocalNeedsPermission =>
      'Android, Ferret’in erişimini kapattı';

  @override
  String healthLocalPushFailed(String device) {
    return 'Son arama $device cihazına ulaşmadı';
  }

  @override
  String healthLocalOk(String device) {
    return '$device bu telefonun aramalarını görüyor';
  }

  @override
  String get callBack => 'Geri ara';
}
