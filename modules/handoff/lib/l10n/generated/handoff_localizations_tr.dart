// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class HandoffLocalizationsTr extends HandoffLocalizations {
  HandoffLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Devam et';

  @override
  String get cardTitle => 'Devam et';

  @override
  String continueFrom(String title, String device) {
    return '$device cihazındaki “$title” ile devam et';
  }

  @override
  String get open => 'Aç';

  @override
  String get dismiss => 'Kapat';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get openFailed =>
      'Bu cihaz bunu açamıyor. Burada yüklü olmayan bir uygulama gerekiyor olabilir.';

  @override
  String get openDeferred => 'Devam etmek için Ferret’i aç.';

  @override
  String get actionSendLink => 'Bağlantı gönder…';

  @override
  String get actionSendCurrentPage => 'Geçerli sayfayı gönder';

  @override
  String sendLinkTitle(String device) {
    return '$device cihazına gönder';
  }

  @override
  String get sendLinkLabel => 'Bağlantı veya metin';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Gönder';

  @override
  String get sendEmpty =>
      'Gönderilecek bir şey yok. Bir bağlantı veya metin yapıştır.';

  @override
  String sendOpened(String device) {
    return '$device üzerinde açıldı';
  }

  @override
  String sendSuggested(String device) {
    return '$device üzerinde: açmak için bildirime dokun.';
  }

  @override
  String sendFailed(String device) {
    return '$device bunu açamadı. Orada yüklü olmayan bir uygulama gerekiyor olabilir.';
  }

  @override
  String sendUnreachable(String device) {
    return '$device cihazına ulaşılamadı. Açık ve aynı Wi-Fi ağında olduğundan emin ol.';
  }

  @override
  String get currentPageNone =>
      'Tarayıcı sayfası bulunamadı. Safari’de veya Chromium tabanlı bir tarayıcıda bir sayfa aç, sonra tekrar dene.';

  @override
  String get currentPageDenied =>
      'macOS, Ferret’in tarayıcını okumasını engelledi. Sistem Ayarları’nda Gizlilik ve Güvenlik → Otomasyon’dan izin ver.';

  @override
  String get currentPageFailed =>
      'Tarayıcı sayfası okunamadı. Tekrar dene veya bağlantıyı “Bağlantı gönder…” ile gönder.';

  @override
  String get settingsPassive => 'Yaptığım işi öner';

  @override
  String get settingsPassiveBody =>
      'Diğer cihazların, açık olan sayfada devam etmeyi sessizce önerir. Öneriler 5 dakika sonra kaybolur.';

  @override
  String get settingsOpenAutomatically => 'Gönderilen bağlantıları hemen aç';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Kapalıyken, buraya gönderilenler sen açana kadar bir bildirimde bekler.';

  @override
  String get settingsBrowserTab => 'Geçerli tarayıcı sayfasını oku';

  @override
  String get settingsBrowserTabBody =>
      '“Geçerli sayfayı gönder”i ekler ve ayrıldığın sayfayı önerir. macOS her tarayıcı için bir kez sorar.';

  @override
  String get settingsAssistantTitle => 'Her uygulamadan devam et';

  @override
  String get settingsAssistantBody =>
      'Ferret’i dijital asistanın yap, sonra herhangi bir ekranda Ana ekran düğmesine uzun bas (veya alt köşeden yukarı kaydır) ve ekranı başka bir cihaza gönder. Aynı ayarlar sayfasında “Ekrandaki metni kullan”ı aç.';

  @override
  String get settingsAssistantOn => 'Ferret senin asistanın';

  @override
  String get settingsAssistantOff => 'Ferret henüz senin asistanın değil';

  @override
  String get settingsAssistantOpen => 'Asistan ayarları';

  @override
  String get settingsShareHint =>
      'Herhangi bir bağlantıyı “Ferret ile gönder”e paylaşıp “Şurada aç…”ı da seçebilirsin.';

  @override
  String get summaryPassive => 'Açık olan sayfayı önerir';

  @override
  String get summarySendsOnly => 'Yalnızca gönderdiklerin';

  @override
  String get summaryBrowserOff => 'Kapalı';

  @override
  String get summaryNoBrowser => 'Henüz tarayıcı yok';

  @override
  String healthUnsupported(String name) {
    return '$name üzerinde Ferret güncellemesi gerekiyor';
  }

  @override
  String healthOpensRightAway(String name) {
    return '$name cihazından gelen bağlantılar hemen açılır';
  }

  @override
  String healthWaits(String name) {
    return '$name cihazından gelen bağlantılar bildirimde bekler';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name, son gönderdiğin bağlantıyı almadı';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return '$name üzerinde: Ferret’i aç, sonra bağlantıyı tekrar gönder.';
  }

  @override
  String noticeTitle(String title) {
    return '“$title” ile devam et';
  }

  @override
  String noticeFrom(String device) {
    return '$device cihazından';
  }

  @override
  String noticeTextCopied(String device) {
    return '$device cihazından metin kopyalandı';
  }

  @override
  String noticeSent(String device) {
    return '$device cihazına gönderildi';
  }

  @override
  String noticeNotSent(String device) {
    return '$device cihazına gönderilemedi';
  }

  @override
  String get noticeNotSentBody =>
      'Açık ve aynı Wi-Fi ağında olduğundan emin ol, sonra tekrar paylaş.';

  @override
  String get noticeNothingToSend =>
      'Paylaştığın içinde devam edilecek bir şey yoktu.';

  @override
  String get pickDeviceTitle => 'Şurada devam et';

  @override
  String get pickDeviceEmpty =>
      'Şu an bağlı cihaz yok. Diğer cihazında, aynı Wi-Fi ağında Ferret’i aç.';

  @override
  String get back => 'Geri';

  @override
  String browserPairTitle(String browser) {
    return '$browser Ferret’i kullanabilsin mi?';
  }

  @override
  String browserPairBody(String code) {
    return 'Tarayıcında $code göründüğünden emin ol. Sonra cihazlarına sekme gönderebilir ve onların gönderdiği sayfaları burada açabilir.';
  }

  @override
  String get browserPairAllow => 'İzin ver';

  @override
  String get browserPairDeny => 'İzin verme';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Kod $code. İzin vermek için Ferret’i aç.';
  }

  @override
  String get settingsBrowserBridge => 'Tarayıcı uzantısı';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Chrome, Edge, Brave veya Firefox’taki Ferret uzantısının sekme göndermesine ve cihazlarından gelen sayfaları açmasına izin verir. Yalnızca $_temp0 dinler.';
  }

  @override
  String get browserBridgeListening =>
      'Başka bir tarayıcı eklemek için uzantının ayarlar sayfasından eşleştir.';

  @override
  String get browserBridgeFailed =>
      'Ferret tarayıcı bağlantısını başlatamadı. Ferret’in başka bir kopyası çalışıyor olabilir: kapat, sonra tekrar dene.';

  @override
  String get browserBridgeRetry => 'Tekrar dene';

  @override
  String get browserClientsEmpty =>
      'Henüz tarayıcı yok. Uzantıyı yükle, ayarlarını aç ve “Ferret ile eşleştir”i seç.';

  @override
  String get browserClientConnected => 'Bağlı';

  @override
  String get browserClientOffline => 'Bağlı değil';

  @override
  String get browserClientRemove => 'Kaldır';

  @override
  String continueUntitledFrom(String device) {
    return '$device cihazından devam et';
  }

  @override
  String get settingsHistory => 'Geçmiş';

  @override
  String get settingsHistoryBody =>
      'Cihazlar arasında devam ettiklerin, bu cihazda en fazla 30 gün tutulur.';

  @override
  String get settingsHistoryClear => 'Temizle';

  @override
  String healthLastOpenFailed(String name) {
    return '$name, son gönderdiğin bağlantıyı açamadı';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return '$name üzerinde Etkinlik’te, Kopyala ve Aç düğmeleriyle bekliyor.';
  }

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String activityReceived(String device) {
    return '$device cihazından';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return '$device cihazının gönderdiği açılamadı';
  }

  @override
  String activitySent(String device) {
    return '$device cihazına gönderildi';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device bunu açamadı';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return '“$title” açılamadı';
  }
}
