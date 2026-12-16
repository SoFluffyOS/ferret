// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class CameraLocalizationsFr extends CameraLocalizations {
  CameraLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Appareil photo';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get scanDocument => 'Numériser un document';

  @override
  String askPhotoTitle(String device) {
    return '$device veut une photo';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device veut une numérisation de document';
  }

  @override
  String get askBody =>
      'Rien n’est pris tant que vous n’appuyez pas sur le déclencheur.';

  @override
  String get askCapturing => 'L’appareil photo est ouvert.';

  @override
  String get askTakePhoto => 'Prendre la photo';

  @override
  String get askScan => 'Numériser';

  @override
  String get askNotNow => 'Plus tard';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Appuyez pour répondre sur $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'En attente d’une photo de $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'En attente d’une numérisation de $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Prenez-la sur $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Réception de l’image de $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Photo de $device';
  }

  @override
  String activityScan(String device) {
    return 'Numérisation de $device';
  }

  @override
  String get activityOnClipboard => 'Dans votre presse-papiers';

  @override
  String get activityInFolder => 'Dans votre dossier de réception';

  @override
  String get copy => 'Copier';

  @override
  String get cancel => 'Annuler';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String endDeclined(String device) {
    return '$device a répondu « Plus tard »';
  }

  @override
  String endCancelled(String device) {
    return 'Aucune photo prise sur $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device ne peut pas le faire';
  }

  @override
  String get endUnsupportedDetail =>
      'Il n’a pas d’appareil photo que Ferret peut ouvrir, ni de scanner de documents.';

  @override
  String endNoPermission(String device) {
    return 'Pas d’accès à l’appareil photo sur $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Autorisez l’appareil photo pour Ferret dans les réglages du téléphone.';

  @override
  String endBusy(String device) {
    return 'L’appareil photo de $device est déjà ouvert';
  }

  @override
  String endOffline(String device) {
    return '$device n’est pas connecté';
  }

  @override
  String endFailed(String device) {
    return 'L’image de $device n’est pas arrivée';
  }

  @override
  String endExpired(String device) {
    return 'Personne n’a pris la photo sur $device';
  }
}
