// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class ShellLocalizationsFr extends ShellLocalizations {
  ShellLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Vos appareils';

  @override
  String get homeNearby => 'À proximité';

  @override
  String get homePairDevice => 'Ajouter un appareil';

  @override
  String get deviceConnected => 'Connecté';

  @override
  String get deviceOffline => 'Non connecté';

  @override
  String get deviceReconnecting => 'Reconnexion…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device : $status';
  }

  @override
  String get deviceWeak => 'Connecté · connexion faible';

  @override
  String get deviceNeedsAttention => 'Connecté, à vérifier';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Désactivé';

  @override
  String get spokenWarning => 'À vérifier';

  @override
  String get spokenProblem => 'Problème';

  @override
  String get spokenChecking => 'Vérification';

  @override
  String get deviceConnectsWhenOpen =>
      'Se connecte quand Ferret est ouvert dessus';

  @override
  String get pairTitle => 'Ajouter un appareil';

  @override
  String get pairShowCode => 'Associer avec un code QR';

  @override
  String get pairShowCodeShort => 'Utiliser un code QR';

  @override
  String get pairEnterCode => 'Autres méthodes';

  @override
  String get pairIphoneBody =>
      'Votre ordinateur apparaît dans À proximité tant que Ferret est ouvert sur les deux appareils. Il n’y est pas ? Sur votre ordinateur, ouvrez Ferret, cliquez sur +, puis sur Associer avec un code QR. Scannez-le ici, ou avec l’appli Appareil photo.';

  @override
  String get pairShowCodeBody =>
      'Sur votre téléphone, ouvrez Ferret et appuyez sur +, puis sur Associer avec un code QR.';

  @override
  String get pairCopyLink => 'Copier le lien';

  @override
  String get pairLinkCopied => 'Copié';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Expire dans $_temp0';
  }

  @override
  String get pairNewCode => 'Nouveau code';

  @override
  String get pairLinkLabel => 'Coller un lien';

  @override
  String get pairLinkHint => 'Collez un lien ferret://pair';

  @override
  String get pairLinkInvalid => 'Ce n’est pas un lien d’association Ferret.';

  @override
  String get pairAddressLabel => 'Adresse de l’autre appareil';

  @override
  String get pairAddressHint => 'p. ex. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Vérifiez que votre autre appareil affiche ce code, puis appuyez sur Associer sur cet appareil.';

  @override
  String get pairWaiting => 'En attente de votre autre appareil…';

  @override
  String pairSuccess(String device) {
    return 'Association avec $device effectuée';
  }

  @override
  String get pairFailedUnreachable =>
      'Impossible de joindre cet appareil. Connectez les deux au même réseau Wi-Fi, puis réessayez.';

  @override
  String get pairFailedUnreachableIphone =>
      'Impossible de joindre cet ordinateur. Vérifiez que les deux sont sur le même réseau Wi-Fi et que Ferret a le droit d’utiliser le réseau local dans Réglages.';

  @override
  String get pairFailedRejected =>
      'Votre autre appareil a répondu « Plus tard ».';

  @override
  String get pairFailedExpired =>
      'Ce code a expiré. Cliquez sur Nouveau code sur votre ordinateur, puis scannez à nouveau.';

  @override
  String get pairFailedBadProof =>
      'Les codes ne correspondaient pas, donc rien n’a été associé. Réessayez, à côté de l’autre appareil.';

  @override
  String get pairFailedWrongDevice =>
      'Un autre appareil a répondu. L’association a été arrêtée pour votre sécurité.';

  @override
  String get pairFailedTimedOut => 'Votre autre appareil n’a pas répondu.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name a une version plus récente de Ferret. Mettez Ferret à jour ici, puis scannez à nouveau.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name a besoin d’une version plus récente de Ferret. Mettez-le à jour là-bas, puis affichez à nouveau le code.';
  }

  @override
  String get pairFailedProtocol =>
      'L’association s’est arrêtée avant la fin. Réessayez.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Code : $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Associer avec $device ?';
  }

  @override
  String promptBody(String device) {
    return 'Associez uniquement si $device affiche le même code.';
  }

  @override
  String get promptAccept => 'Associer';

  @override
  String get promptReject => 'Plus tard';

  @override
  String deviceIdLine(String id) {
    return 'ID de l’appareil $id';
  }

  @override
  String get deviceActions => 'Actions';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsThisDevice => 'Cet appareil';

  @override
  String get settingsPrivacy => 'Confidentialité';

  @override
  String get settingsPrivacyBody =>
      'Ce que vous partagez va uniquement vers les appareils que vous avez associés, directement sur votre réseau, avec un chiffrement de bout en bout. Pas de compte, pas de cloud, pas de télémétrie.';

  @override
  String get settingsQuit => 'Quitter Ferret';

  @override
  String get settingsClose => 'Fermer Ferret';

  @override
  String get settingsCloseTip =>
      'Ferme cet écran. Ferret continue de tourner en arrière-plan, donc vos appareils restent connectés.';

  @override
  String get back => 'Retour';

  @override
  String get cancel => 'Annuler';

  @override
  String get menuOpen => 'Ouvrir Ferret';

  @override
  String get menuOpenWindow => 'Ouvrir la fenêtre Ferret';

  @override
  String get homeOpenWindow => 'Ouvrir la fenêtre Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Toujours afficher dans le Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Désactivé, Ferret n’est dans le Dock que lorsque sa fenêtre est ouverte.';

  @override
  String get menuPair => 'Ajouter un appareil…';

  @override
  String get menuSettings => 'Réglages…';

  @override
  String get menuQuit => 'Quitter Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Connecté à $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appareils connectés',
      one: '$count appareil connecté',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Aucun appareil connecté';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Envoi vers $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Réception depuis $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Envoi';

  @override
  String get menubarTipReceiving => 'Ferret · Réception';

  @override
  String get menubarTipDone => 'Ferret · Terminé';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device souhaite s’associer';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device souhaite vous envoyer quelque chose';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes vous attendent',
      one: '$count demande vous attend',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · En pause';

  @override
  String get welcomeTitle => 'Vos appareils, qui travaillent ensemble';

  @override
  String get welcomePrivacy =>
      'Pas de compte. Pas de cloud. Reste sur votre réseau.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Vu à l’instant';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Vu il y a $_temp0';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '$hours heure',
    );
    return 'Vu il y a $_temp0';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Vu il y a $_temp0';
  }

  @override
  String get resume => 'Reprendre';

  @override
  String get pause => 'Pause';

  @override
  String get pauseOneHour => 'Suspendre la synchronisation pendant 1 heure';

  @override
  String get pauseUntilTomorrow =>
      'Suspendre la synchronisation jusqu’à demain';

  @override
  String get pauseUntilResume =>
      'Suspendre la synchronisation jusqu’à la reprise';

  @override
  String get doctorTitle => 'Réparer la connexion';

  @override
  String doctorIntro(String device) {
    return 'Recherche de la raison pour laquelle $device n’est pas connecté.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ce Mac est sur le Wi-Fi ou câblé',
        'windows': 'Cet ordinateur est sur le Wi-Fi ou câblé',
        'phone': 'Ce téléphone est sur le Wi-Fi',
        'tablet': 'Cette tablette est sur le Wi-Fi',
        'other': 'Cet ordinateur est sur le Wi-Fi ou câblé',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'phone': 'Ce téléphone',
        'tablet': 'Cette tablette',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 n’est pas sur un réseau. Connectez-vous au Wi-Fi ou à l’Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'phone': 'Ce téléphone',
        'tablet': 'Cette tablette',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 utilise les données mobiles, et Ferret a besoin du Wi-Fi pour trouver vos appareils. Rejoignez le même réseau Wi-Fi qu’eux.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'phone': 'Ce téléphone',
        'tablet': 'Cette tablette',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 utilise les données mobiles, et Ferret a besoin du Wi-Fi pour trouver $device. Rejoignez le même réseau Wi-Fi, ou joignez $device via votre propre VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'phone': 'Ce téléphone',
        'tablet': 'Cette tablette',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 utilise les données mobiles. Ferret essaiera de joindre $device via votre VPN.';
  }

  @override
  String doctorVpn(String name) {
    return 'Un VPN est activé ($name). Il peut masquer les appareils de votre réseau Wi-Fi. Autorisez l’accès au réseau local dans l’appli du VPN, ou désactivez-le. Sur un ordinateur professionnel, demandez à votre service informatique.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret utilise le port $port, car le port habituel était pris. Ce n’est pas un problème.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$device et $_temp0 étaient sur le même réseau Wi-Fi la dernière fois';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$device a été vu pour la dernière fois sur un autre réseau ($address). Connectez $device et $_temp0 au même réseau Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Prise de contact avec $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device a répondu';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device ne répond pas.';
  }

  @override
  String get doctorAcceptedRunning => 'Connexion…';

  @override
  String get doctorAcceptedOk => 'Connecté. Tout est bon.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$device a répondu mais ne reconnaît plus $_temp0. Il a peut-être été réinitialisé ou réinstallé. Associez-les à nouveau.';
  }

  @override
  String get doctorFixTryAgain => 'Réessayer';

  @override
  String get doctorFixConnectByAddress => 'Se connecter par adresse';

  @override
  String get doctorFixPairAgain => 'Associer à nouveau';

  @override
  String get doctorFixCopy => 'Copier les détails pour un proche';

  @override
  String get connectTitle => 'Se connecter par adresse';

  @override
  String get connectBody =>
      'Sur l’autre appareil, ouvrez Ferret, puis Réglages et Avancé. Saisissez l’adresse affichée.';

  @override
  String get stayTitle => 'Rester connecté';

  @override
  String get stayBody =>
      'Android arrête les applis en arrière-plan pour économiser la batterie. Ces étapes gardent Ferret connecté. Il consomme environ 1 % de batterie par jour.';

  @override
  String get stayNotifications =>
      'Autorisez la notification de Ferret pour qu’Android le laisse tourner.';

  @override
  String get stayNotificationsFix => 'Autoriser';

  @override
  String get stayBattery =>
      'Android peut arrêter Ferret en arrière-plan. Laissez-le tourner.';

  @override
  String get stayBatteryFix => 'Réparer';

  @override
  String get stayRestricted =>
      'L’utilisation de la batterie par Ferret est réglée sur Restreinte, donc Android arrête Ferret chaque fois que vous quittez l’appli.';

  @override
  String get stayRestrictedSteps =>
      'Ouvrez Utilisation de la batterie par l’appli et choisissez Sans restriction.';

  @override
  String get stayRestrictedFix => 'Réparer';

  @override
  String get stayStepsXiaomi =>
      'Paramètres → Applications → Gérer les applications → Ferret : activez Démarrage automatique et réglez Économiseur de batterie sur Aucune restriction.';

  @override
  String get stayStepsSamsung =>
      'Paramètres → Batterie → Limites d’utilisation en arrière-plan → Applis jamais en veille : ajoutez Ferret.';

  @override
  String get stayStepsOneplus =>
      'Paramètres → Applications → Ferret → Utilisation de la batterie : activez Autoriser l’activité en arrière-plan. Puis verrouillez Ferret dans la vue des applis récentes.';

  @override
  String get stayStepsHuawei =>
      'Paramètres → Batterie → Lancement des applications → Ferret : désactivez Gérer automatiquement et gardez les trois interrupteurs activés.';

  @override
  String get stayStepsOppo =>
      'Paramètres → Applications → Ferret → Utilisation de la batterie : activez Autoriser l’activité en arrière-plan et Autoriser le lancement automatique.';

  @override
  String get stayStepsVivo =>
      'Paramètres → Batterie → Gestion de la consommation en arrière-plan → Ferret : autorisez-le. Activez aussi Démarrage automatique pour Ferret.';

  @override
  String stayMaker(String maker) {
    return 'Votre téléphone $maker a aussi son propre économiseur de batterie. Autorisez-y Ferret.';
  }

  @override
  String get stayMakerFix => 'Ouvrir les paramètres';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: 'une fois',
    );
    return 'Android a arrêté Ferret $_temp0 aujourd’hui.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Lancer Ferret au redémarrage de $device ? Sinon, il se reconnecte seulement quand vous l’ouvrez.';
  }

  @override
  String get stayBootYes => 'Oui';

  @override
  String get stayBootNotNow => 'Plus tard';

  @override
  String get settingsBackground => 'Arrière-plan';

  @override
  String get settingsKeepRunning => 'Continuer en arrière-plan';

  @override
  String get settingsKeepRunningBody =>
      'Reste connecté quand Ferret est fermé. Affiche une notification discrète.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de la tablette',
        'other': 'du téléphone',
      },
    );
    return 'Lancer au démarrage $_temp0';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer $count fichiers à…',
      one: 'Envoyer $count fichier à…',
      zero: 'Envoyer des fichiers à…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Déposer pour envoyer';

  @override
  String get dropTilePick => 'Envoyer ici';

  @override
  String get dropTileOffline => 'Hors connexion';

  @override
  String get dropAllDevices => 'Tous mes appareils';

  @override
  String get dropNobody => 'Aucun appareil pour l’envoi';

  @override
  String get dropNobodyDetail =>
      'Ouvrez d’abord Ferret sur votre autre appareil.';

  @override
  String dropSendingTo(String name) {
    return 'Envoi vers $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Envoyé à $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Envoi vers $name impossible';
  }

  @override
  String get dropFailedDetail =>
      'Les fichiers n’ont pas été envoyés. Réessayez dans un instant.';

  @override
  String get dropAllDevicesName => 'tous mes appareils';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dossiers',
      one: '$count dossier',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files et $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '$count fichier',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Envoyer du texte à…';

  @override
  String get dropTitleLink => 'Ouvrir le lien sur…';

  @override
  String get dropKindText => 'Texte, vers son presse-papiers';

  @override
  String get dropKindLink => 'Lien, s’ouvre là-bas';

  @override
  String get dropTryAgain => 'Réessayer';

  @override
  String get dropResume => 'Reprendre';

  @override
  String get dropClose => 'Fermer';

  @override
  String get dropCancel => 'Annuler';

  @override
  String get dropHide => 'Masquer';

  @override
  String dropSendTo(String name) {
    return 'Envoyer à $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appareils',
      one: '$count appareil',
    );
    return 'Envoyer à $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Déposer pour envoyer à $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name est hors connexion';
  }

  @override
  String get scanTitle => 'Scanner le code';

  @override
  String get scanBody =>
      'Sur votre ordinateur, ouvrez Ferret et choisissez Associer avec un code QR. Pointez ensuite votre appareil photo dessus.';

  @override
  String get scanButton => 'Scanner le code sur votre ordinateur';

  @override
  String get scanButtonShort => 'Scanner le code';

  @override
  String get scanNotFerret =>
      'Ce n’est pas un code Ferret. Sur votre ordinateur, ouvrez Ferret et cliquez sur +, puis sur Associer avec un code QR.';

  @override
  String get scanCameraOff =>
      'Ferret ne peut pas utiliser l’appareil photo. Autorisez-le dans Réglages, puis revenez ici.';

  @override
  String get offersTitle => 'Aller plus loin';

  @override
  String get offersSubtitle => 'Des options à activer. Toutes facultatives.';

  @override
  String get offersNotNow => 'Plus tard';

  @override
  String get offersNotNowTooltip =>
      'Plus tard. Aller plus loin reste dans les réglages.';

  @override
  String get offersAllOn =>
      'Tout est activé ici. Les nouvelles options apparaîtront ici.';

  @override
  String get onboardNameLabel => 'Nom de l’appareil';

  @override
  String get settingsRename => 'Renommer';

  @override
  String get settingsRenameTitle => 'Nommer cet appareil';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'D’autres comptes sur $_temp0 utilisent aussi Ferret. Chacun a ses propres appareils.';
  }

  @override
  String get thisDeviceOnlyMe => 'Moi seul';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Je suis le seul à utiliser $_temp0. Les aperçus réapparaissent, sauf si vous les avez désactivés pour un appareil, et le nom n’inclut plus le compte. Si Ferret détecte un autre compte ici, l’ordinateur est de nouveau considéré comme partagé.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Écoute sur le port $port : un autre compte a $usual.';
  }

  @override
  String get privateCoverBody => 'Ouvrez Ferret pour le voir.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Masqué sur $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Afficher les aperçus sur $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Les notifications, messages, appelants et textes copiés de $device s’affichent sur cet écran. Désactivé, Ferret indique seulement que quelque chose est arrivé. Ils sont toujours masqués quand l’écran est verrouillé ou qu’un autre compte est au premier plan.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Désactivé au départ ici, car d’autres comptes sur $_temp0 utilisent Ferret.';
  }

  @override
  String settingsAddress(String address) {
    return 'Adresse : $address';
  }

  @override
  String get settingsAddressHint =>
      'Si un autre appareil ne trouve pas celui-ci : sur cet appareil, ouvrez Ajouter un appareil, puis Autres méthodes, et saisissez cette adresse.';

  @override
  String get deviceWhyLong => 'Pourquoi ne se connecte-t-il pas ?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Activez le partage de connexion de ce téléphone et rejoignez-le depuis l’autre appareil.',
        'other': 'Essayez le partage de connexion de votre téléphone.',
      },
    );
    return 'Ce réseau Wi-Fi semble isoler les appareils les uns des autres. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Réparer la connexion';

  @override
  String deviceWhatWorks(String device) {
    return 'Ce qui fonctionne avec $device';
  }

  @override
  String get deviceDetails => 'Détails';

  @override
  String deviceForget(String device) {
    return 'Oublier $device';
  }

  @override
  String get deviceForgetShort => 'Oublier';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Oublier $device ?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$device et $_temp0 s’oublient l’un l’autre. Vous pouvez les associer à nouveau à tout moment.';
  }

  @override
  String get doctorTryAgainPrimary => 'Réessayer';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Essayez ceci :\n1. Sur $device, ouvrez Ferret.\n2. Connectez $device et $_temp0 au même réseau Wi-Fi.\n3. Les réseaux Wi-Fi invités et de bureau isolent souvent les appareils. Essayez votre Wi-Fi à la maison ou le partage de connexion d’un téléphone.';
  }

  @override
  String get nearbyLooking => 'Recherche de votre autre appareil…';

  @override
  String get nearbyNone => 'Aucun appareil trouvé pour l’instant.';

  @override
  String get nearbyLookAgain => 'Chercher à nouveau';

  @override
  String get nearbyPair => 'Associer';

  @override
  String nearbyPairWith(String name) {
    return 'Associer avec $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Connexion à $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Vérifiez que $device affiche ce code.';
  }

  @override
  String get nearbyTheyMatch => 'Ils correspondent';

  @override
  String nearbyTapThere(String device) {
    return 'Sur $device, appuyez sur Associer.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'En attente de $device…';
  }

  @override
  String get nearbyTryAgain => 'Réessayer';

  @override
  String nearbyNoAnswer(String device) {
    return '$device n’a pas répondu.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device a répondu « Plus tard ».';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Impossible de joindre $device. Les deux sont-ils sur le même réseau Wi-Fi ?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret ne peut pas chercher vos appareils';

  @override
  String get nearbyBlockedBody =>
      'Votre système a besoin de votre accord. Autorisez Ferret dans Confidentialité et sécurité, Réseau local.';

  @override
  String get nearbyOpenSettings => 'Ouvrir les réglages';

  @override
  String get pairCantSeeSteps =>
      '1. Ouvrez Ferret sur l’autre appareil.\n2. Connectez les deux au même réseau Wi-Fi.\n3. Toujours rien ? Vérifier mon réseau vous dit pourquoi.';

  @override
  String promptAlsoOne(String first) {
    return 'Vous serez aussi connecté à $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Vous serez aussi connecté à $first et $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres',
      one: '$count autre',
    );
    return 'Vous serez aussi connecté à $first, $second et $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes restantes',
      one: '$seconds seconde restante',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device souhaite s’associer';
  }

  @override
  String get promptNoticeBody => 'Ouvrez Ferret pour comparer le code.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker souhaite ajouter $device à vos appareils';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Il obtient ce que $asker peut utiliser ici. Plus tard le garde à l’écart de $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Ajouter';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Ajouter $device à $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Plus tard';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Garder $device à l’écart de $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$asker souhaite retirer $device de $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Il a été retiré de tous vos appareils là-bas. Conserver le laisse associé ici.';

  @override
  String get groupRemove => 'Retirer';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Retirer $device de $_temp0';
  }

  @override
  String get groupKeep => 'Conserver';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Garder $device associé à $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Ouvrez Ferret pour répondre.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changements de vos appareils vous attendent',
      one: '$count changement de vos appareils vous attend',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Associé via $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device est aussi connecté à vos autres appareils.';
  }

  @override
  String get deviceForgetEverywhere => 'Retirer de tous mes appareils';

  @override
  String get deviceForgetEverywhereShort => 'Retirer partout';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Oublier uniquement sur $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Oublier ici seulement';

  @override
  String get settingsSharePairings =>
      'Associer une fois pour tous mes appareils';

  @override
  String get settingsSharePairingsBody =>
      'Un appareil que vous associez ici rejoint aussi vos autres appareils. Quand l’un d’eux ajoute ou retire un appareil, Ferret vous demande d’abord ici.';

  @override
  String get settingsAlwaysVisible => 'Toujours visible';

  @override
  String get settingsAlwaysVisibleBody =>
      'Affiche cet appareil sur tous les réseaux Wi-Fi. Désactivé, il ne se montre que là où il a déjà rencontré vos appareils, ou pendant que vous en ajoutez un. Ailleurs, il écoute seulement, et vos appareils le trouvent toujours.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Ce réseau Wi-Fi isole les appareils les uns des autres, donc $_temp0 ne peut pas joindre $device. Les Wi-Fi de cafés, d’hôtels et d’invités font souvent cela. Connectez les deux à votre Wi-Fi à la maison ou au partage de connexion de votre téléphone.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret n’a entendu aucun autre appareil sur ce réseau. Si l’autre appareil est sur le même Wi-Fi, ce réseau isole peut-être les appareils, comme le font souvent les Wi-Fi de cafés, d’hôtels et d’invités. Connectez les deux au partage de connexion de votre téléphone ou à un réseau domestique.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Tout semble correct sur $_temp0. Sur $device, ouvrez Ferret.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Vérification du réseau sur $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Tout semble correct sur $_temp0. Ouvrez Ferret sur votre autre appareil, sur le même réseau Wi-Fi.';
  }

  @override
  String get connectAction => 'Essayer cette adresse';

  @override
  String get settingsGroupClipboard => 'Presse-papiers';

  @override
  String get settingsGroupFiles => 'Fichiers';

  @override
  String get settingsGroupContinue => 'Continuer et médias';

  @override
  String get settingsGroupFromPhone => 'Depuis votre téléphone';

  @override
  String get settingsGroupToComputer => 'Vers votre ordinateur';

  @override
  String get settingsGroupControl => 'Contrôle';

  @override
  String get settingsGroupOtherApps => 'Autres applis';

  @override
  String get settingsOn => 'Activé';

  @override
  String get settingsOff => 'Désactivé';

  @override
  String settingsCountOn(int on, int total) {
    return '$on sur $total activés';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names activé';
  }

  @override
  String get settingsNeedsAttention => 'À vérifier';

  @override
  String get settingsAdvanced => 'Avancé';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Identique au système';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Les menus, l’icône de la barre des menus et les notifications changent au prochain lancement de Ferret.',
        'other': 'Les menus, l’icône de la zone de notification et les notifications changent au prochain lancement de Ferret.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'À propos · Confidentialité';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Logiciel libre sous GPL-3.0. Le protocole est ouvert lui aussi, sous MIT.';

  @override
  String get settingsSponsor => 'Soutenir Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret est gratuit. S’il vous fait gagner du temps, vous pouvez soutenir son développement sur GitHub.';

  @override
  String get settingsDeviceIdLabel => 'ID de l’appareil';

  @override
  String get settingsAddressLabel => 'Adresse';

  @override
  String get settingsCheckNetwork => 'Vérifier mon réseau';

  @override
  String get settingsNothingHere =>
      'Rien à régler ici pour l’instant. Associez d’abord un appareil.';

  @override
  String get settingsShortcutTitle => 'Ouvrir Ferret de n’importe où';

  @override
  String get settingsClipsShortcutTitle => 'Éléments récents de n’importe où';

  @override
  String get settingsClipsShortcutBody =>
      'Appuyez sur ces touches dans n’importe quelle appli pour voir les derniers éléments copiés, sur tous vos appareils.';

  @override
  String get settingsShortcutBody =>
      'Appuyez sur ces touches dans n’importe quelle appli pour ouvrir ou fermer le menu de Ferret.';

  @override
  String get settingsShortcutOff => 'Désactivé';

  @override
  String get settingsShortcutChange => 'Modifier';

  @override
  String get settingsShortcutTurnOff => 'Désactiver';

  @override
  String get settingsShortcutTurnOn => 'Activer';

  @override
  String get settingsShortcutRecording =>
      'Appuyez sur les nouvelles touches. Échap annule.';

  @override
  String get settingsShortcutTaken =>
      'macOS n’a pas accepté ces touches. Essayez-en d’autres.';

  @override
  String deviceMay(String device) {
    return '$device peut';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Ce que $device peut faire';
  }

  @override
  String get deviceMayChange => 'Modifier';

  @override
  String get deviceHow => 'Comment ?';

  @override
  String get deviceFix => 'Réparer';

  @override
  String activityActionFor(String action, String subject) {
    return '$action : $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Associé le $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Rien à afficher pour l’instant. Gardez Ferret ouvert sur $device.';
  }

  @override
  String get addDontSee => 'Vous ne le voyez pas ?';

  @override
  String addShowsAs(String name) {
    return 'Apparaît comme $name';
  }

  @override
  String get qrScanEnough =>
      'Scanner suffit, avec Ferret ou l’appareil photo du téléphone. Pas de code à comparer.';

  @override
  String get qrWaiting => 'En attente de votre téléphone…';

  @override
  String get otherShowQr => 'Afficher un code QR';

  @override
  String get otherLinkTitle => 'Avec un lien';

  @override
  String get otherLinkBody =>
      'Copiez le lien de cet appareil et ouvrez-le sur l’autre, ou collez ici le lien de l’autre.';

  @override
  String get otherAddressTitle => 'Avec une adresse';

  @override
  String get otherAddressBody =>
      'Pour les réseaux qui isolent les appareils les uns des autres. L’adresse se trouve dans les réglages de Ferret, sous Avancé, sur l’autre appareil.';

  @override
  String get otherPairLink => 'Associer avec le lien';

  @override
  String get otherPairAddress => 'Associer avec l’adresse';

  @override
  String get homeMore => 'Plus';

  @override
  String get homeStatusPaused => 'En pause';

  @override
  String deviceAttention(String feature) {
    return 'Connecté · $feature : à vérifier';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hors connexion',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Afficher';

  @override
  String get devicesPin => 'Épingler en haut';

  @override
  String get devicesUnpin => 'Désépingler';

  @override
  String get devicePinned => 'Épinglé';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non vus depuis 30 jours',
      one: '$count non vu depuis 30 jours',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Supprimer…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Supprimer $names de $_temp0 ?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Non vus depuis 30 jours. Vos autres appareils les gardent, et vous pouvez les associer à nouveau à tout moment.';

  @override
  String get devicesStaleRemove => 'Supprimer';

  @override
  String get deviceRename => 'Renommer…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Nom sur $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Seul $_temp0 utilise ce nom. $device garde le sien.';
  }

  @override
  String get deviceRenameSave => 'Enregistrer';

  @override
  String get deviceRenameReset => 'Utiliser son propre nom';

  @override
  String deviceSameName(String name) {
    return 'Un autre de vos appareils s’appelle aussi $name. Donnez à celui-ci un nom que vous reconnaîtrez.';
  }

  @override
  String deviceOwnName(String name) {
    return 'S’appelle $name';
  }

  @override
  String get activityFilterAll => 'Tout';

  @override
  String get sidebarFind => 'Chercher un appareil';

  @override
  String sidebarNoMatch(String query) {
    return 'Aucun appareil nommé « $query »';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hors connexion',
      one: '$count hors connexion',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Installez aussi Ferret sur votre autre appareil, et ouvrez-le. Il apparaît ici quand les deux sont sur le même réseau Wi-Fi.';

  @override
  String get emptyBodyIphone =>
      'Installez aussi Ferret sur votre ordinateur, et ouvrez-le. Il apparaît ici quand les deux sont sur le même réseau Wi-Fi.';

  @override
  String get emptyCantSee => 'Vous ne le voyez pas ?';

  @override
  String get emptyGetForComputer => 'Obtenir Ferret pour votre ordinateur';

  @override
  String get welcomeNearbyBody =>
      'Appuyez sur Associer à côté de votre autre appareil. Vous ne le faites qu’une fois.';

  @override
  String get nearbyNotTheOne =>
      'Ce n’est pas le bon ? Ouvrez Ferret sur votre autre appareil.';

  @override
  String get activityTitle => 'Activité';

  @override
  String get activitySeeAll => 'Tout afficher';

  @override
  String get activityDismiss => 'Ignorer';

  @override
  String get activityQuickLook => 'Aperçu rapide';

  @override
  String get needsYouTitle => 'À traiter';

  @override
  String get activityEmpty =>
      'Rien pour l’instant. Copiez quelque chose ou envoyez un fichier.';

  @override
  String get activityNow => 'à l’instant';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count j',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag =>
      'Faites glisser des fichiers sur un appareil pour les envoyer';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Gardez Ferret ouvert pour synchroniser. Sinon, $_temp0 le met en pause.';
  }

  @override
  String get footerNobody =>
      'Non connecté pour l’instant. Ouvrez Ferret sur votre autre appareil, sur le même réseau Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'En pause jusqu’à $time';
  }

  @override
  String get footerPaused => 'En pause jusqu’à la reprise';

  @override
  String tipCopyHere(String device) {
    return 'Essayez : copiez quelque chose ici, puis collez-le sur $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Essayez : copiez quelque chose sur $device, puis collez-le ici.';
  }

  @override
  String get tipDone => 'Et voilà.';

  @override
  String get tipDrag =>
      'Faites glisser des fichiers sur l’icône Ferret de la barre des menus pour les envoyer.';

  @override
  String get tipDismiss => 'Compris';

  @override
  String get tipPaste =>
      'La question « Autoriser le collage » vous agace ? Réglages → Ferret → Coller depuis d’autres apps → Autoriser';

  @override
  String get tipPasteOpen => 'Ouvrir les réglages';

  @override
  String get doctorFirewall =>
      'Le Pare-feu Windows bloque peut-être Ferret.\n1. Cliquez sur Autoriser via le pare-feu, puis sur Oui quand Windows demande.\n2. Réessayez.\nOu cliquez sur Ouvrir le Pare-feu Windows, puis sur Modifier les paramètres, et cochez Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Ouvrir le Pare-feu Windows';

  @override
  String get sidebarHide => 'Masquer la barre latérale';

  @override
  String get sidebarShow => 'Afficher la barre latérale';

  @override
  String get activityPaneHide => 'Masquer l’activité';

  @override
  String get activityPaneShow => 'Afficher l’activité';

  @override
  String get sectionOverview => 'Aperçu';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Fichier';

  @override
  String get menuView => 'Présentation';

  @override
  String get menuDevice => 'Appareil';

  @override
  String get menuWindow => 'Fenêtre';

  @override
  String get menuSendFiles => 'Envoyer des fichiers…';

  @override
  String get menuSendClipboard => 'Envoyer le presse-papiers';

  @override
  String get menuTakePhoto => 'Prendre une photo';

  @override
  String menuTakePhotoWith(String device) {
    return 'Prendre une photo avec $device';
  }

  @override
  String get menuCloseWindow => 'Fermer la fenêtre';

  @override
  String get menuShowSidebar => 'Afficher la barre latérale';

  @override
  String get menuHideSidebar => 'Masquer la barre latérale';

  @override
  String get menuBack => 'Retour';

  @override
  String get menuNextDevice => 'Appareil suivant';

  @override
  String get menuPreviousDevice => 'Appareil précédent';

  @override
  String get menuFixConnection => 'Réparer la connexion…';

  @override
  String get activityPaneNow => 'En cours';

  @override
  String activityPaneRecent(String device) {
    return 'Récent avec $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Ce que vous envoyez et recevez avec $device apparaît ici.';
  }

  @override
  String get menuShowActivityPane => 'Afficher le panneau d’activité';

  @override
  String get menuHideActivityPane => 'Masquer le panneau d’activité';

  @override
  String get menuForgetDevice => 'Oublier cet appareil…';

  @override
  String get activityOpen => 'Ouvrir';

  @override
  String sectionOffline(String device, String time) {
    return '$device est hors connexion. Dernière mise à jour : $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device est hors connexion. Voici ce qui s’y trouvait la dernière fois.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall est activé et bloque Ferret tant que vous ne l’avez pas laissé passer.\n1. Cliquez sur Copier la commande.\n2. Collez-la dans un terminal et saisissez votre mot de passe.\n3. Réessayez.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Copier la commande';

  @override
  String get doctorFirewallAllowed =>
      'Le Pare-feu Windows laisse entrer Ferret sur les réseaux privés. Toujours masqué ? Vérifiez que ce réseau est défini sur Privé : Paramètres → Réseau et Internet → votre Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Autoriser via le pare-feu';

  @override
  String get traySendClipboard => 'Envoyer le presse-papiers à mes appareils';

  @override
  String get trayStillRunningTitle => 'Ferret tourne toujours';

  @override
  String get trayStillRunningBody =>
      'Retrouvez-le dans la zone de notification, près de l’horloge. Quittez-le depuis son menu.';

  @override
  String get noticeChannelTransfers => 'Transferts';

  @override
  String get noticeChannelIncoming => 'Depuis vos appareils';

  @override
  String get noticeChannelSuggestions => 'Suggestions pour continuer';

  @override
  String get noticeChannelFind => 'Localiser';

  @override
  String get noticeChannelProblems => 'Problèmes de connexion';

  @override
  String get settingsStartAtLoginDenied =>
      'Votre bureau a refusé. Laissez Ferret tourner en arrière-plan dans les réglages de votre système, puis réactivez cette option.';

  @override
  String get settingsStartAtLogin => 'Lancer Ferret à l’ouverture de session';

  @override
  String get settingsStartAtLoginNoTray =>
      'Sa fenêtre s’ouvre à l’ouverture de session, car ce bureau n’a pas de zone de notification. Vos appareils se connectent avant que vous en ayez besoin.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Il s’ouvre dans la barre des menus, donc vos appareils se connectent avant que vous en ayez besoin.',
        'other': 'Il démarre dans la zone de notification, donc vos appareils se connectent avant que vous en ayez besoin.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Aide';

  @override
  String get menuKeyboardShortcuts => 'Raccourcis clavier';

  @override
  String get menuCheckNetwork => 'Vérifier mon réseau…';

  @override
  String get menuSponsor => 'Soutenir Ferret…';

  @override
  String get shortcutsTitle => 'Raccourcis clavier';

  @override
  String get shortcutSections => 'Sections de l’appareil sélectionné';

  @override
  String get shortcutSidebar => 'Afficher ou masquer la liste des appareils';

  @override
  String get shortcutActivityPane =>
      'Afficher ou masquer le panneau d’activité';

  @override
  String get shortcutsInWindow => 'Dans la fenêtre';

  @override
  String get shortcutsAnyApp => 'Depuis n’importe quelle appli';

  @override
  String get shortcutRecentClips => 'Éléments récents';

  @override
  String accessTitle(String device) {
    return 'Ce que $device peut utiliser';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$device n’accède à $_temp0 que par ce qui est activé ici, directement sur votre réseau. Désactivez-en un et il s’arrête aussitôt, sur les deux appareils.';
  }

  @override
  String accessOffline(String device) {
    return '$device est hors connexion. Ce que vous modifiez s’applique avant qu’il puisse à nouveau utiliser quoi que ce soit.';
  }

  @override
  String get accessSummaryAll => 'Tout activé';

  @override
  String get accessSummaryNone => 'Tout désactivé';

  @override
  String accessSummarySome(int off, int total) {
    return '$off sur $total désactivés';
  }

  @override
  String get accessTurnAllOff => 'Tout désactiver';

  @override
  String get accessTurnAllOn => 'Tout réactiver';

  @override
  String accessForgetHint(String device) {
    return 'Tout désactiver garde $device associé. Pour l’empêcher complètement de se connecter, oubliez-le en bas de sa page.';
  }

  @override
  String get accessClipboard => 'Ce que vous copiez, dans les deux sens';

  @override
  String get accessDrop =>
      'Les fichiers et liens que vous envoyez, dans les deux sens';

  @override
  String get accessNotifications =>
      'Les notifications d’un téléphone, et les réponses et actions que vous renvoyez';

  @override
  String get accessMessages =>
      'Les messages d’un téléphone et les noms des contacts, et les messages envoyés depuis un ordinateur';

  @override
  String get accessCalls =>
      'Qui appelle, appels récents, répondre aux appels et en passer';

  @override
  String get accessHandoff =>
      'La page ou l’élément en cours, pour continuer sur l’autre appareil';

  @override
  String get accessMedia =>
      'Ce qui est en cours de lecture, et lecture, pause et passage au suivant depuis l’autre appareil';

  @override
  String get accessMirroring =>
      'Afficher l’écran d’un téléphone, chaque fois seulement après l’accord du téléphone';

  @override
  String get accessRemoteInput =>
      'Déplacer le pointeur et saisir du texte, seulement après votre accord';

  @override
  String get accessFind => 'Faire sonner un appareil pour le retrouver';

  @override
  String get accessActions =>
      'Mettre en veille, redémarrer, éteindre, volume et vos propres actions, chacune seulement après votre accord';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device contrôle $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device peut voir cet écran';
  }

  @override
  String get deviceUpdateThere =>
      'Nécessite une version plus récente de Ferret';

  @override
  String get deviceUpdateHere => 'Mettez Ferret à jour ici pour vous connecter';

  @override
  String updateThereTitle(String name) {
    return 'Mettre à jour Ferret sur $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$name a une ancienne version de Ferret ($version) avec laquelle $_temp0 ne peut plus communiquer. Mettez-la à jour là où vous l’avez installée, puis ouvrez-la une fois. Les appareils se reconnectent d’eux-mêmes.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Mettre à jour Ferret sur $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$name a une version plus récente de Ferret avec laquelle $_temp0 ne peut pas encore communiquer. Mettez Ferret à jour ici, et les appareils se reconnectent d’eux-mêmes.';
  }

  @override
  String get updateGet => 'Obtenir la mise à jour';

  @override
  String replaceTitle(String name) {
    return 'Est-ce votre nouveau $name ?';
  }

  @override
  String replaceBody(String old) {
    return '$old n’a pas été vu depuis. Remplacez-le : il disparaît de tous vos appareils, et celui-ci garde son nom, son épingle et ce qu’il peut utiliser.';
  }

  @override
  String get replaceAction => 'Remplacer l’ancien';

  @override
  String get replaceKeepBoth => 'Garder les deux';

  @override
  String whatsNewLine(String version) {
    return 'Mis à jour vers Ferret $version';
  }

  @override
  String get whatsNewAction => 'Nouveautés';

  @override
  String get settingsTipsAgain => 'Réafficher les astuces';

  @override
  String get settingsTipsAgainDetail =>
      'Les petites astuces en haut de Ferret, comme la façon de copier d’un appareil à l’autre.';

  @override
  String get settingsTipsAgainDone => 'Les astuces reviennent, une par une.';

  @override
  String get settingsPrivacyPerDevice =>
      'Pour choisir ce qu’un appareil peut utiliser, ouvrez cet appareil et regardez sous Ce qu’il peut utiliser.';

  @override
  String get deviceAway => 'Connecté · verrouillé';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Pas de Wi-Fi commun ? Activez le partage de connexion de $phone et rejoignez-le depuis $_temp0. Ferret fonctionne ainsi, et ce qui circule entre vos appareils n’utilise pas de données mobiles.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'votre autre appareil',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return 'Pas de Wi-Fi commun ? Activez le partage de connexion de votre téléphone et rejoignez-le depuis $_temp0. Ferret fonctionne ainsi, et ce qui circule entre vos appareils n’utilise pas de données mobiles.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Pas de Wi-Fi commun ? Activez le partage de connexion de ce téléphone et rejoignez-le depuis $device. Ferret fonctionne ainsi, et ce qui circule entre vos appareils n’utilise pas de données mobiles.';
  }

  @override
  String webcamRow(String device) {
    return 'Utiliser $device comme webcam';
  }

  @override
  String webcamTitle(String device) {
    return '$device comme webcam';
  }

  @override
  String get webcamIntro =>
      'Beaucoup de téléphones Android avec Android 14 ou plus récent peuvent servir de webcam USB tout seuls. Pas d’appli, pas de pilote.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'phone': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '1. Branchez $device à $_temp0 avec un câble USB.\n2. Sur $device, balayez depuis le haut de l’écran et appuyez sur la notification USB.\n3. Choisissez Webcam.\n4. Dans votre appli de vidéo, choisissez le téléphone comme caméra.';
  }

  @override
  String webcamMissing(String device) {
    return 'Pas de Webcam dans cette liste ? $device ne l’a pas encore. Les Pixel à partir du Pixel 6 l’ont.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Pas de câble ? Utiliser l’appareil photo de $device l’envoie par Wi-Fi dans une fenêtre Ferret. Les applis de vidéo ne peuvent pas encore le choisir de là.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Batterie $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Batterie $percent, en charge';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device est à $percent %';
  }

  @override
  String get lowBatteryBody => 'Branchez-le bientôt pour qu’il reste connecté.';

  @override
  String get settingsLowBattery => 'Notification de batterie faible';

  @override
  String get settingsLowBatteryBody =>
      'Prévient une fois quand l’un de vos appareils descend à 15 %.';

  @override
  String get vpnRow => 'Accès à distance';

  @override
  String vpnTitle(String device) {
    return 'Joindre $device à distance';
  }

  @override
  String vpnIntro(String device) {
    return 'Pas sur le même Wi-Fi ? Si $device et cet appareil sont tous deux sur votre propre VPN, comme Tailscale, ZeroTier ou WireGuard, Ferret peut le joindre par là. Pas de compte Ferret, pas de serveur Ferret : le VPN est le vôtre.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Joindre aussi $device via votre VPN';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret essaie toujours d’abord votre réseau local. Désactivé, il n’en sort jamais.';

  @override
  String get vpnReachAt => 'Joindre à';

  @override
  String get vpnReachAtHint => '100.101.102.103 ou pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Enregistrer l’adresse';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device a partagé ses adresses VPN : $addresses. L’adresse ci-dessus est facultative.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device n’a pas encore partagé ses adresses VPN. Il le fera à sa prochaine connexion, s’il est sur un VPN. Ou saisissez son adresse ci-dessus.';
  }

  @override
  String get vpnData =>
      'Hors Wi-Fi, ce qui passe par votre VPN utilise les données mobiles de chaque appareil concerné. Afficher un écran en consomme le plus. Si les deux sont en données mobiles, le VPN peut relayer : toujours chiffré, mais plus lent. De retour sur le même Wi-Fi, Ferret y revient tout seul.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Utilisé via votre VPN depuis la connexion : $megabytes Mo';
  }

  @override
  String get vpnSlow =>
      'Les gros fichiers peuvent prendre plus de temps qu’à la maison.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'phone': 'de ce téléphone',
        'tablet': 'de cette tablette',
        'other': 'de cet ordinateur',
      },
    );
    return 'Cela demande à $device ses adresses VPN. Celles $_temp0 ne vont qu’aux appareils pour lesquels cette option est activée.';
  }

  @override
  String get deviceReachedOverVpn => 'Joint via votre VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret essaie aussi de joindre $device via votre VPN. Vérifiez que le VPN est activé sur les deux appareils.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Loin de chez vous ? Si $device est aussi sur votre VPN, Ferret peut le joindre par là.';
  }

  @override
  String get doctorFixReachOverVpn => 'Joindre via votre VPN';

  @override
  String get iconDropChoose => 'Choisir un appareil';

  @override
  String get iconDropShelf => 'Mettre dans la zone de dépôt';

  @override
  String get iconDropKept => 'Dans la zone de dépôt';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoi de $count fichiers vers $name',
      one: 'Envoi vers $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Annuler';

  @override
  String get localNetworkTitle => 'Trouver vos appareils';

  @override
  String get localNetworkBody =>
      'Ferret trouve vos propres appareils sur ce réseau Wi-Fi et communique avec eux. Android demande avant toute appli, donc Ferret a besoin de votre accord. Rien ne quitte votre réseau.';

  @override
  String get localNetworkAllow => 'Autoriser';

  @override
  String get localNetworkAllowTooltip =>
      'Laisser Ferret joindre vos appareils sur ce réseau Wi-Fi';

  @override
  String get localNetworkBlocked =>
      'Android ne redemandera pas. Dans Paramètres, ouvrez Autorisations, puis Appareils à proximité, et choisissez Autoriser.';

  @override
  String get localNetworkOpenSettings => 'Ouvrir les paramètres';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Ouvrir la page de Ferret dans les paramètres Android';

  @override
  String get doctorLocalNetwork =>
      'Ferret n’est pas encore autorisé sur ce réseau Wi-Fi, donc il ne peut ni trouver ni joindre vos appareils. Android demande avant toute appli.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret n’est pas autorisé sur ce réseau Wi-Fi, et Android ne redemandera pas. Dans Paramètres, ouvrez Autorisations, puis Appareils à proximité, et choisissez Autoriser.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS bloque Ferret sur le réseau local, donc il ne peut ni trouver ni joindre vos appareils. Ouvrez Réglages Système, puis Confidentialité et sécurité, puis Réseau local, et activez Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Autoriser sur ce Wi-Fi';

  @override
  String get localNetworkAskTitle => 'Trouver vos appareils sur ce Wi-Fi';

  @override
  String get localNetworkAskBody =>
      'Ferret cherche vos appareils sur ce réseau Wi-Fi. iOS demande une fois.';

  @override
  String get localNetworkAskDetail =>
      'Rien ne quitte votre réseau, et Ferret ne cherche que lorsqu’il est ouvert.';

  @override
  String get localNetworkAskContinue => 'Continuer';

  @override
  String get localNetworkAskNotNow => 'Plus tard';

  @override
  String get localNetworkDeniedTitle => 'Réseau local désactivé pour Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Ferret ne peut donc ni trouver ni joindre vos appareils. Dans Réglages, ouvrez Ferret et activez Réseau local.';

  @override
  String get doctorLocalNetworkIphone =>
      'Réseau local est désactivé pour Ferret, donc il ne peut ni trouver ni joindre vos appareils. Dans Réglages, ouvrez Ferret et activez Réseau local.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Votre VPN ($name) fait tout passer, même ce qui est destiné à $device juste ici, donc Ferret ne peut pas le joindre. Dans l’appli du VPN, autorisez l’accès au réseau local (souvent appelé Autoriser l’accès au réseau local). Sur un ordinateur professionnel, demandez-le à votre service informatique.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows n’a pas ajouté les règles de pare-feu. Il faut pour cela un administrateur. Sur un PC professionnel, demandez à votre service informatique d’autoriser Ferret sur les réseaux privés : TCP 47640 et 47642–47649, UDP 47641 et 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows considère ce réseau comme Public, donc il masque cet ordinateur à vos autres appareils. C’est bien dans un café. À la maison ou au travail :\n1. Cliquez sur Ouvrir les paramètres réseau, puis sur Propriétés.\n2. Choisissez Réseau privé.\n3. Réessayez.';

  @override
  String get doctorFirewallBlocked =>
      'Une règle du Pare-feu Windows bloque Ferret. Windows en ajoute une quand quelqu’un clique sur Annuler à sa question sur l’accès au réseau.\n1. Cliquez sur Autoriser via le pare-feu, puis sur Oui quand Windows demande.\n2. Réessayez.';

  @override
  String get doctorFixOpenNetworkSettings => 'Ouvrir les paramètres réseau';

  @override
  String get bootStarting => 'Démarrage de Ferret…';

  @override
  String get bootFailedTitle => 'Ferret n’a pas pu démarrer';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'linux': 'cet ordinateur',
        'other': 'cet appareil',
      },
    );
    return 'Un problème est survenu pendant la préparation. Réessayez. Si cela continue, redémarrez $_temp0.';
  }

  @override
  String get bootRetry => 'Réessayer';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'phone': 'Ce téléphone',
        'tablet': 'Cette tablette',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 est maintenant un nouvel appareil';
  }

  @override
  String movedBody(String names) {
    return 'Ferret a suivi depuis un autre ordinateur. Pour que vos appareils ne confondent pas les deux, associez-les à nouveau : $names.';
  }

  @override
  String get movedReplaceHint =>
      'L’ancien n’existe plus ? Chaque appareil propose alors Remplacer l’ancien, et garde ses réglages.';

  @override
  String get movedDismiss => 'Compris';

  @override
  String get doctorWsl =>
      'Ferret tourne ici dans WSL. Le réseau de WSL empêche vos appareils de se trouver, même quand tout le reste semble correct. Associez depuis votre autre appareil, ou activez le réseau en miroir dans WSL.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Connecté · $feature : $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'phone': 'Ce téléphone',
        'tablet': 'Cette tablette',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 s’appelle aussi $name. Donnez-lui un autre nom pour les distinguer.';
  }

  @override
  String get activityClear => 'Vider';

  @override
  String get activityUndo => 'Annuler';

  @override
  String get activityClearHint =>
      'Retire tout ce qui est terminé. Les appels et transferts en cours restent.';

  @override
  String get settingsActivityShow => 'Afficher l’activité';

  @override
  String get settingsActivityShowBody =>
      'Ce qui s’est passé récemment avec vos appareils, sous ceux-ci. Désactivé, seul ce qui est en cours s’affiche, comme un transfert.';

  @override
  String get lockTitle => 'Ferret est verrouillé';

  @override
  String get lockBody => 'Saisissez votre code PIN Ferret.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Ouvrez Ferret depuis la barre des menus pour déverrouiller.',
        'other':
            'Ouvrez Ferret depuis la zone de notification pour déverrouiller.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'Code PIN';

  @override
  String get lockKeypadDelete => 'Supprimer';

  @override
  String get lockUnlock => 'Déverrouiller';

  @override
  String get lockUnlocking => 'Déverrouillage…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Code PIN incorrect. Il vous reste $count essais avant de devoir patienter.',
      one: 'Code PIN incorrect. Il vous reste 1 essai avant de devoir patienter.',
      zero: 'Code PIN incorrect.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Trop d’essais. Réessayez dans $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Trop d’essais. Réessayez dans $seconds secondes.',
      one: 'Trop d’essais. Réessayez dans 1 seconde.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Trop d’essais. Réessayez dans $minutes minutes.',
      one: 'Trop d’essais. Réessayez dans 1 minute.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Verrouiller maintenant';

  @override
  String get menuUnlock => 'Déverrouiller Ferret';

  @override
  String get lockedNoticeTitle => 'Du nouveau';

  @override
  String get lockedNoticeBody => 'Déverrouillez Ferret pour le voir.';

  @override
  String get appLockSection => 'Confidentialité';

  @override
  String get appLockTitle => 'Verrouiller Ferret avec un code PIN';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'qui prend votre téléphone',
        'iOS': 'qui prend votre appareil',
        'other': 'qui s’assoit à votre bureau',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Seul l’envoi du presse-papiers du téléphone lui-même reste possible.',
        'iOS': ' Seul l’envoi du presse-papiers de l’appareil lui-même reste possible.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'du verrouillage de l’écran de votre téléphone',
        'iOS': 'de votre code d’accès',
        'macOS': 'du mot de passe de votre Mac',
        'windows': 'de votre connexion Windows',
        'other': 'du mot de passe de votre ordinateur',
      },
    );
    return 'Ferret demande son propre code PIN au démarrage et à chaque verrouillage, pour que personne $_temp0 ne puisse rien lire ni envoyer.$_temp1 Il est distinct $_temp2.';
  }

  @override
  String get appLockChange => 'Changer le code PIN';

  @override
  String get appLockPinSaved => 'Code PIN enregistré';

  @override
  String get appLockPinChanged => 'Code PIN modifié';

  @override
  String get appLockHidden => 'Verrouiller si masqué';

  @override
  String get appLockHiddenTooltip =>
      'Durée pendant laquelle Ferret peut rester masqué avant de se verrouiller';

  @override
  String get appLockNever => 'Jamais';

  @override
  String get appLockRightAway => 'Immédiatement';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Choisissez un code PIN';

  @override
  String get pinChooseBody => '4 à 6 chiffres, rien que pour Ferret.';

  @override
  String get pinAgainTitle => 'Saisissez à nouveau le code PIN';

  @override
  String get pinMismatch =>
      'Les codes PIN ne correspondent pas. Choisissez-en un à nouveau.';

  @override
  String get pinFormat => 'Utilisez 4 à 6 chiffres.';

  @override
  String get pinCurrentTitle => 'Saisissez votre code PIN actuel';

  @override
  String get pinNewTitle => 'Choisissez un nouveau code PIN';

  @override
  String get pinOffTitle =>
      'Saisissez votre code PIN pour désactiver le verrouillage';

  @override
  String get pinNext => 'Suivant';

  @override
  String get pinSave => 'Enregistrer';

  @override
  String get pinSaveFailed =>
      'Impossible d’enregistrer le code PIN. Réessayez.';

  @override
  String get lockForgot => 'Code PIN oublié ?';

  @override
  String get lockBroken =>
      'Le code PIN de Ferret est illisible. Utilisez « Code PIN oublié ? » pour repartir de zéro.';

  @override
  String get lockStoreUnavailable =>
      'Ferret ne peut pas lire votre code PIN pour le moment.';

  @override
  String get lockTryAgain => 'Réessayer';

  @override
  String get lockStoreError => 'Impossible de vérifier le code PIN. Réessayez.';

  @override
  String get forgotStartOverFailed =>
      'Impossible de repartir de zéro. Réessayez.';

  @override
  String get forgotTitle => 'Oublier tous les appareils et repartir de zéro';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'de ce téléphone',
        'iOS': 'de cet appareil',
        'macOS': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'other': 'de cet ordinateur',
      },
    );
    return 'Aucun téléphone ni tablette à portée ? Repartez de zéro. Ferret oublie tous les appareils associés et efface les messages, les notifications, l’historique du presse-papiers, l’Activité et la zone de dépôt $_temp0. Son nom et ses réglages sont conservés. Associez ensuite de nouveau vos appareils.';
  }

  @override
  String get forgotAction => 'Repartir de zéro';

  @override
  String get forgotStarting => 'Retour à zéro…';

  @override
  String get forgotConfirmTitle => 'Oublier tous les appareils ?';

  @override
  String get forgotConfirmBody =>
      'Dissocie tous les appareils et efface ici les messages, les notifications, l’historique du presse-papiers, l’Activité et la zone de dépôt. Cette action est irréversible.';

  @override
  String get forgotPageTitle => 'Vous avez oublié votre code PIN ?';

  @override
  String get resetApproveBody =>
      'Approuvez sur votre téléphone ou votre tablette, et le code PIN sera retiré ici. Vos appareils et tout ce que Ferret a conservé restent en place.';

  @override
  String get forgotNoApprover =>
      'Ouvrez Ferret sur un téléphone ou une tablette associés pour approuver depuis là.';

  @override
  String resetApproveOn(String device) {
    return 'Approuver sur $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Vérifiez $device et touchez Approuver.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Expire dans $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device a refusé.';
  }

  @override
  String resetExpired(String device) {
    return '$device n’a pas répondu à temps.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device n’est pas connecté.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Réessayez dans $time.';
  }

  @override
  String get resetChooseBody =>
      'Ferret est déverrouillé. Choisissez un nouveau code PIN, ou annulez pour laisser le verrouillage désactivé.';

  @override
  String get resetLockOff =>
      'Le verrouillage est désactivé depuis la réinitialisation de votre code PIN. Réactivez-le dans les Réglages.';

  @override
  String resetAskTitle(String device) {
    return 'Réinitialiser le code PIN de Ferret sur $device ?';
  }

  @override
  String get resetAskBody =>
      'Quelqu’un là-bas dit avoir oublié le code PIN de Ferret. N’approuvez que si c’est vous.';

  @override
  String get resetApprove => 'Approuver';

  @override
  String get resetDecline => 'Refuser';

  @override
  String resetNoticeTitle(String device) {
    return '$device demande à réinitialiser son code PIN Ferret';
  }

  @override
  String get resetNoticeBody => 'Ouvrez Ferret pour répondre.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret déverrouillé sur $device';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'le visage ou l’empreinte digitale',
      },
    );
    return 'Déverrouiller avec $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'Votre code PIN fonctionne toujours aussi. Au démarrage, Ferret demande d’abord une fois le code PIN.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'le visage ou l’empreinte digitale',
      },
    );
    return 'Utiliser $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'votre visage ou votre empreinte digitale',
      },
    );
    return 'Saisissez votre code PIN une fois, puis vous pourrez de nouveau utiliser $_temp0.';
  }

  @override
  String get biometricReason => 'Déverrouiller Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Approuver le déverrouillage de Ferret sur $device';
  }

  @override
  String get resetPinTitle =>
      'Saisissez le code PIN Ferret de cet appareil pour approuver';

  @override
  String get resetCannotTitle => 'Configurez d’abord un verrouillage';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Pour approuver, $_temp0 doit avoir un code PIN Ferret ou son propre verrouillage de l’écran, pour que personne d’autre que vous ne puisse dire oui.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$device a demandé trop souvent à réinitialiser son code PIN Ferret. Ses demandes sont mises en attente un moment.';
  }

  @override
  String get appLockHelloPin =>
      'Votre code PIN Windows Hello fonctionne aussi.';
}
