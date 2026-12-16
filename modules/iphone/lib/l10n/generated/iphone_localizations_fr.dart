// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class IphoneLocalizationsFr extends IphoneLocalizations {
  IphoneLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'En lecture sur $device';
  }

  @override
  String pausedOn(String device) {
    return 'En pause sur $device';
  }

  @override
  String get play => 'Lecture';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Suivant';

  @override
  String get previous => 'Précédent';

  @override
  String get volumeUp => 'Volume +';

  @override
  String get volumeDown => 'Volume -';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device n’a pas répondu. Gardez-le près de $_temp0, puis réessayez.';
  }

  @override
  String get problemBluetoothOffTitle => 'Le Bluetooth est désactivé';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Activez le Bluetooth sur $_temp0 pour recevoir ici les notifications et les médias de votre iPhone.';
  }

  @override
  String get problemUnauthorizedTitle =>
      'Ferret ne peut pas utiliser le Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autorisez le Bluetooth pour Ferret dans les réglages de confidentialité de $_temp0, puis réessayez.';
  }

  @override
  String get problemNoDeviceTitle => 'Choisissez votre iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Associez-le à $_temp0, puis choisissez-le dans Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device ne partage rien avec $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Sur $device : Réglages → Bluetooth, touchez ⓘ à côté de $_temp0, puis activez Partager les notifications système. Il n’y figure pas ? Associez-le à nouveau.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Réglages Bluetooth';

  @override
  String get openFailed =>
      'Impossible d’ouvrir les réglages Bluetooth. Ouvrez-les depuis les réglages de votre système.';

  @override
  String get setUp => 'Configurer';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get settingsEnable => 'Connecter un iPhone';

  @override
  String get settingsEnableBody =>
      'Affiche ses notifications et ce qu’il lit, via Bluetooth. Rien à installer sur l’iPhone.';

  @override
  String get worksTitle => 'Ce qui fonctionne avec un iPhone';

  @override
  String get worksBody =>
      'Les notifications dès leur arrivée, avec Effacer, Répondre et Refuser. Lecture, pause, piste suivante et volume pour ce que l’iPhone lit.';

  @override
  String get limitsTitle => 'Pas encore';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Lire et envoyer des messages (SMS et iMessage) et prendre des appels sur $_temp0. Apple réserve les fichiers, le presse-papiers et Handoff à ses propres appareils.';
  }

  @override
  String get macNoteTitle => 'Beta sur Mac';

  @override
  String get macNote =>
      'Cela ne fonctionne que si macOS lui-même est connecté à l’iPhone en Bluetooth, et macOS peut garder pour lui les notifications de l’iPhone.';

  @override
  String get statusUnsupported =>
      'Cet ordinateur n’a pas de Bluetooth LE, dont la liaison avec l’iPhone a besoin.';

  @override
  String get statusNotConfigured =>
      'Cette version de Ferret n’est pas autorisée à utiliser le Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Connexion à $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Connecté à $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device est hors de portée. Ferret se reconnecte dès son retour.';
  }

  @override
  String statusFailed(String device) {
    return 'Impossible de communiquer avec $device. Nouvel essai dans un instant.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Non disponible sur $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device est hors de portée';
  }

  @override
  String summaryNotShared(String device) {
    return '$device ne partage pas';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device ne partage pas ses notifications. Sur $device : Réglages → Bluetooth, touchez ⓘ à côté de $_temp0, puis activez Partager les notifications système.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device ne partage pas ce qu’il lit avec $_temp0.';
  }

  @override
  String get setupTitle => 'Associer votre iPhone';

  @override
  String get setupStepUnlock =>
      'Sur l’iPhone : déverrouillez-le et ouvrez Réglages → Bluetooth. Gardez cet écran ouvert.';

  @override
  String get setupStepPairWindows =>
      'Sur cet ordinateur, ouvrez les paramètres Bluetooth, choisissez Ajouter un appareil → Bluetooth et sélectionnez l’iPhone. Confirmez le code sur les deux appareils.';

  @override
  String get setupStepPairMac =>
      'Gardez l’iPhone connecté à votre compte et près de ce Mac, Bluetooth activé, pour que macOS s’y connecte.';

  @override
  String get setupStepPairLinux =>
      'Cet ordinateur apparaît maintenant sur l’iPhone sous Autres appareils. Touchez-le là-bas, et confirmez le code sur les deux appareils.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Quand l’iPhone le demande, autorisez-le à afficher des notifications sur $_temp0.';
  }

  @override
  String get setupStepChoose => 'Choisissez l’iPhone ci-dessous.';

  @override
  String get devicesTitle => 'Appareils associés';

  @override
  String get devicesEmpty => 'Aucun iPhone associé trouvé pour l’instant.';

  @override
  String get devicesRefresh => 'Chercher à nouveau';

  @override
  String get deviceUse => 'Utiliser';

  @override
  String get deviceConnected => 'Connecté';

  @override
  String get deviceUnnamed => 'Appareil sans nom';

  @override
  String get forget => 'Utiliser un autre iPhone';

  @override
  String get settingsNotifications => 'Afficher les notifications';

  @override
  String get settingsNotificationsBody =>
      'Seulement les nouvelles. Ce qui était déjà sur l’iPhone y reste.';

  @override
  String get settingsMedia => 'Commandes multimédias';

  @override
  String get settingsMediaBody =>
      'Une carte avec ce que l’iPhone lit, et ses commandes.';

  @override
  String get settingsHidePreviews => 'Masquer le contenu des notifications';

  @override
  String get settingsHidePreviewsBody =>
      'Affiche seulement de quelle appli il s’agit, pour quand d’autres personnes peuvent voir votre écran.';

  @override
  String noticeTitle(String app, String title) {
    return '$app : $title';
  }

  @override
  String get noticeHidden => 'Nouvelle notification';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Effacer';

  @override
  String get actionAnswer => 'Répondre';

  @override
  String get actionDecline => 'Refuser';

  @override
  String get actionCallBack => 'Rappeler';

  @override
  String get actionAccept => 'Accepter';

  @override
  String actionFailedTitle(String device) {
    return '$device n’a pas répondu';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Cela n’est pas arrivé jusqu’à $device. Gardez-le près de $_temp0, puis réessayez.';
  }
}
