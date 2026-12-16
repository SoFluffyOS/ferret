// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class HandoffLocalizationsFr extends HandoffLocalizations {
  HandoffLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Continuer';

  @override
  String get cardTitle => 'Continuer';

  @override
  String continueFrom(String title, String device) {
    return 'Continuer « $title » depuis $device';
  }

  @override
  String get open => 'Ouvrir';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get cancel => 'Annuler';

  @override
  String get openFailed =>
      'Cet appareil ne peut pas l’ouvrir. Il faut peut-être une appli qui n’est pas installée ici.';

  @override
  String get openDeferred => 'Ouvrez Ferret pour le continuer.';

  @override
  String get actionSendLink => 'Envoyer un lien…';

  @override
  String get actionSendCurrentPage => 'Envoyer la page actuelle';

  @override
  String sendLinkTitle(String device) {
    return 'Envoyer à $device';
  }

  @override
  String get sendLinkLabel => 'Lien ou texte';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Envoyer';

  @override
  String get sendEmpty => 'Rien à envoyer. Collez un lien ou du texte.';

  @override
  String sendOpened(String device) {
    return 'Ouvert sur $device';
  }

  @override
  String sendSuggested(String device) {
    return 'Sur $device : appuyez sur la notification pour l’ouvrir.';
  }

  @override
  String sendFailed(String device) {
    return '$device n’a pas pu l’ouvrir. Il faut peut-être une appli qui n’est pas installée là-bas.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Impossible de joindre $device. Vérifiez qu’il est allumé et sur le même Wi-Fi.';
  }

  @override
  String get currentPageNone =>
      'Aucune page de navigateur trouvée. Ouvrez une page dans Safari ou un navigateur Chromium, puis réessayez.';

  @override
  String get currentPageDenied =>
      'macOS a empêché Ferret de lire votre navigateur. Autorisez-le dans Réglages Système, Confidentialité et sécurité, Automatisation.';

  @override
  String get currentPageFailed =>
      'Impossible de lire la page du navigateur. Réessayez, ou envoyez le lien avec « Envoyer un lien… ».';

  @override
  String get settingsPassive => 'Suggérer ce que je fais';

  @override
  String get settingsPassiveBody =>
      'Vos autres appareils proposent discrètement de continuer la page que vous consultez. Les suggestions disparaissent au bout de 5 minutes.';

  @override
  String get settingsOpenAutomatically =>
      'Ouvrir tout de suite les liens envoyés';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Désactivé, ce qu’on vous envoie attend dans une notification jusqu’à ce que vous l’ouvriez.';

  @override
  String get settingsBrowserTab => 'Lire la page actuelle du navigateur';

  @override
  String get settingsBrowserTabBody =>
      'Ajoute « Envoyer la page actuelle » et suggère la page que vous quittez. macOS demande une fois par navigateur.';

  @override
  String get settingsAssistantTitle =>
      'Continuer depuis n’importe quelle appli';

  @override
  String get settingsAssistantBody =>
      'Faites de Ferret votre assistant numérique, puis appuyez longuement sur le bouton d’accueil (ou balayez depuis un coin du bas) sur n’importe quel écran pour l’envoyer à un autre appareil. Activez « Utiliser le texte de l’écran » sur la même page de paramètres.';

  @override
  String get settingsAssistantOn => 'Ferret est votre assistant';

  @override
  String get settingsAssistantOff => 'Ferret n’est pas encore votre assistant';

  @override
  String get settingsAssistantOpen => 'Paramètres de l’assistant';

  @override
  String get settingsShareHint =>
      'Vous pouvez aussi partager n’importe quel lien vers « Envoyer avec Ferret » et choisir « Ouvrir sur… ».';

  @override
  String get summaryPassive => 'Propose la page que vous consultez';

  @override
  String get summarySendsOnly => 'Seulement ce que vous envoyez';

  @override
  String get summaryBrowserOff => 'Désactivé';

  @override
  String get summaryNoBrowser => 'Aucun navigateur pour l’instant';

  @override
  String healthUnsupported(String name) {
    return 'Une mise à jour de Ferret est nécessaire sur $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Les liens de $name s’ouvrent tout de suite';
  }

  @override
  String healthWaits(String name) {
    return 'Les liens de $name attendent dans une notification';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name n’a pas reçu le dernier lien que vous avez envoyé';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'Sur $name : ouvrez Ferret, puis envoyez à nouveau le lien.';
  }

  @override
  String noticeTitle(String title) {
    return 'Continuer « $title »';
  }

  @override
  String noticeFrom(String device) {
    return 'De $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Texte copié depuis $device';
  }

  @override
  String noticeSent(String device) {
    return 'Envoyé à $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Impossible d’envoyer à $device';
  }

  @override
  String get noticeNotSentBody =>
      'Vérifiez qu’il est allumé et sur le même Wi-Fi, puis partagez-le à nouveau.';

  @override
  String get noticeNothingToSend =>
      'Il n’y avait rien à continuer dans ce que vous avez partagé.';

  @override
  String get pickDeviceTitle => 'Continuer sur';

  @override
  String get pickDeviceEmpty =>
      'Aucun appareil n’est connecté pour l’instant. Ouvrez Ferret sur votre autre appareil, sur le même Wi-Fi.';

  @override
  String get back => 'Retour';

  @override
  String browserPairTitle(String browser) {
    return 'Autoriser $browser à utiliser Ferret ?';
  }

  @override
  String browserPairBody(String code) {
    return 'Vérifiez que votre navigateur affiche $code. Il pourra alors envoyer des onglets à vos appareils et ouvrir ici les pages qu’ils envoient.';
  }

  @override
  String get browserPairAllow => 'Autoriser';

  @override
  String get browserPairDeny => 'Ne pas autoriser';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Code $code. Ouvrez Ferret pour l’autoriser.';
  }

  @override
  String get settingsBrowserBridge => 'Extension de navigateur';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Permet à l’extension Ferret dans Chrome, Edge, Brave ou Firefox d’envoyer des onglets et d’ouvrir des pages depuis vos appareils. Elle n’écoute que sur $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Pour ajouter un autre navigateur, associez-le depuis la page de réglages de l’extension.';

  @override
  String get browserBridgeFailed =>
      'Ferret n’a pas pu démarrer la connexion au navigateur. Une autre copie de Ferret est peut-être ouverte : quittez-la, puis réessayez.';

  @override
  String get browserBridgeRetry => 'Réessayer';

  @override
  String get browserClientsEmpty =>
      'Aucun navigateur pour l’instant. Installez l’extension, ouvrez ses réglages et choisissez « Associer à Ferret ».';

  @override
  String get browserClientConnected => 'Connecté';

  @override
  String get browserClientOffline => 'Non connecté';

  @override
  String get browserClientRemove => 'Retirer';

  @override
  String continueUntitledFrom(String device) {
    return 'Continuer depuis $device';
  }

  @override
  String get settingsHistory => 'Historique';

  @override
  String get settingsHistoryBody =>
      'Ce que vous avez continué entre vos appareils, gardé sur cet appareil 30 jours au plus.';

  @override
  String get settingsHistoryClear => 'Effacer';

  @override
  String healthLastOpenFailed(String name) {
    return '$name n’a pas pu ouvrir le dernier lien que vous avez envoyé';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Il attend dans Activité sur $name, avec Copier et Ouvrir.';
  }

  @override
  String get copy => 'Copier';

  @override
  String get copied => 'Copié';

  @override
  String activityReceived(String device) {
    return 'De $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Impossible d’ouvrir ce que $device a envoyé';
  }

  @override
  String activitySent(String device) {
    return 'Envoyé à $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device n’a pas pu l’ouvrir';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Impossible d’ouvrir « $title »';
  }
}
