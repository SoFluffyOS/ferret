// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class PhotosLocalizationsPl extends PhotosLocalizations {
  PhotosLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Zdjęcia';

  @override
  String get back => 'Wstecz';

  @override
  String get autoScreenshots => 'Nowe zrzuty ekranu docierają same';

  @override
  String autoScreenshotsBody(String device) {
    return 'Każdy zrzut ekranu zrobiony na urządzeniu $device trafia tutaj, gdy Ferret działa na obu urządzeniach.';
  }

  @override
  String get recent => 'Ostatnie';

  @override
  String get select => 'Zaznacz';

  @override
  String get cancel => 'Anuluj';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zapisz $count zdjęcia',
      many: 'Zapisz $count zdjęć',
      few: 'Zapisz $count zdjęcia',
      one: 'Zapisz $count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Zapisz';

  @override
  String get saving => 'Zapisywanie…';

  @override
  String get openSaved => 'Otwórz';

  @override
  String get revealSaved => 'Pokaż w folderze';

  @override
  String get revealSavedFinder => 'Pokaż w Finderze';

  @override
  String get saved => 'Zapisano w Twoim folderze odbioru.';

  @override
  String get saveFailed => 'Nie udało się zapisać. Spróbuj ponownie.';

  @override
  String limited(String device) {
    return '$device udostępnia tylko wybrane przez Ciebie zdjęcia.';
  }

  @override
  String get allowMore => 'Zezwól na więcej zdjęć';

  @override
  String loading(String device) {
    return 'Wczytywanie zdjęć z urządzenia $device…';
  }

  @override
  String offline(String device) {
    return '$device jest offline. Jego zdjęcia pojawią się tutaj, gdy wróci.';
  }

  @override
  String unsupported(String device) {
    return '$device potrzebuje nowszego Ferret, aby udostępniać zdjęcia.';
  }

  @override
  String failed(String device) {
    return '$device nie odpowiada.';
  }

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String notAllowedTitle(String device) {
    return '$device jeszcze nie udostępnia tutaj swoich zdjęć';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Twoje zdjęcia zostają na telefonie, dopóki na to nie zezwolisz. Na urządzeniu $device otwórz w Ferret $_temp0 i włącz przełącznik zdjęć w sekcji Do czego może używać.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret na urządzeniu $device jeszcze nie widzi zdjęć';
  }

  @override
  String noPermissionBody(String device) {
    return 'Telefon nie dał Ferret dostępu do zdjęć. Zezwól na to na urządzeniu $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Zapytaj na urządzeniu $device';
  }

  @override
  String get askShort => 'Poproś o dostęp';

  @override
  String askedOnDevice(String device) {
    return 'Na urządzeniu $device czeka powiadomienie.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Otwórz Ferret na urządzeniu $device, aby zobaczyć zdjęcia';
  }

  @override
  String unavailableBody(String device) {
    return '$device udostępnia zdjęcia tylko wtedy, gdy jest tam otwarty Ferret.';
  }

  @override
  String empty(String device) {
    return 'Na urządzeniu $device nie ma jeszcze zdjęć.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Zdjęcia z urządzenia $device są teraz ukryte na $_temp0.';
  }

  @override
  String kindPhoto(String date) {
    return 'Zdjęcie, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Zrzut ekranu, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Wideo, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zapisywanie $count zdjęcia z urządzenia $device',
      many: 'Zapisywanie $count zdjęć z urządzenia $device',
      few: 'Zapisywanie $count zdjęć z urządzenia $device',
      one: 'Zapisywanie zdjęcia z urządzenia $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zapisano $count zdjęcia z urządzenia $device',
      many: 'Zapisano $count zdjęć z urządzenia $device',
      few: 'Zapisano $count zdjęcia z urządzenia $device',
      one: 'Zapisano zdjęcie z urządzenia $device',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Zrzut ekranu z urządzenia $device';
  }

  @override
  String activityFailed(String device) {
    return 'Nie udało się zapisać zdjęć z urządzenia $device';
  }

  @override
  String get activityInFolder => 'W Twoim folderze odbioru';

  @override
  String failOffline(String device) {
    return 'Urządzenie $device przeszło w tryb offline.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'temu Macowi',
        'windows': 'temu komputerowi',
        'other': 'temu komputerowi',
      },
    );
    return '$device nie udostępnia zdjęć $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret na urządzeniu $device nie może czytać zdjęć.';
  }

  @override
  String failMissing(String device) {
    return 'Tych zdjęć nie ma już na urządzeniu $device.';
  }

  @override
  String get failOther => 'Transfer został zatrzymany. Spróbuj ponownie.';

  @override
  String permissionLabel(String device) {
    return 'Pozwól urządzeniu $device widzieć Twoje zdjęcia';
  }

  @override
  String permissionDetail(String device) {
    return 'Ostatnie zdjęcia i zrzuty ekranu, gdy Ferret działa. $device może je oglądać i zapisywać, ale nigdy usuwać.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret widzi tylko wybrane przez Ciebie zdjęcia. Zmień to w Ustawienia → Zdjęcia.';

  @override
  String get permissionDetailDenied =>
      'Dostęp do zdjęć dla Ferret jest wyłączony. Włącz go w Ustawienia → Zdjęcia.';

  @override
  String noticeAskTitle(String device) {
    return '$device chce zobaczyć Twoje zdjęcia';
  }

  @override
  String get noticeAskBody => 'Stuknij, aby wybrać, co może zobaczyć.';

  @override
  String get settingsFull => 'Ferret widzi wszystkie Twoje zdjęcia.';

  @override
  String get settingsLimited =>
      'Ferret widzi tylko wybrane przez Ciebie zdjęcia.';

  @override
  String get settingsDenied => 'Dostęp do zdjęć dla Ferret jest wyłączony.';

  @override
  String get settingsNotAsked =>
      'Ferret poprosi o dostęp do zdjęć, gdy udostępnisz zdjęcia komputerowi.';

  @override
  String get settingsUnavailable => 'Teraz nie można odczytać zdjęć.';

  @override
  String get allowPhotos => 'Zezwól na zdjęcia';

  @override
  String get openSettings => 'Otwórz Ustawienia';

  @override
  String get settingsPerDevice =>
      'Wybierz, które komputery widzą Twoje zdjęcia, na stronie każdego komputera, w sekcji Do czego może używać. Stąd nigdy nic nie jest usuwane.';

  @override
  String settingsSharing(String devices) {
    return 'Udostępnione: $devices';
  }

  @override
  String get settingsSharingNone => 'Nie udostępniono żadnemu komputerowi.';

  @override
  String get dragHint =>
      'Przeciągnij zdjęcie do dowolnej aplikacji, aby je tam upuścić.';
}
