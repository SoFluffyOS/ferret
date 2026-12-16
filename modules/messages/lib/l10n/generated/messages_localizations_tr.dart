// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class MessagesLocalizationsTr extends MessagesLocalizations {
  MessagesLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Mesajlar';

  @override
  String cardTitle(String phone) {
    return 'Mesajlar · $phone';
  }

  @override
  String get back => 'Geri';

  @override
  String get explainer => 'Kısa mesajlarını bilgisayarından oku ve yanıtla.';

  @override
  String get explainerDetail =>
      'Ferret bu telefondaki kısa mesajları okur ve yalnızca kendi bilgisayarlarında gösterir. Ağından hiçbir şey çıkmaz. Kişiler, konuşmalara ad ve fotoğraf verir.';

  @override
  String get rcsNote =>
      'Google Mesajlar’daki sohbetler (RCS, yazıyor noktalı olanlar) başka uygulamalar tarafından okunamaz. Yine de bilgisayarına bildirim olarak ulaşır ve orada yanıtlayabilirsin.';

  @override
  String get turnOn => 'Aç';

  @override
  String get turnOff => 'Kapat';

  @override
  String get noTelephony =>
      'Bu cihaz kısa mesaj gönderemiyor veya alamıyor, bu yüzden paylaşılacak bir şey yok.';

  @override
  String get accessOff => 'SMS erişimi kapalı';

  @override
  String get accessStillOff =>
      'Hâlâ kapalı. Ferret’in kısa mesajlarını okuyabilmesi için SMS’e izin ver.';

  @override
  String get accessHowTo =>
      'Ferret’in kısa mesajları okuyup göndermesi için SMS, adları göstermesi için Kişiler gerekir.';

  @override
  String get allowAccess => 'Erişime izin ver';

  @override
  String get accessBlocked =>
      'Android bir daha sormaz. Ferret’in ayarlarını aç, İzinler’e dokun, sonra SMS ve Kişiler’e izin ver.';

  @override
  String get openAppSettings => 'Ayarlar’ı aç';

  @override
  String get openSettingsFailed =>
      'Ayarlar açılamadı. Android Ayarlar → Uygulamalar → Ferret → İzinler’i kendin aç.';

  @override
  String get accessOn =>
      'Bilgisayarların kısa mesajlarını okuyup yanıtlayabilir';

  @override
  String get contactsOff =>
      'Kişiler kapalı, bu yüzden konuşmalarda adlar yerine numaralar görünür.';

  @override
  String get sendOff =>
      'Gönderme kapalı, bu yüzden bilgisayarından verilen yanıtlar gitmez.';

  @override
  String get offerDescription =>
      'Kısa mesajları bilgisayarından oku ve yanıtla.';

  @override
  String get phoneCardNeedsAccess =>
      'Mesajlar açık ama Ferret bu telefonun kısa mesajlarını henüz okuyamıyor.';

  @override
  String get fix => 'Düzelt';

  @override
  String get setUp => 'Ayarla';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count okunmamış mesaj',
      one: '1 okunmamış mesaj',
      zero: 'Okunmamış mesaj yok',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Aç';

  @override
  String get conversationsEmpty => 'Henüz konuşma yok.';

  @override
  String statusOffline(String name) {
    return '$name çevrimdışı. Kaydedilmiş mesajları okuyabilirsin, geri gelince yanıtlayabilirsin.';
  }

  @override
  String statusChecking(String name) {
    return '$name cihazına bağlanılıyor…';
  }

  @override
  String statusOff(String name) {
    return '$name üzerinde Mesajlar kapalı. $name üzerinde: Ferret → Daha fazlası → Mesajlar.';
  }

  @override
  String statusNoAccess(String name) {
    return '$name üzerindeki Ferret kısa mesajları henüz okuyamıyor. $name üzerinde: Ferret’i aç ve SMS’e izin ver.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name yanıt vermedi. $name üzerinde: Ferret’i aç, sonra tekrar dene.';
  }

  @override
  String get healthOk => 'Mesajlar ve yanıtlar';

  @override
  String healthOff(String name) {
    return '$name üzerinde kapalı';
  }

  @override
  String get healthNoAccess => 'Android, Ferret’in erişimini kapattı';

  @override
  String get healthChecking => 'Denetleniyor…';

  @override
  String healthOffHelp(String name) {
    return '$name üzerinde: Ferret → Daha fazlası → Mesajlar.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return '$name üzerinde: Ferret’i aç ve SMS’e izin ver.';
  }

  @override
  String get healthOffThisPhone => 'Bu telefonda kapalı';

  @override
  String get healthOffThisPhoneHelp =>
      'Bu telefonda: Ayarlar → Bilgisayarına → Mesajlar.';

  @override
  String get settingsNeedsAccess => 'Erişim gerekli';

  @override
  String settingsNeedsAccessOn(String name) {
    return '$name üzerinde erişim gerekli';
  }

  @override
  String healthUnreachable(String name) {
    return '$name yanıt vermedi';
  }

  @override
  String get retry => 'Tekrar dene';

  @override
  String get syncing => 'Son konuşmalar eşitleniyor…';

  @override
  String get loadingOlder => 'Eski mesajlar yükleniyor…';

  @override
  String loadFailed(String name) {
    return '$name cihazından mesajlar yüklenemedi.';
  }

  @override
  String get pickConversation => 'Bir konuşma seç';

  @override
  String get composerHint => 'Kısa mesaj';

  @override
  String get send => 'Gönder';

  @override
  String composerOffline(String name) {
    return '$name geri gelince yanıtla.';
  }

  @override
  String composerGroup(String name) {
    return 'Grup mesajları için MMS gerekir ve bunu yalnızca $name cihazının mesajlaşma uygulaması gönderebilir. $name üzerinde yanıtla.';
  }

  @override
  String composerNoSend(String name) {
    return '$name üzerinde gönderme kapalı. Buradan yanıtlamak için $name üzerinde Ferret’i aç ve SMS’e izin ver.';
  }

  @override
  String get sending => 'Gönderiliyor…';

  @override
  String notSentBecause(String reason) {
    return 'Gönderilmedi. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name bağlı değil.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret’in $name üzerinde kısa mesaj göndermesine izin yok. $name üzerinde: Ferret’i aç ve SMS’e izin ver.';
  }

  @override
  String get outcomeNoRecipient => 'Bu konuşmada gönderilecek kimse yok.';

  @override
  String outcomeGroup(String name) {
    return 'Grup mesajları yalnızca $name cihazından gönderilebilir.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name cihazının sinyali yok.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name zamanında onaylamadı. Tekrar göndermeden önce konuşmayı $name üzerinde kontrol et.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name bunu gönderemedi. Tekrar gönder veya $name üzerinden gönder.';
  }

  @override
  String get retrySend => 'Tekrar gönder';

  @override
  String get discard => 'Sil';

  @override
  String get kindFailed => 'Teslim edilmedi';

  @override
  String get kindQueued => 'Gönderilmeyi bekliyor';

  @override
  String get kindOutbox => 'Gönderiliyor…';

  @override
  String get photo => 'Fotoğraf';

  @override
  String get video => 'Video';

  @override
  String get audio => 'Ses';

  @override
  String get contactCard => 'Kişi';

  @override
  String get attachment => 'Ek';

  @override
  String attachmentFrom(String name) {
    return '$name: Ek';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Bugün';

  @override
  String get yesterday => 'Dün';

  @override
  String get you => 'Sen';

  @override
  String imageFailed(String name) {
    return '$name cihazından resim yüklenemedi.';
  }

  @override
  String get rcsComputerNote =>
      'RCS sohbetleri burada görünmez. Telefonunun bildirimleriyle gelir ve orada yanıtlayabilirsin.';

  @override
  String get replyAction => 'Yanıtla';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return '$device üzerinde yeni mesaj';
  }

  @override
  String get markReadAction => 'Okundu olarak işaretle';

  @override
  String get replyFailedTitle => 'Yanıt gönderilmedi';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Yeni mesajları bildirim olarak göster';

  @override
  String get notifyDetail => 'Konuşma burada zaten açık değilse, Yanıtla ile.';

  @override
  String get forgetHistory => 'Kaydedilmiş mesajları unut';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Telefon çevrimdışıyken görünsün diye Ferret son mesajları $_temp0 tutar.';
  }

  @override
  String get forgetConfirmTitle => 'Kaydedilmiş mesajlar unutulsun mu?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Bu, $_temp0 kayıtlı mesajları siler. Telefonun hepsini saklar.';
  }

  @override
  String get forgetConfirm => 'Unut';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get searchHint => 'Ad, numara ve mesaj ara';

  @override
  String get searchNoMatch => 'Eşleşen konuşma yok.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu bilgisayardaki $count konuşmaya bakıldı.',
      one: 'Bu bilgisayardaki 1 konuşmaya bakıldı.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Daha eskilere bak';

  @override
  String get copyCode => 'Kodu kopyala';

  @override
  String get codeCopied => 'Kopyalandı';
}
