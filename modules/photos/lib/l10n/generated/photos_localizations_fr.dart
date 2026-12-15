// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class PhotosLocalizationsFr extends PhotosLocalizations {
  PhotosLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Photos';

  @override
  String get back => 'Retour';

  @override
  String get autoScreenshots =>
      'Les nouvelles captures d’écran arrivent toutes seules';

  @override
  String autoScreenshotsBody(String device) {
    return 'Chaque capture d’écran faite sur $device arrive ici tant que Ferret est ouvert sur les deux appareils.';
  }

  @override
  String get recent => 'Récentes';

  @override
  String get select => 'Sélectionner';

  @override
  String get cancel => 'Annuler';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrer $count photos',
      one: 'Enregistrer $count photo',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Enregistrer';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get openSaved => 'Ouvrir';

  @override
  String get revealSaved => 'Afficher dans le dossier';

  @override
  String get revealSavedFinder => 'Afficher dans le Finder';

  @override
  String get saved => 'Enregistré dans votre dossier de réception.';

  @override
  String get saveFailed => 'Impossible de l’enregistrer. Réessayez.';

  @override
  String limited(String device) {
    return '$device ne partage que les photos que vous avez choisies.';
  }

  @override
  String get allowMore => 'Autoriser plus de photos';

  @override
  String loading(String device) {
    return 'Chargement des photos de $device…';
  }

  @override
  String offline(String device) {
    return '$device est hors connexion. Ses photos apparaîtront ici à son retour.';
  }

  @override
  String unsupported(String device) {
    return '$device a besoin d’une version plus récente de Ferret pour partager des photos.';
  }

  @override
  String failed(String device) {
    return '$device n’a pas répondu.';
  }

  @override
  String get tryAgain => 'Réessayer';

  @override
  String notAllowedTitle(String device) {
    return '$device ne partage pas encore ses photos ici';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Vos photos restent sur le téléphone tant que vous ne l’autorisez pas. Sur $device, ouvrez $_temp0 dans Ferret et activez l’option des photos sous Ce qu’il peut utiliser.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret sur $device ne voit pas encore les photos';
  }

  @override
  String noPermissionBody(String device) {
    return 'Le téléphone n’a pas donné à Ferret l’accès aux photos. Autorisez-le sur $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Demander sur $device';
  }

  @override
  String get askShort => 'Demander l’accès';

  @override
  String askedOnDevice(String device) {
    return 'Une notification attend sur $device.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Ouvrez Ferret sur $device pour voir les photos';
  }

  @override
  String unavailableBody(String device) {
    return '$device ne partage ses photos que tant que Ferret est ouvert dessus.';
  }

  @override
  String empty(String device) {
    return 'Pas encore de photos sur $device.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Les photos de $device sont masquées sur $_temp0 pour le moment.';
  }

  @override
  String kindPhoto(String date) {
    return 'Photo, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Capture d’écran, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Vidéo, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrement de $count photos de $device',
      one: 'Enregistrement d’une photo de $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos de $device enregistrées',
      one: 'Une photo de $device enregistrée',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Capture d’écran de $device';
  }

  @override
  String activityFailed(String device) {
    return 'Impossible d’enregistrer les photos de $device';
  }

  @override
  String get activityInFolder => 'Dans votre dossier de réception';

  @override
  String failOffline(String device) {
    return '$device est passé hors connexion.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device ne partage pas ses photos avec $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret sur $device ne peut pas lire les photos.';
  }

  @override
  String failMissing(String device) {
    return 'Ces photos ne sont plus sur $device.';
  }

  @override
  String get failOther => 'Le transfert s’est arrêté. Réessayez.';

  @override
  String permissionLabel(String device) {
    return 'Laisser $device voir vos photos';
  }

  @override
  String permissionDetail(String device) {
    return 'Photos et captures d’écran récentes, tant que Ferret est ouvert. $device peut regarder et enregistrer, jamais supprimer.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret ne voit que les photos que vous avez choisies. Modifiez cela dans Réglages, Photos.';

  @override
  String get permissionDetailDenied =>
      'L’accès aux photos est désactivé pour Ferret. Activez-le dans Réglages, Photos.';

  @override
  String noticeAskTitle(String device) {
    return '$device veut voir vos photos';
  }

  @override
  String get noticeAskBody => 'Appuyez pour choisir ce qu’il peut voir.';

  @override
  String get settingsFull => 'Ferret peut voir toutes vos photos.';

  @override
  String get settingsLimited =>
      'Ferret ne voit que les photos que vous avez choisies.';

  @override
  String get settingsDenied => 'L’accès aux photos est désactivé pour Ferret.';

  @override
  String get settingsNotAsked =>
      'Ferret demande l’accès aux photos quand vous partagez des photos avec un ordinateur.';

  @override
  String get settingsUnavailable =>
      'Impossible de lire les photos pour le moment.';

  @override
  String get allowPhotos => 'Autoriser les photos';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get settingsPerDevice =>
      'Choisissez quels ordinateurs voient vos photos sur la page de chaque ordinateur, sous Ce qu’il peut utiliser. Rien n’est jamais supprimé d’ici.';

  @override
  String settingsSharing(String devices) {
    return 'Partagé avec : $devices';
  }

  @override
  String get settingsSharingNone => 'Non partagé avec un ordinateur.';

  @override
  String get dragHint =>
      'Faites glisser une photo dans n’importe quelle appli pour l’y déposer.';
}
