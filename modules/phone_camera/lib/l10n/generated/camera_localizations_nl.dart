// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class CameraLocalizationsNl extends CameraLocalizations {
  CameraLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Camera';

  @override
  String get takePhoto => 'Een foto maken';

  @override
  String get scanDocument => 'Een document scannen';

  @override
  String askPhotoTitle(String device) {
    return '$device wil een foto';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device wil een scan van een document';
  }

  @override
  String get askBody =>
      'Er wordt niets gemaakt tot je op de sluiterknop drukt.';

  @override
  String get askCapturing => 'De camera is open.';

  @override
  String get askTakePhoto => 'Foto maken';

  @override
  String get askScan => 'Scannen';

  @override
  String get askNotNow => 'Niet nu';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Tik om te antwoorden op $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'Wachten op een foto van $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Wachten op een scan van $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Maak hem op $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Afbeelding ophalen van $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Foto van $device';
  }

  @override
  String activityScan(String device) {
    return 'Scan van $device';
  }

  @override
  String get activityOnClipboard => 'Op je klembord';

  @override
  String get activityInFolder => 'In je ontvangstmap';

  @override
  String get copy => 'Kopiëren';

  @override
  String get cancel => 'Annuleren';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String endDeclined(String device) {
    return '$device zei niet nu';
  }

  @override
  String endCancelled(String device) {
    return 'Er is geen foto gemaakt op $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device kan dat niet';
  }

  @override
  String get endUnsupportedDetail =>
      'Het heeft geen camera die Ferret kan openen, of geen documentscanner.';

  @override
  String endNoPermission(String device) {
    return 'Geen cameratoegang op $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Sta de camera toe voor Ferret in de instellingen van de telefoon.';

  @override
  String endBusy(String device) {
    return 'De camera op $device is al open';
  }

  @override
  String endOffline(String device) {
    return '$device is niet verbonden';
  }

  @override
  String endFailed(String device) {
    return 'De afbeelding van $device is niet aangekomen';
  }

  @override
  String endExpired(String device) {
    return 'Niemand heeft de foto gemaakt op $device';
  }
}
