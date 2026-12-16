// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class ActionsLocalizationsTr extends ActionsLocalizations {
  ActionsLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Bilgisayar eylemleri';

  @override
  String get dismiss => 'Kapat';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get allowOnce => 'Bir kez izin ver';

  @override
  String get allowAlways => 'Her zaman izin ver';

  @override
  String get dontAllow => 'İzin verme';

  @override
  String get actionLock => 'Kilitle';

  @override
  String get actionSleep => 'Uyut';

  @override
  String get actionRestart => 'Yeniden başlat';

  @override
  String get actionShutDown => 'Kapat';

  @override
  String get actionMute => 'Sesi kapat veya aç';

  @override
  String get actionVolumeUp => 'Sesi artır';

  @override
  String get actionVolumeDown => 'Sesi azalt';

  @override
  String get actionVolume => 'Ses';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 uyutsun mu?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 yeniden başlatsın mı?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 kapatsın mı?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’in',
        'windows': 'bu bilgisayarın',
        'other': 'bu bilgisayarın',
      },
    );
    return '$device, $_temp0 sesini değiştirsin mi?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return '$device, $_temp0 “$name” eylemini çalıştırsın mı?';
  }

  @override
  String consentBody(String device) {
    return '“Her zaman izin ver”i seçersen $device bunu bir dahaki sefere sormadan yapar. Bunu cihazın sayfasından geri alabilirsin.';
  }

  @override
  String get consentCountsDown => 'Olmadan önce vazgeçmek için 10 saniyen var.';

  @override
  String get consentCommandLabel => 'Tam olarak şunu çalıştırır:';

  @override
  String consentCommandNotice(String command) {
    return 'Çalıştırır: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'other': 'Bu bilgisayar',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '1 saniye',
    );
    return '$_temp0 $_temp1 içinde yeniden başlatılıyor';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'other': 'Bu bilgisayar',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '1 saniye',
    );
    return '$_temp0 $_temp1 içinde kapatılıyor';
  }

  @override
  String countdownBody(String device) {
    return '$device istedi. Çalışmanı kaydet veya vazgeç.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 yeniden başlatıyor';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device, $_temp0 kapatıyor';
  }

  @override
  String get countdownNoticeBody =>
      '10 saniye içinde olacak. Durdurmak için vazgeç.';

  @override
  String recordTitle(String action, String device) {
    return '$action, isteyen: $device';
  }

  @override
  String get recordDone => 'Bitti';

  @override
  String get recordDenied => 'Hayır dedin.';

  @override
  String get recordNotAnswered => 'Burada kimse yanıtlamadı.';

  @override
  String get recordCancelled => 'Burada vazgeçildi.';

  @override
  String get recordFailed => 'Olmadı.';

  @override
  String recordExitCode(int code) {
    return '$code koduyla bitti.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Durduruldu: $seconds saniyeden uzun sürdü.';
  }

  @override
  String get recordNotStarted =>
      'Başlatılamadı. Ayarlar’daki komutu kontrol et.';

  @override
  String get groupTitle => 'Güç ve ses';

  @override
  String groupHint(String device) {
    return 'İlk seferde $device kendi ekranında sorar.';
  }

  @override
  String get groupYourActions => 'Eylemlerin';

  @override
  String get restartEllipsis => 'Yeniden başlat…';

  @override
  String get shutDownEllipsis => 'Kapat…';

  @override
  String confirmRestartTitle(String device) {
    return '$device yeniden başlatılsın mı?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Önce 10 saniye geri sayar ve $device başındaki herkes vazgeçebilir. Açıldığında Ferret yeniden bağlanır.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '$device kapatılsın mı?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Önce 10 saniye geri sayar ve $device başındaki herkes vazgeçebilir. Kapandıktan sonra biri açana kadar Ferret ona ulaşamaz.';
  }

  @override
  String outAsking(String device, String action) {
    return '$device cihazına soruluyor: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Sorarsa $device üzerinde yanıtla.';
  }

  @override
  String outCountingDown(String device) {
    return '$device önce 10 saniye geri sayar.';
  }

  @override
  String outSleep(String device) {
    return '$device uykuya geçiyor';
  }

  @override
  String outRestart(String device) {
    return '$device yeniden başlıyor';
  }

  @override
  String outShutDown(String device) {
    return '$device kapanıyor';
  }

  @override
  String outCustom(String device, String name) {
    return '$device “$name” eylemini çalıştırdı';
  }

  @override
  String outDenied(String device) {
    return '$device hayır dedi';
  }

  @override
  String outNotAnswered(String device) {
    return '$device üzerinde kimse yanıtlamadı';
  }

  @override
  String get outNotAnsweredDetail =>
      'Soru, ekranında bir dakika kalır. Biri başındayken tekrar dene.';

  @override
  String outBusy(String device) {
    return '$device başka bir istekle meşgul';
  }

  @override
  String outTurnedOff(String device) {
    return '$device üzerinde eylemler kapalı';
  }

  @override
  String get outTurnedOffDetail => 'Orada aç: Ayarlar → Kontrol.';

  @override
  String outUnknown(String device) {
    return '$device artık bu eyleme sahip değil';
  }

  @override
  String outFailed(String device) {
    return '$device üzerinde olmadı';
  }

  @override
  String outFailedCode(String name, int code) {
    return '“$name” orada $code koduyla bitti.';
  }

  @override
  String outCancelled(String device) {
    return '$device üzerinde vazgeçildi';
  }

  @override
  String outTimedOut(String name, String device) {
    return '“$name” $device üzerinde çok uzun sürdü';
  }

  @override
  String get outTimedOutDetail => 'Orada durduruldu.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’te',
        'windows': 'bu bilgisayarda',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Cihazların $_temp0 eylem çalıştırabilsin';
  }

  @override
  String get settingsEnabledBody =>
      'Uyutma, yeniden başlatma, kapatma, ses ve kendi eylemlerin. Her cihaz ilk seferde burada sorar.';

  @override
  String get settingsPerDevice =>
      'Bir cihazın sormadan neler yapabileceği, cihazın sayfasındadır.';

  @override
  String get yourActionsTitle => 'Eylemlerin';

  @override
  String get yourActionsEmpty =>
      'Bir ada bağlı kendi komutun, betiğin veya kestirmen. Cihazların yalnızca adı görür.';

  @override
  String get addAction => 'Eylem ekle';

  @override
  String get editAction => 'Düzenle';

  @override
  String get editNewTitle => 'Yeni eylem';

  @override
  String get editTitle => 'Eylemi düzenle';

  @override
  String get editName => 'Ad';

  @override
  String get editNameHint => 'İyi geceler';

  @override
  String get editCommand => 'Komut, betik veya kestirme';

  @override
  String editCommandHelp(int seconds) {
    return 'Kabuk olmadan, senin yetkinle çalışır: boru ve && yok. Bunları bir betiğe koy ve yolunu ver. $seconds saniye sonra durdurulur.';
  }

  @override
  String get editCommandChanged => 'Yeni komut, her cihaza yeniden sorar.';

  @override
  String get save => 'Kaydet';

  @override
  String get remove => 'Kaldır';

  @override
  String get historyTitle => 'Burada çalışan eylemler';

  @override
  String get historyEmpty => 'Henüz bir şey çalışmadı.';

  @override
  String get clearHistory => 'Geçmişi temizle';

  @override
  String get summaryOff => 'Kapalı';

  @override
  String get summaryOn => 'Önce sorar';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kendi eylemin',
      one: '1 kendi eylemin',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 tek dokunuşla kilitle';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 sormadan uyut';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 sormadan yeniden başlat';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 sormadan kapat';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac’in',
        'windows': 'Bu bilgisayarın',
        'other': 'Bu bilgisayarın',
      },
    );
    return '$_temp0 sesini sormadan değiştir';
  }

  @override
  String permissionCustom(String name) {
    return '“$name” eylemini sormadan çalıştır';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eylem',
      one: '1 eylem',
    );
    return '$_temp0. $device ilk seferde sorar.';
  }

  @override
  String healthRemoteOff(String device) {
    return '$device üzerinde eylemler kapalı';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return '$device üzerinde Ayarlar → Kontrol’ü aç ve Bilgisayar eylemleri’ni etkinleştir.';
  }

  @override
  String get healthHostAsks => 'İlk seferde burada sorar';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac’te',
        'windows': 'Bu bilgisayarda',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 eylemler kapalı';
  }

  @override
  String get healthHostOffHelp =>
      'Ayarlar → Kontrol’de Bilgisayar eylemleri’ni aç.';

  @override
  String get leaveTitle => 'Telefonun uzaklaşınca kilitle';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac’i',
        'windows': 'bu bilgisayarı',
        'other': 'bu bilgisayarı',
      },
    );
    return '$device uzaklaşınca $_temp0 kilitle';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '1 dakika',
    );
    return '$device Wi-Fi ağından düşüp $_temp0 geri gelmediğinde.';
  }

  @override
  String get leaveAfter => 'Kilitlenme süresi';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '1 dakika',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Bir dakika boyunca klavyeye veya fareye kimse dokunmayana kadar bekler, sonra vazgeçmen için 10 saniye verir. Kilidi asla açmaz. Ferret’i telefonda duraklatmak uzaklaşmak sayılmaz.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac’i',
        'windows': 'Bu bilgisayarı',
        'other': 'Bu bilgisayarı',
      },
    );
    return '$_temp0 telefon uzaklaşınca kilitlemek için bir Android telefon eşleştir. iPhone bunu yapamaz: iOS, Ferret’i arka planda durdurur, yani hep uzaktaymış gibi görünür.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'other': 'Bu bilgisayar',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '1 saniye',
    );
    return '$_temp0 $_temp1 içinde kilitleniyor';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device uzaklaştı. Hâlâ buradaysan vazgeç.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0 kilitleniyor: $device uzaklaştı';
  }

  @override
  String get leaveNoticeBody => 'Kilitsiz kalması için vazgeç.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Bu Mac',
        'windows': 'Bu bilgisayar',
        'other': 'Bu bilgisayar',
      },
    );
    return '$_temp0 kilitlendi: $device uzaklaştı';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakikadır',
      one: '1 dakikadır',
    );
    return '$_temp0 uzakta, klavyenin başında kimse yok';
  }

  @override
  String leaveCancelled(String device) {
    return '$device uzaklaştı ama kilitlenmedi';
  }

  @override
  String get leaveCancelledDetail => 'Kilitlemekten vazgeçtin';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'bu Mac',
        'windows': 'bu bilgisayar',
        'other': 'bu bilgisayar',
      },
    );
    return '$device uzaklaştı ama $_temp0 kilitlenemedi';
  }

  @override
  String get leaveFailedDetail => 'Sistem izin vermedi. Elle kilitle.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '1 dakika',
    );
    return '$_temp0 uzakta kaldıktan sonra, klavyenin başında kimse yokken';
  }
}
