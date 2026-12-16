// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class NotificationsLocalizationsTr extends NotificationsLocalizations {
  NotificationsLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Bildirimler';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 bildirimlerini bilgisayarında gösterir. Her uygulama gelir; istemediklerini sessize alabilirsin.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tabletin',
        'other': 'Bu telefonun',
      },
    );
    return '$_temp0 bildirimlerini bilgisayarında gör.';
  }

  @override
  String get explainerDetail =>
      'Yalnızca yeni bildirimler. Doğrudan bilgisayarına gider, internetten asla geçmez.';

  @override
  String get turnOn => 'Aç';

  @override
  String get turnOff => 'Kapat';

  @override
  String get accessOn => 'Bildirim erişimi açık';

  @override
  String get accessOff => 'Bildirim erişimi kapalı';

  @override
  String get accessStillOff =>
      'Hâlâ kapalı. Bildirim erişimi ekranında Ferret’i aç, sonra geri dön.';

  @override
  String get accessHowTo => 'Sonraki ekranda Ferret’i aç, sonra buraya dön.';

  @override
  String get openAccessSettings => 'Bildirim erişimini aç';

  @override
  String get openAccessShort => 'Ayarlar’ı aç';

  @override
  String get openSettingsFailed =>
      'Ayarlar açılamadı. Ayarlar → Bildirimler → Bildirim erişimi’ni kendin aç.';

  @override
  String get restrictedTitle => 'Android bu ayarı engelledi';

  @override
  String get restrictedBody =>
      'Android, uygulama mağazası dışından yüklenen uygulamalar için bunu engeller. Bir kez izin ver:';

  @override
  String get restrictedStepOne => 'Uygulama bilgisi’ni aç.';

  @override
  String get restrictedStepTwo =>
      'Köşedeki ⋮ simgesine dokun, sonra Kısıtlanmış ayarlara izin ver’i seç.';

  @override
  String get restrictedStepThree => 'Geri dön ve bildirim erişimini tekrar aç.';

  @override
  String get openAppInfo => 'Uygulama bilgisini aç';

  @override
  String get skipWhileUsing => 'Telefonu kullanırken duraklat';

  @override
  String get skipWhileUsingDetail =>
      'Ekran açık ve kilitsizken bildirimleri zaten orada görürsün.';

  @override
  String get chooseApps => 'Uygulama seç';

  @override
  String get appsAll => 'Tüm uygulamalar';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uygulama hariç tümü',
      one: '1 uygulama hariç tümü',
      zero: 'Tüm uygulamalar',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uygulama',
      one: '1 uygulama',
      zero: 'Uygulama seçilmedi',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Tüm uygulamalar';

  @override
  String get filterAllDetail =>
      'Her uygulamanın bildirimleri bilgisayarına gelir.';

  @override
  String get filterAllExcept => 'Şunlar hariç tümü…';

  @override
  String get filterAllExceptDetail => 'Gürültücü birkaç uygulamayı sessize al.';

  @override
  String get filterOnly => 'Yalnızca bunlar…';

  @override
  String get filterOnlyDetail => 'İstediğin birkaç uygulamayı seç.';

  @override
  String get filterBuiltIn =>
      'Ferret’in kendi bildirimleri, müzik denetimleri ve sessiz veya süren bildirimler her zaman telefonda kalır.';

  @override
  String get appPickerMuteHint =>
      'Bilgisayarında istemediğin uygulamaları kapat.';

  @override
  String get appPickerOnlyHint => 'Bilgisayarında istediğin uygulamaları aç.';

  @override
  String get appPickerApps => 'Uygulamalar, en yenisi önce';

  @override
  String get selectAll => 'Tümünü seç';

  @override
  String get selectNone => 'Hiçbirini seçme';

  @override
  String get appPickerTitle => 'Uygulama seç';

  @override
  String get appPickerSearch => 'Uygulama ara';

  @override
  String get appPickerLoading => 'Uygulamalar alınıyor…';

  @override
  String get appPickerEmpty => 'Eşleşen uygulama yok.';

  @override
  String appPickerFailed(String device) {
    return '$device cihazından uygulamalar alınamadı. Bağlı olduğundan emin ol.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Bu değişiklik $device üzerinde kaydedilemedi.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tablet',
        'other': 'bu telefon',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get back => 'Geri';

  @override
  String get noPhone =>
      'Bildirimlerini burada görmek için Android telefonunu bağla.';

  @override
  String phoneMirroring(String apps) {
    return 'Açık · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return '$device üzerinde kapalı';
  }

  @override
  String get phoneAccessOff => 'Android, Ferret’in erişimini kapattı';

  @override
  String get phoneChecking => 'Denetleniyor…';

  @override
  String phoneUnreachable(String device) {
    return '$device yanıt vermedi';
  }

  @override
  String get homeEmpty =>
      'Henüz bildirim yok. Telefonundan gelen yeniler burada görünür.';

  @override
  String homeEmptyFrom(String device) {
    return 'Henüz bildirim yok. $device cihazından gelen yeniler burada görünür.';
  }

  @override
  String get clearAll => 'Tümünü temizle';

  @override
  String get reply => 'Yanıtla';

  @override
  String get dismiss => 'Kapat';

  @override
  String get offline => 'çevrimdışı';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yokken $count bildirim',
      one: 'Yokken 1 bildirim',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yokken $count bildirim',
      one: 'Yokken 1 bildirim',
    );
    return '$_temp0, şuralardan: $apps';
  }

  @override
  String get replyFailedTitle => 'Yanıt gönderilmedi';

  @override
  String replyFailedBody(String device) {
    return '$device çevrimdışı veya bildirim kalmadı. $device üzerinde yanıtla.';
  }

  @override
  String get setUp => 'Ayarla';

  @override
  String get fix => 'Düzelt';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablette',
        'other': 'Bu telefonda',
      },
    );
    return '$_temp0 bildirim erişimi kapalı, bu yüzden bilgisayarına bildirim gelmiyor.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Bildirimlerini burada görmek için $device üzerinde Bildirimler’i aç.';
  }

  @override
  String homeOffline(String device) {
    return '$device çevrimdışı. Geri gelince bildirimler burada görünür.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android, $device üzerinde Ferret’in erişimini kapattı. $device üzerinde: Ferret’i açıp Düzelt’e dokun.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device yanıt vermedi. $device üzerinde: Ferret’i aç.';
  }

  @override
  String howTitle(String device) {
    return '$device üzerinde Bildirimler’i aç';
  }

  @override
  String howBody(String device) {
    return '$device üzerinde: Ferret → Daha fazlası → Bildirimler. Ferret bildirim erişimi ister, sonra her uygulamanın bildirimleri burada görünür.';
  }

  @override
  String get how => 'Nasıl?';

  @override
  String get ok => 'Anladım';

  @override
  String get settingsNeedsAccess => 'Erişim gerekli';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$device üzerinde erişim gerekli';
  }

  @override
  String get settingsPerPhone =>
      'Sen değiştirmedikçe her uygulama gelir. Uygulamaları sessize almak veya bir telefonu burada göstermeyi durdurmak için telefonu Ana sayfa’dan aç.';

  @override
  String get permissionShow => 'Bildirimlerini burada göster';

  @override
  String get permissionHold => 'Kullanımdayken bildirimleri tut';

  @override
  String get actionChooseApps => 'Bildirim uygulamalarını seç';

  @override
  String get actionChooseAppsShort => 'Uygulama seç';

  @override
  String get healthHiddenHere => 'Burada kapalı';

  @override
  String get healthHiddenHelp =>
      'Aşağıdaki “Bildirimlerini burada göster”i aç.';

  @override
  String healthAccessHelp(String device) {
    return '$device üzerinde: Ferret’i açıp Düzelt’e dokun.';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablette',
        'other': 'Bu telefonda',
      },
    );
    return '$_temp0 kapalı';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Bu tablette',
        'other': 'Bu telefonda',
      },
    );
    return '$_temp0: Ayarlar → Bilgisayarına → Bildirimler.';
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
      other: '$device cihazından $count bildirim',
      one: '$device cihazından 1 bildirim',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return '$device cihazından yeni bildirim';
  }

  @override
  String get hideCodes => 'Tek kullanımlık kodları gizle';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tablette',
        'other': 'bu telefonda',
      },
    );
    return 'Giriş, banka ve teslimat kodları $_temp0 kalır. Bilgisayarlar uygulamayı ve “Kod gizlendi”yi gösterir.';
  }

  @override
  String get codeHidden => 'Kod gizlendi. Telefonda aç.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: '$apps ve $others uygulamadan daha fazlası.',
      one: '$apps ve 1 uygulamadan daha fazlası.',
      zero: '$apps uygulamasından daha fazlası.',
    );
    return '$_temp0 Ferret’te sessiz tutuldu.';
  }

  @override
  String get replyHint => 'Yanıtın';

  @override
  String get replySent => 'Gönderildi';
}
