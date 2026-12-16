// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class CameraLocalizationsIt extends CameraLocalizations {
  CameraLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Fotocamera';

  @override
  String get takePhoto => 'Scatta una foto';

  @override
  String get scanDocument => 'Scansiona un documento';

  @override
  String askPhotoTitle(String device) {
    return '$device vuole una foto';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device vuole la scansione di un documento';
  }

  @override
  String get askBody =>
      'Non viene scattato nulla finché non premi l’otturatore.';

  @override
  String get askCapturing => 'La fotocamera è aperta.';

  @override
  String get askTakePhoto => 'Scatta foto';

  @override
  String get askScan => 'Scansiona';

  @override
  String get askNotNow => 'Non ora';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Tocca per rispondere su $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'In attesa di una foto da $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'In attesa di una scansione da $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Scattala su $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Ricezione dell’immagine da $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Foto da $device';
  }

  @override
  String activityScan(String device) {
    return 'Scansione da $device';
  }

  @override
  String get activityOnClipboard => 'Negli appunti';

  @override
  String get activityInFolder => 'Nella cartella di ricezione';

  @override
  String get copy => 'Copia';

  @override
  String get cancel => 'Annulla';

  @override
  String get tryAgain => 'Riprova';

  @override
  String endDeclined(String device) {
    return '$device ha detto non ora';
  }

  @override
  String endCancelled(String device) {
    return 'Nessuna foto scattata su $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device non può farlo';
  }

  @override
  String get endUnsupportedDetail =>
      'Non ha una fotocamera che Ferret possa aprire, o non ha uno scanner di documenti.';

  @override
  String endNoPermission(String device) {
    return 'Nessun accesso alla fotocamera su $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Consenti la fotocamera a Ferret nelle impostazioni del telefono.';

  @override
  String endBusy(String device) {
    return 'La fotocamera di $device è già aperta';
  }

  @override
  String endOffline(String device) {
    return '$device non è connesso';
  }

  @override
  String endFailed(String device) {
    return 'L’immagine da $device non è arrivata';
  }

  @override
  String endExpired(String device) {
    return 'Nessuno ha scattato la foto su $device';
  }
}
