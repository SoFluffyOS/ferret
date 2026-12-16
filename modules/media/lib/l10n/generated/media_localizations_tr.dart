// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class MediaLocalizationsTr extends MediaLocalizations {
  MediaLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Medya';

  @override
  String nowPlayingOn(String device) {
    return '$device üzerinde çalıyor';
  }

  @override
  String pausedOn(String device) {
    return '$device üzerinde duraklatıldı';
  }

  @override
  String playerOn(String app, String device) {
    return '$device üzerinde $app';
  }

  @override
  String get settingsPauseOnCall => 'Aramalarda duraklat';

  @override
  String get settingsPauseOnCallBody =>
      'Bir arama çalarken veya sürerken bu cihazda çalanı duraklatır, sonra yeniden oynatır.';

  @override
  String get play => 'Oynat';

  @override
  String get pause => 'Duraklat';

  @override
  String get next => 'Sonraki';

  @override
  String get previous => 'Önceki';

  @override
  String get continueHere => 'Burada devam et';

  @override
  String get continueOpening => 'Açılıyor…';

  @override
  String get continueFromStart => 'Baştan açılır';

  @override
  String continueNoLink(String app) {
    return 'Bu burada açılamıyor. $app bunun için bir bağlantı paylaşmadı.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Buradaki hiçbir uygulama bunu açamadı. $device üzerinde çalmaya devam ediyor.';
  }

  @override
  String playerGone(String device) {
    return 'Bu oynatıcı $device üzerinde kapandı.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device yanıt vermedi. $device üzerinde: Ferret’i aç, sonra tekrar dene.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device medyasını paylaşmayı bıraktı. $device üzerinde: Ayarlar → Devam et ve medya → Medyamı paylaş.';
  }

  @override
  String get commandUnsupported => 'Bu oynatıcı bunu yapamıyor.';

  @override
  String commandFailed(String device) {
    return '$device üzerindeki oynatıcı yanıt vermedi. Tekrar dene.';
  }

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get settingsShare => 'Medyamı paylaş';

  @override
  String get settingsShareBody =>
      'Diğer cihazların burada çalanı görür ve denetleyebilir.';

  @override
  String get settingsShowRemote => 'Diğer cihazların medyasını göster';

  @override
  String get settingsShowRemoteBody =>
      'Diğer cihazlarında çalanlar, denetimleri ve Burada devam et ile.';

  @override
  String get summaryShowsAndShares => 'Çalanı gösterir ve paylaşır';

  @override
  String get summaryShows => 'Cihazlarının çaldığını gösterir';

  @override
  String get summaryShares => 'Burada çalanı paylaşır';

  @override
  String get summaryOff => 'Kapalı';

  @override
  String healthUnsupported(String name) {
    return '$name üzerinde Ferret güncellemesi gerekiyor';
  }

  @override
  String get healthShowsTheirs => 'Çalanı paylaşır.';

  @override
  String get healthNothingPlaying => 'Şu an çalan bir şey yok';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'bu Mac’te',
        'android': 'bu telefonda',
        'ios': 'bu iPhone’da',
        'windows': 'bu bilgisayarda',
        'tablet': 'bu tablette',
        'other': 'bu bilgisayarda',
      },
    );
    return '$name, $_temp0 çalanı görüyor.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'bu Mac’te',
        'android': 'bu telefonda',
        'ios': 'bu iPhone’da',
        'windows': 'bu bilgisayarda',
        'tablet': 'bu tablette',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Çalanı paylaşır. $name, $_temp0 çalanı görüyor.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'bu Mac’te',
        'android': 'bu telefonda',
        'ios': 'bu iPhone’da',
        'windows': 'bu bilgisayarda',
        'tablet': 'bu tablette',
        'other': 'bu bilgisayarda',
      },
    );
    return 'Ferret, $_temp0 çalanı göremiyor';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'Bu Mac’te',
        'android': 'Bu telefonda',
        'ios': 'Bu iPhone’da',
        'windows': 'Bu bilgisayarda',
        'tablet': 'Bu tablette',
        'other': 'Bu bilgisayarda',
      },
    );
    return '$_temp0 kapalı';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'Bu Mac’ten',
        'android': 'Bu telefondan',
        'ios': 'Bu iPhone’dan',
        'windows': 'Bu bilgisayardan',
        'tablet': 'Bu tabletten',
        'other': 'Bu bilgisayardan',
      },
    );
    return '$_temp0 paylaşılmıyor';
  }

  @override
  String get healthShowHelp =>
      'Ayarlar → Devam et ve medya → Diğer cihazların medyasını göster';

  @override
  String get healthShareHelp => 'Ayarlar → Devam et ve medya → Medyamı paylaş';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'bu tablette',
        'other': 'bu telefonda',
      },
    );
    return 'Ferret’in $_temp0 çalanı görebilmesi için Bildirim erişimi gerekir. Burada yalnızca medya denetimlerini okur.';
  }

  @override
  String get accessMacos =>
      'macOS, Ferret’in Müzik ve Spotify’ı denetlemesine izin vermek için bir kez sorar.';

  @override
  String get accessDenied =>
      'Ferret henüz Müzik veya Spotify’ı denetleyemiyor. Sistem Ayarları’nda Gizlilik ve Güvenlik → Otomasyon’dan izin ver.';

  @override
  String get accessAllow => 'Erişime izin ver';

  @override
  String get accessOpenSettings => 'Ayarlar’ı aç';

  @override
  String get accessCheckAgain => 'Tekrar denetle';

  @override
  String get limitMacos =>
      'Mac’te Ferret, Müzik ve Spotify’ı görür. macOS, uygulamaların diğer oynatıcıları görmesine izin vermez.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0, uygulamaların diğer uygulamaların çaldığını görmesine izin vermez. Yine de diğer cihazlarındaki medyayı görüp denetleyebilirsin.';
  }

  @override
  String get limitWindows =>
      'Ferret, Windows medya denetimlerinde görünen oynatıcıları görür. Ses bu bilgisayarda kalır.';

  @override
  String get limitLinux =>
      'Ferret, çoğu Linux oynatıcısının desteklediği MPRIS’i destekleyen oynatıcıları görür.';

  @override
  String get back => 'Geri';

  @override
  String get nowPlayingShort => 'Şimdi çalıyor';

  @override
  String controlMediaOn(String device) {
    return '$device üzerinde çalanı denetle';
  }
}
