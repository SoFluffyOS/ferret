// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class MessagesLocalizationsFr extends MessagesLocalizations {
  MessagesLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Messages';

  @override
  String cardTitle(String phone) {
    return 'Messages · $phone';
  }

  @override
  String get back => 'Retour';

  @override
  String get explainer =>
      'Lisez vos SMS et répondez-y depuis votre ordinateur.';

  @override
  String get explainerDetail =>
      'Ferret lit les SMS de ce téléphone et ne les affiche que sur vos propres ordinateurs. Rien ne quitte votre réseau. Les contacts donnent des noms et des photos aux conversations.';

  @override
  String get rcsNote =>
      'Les discussions de Google Messages (RCS, celles avec les points de saisie) ne peuvent pas être lues par d’autres applis. Elles arrivent quand même sur votre ordinateur sous forme de notifications, et vous pouvez y répondre.';

  @override
  String get turnOn => 'Activer';

  @override
  String get turnOff => 'Désactiver';

  @override
  String get noTelephony =>
      'Cet appareil ne peut ni envoyer ni recevoir de SMS, il n’y a donc rien à partager.';

  @override
  String get accessOff => 'L’accès aux SMS est désactivé';

  @override
  String get accessStillOff =>
      'Toujours désactivé. Autorisez les SMS pour que Ferret puisse les lire.';

  @override
  String get accessHowTo =>
      'Ferret a besoin des SMS pour les lire et les envoyer, et des contacts pour afficher les noms.';

  @override
  String get allowAccess => 'Autoriser l’accès';

  @override
  String get accessBlocked =>
      'Android ne redemandera pas. Ouvrez les paramètres de Ferret, appuyez sur Autorisations, puis autorisez SMS et Contacts.';

  @override
  String get openAppSettings => 'Ouvrir les paramètres';

  @override
  String get openSettingsFailed =>
      'Impossible d’ouvrir les paramètres. Ouvrez vous-même Paramètres Android → Applications → Ferret → Autorisations.';

  @override
  String get accessOn => 'Vos ordinateurs peuvent lire vos SMS et y répondre';

  @override
  String get contactsOff =>
      'Les contacts sont désactivés, les conversations affichent donc des numéros au lieu de noms.';

  @override
  String get sendOff =>
      'L’envoi est désactivé, les réponses depuis votre ordinateur ne partiront donc pas.';

  @override
  String get offerDescription =>
      'Lisez vos SMS et répondez-y depuis votre ordinateur.';

  @override
  String get phoneCardNeedsAccess =>
      'Les messages sont activés, mais Ferret ne peut pas encore lire les SMS de ce téléphone.';

  @override
  String get fix => 'Réparer';

  @override
  String get setUp => 'Configurer';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SMS non lus',
      one: '$count SMS non lu',
      zero: 'Aucun SMS non lu',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Ouvrir';

  @override
  String get conversationsEmpty => 'Aucune conversation pour l’instant.';

  @override
  String statusOffline(String name) {
    return '$name est hors connexion. Vous pouvez lire les SMS enregistrés et répondre à son retour.';
  }

  @override
  String statusChecking(String name) {
    return 'Connexion à $name…';
  }

  @override
  String statusOff(String name) {
    return 'Les messages sont désactivés sur $name. Sur $name : Ferret → Aller plus loin → Messages.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret sur $name ne peut pas encore lire les SMS. Sur $name : ouvrez Ferret et autorisez les SMS.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name n’a pas répondu. Sur $name : ouvrez Ferret, puis réessayez.';
  }

  @override
  String get healthOk => 'SMS et réponses';

  @override
  String healthOff(String name) {
    return 'Désactivé sur $name';
  }

  @override
  String get healthNoAccess => 'Android a coupé l’accès de Ferret';

  @override
  String get healthChecking => 'Vérification…';

  @override
  String healthOffHelp(String name) {
    return 'Sur $name : Ferret → Aller plus loin → Messages.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'Sur $name : ouvrez Ferret et autorisez les SMS.';
  }

  @override
  String get healthOffThisPhone => 'Désactivé sur ce téléphone';

  @override
  String get healthOffThisPhoneHelp =>
      'Sur ce téléphone : Réglages → Vers votre ordinateur → Messages.';

  @override
  String get settingsNeedsAccess => 'Accès requis';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Accès requis sur $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name n’a pas répondu';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get syncing => 'Synchronisation des conversations récentes…';

  @override
  String get loadingOlder => 'Chargement des SMS plus anciens…';

  @override
  String loadFailed(String name) {
    return 'Impossible de charger les SMS de $name.';
  }

  @override
  String get pickConversation => 'Choisissez une conversation';

  @override
  String get composerHint => 'Message';

  @override
  String get send => 'Envoyer';

  @override
  String composerOffline(String name) {
    return 'Répondez quand $name sera de retour.';
  }

  @override
  String composerGroup(String name) {
    return 'Les SMS de groupe passent par MMS, que seule l’appli de messagerie de $name peut envoyer. Répondez sur $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'L’envoi est désactivé sur $name. Sur $name : ouvrez Ferret et autorisez les SMS pour répondre d’ici.';
  }

  @override
  String get sending => 'Envoi…';

  @override
  String notSentBecause(String reason) {
    return 'Non envoyé. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name n’est pas connecté.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret n’a pas le droit d’envoyer des SMS sur $name. Sur $name : ouvrez Ferret et autorisez les SMS.';
  }

  @override
  String get outcomeNoRecipient => 'Cette conversation n’a aucun destinataire.';

  @override
  String outcomeGroup(String name) {
    return 'Les SMS de groupe ne peuvent être envoyés que depuis $name.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name n’a pas de réseau.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name n’a pas confirmé à temps. Vérifiez la conversation sur $name avant de renvoyer.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name n’a pas pu l’envoyer. Renvoyez-le, ou envoyez-le depuis $name.';
  }

  @override
  String get retrySend => 'Renvoyer';

  @override
  String get discard => 'Supprimer';

  @override
  String get kindFailed => 'Non distribué';

  @override
  String get kindQueued => 'En attente d’envoi';

  @override
  String get kindOutbox => 'Envoi…';

  @override
  String get photo => 'Photo';

  @override
  String get video => 'Vidéo';

  @override
  String get audio => 'Audio';

  @override
  String get contactCard => 'Contact';

  @override
  String get attachment => 'Pièce jointe';

  @override
  String attachmentFrom(String name) {
    return '$name : pièce jointe';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name : $text';
  }

  @override
  String get today => 'Aujourd’hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get you => 'Vous';

  @override
  String imageFailed(String name) {
    return 'Impossible de charger l’image de $name.';
  }

  @override
  String get rcsComputerNote =>
      'Les discussions RCS ne s’affichent pas ici. Elles arrivent avec les notifications de votre téléphone, où vous pouvez y répondre.';

  @override
  String get replyAction => 'Répondre';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Nouveau SMS sur $device';
  }

  @override
  String get markReadAction => 'Marquer comme lu';

  @override
  String get replyFailedTitle => 'Réponse non envoyée';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender : $text';
  }

  @override
  String get notifySetting => 'Afficher les nouveaux SMS en notifications';

  @override
  String get notifyDetail =>
      'Avec Répondre, sauf si la conversation est déjà ouverte ici.';

  @override
  String get forgetHistory => 'Oublier les SMS enregistrés';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Ferret garde les SMS récents sur $_temp0 pour les afficher quand le téléphone est hors connexion.';
  }

  @override
  String get forgetConfirmTitle => 'Oublier les SMS enregistrés ?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Cela supprime les SMS enregistrés sur $_temp0. Votre téléphone les garde tous.';
  }

  @override
  String get forgetConfirm => 'Oublier';

  @override
  String get cancel => 'Annuler';

  @override
  String get searchHint => 'Rechercher des noms, numéros et SMS';

  @override
  String get searchNoMatch => 'Aucune conversation ne correspond.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversations parcourues sur cet ordinateur.',
      one: '$count conversation parcourue sur cet ordinateur.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Remonter plus loin';

  @override
  String get copyCode => 'Copier le code';

  @override
  String get codeCopied => 'Copié';
}
