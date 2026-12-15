// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class PhotosLocalizationsIt extends PhotosLocalizations {
  PhotosLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Foto';

  @override
  String get back => 'Indietro';

  @override
  String get autoScreenshots => 'I nuovi screenshot arrivano da soli';

  @override
  String autoScreenshotsBody(String device) {
    return 'Ogni screenshot che fai su $device arriva qui mentre Ferret è attivo su entrambi.';
  }

  @override
  String get recent => 'Recenti';

  @override
  String get select => 'Seleziona';

  @override
  String get cancel => 'Annulla';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salva $count foto',
      one: 'Salva 1 foto',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Salva';

  @override
  String get saving => 'Salvataggio…';

  @override
  String get openSaved => 'Apri';

  @override
  String get revealSaved => 'Mostra nella cartella';

  @override
  String get revealSavedFinder => 'Mostra nel Finder';

  @override
  String get saved => 'Salvato nella cartella di ricezione.';

  @override
  String get saveFailed => 'Impossibile salvarla. Riprova.';

  @override
  String limited(String device) {
    return '$device condivide solo le foto che hai scelto.';
  }

  @override
  String get allowMore => 'Consenti altre foto';

  @override
  String loading(String device) {
    return 'Caricamento delle foto da $device…';
  }

  @override
  String offline(String device) {
    return '$device è offline. Le sue foto compaiono qui quando torna.';
  }

  @override
  String unsupported(String device) {
    return '$device ha bisogno di una versione più recente di Ferret per condividere le foto.';
  }

  @override
  String failed(String device) {
    return '$device non ha risposto.';
  }

  @override
  String get tryAgain => 'Riprova';

  @override
  String notAllowedTitle(String device) {
    return '$device non condivide ancora le sue foto qui';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Le tue foto restano sul telefono finché non lo consenti. Su $device, apri $_temp0 in Ferret e attiva l’interruttore delle foto sotto Cosa può usare.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret su $device non può ancora vedere le foto';
  }

  @override
  String noPermissionBody(String device) {
    return 'Il telefono non ha dato a Ferret l’accesso alle foto. Consentilo su $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Chiedi su $device';
  }

  @override
  String get askShort => 'Chiedi l’accesso';

  @override
  String askedOnDevice(String device) {
    return 'Una notifica è in attesa su $device.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Apri Ferret su $device per vedere le foto';
  }

  @override
  String unavailableBody(String device) {
    return '$device condivide le foto solo mentre Ferret è aperto.';
  }

  @override
  String empty(String device) {
    return 'Ancora nessuna foto su $device.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Le foto di $device sono nascoste al momento su $_temp0.';
  }

  @override
  String kindPhoto(String date) {
    return 'Foto, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Screenshot, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Video, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salvataggio di $count foto da $device',
      one: 'Salvataggio di una foto da $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salvate $count foto da $device',
      one: 'Salvata una foto da $device',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Screenshot da $device';
  }

  @override
  String activityFailed(String device) {
    return 'Impossibile salvare le foto da $device';
  }

  @override
  String get activityInFolder => 'Nella cartella di ricezione';

  @override
  String failOffline(String device) {
    return '$device è andato offline.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device non condivide le foto con $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret su $device non può leggere le foto.';
  }

  @override
  String failMissing(String device) {
    return 'Quelle foto non sono più su $device.';
  }

  @override
  String get failOther => 'Il trasferimento si è interrotto. Riprova.';

  @override
  String permissionLabel(String device) {
    return 'Lascia che $device veda le tue foto';
  }

  @override
  String permissionDetail(String device) {
    return 'Foto e screenshot recenti, mentre Ferret è attivo. $device può guardare e salvare, mai eliminare.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret vede solo le foto che hai scelto. Cambialo in Impostazioni, Foto.';

  @override
  String get permissionDetailDenied =>
      'L’accesso alle foto è disattivato per Ferret. Attivalo in Impostazioni, Foto.';

  @override
  String noticeAskTitle(String device) {
    return '$device vuole vedere le tue foto';
  }

  @override
  String get noticeAskBody => 'Tocca per scegliere cosa può vedere.';

  @override
  String get settingsFull => 'Ferret può vedere tutte le tue foto.';

  @override
  String get settingsLimited => 'Ferret vede solo le foto che hai scelto.';

  @override
  String get settingsDenied => 'L’accesso alle foto è disattivato per Ferret.';

  @override
  String get settingsNotAsked =>
      'Ferret chiede l’accesso alle foto quando condividi le foto con un computer.';

  @override
  String get settingsUnavailable =>
      'Al momento non è possibile leggere le foto.';

  @override
  String get allowPhotos => 'Consenti le foto';

  @override
  String get openSettings => 'Apri Impostazioni';

  @override
  String get settingsPerDevice =>
      'Scegli quali computer vedono le tue foto nella pagina di ciascun computer, sotto Cosa può usare. Da qui non viene mai eliminato nulla.';

  @override
  String settingsSharing(String devices) {
    return 'Condivise con: $devices';
  }

  @override
  String get settingsSharingNone => 'Non condivise con nessun computer.';

  @override
  String get dragHint =>
      'Trascina una foto in qualsiasi app per rilasciarla lì.';
}
