// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class MediaLocalizationsFr extends MediaLocalizations {
  MediaLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Médias';

  @override
  String nowPlayingOn(String device) {
    return 'En lecture sur $device';
  }

  @override
  String pausedOn(String device) {
    return 'En pause sur $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app sur $device';
  }

  @override
  String get settingsPauseOnCall => 'Mettre en pause pendant les appels';

  @override
  String get settingsPauseOnCallBody =>
      'Met en pause ce qui est lu sur cet appareil quand un appel sonne ou est en cours, puis relance la lecture ensuite.';

  @override
  String get play => 'Lecture';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Suivant';

  @override
  String get previous => 'Précédent';

  @override
  String get continueHere => 'Continuer ici';

  @override
  String get continueOpening => 'Ouverture…';

  @override
  String get continueFromStart => 'S’ouvre depuis le début';

  @override
  String continueNoLink(String app) {
    return 'Impossible de l’ouvrir ici. $app n’a pas partagé de lien.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Aucune appli ici n’a pu l’ouvrir. La lecture continue sur $device.';
  }

  @override
  String playerGone(String device) {
    return 'Ce lecteur s’est fermé sur $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device n’a pas répondu. Sur $device : ouvrez Ferret, puis réessayez.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device ne partage plus ses médias. Sur $device : Réglages → Continuer et médias → Partager mes médias.';
  }

  @override
  String get commandUnsupported => 'Ce lecteur ne peut pas faire cela.';

  @override
  String commandFailed(String device) {
    return 'Le lecteur de $device n’a pas répondu. Réessayez.';
  }

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get settingsShare => 'Partager mes médias';

  @override
  String get settingsShareBody =>
      'Vos autres appareils voient ce qui est lu ici et peuvent le contrôler.';

  @override
  String get settingsShowRemote => 'Afficher les médias des autres appareils';

  @override
  String get settingsShowRemoteBody =>
      'Ce qui est lu sur vos autres appareils, avec les commandes et Continuer ici.';

  @override
  String get summaryShowsAndShares => 'Affiche et partage ce qui est lu';

  @override
  String get summaryShows => 'Affiche ce que vos appareils lisent';

  @override
  String get summaryShares => 'Partage ce qui est lu ici';

  @override
  String get summaryOff => 'Désactivé';

  @override
  String healthUnsupported(String name) {
    return 'Une mise à jour de Ferret est nécessaire sur $name';
  }

  @override
  String get healthShowsTheirs => 'Partage ce qui est lu.';

  @override
  String get healthNothingPlaying => 'Rien en lecture pour l’instant';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'ce Mac',
        'android': 'ce téléphone',
        'ios': 'cet iPhone',
        'windows': 'cet ordinateur',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$name voit ce qui est lu sur $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'ce Mac',
        'android': 'ce téléphone',
        'ios': 'cet iPhone',
        'windows': 'cet ordinateur',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Partage ce qui est lu. $name voit ce qui est lu sur $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'ce Mac',
        'android': 'ce téléphone',
        'ios': 'cet iPhone',
        'windows': 'cet ordinateur',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Ferret ne voit pas ce qui est lu sur $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'ce Mac',
        'android': 'ce téléphone',
        'ios': 'cet iPhone',
        'windows': 'cet ordinateur',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Désactivé sur $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'ce Mac',
        'android': 'ce téléphone',
        'ios': 'cet iPhone',
        'windows': 'cet ordinateur',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Non partagé depuis $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Réglages → Continuer et médias → Afficher les médias des autres appareils';

  @override
  String get healthShareHelp =>
      'Réglages → Continuer et médias → Partager mes médias';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Ferret a besoin de l’accès aux notifications pour voir ce qui est lu sur $_temp0. Il ne lit ici que les commandes multimédias.';
  }

  @override
  String get accessMacos =>
      'macOS demande une fois d’autoriser Ferret à contrôler Musique et Spotify.';

  @override
  String get accessDenied =>
      'Ferret ne peut pas encore contrôler Musique ni Spotify. Autorisez-le dans Réglages Système, Confidentialité et sécurité, Automatisation.';

  @override
  String get accessAllow => 'Autoriser l’accès';

  @override
  String get accessOpenSettings => 'Ouvrir les réglages';

  @override
  String get accessCheckAgain => 'Vérifier à nouveau';

  @override
  String get limitMacos =>
      'Sur un Mac, Ferret voit Musique et Spotify. macOS ne permet pas aux applis de voir d’autres lecteurs.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'L’iPad ne permet',
        'other': 'L’iPhone ne permet',
      },
    );
    return '$_temp0 pas aux applis de voir ce que lisent les autres applis. Vous pouvez toujours voir et contrôler les médias de vos autres appareils.';
  }

  @override
  String get limitWindows =>
      'Ferret voit les lecteurs qui apparaissent dans les commandes multimédias de Windows. Le volume reste sur cet ordinateur.';

  @override
  String get limitLinux =>
      'Ferret voit les lecteurs compatibles MPRIS, comme la plupart des lecteurs Linux.';

  @override
  String get back => 'Retour';

  @override
  String get nowPlayingShort => 'En lecture';

  @override
  String controlMediaOn(String device) {
    return 'Contrôler ce qui est lu sur $device';
  }
}
