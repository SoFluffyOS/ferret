// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class CameraLocalizationsPl extends CameraLocalizations {
  CameraLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Aparat';

  @override
  String get takePhoto => 'Zrób zdjęcie';

  @override
  String get scanDocument => 'Zeskanuj dokument';

  @override
  String askPhotoTitle(String device) {
    return '$device prosi o zdjęcie';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device prosi o skan dokumentu';
  }

  @override
  String get askBody =>
      'Nic nie zostanie zrobione, dopóki nie naciśniesz spustu migawki.';

  @override
  String get askCapturing => 'Aparat jest otwarty.';

  @override
  String get askTakePhoto => 'Zrób zdjęcie';

  @override
  String get askScan => 'Skanuj';

  @override
  String get askNotNow => 'Nie teraz';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Stuknij, aby odpowiedzieć na $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'Czekanie na zdjęcie z urządzenia $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Czekanie na skan z urządzenia $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Zrób je na urządzeniu $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Odbieranie obrazu z urządzenia $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Zdjęcie z urządzenia $device';
  }

  @override
  String activityScan(String device) {
    return 'Skan z urządzenia $device';
  }

  @override
  String get activityOnClipboard => 'W Twoim schowku';

  @override
  String get activityInFolder => 'W Twoim folderze odbioru';

  @override
  String get copy => 'Kopiuj';

  @override
  String get cancel => 'Anuluj';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String endDeclined(String device) {
    return 'Urządzenie $device odpowiedziało: nie teraz';
  }

  @override
  String endCancelled(String device) {
    return 'Nie zrobiono zdjęcia na urządzeniu $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device nie może tego zrobić';
  }

  @override
  String get endUnsupportedDetail =>
      'Nie ma aparatu, który Ferret może otworzyć, albo skanera dokumentów.';

  @override
  String endNoPermission(String device) {
    return 'Brak dostępu do aparatu na urządzeniu $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Zezwól Ferret na używanie aparatu w ustawieniach telefonu.';

  @override
  String endBusy(String device) {
    return 'Aparat na urządzeniu $device jest już otwarty';
  }

  @override
  String endOffline(String device) {
    return 'Brak połączenia z urządzeniem $device';
  }

  @override
  String endFailed(String device) {
    return 'Zdjęcie z urządzenia $device nie dotarło';
  }

  @override
  String endExpired(String device) {
    return 'Nikt nie zrobił zdjęcia na urządzeniu $device';
  }
}
