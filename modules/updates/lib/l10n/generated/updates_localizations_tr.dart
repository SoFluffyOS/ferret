// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class UpdatesLocalizationsTr extends UpdatesLocalizations {
  UpdatesLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Güncellemeler';

  @override
  String get checkSwitch => 'Güncellemeleri denetle';

  @override
  String get checkSwitchBody =>
      'Ferret günde bir kez GitHub’dan en yeni sürümünü sorar. Senin veya cihazlarının hakkında hiçbir şey göndermez.';

  @override
  String get betaSwitch => 'Beta sürümlerini dahil et';

  @override
  String get betaSwitchBody =>
      'Sıradakini herkesten önce dene. Betalarda pürüzler olabilir.';

  @override
  String get checkNow => 'Şimdi denetle';

  @override
  String get checkNowTooltip =>
      'GitHub’dan Ferret’in en yeni sürümünü şimdi sor';

  @override
  String get checking => 'Denetleniyor…';

  @override
  String upToDate(String version) {
    return 'Ferret $version en yeni sürüm.';
  }

  @override
  String get checkFailed =>
      'GitHub’a ulaşılamadı. Daha sonra tekrar dene. İş ağında bir vekil sunucu veya güvenlik duvarı engelliyor olabilir.';

  @override
  String statusOff(String version) {
    return 'Ferret güncellemeleri denetlemiyor. Sürümün $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version hazır';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version çıktı';
  }

  @override
  String youHave(String version) {
    return 'Sürümün $version';
  }

  @override
  String get packageManager =>
      'Paket yöneticin veya yazılım merkezinle güncelle.';

  @override
  String get manualInstall => 'Yüklemek için web sitesinden indir.';

  @override
  String get install => 'Yükle';

  @override
  String installTooltip(String version) {
    return 'Ferret $version sürümünü indir, denetle ve yükle, sonra yeniden başlat';
  }

  @override
  String get whatsNew => 'Yenilikler';

  @override
  String whatsNewTitle(String version) {
    return 'Ferret $version yenilikleri';
  }

  @override
  String get noNotes => 'Bu sürüm notsuz geldi.';

  @override
  String get later => 'Sonra';

  @override
  String get close => 'Kapat';

  @override
  String get downloadPage => 'İndirme sayfası';

  @override
  String get downloadPageTooltip =>
      'Ferret’in indirme sayfasını tarayıcında aç';

  @override
  String downloading(int percent) {
    return 'İndiriliyor… %$percent';
  }

  @override
  String get downloadingNoSize => 'İndiriliyor…';

  @override
  String get verifying => 'İndirilen dosya denetleniyor…';

  @override
  String get installing => 'Yükleniyor…';

  @override
  String get restarting => 'Ferret birazdan yeniden başlayacak.';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get notInstalled => 'Güncelleme yüklenmedi';

  @override
  String get downloadFailed =>
      'İndirme tamamlanmadı. Bağlantını kontrol et ve tekrar dene.';

  @override
  String get noFile => 'Bu sürümde henüz bu sistem için dosya yok.';

  @override
  String get checksumMissing =>
      'Bu sürüm dosya için bir sağlama toplamı belirtmiyor, bu yüzden Ferret denetleyemiyor. Hiçbir şey yüklenmedi.';

  @override
  String get checksumMismatch =>
      'İndirilen dosya GitHub’daki sağlama toplamıyla eşleşmiyor; hasarlı veya değiştirilmiş olabilir. Hiçbir şey yüklenmedi.';

  @override
  String get notSigned =>
      'İndirilen dosya düzgün imzalanmamış. Hiçbir şey yüklenmedi.';

  @override
  String get wrongPublisher =>
      'İndirilen dosya Ferret’in geliştiricisi tarafından imzalanmamış. Hiçbir şey yüklenmedi.';

  @override
  String get notNotarized =>
      'Apple bu dosyayı denetlememiş (noter onayı yok). Hiçbir şey yüklenmedi.';

  @override
  String get unsignedHere =>
      'Ferret’in bu kopyası imzasız, bu yüzden güncellemeyi kimin yaptığını anlayamıyor. İndirme sayfasından yükle.';

  @override
  String get installFailed =>
      'Ferret güncellemeyi yükleyemedi. İndirme sayfasından yükle.';

  @override
  String get permissionTitle =>
      'Ferret’in kendi güncellemesini yüklemesine izin ver';

  @override
  String get permissionBody =>
      'Android bir kez sorar. Ferret yalnızca kendi güncellemelerini, önce denetleyerek yükler.';

  @override
  String get openSettings => 'Ayarlar’ı aç';

  @override
  String get openSettingsTooltip =>
      'Ferret için Android’in Bilinmeyen uygulamaları yükle düğmesini aç';

  @override
  String get confirmOnPhone => 'Güncellemeyi Android’in isteminde onayla.';

  @override
  String get showPrompt => 'İstemi göster';

  @override
  String get showPromptTooltip => 'Android’in yükleme istemini tekrar göster';

  @override
  String get dragTitle => 'Ferret’i Uygulamalar’a sürükle';

  @override
  String get dragBody =>
      'Ferret, yönetici olmadan o klasörde kendini değiştiremiyor; bu yüzden denetlenmiş güncelleme Finder’da açık.';

  @override
  String get openPlayStore => 'Play Store\'u aç';

  @override
  String get openPlayStoreTooltip => 'Ferret\'i Play Store\'da güncelle';

  @override
  String get playStoreInstall =>
      'Google Play\'den güncelleyin. Orada görünmesi bir gün sürebilir.';
}
