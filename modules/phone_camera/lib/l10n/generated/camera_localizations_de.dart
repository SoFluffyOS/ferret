// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CameraLocalizationsDe extends CameraLocalizations {
  CameraLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Kamera';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get scanDocument => 'Dokument scannen';

  @override
  String askPhotoTitle(String device) {
    return '$device möchte ein Foto';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device möchte einen Dokumentenscan';
  }

  @override
  String get askBody => 'Es wird nichts aufgenommen, bevor du auslöst.';

  @override
  String get askCapturing => 'Die Kamera ist geöffnet.';

  @override
  String get askTakePhoto => 'Foto aufnehmen';

  @override
  String get askScan => 'Scannen';

  @override
  String get askNotNow => 'Nicht jetzt';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Tippe, um auf $_temp0 zu antworten.';
  }

  @override
  String activityWaiting(String device) {
    return 'Warten auf ein Foto von $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Warten auf einen Scan von $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Nimm es auf $device auf.';
  }

  @override
  String activityReceiving(String device) {
    return 'Das Bild von $device wird abgerufen';
  }

  @override
  String activityPhoto(String device) {
    return 'Foto von $device';
  }

  @override
  String activityScan(String device) {
    return 'Scan von $device';
  }

  @override
  String get activityOnClipboard => 'In deiner Zwischenablage';

  @override
  String get activityInFolder => 'In deinem Ordner für empfangene Dateien';

  @override
  String get copy => 'Kopieren';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String endDeclined(String device) {
    return '$device hat „Nicht jetzt“ gewählt';
  }

  @override
  String endCancelled(String device) {
    return 'Auf $device wurde kein Bild aufgenommen';
  }

  @override
  String endUnsupported(String device) {
    return '$device kann das nicht aufnehmen';
  }

  @override
  String get endUnsupportedDetail =>
      'Es hat keine Kamera, die Ferret öffnen kann, oder keinen Dokumentenscanner.';

  @override
  String endNoPermission(String device) {
    return 'Kein Kamerazugriff auf $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Erlaube Ferret die Kamera in den Einstellungen des Telefons.';

  @override
  String endBusy(String device) {
    return 'Die Kamera auf $device ist schon geöffnet';
  }

  @override
  String endOffline(String device) {
    return '$device ist nicht verbunden';
  }

  @override
  String endFailed(String device) {
    return 'Das Bild von $device ist nicht angekommen';
  }

  @override
  String endExpired(String device) {
    return 'Auf $device hat niemand das Foto aufgenommen';
  }
}
