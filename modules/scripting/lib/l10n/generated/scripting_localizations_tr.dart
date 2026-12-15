// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class ScriptingLocalizationsTr extends ScriptingLocalizations {
  ScriptingLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Betikler';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return '$device üzerindeki bir betikten bildirim';
  }

  @override
  String permissionLabel(String device) {
    return '$device üzerindeki betikler burada bildirim gösterebilsin';
  }

  @override
  String get permissionDetail =>
      'ferret-cli notify için. Sen açana kadar kapalı.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Bu Mac’teki',
        'windows': 'Bu bilgisayardaki',
        'other': 'Bu bilgisayardaki',
      },
    );
    return '$_temp0 betikler, ferret-cli watch ile Ferret’in yaptıklarını izleyebilir ve kancalarla tepki verebilir: aşağıdaki klasörde, device.connected gibi bir olayın adını taşıyan çalıştırılabilir bir dosya.';
  }

  @override
  String get hooksFolder => 'Kancalar klasörü';

  @override
  String get hooksNone => 'Henüz kanca yok.';

  @override
  String hooksActive(String events) {
    return 'Çalışan kancalar: $events';
  }

  @override
  String get hooksPrivacy =>
      'Kancalar kopyalanan metni veya bildirim metnini asla almaz; o cihazın önizlemeleri kapalıyken ad da almaz.';

  @override
  String get copyPath => 'Yolu kopyala';

  @override
  String get checkAgain => 'Tekrar denetle';

  @override
  String failureTitle(String source) {
    return '$source bunu yapamadı';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret $device cihazına ulaşamadı';
  }

  @override
  String failureNotConnected(String device) {
    return '$device şu an bağlı değil.';
  }

  @override
  String failureUnknownDevice(String device) {
    return '$device adında eşleştirilmiş cihaz yok.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Birkaç cihaz $device adına uyuyor. Adının daha fazlasını yaz.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device burada betiklerden bildirim almıyor.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device cihazında bu adda bir eylem yok.';
  }

  @override
  String failureNothingPlaying(String device) {
    return '$device üzerinde çalan bir şey yok.';
  }

  @override
  String failureLockOff(String device) {
    return '$device, bu telefonun onu kilitlemesine izin vermiyor.';
  }

  @override
  String get failurePaused => 'Ferret duraklatıldı.';

  @override
  String failureBusy(String device) {
    return '$device meşgul. Biraz sonra tekrar dene.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device bunu yapamıyor.';
  }

  @override
  String get failureOther => 'Olmadı. Eylemin ayarlarını kontrol et.';
}
