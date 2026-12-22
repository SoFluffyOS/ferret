// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class MirroringLocalizationsFr extends MirroringLocalizations {
  MirroringLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Écran';

  @override
  String get showScreen => 'Afficher l’écran';

  @override
  String windowTitle(String device) {
    return '$device — Écran';
  }

  @override
  String inWindowTitle(String device) {
    return 'L’écran de $device a sa propre fenêtre';
  }

  @override
  String get bringToFront => 'Mettre au premier plan';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Voir l’écran de $device sur $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device vous demande à chaque fois, sauf s’il est branché par un câble que vous avez autorisé.';
  }

  @override
  String get stop => 'Arrêter';

  @override
  String get cancel => 'Annuler';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get back => 'Retour';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get fullScreen => 'Plein écran';

  @override
  String get exitFullScreen => 'Quitter le plein écran';

  @override
  String requestingTitle(String device) {
    return 'Demande envoyée à $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Répondez sur $device';
  }

  @override
  String waitingBody(String device) {
    return 'Sur $device, choisissez de partager tout l’écran, puis Démarrer.';
  }

  @override
  String startingTitle(String device) {
    return '$device a accepté';
  }

  @override
  String get startingBody => 'En attente de la première image…';

  @override
  String screenOffTitle(String device) {
    return 'L’écran de $device est éteint';
  }

  @override
  String screenOffBody(String device) {
    return 'Réveillez $device pour le voir à nouveau.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device a refusé';
  }

  @override
  String endDeniedBody(String device) {
    return 'Quelqu’un a appuyé sur Annuler sur $device.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Personne n’a répondu sur $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'La question reste affichée sur $device pendant une minute. Réveillez $device, puis demandez à nouveau.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device partage déjà son écran';
  }

  @override
  String get endBusyBody =>
      'Un téléphone ne partage son écran qu’avec un appareil à la fois. Arrêtez d’abord l’autre.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device ne peut pas partager son écran';
  }

  @override
  String get endUnsupportedBody =>
      'Afficher un écran nécessite un téléphone Android avec Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Le partage d’écran est désactivé sur $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Sur $device : ouvrez Ferret → Réglages → Vers votre ordinateur et activez Autoriser mes ordinateurs à demander à voir cet écran. Ouvrez ensuite $_temp0 là-bas et vérifiez qu’il a le droit de demander.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device n’a pas pu afficher la question';
  }

  @override
  String endCannotAskBody(String device) {
    return 'Sur $device : ouvrez Ferret, ou autorisez ses notifications. Demandez ensuite à nouveau.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device a besoin d’une version plus récente de Ferret';
  }

  @override
  String endVersionBody(String device) {
    return 'Mettez Ferret à jour sur $device, puis réessayez.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device ne peut pas envoyer d’image que $_temp0 sache afficher';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Mettez Ferret à jour sur $device et sur $_temp0, puis réessayez.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device n’est pas connecté';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Sur $device : ouvrez Ferret. Est-il sur le même réseau Wi-Fi que $_temp0 ?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device n’a pas répondu';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'Sur $device : ouvrez Ferret. Puis réessayez.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Arrêté sur $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Quelqu’un a appuyé sur Arrêter sur $device.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device a arrêté le partage';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android arrête le partage quand $device se verrouille, ou quand quelqu’un l’arrête depuis la barre d’état. Déverrouillez $device, puis affichez-le à nouveau.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Connexion perdue avec $device';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Vérifiez que $device est allumé et sur le même réseau Wi-Fi que $_temp0.';
  }

  @override
  String get endFailedTitle => 'L’image s’est arrêtée';

  @override
  String endFailedBody(String device) {
    return '$device n’a pas pu capturer son écran.';
  }

  @override
  String get endDecoderFailedTitle =>
      'Cet ordinateur n’a pas pu afficher l’image';

  @override
  String endDecoderFailedBody(String device) {
    return 'La vidéo de $device ne s’est pas lue ici.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Cet ordinateur ne peut pas encore lire la vidéo';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Pour afficher $device ici, installez $package, puis réessayez.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Pour afficher $device ici, Windows a besoin du Media Feature Pack. Windows 11 : Paramètres → Système → Fonctionnalités facultatives → Afficher les fonctionnalités. Windows 10 : Paramètres → Applications → Applications et fonctionnalités → Fonctionnalités facultatives → Ajouter une fonctionnalité. Installez-le, redémarrez le PC, puis réessayez.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps i/s';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbit/s';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perdues',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Affichage de l’écran de $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Partage de l’écran avec $device';
  }

  @override
  String sharingBody(String time) {
    return 'Tout ce qui est sur cet écran est visible là-bas. Depuis $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device souhaite voir cet écran';
  }

  @override
  String get askingBody =>
      'Répondez à la demande d’Android. Si vous ne la voyez pas, appuyez sur la notification de Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return '$device a vu l’écran $_temp0 pendant $duration à $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Vous avez affiché l’écran de $device pendant $duration à $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => 'Appuyez pour répondre';

  @override
  String get noticeAskChannel => 'Demandes de partage d’écran';

  @override
  String get noticeSharingBody =>
      'Tout ce qui est sur cet écran est visible là-bas';

  @override
  String get noticeSharingChannel => 'Partage d’écran';

  @override
  String get settingsAllow =>
      'Autoriser mes ordinateurs à demander à voir cet écran';

  @override
  String get settingsAllowBody =>
      'Android vous demande à chaque fois. Rien n’est partagé avant votre accord.';

  @override
  String sharingTitleSound(String device) {
    return 'Partage de l’écran et du son avec $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Tout ce qui est sur cet écran est visible là-bas, avec le son. Depuis $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Tout ce qui est sur cet écran est visible là-bas, avec le son';

  @override
  String get settingsSendSound => 'Envoyer aussi le son';

  @override
  String get settingsSendSoundBody =>
      'Les ordinateurs qui affichent cet écran entendent aussi ce qu’il joue : musique, vidéos, jeux. Seulement pendant le partage de l’écran, et jamais le micro. Certaines applis bloquent cela et restent silencieuses.';

  @override
  String get settingsSendSoundPermission =>
      'Android appelle cette autorisation « enregistrer l’audio » et la range sous Micro. Ferret ne capture que ce que joue le téléphone.';

  @override
  String get settingsSendSoundDenied =>
      'Android ne l’a pas autorisé. Pour le changer, ouvrez Ferret dans les paramètres des applis Android, puis Autorisations → Micro.';

  @override
  String get settingsSendSoundUnsupported =>
      'Envoyer le son nécessite Android 10 ou plus récent.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Cette tablette',
        'other': 'Ce téléphone',
      },
    );
    return '$_temp0 ne peut pas capturer son écran';
  }

  @override
  String get settingsHistoryTitle => 'Historique';

  @override
  String get settingsHistoryEmptyShared => 'Personne n’a encore vu cet écran.';

  @override
  String get clearHistory => 'Effacer l’historique';

  @override
  String get settingsPerDevice =>
      'Pour empêcher un ordinateur de demander, ouvrez-le depuis l’accueil.';

  @override
  String get summaryOff => 'Désactivé';

  @override
  String get summaryAsks => 'Demande à chaque fois';

  @override
  String get summaryCantCapture => 'Capture impossible';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return 'Demander à voir l’écran $_temp0';
  }

  @override
  String get permissionAskOff =>
      'L’écran est désactivé pour tous les ordinateurs. Activez-le dans Réglages → Vers votre ordinateur.';

  @override
  String healthAsks(String device) {
    return 'Demande sur $device à chaque fois';
  }

  @override
  String get healthTryAgainHelp =>
      'Choisissez Afficher l’écran pour réessayer.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Désactivé sur $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Ouvrez Réglages → Vers votre ordinateur et activez Autoriser mes ordinateurs à demander à voir cet écran.';

  @override
  String healthShareBlocked(String device) {
    return 'Désactivé pour $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return 'Activez Demander à voir l’écran $_temp0 pour $device, plus bas sur cette page.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return 'Voit l’écran $_temp0 en ce moment';
  }

  @override
  String get healthShareAsks => 'Vous demande à chaque fois';

  @override
  String get healthViewing => 'Affiche son écran ici';

  @override
  String healthTurnedOff(String device) {
    return 'Désactivé sur $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device ne peut pas partager son écran';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device n’a pas pu afficher la question';
  }

  @override
  String healthFailed(String device) {
    return '$device n’a pas pu capturer son écran';
  }

  @override
  String get healthDecoderFailed =>
      'Cet ordinateur n’a pas pu afficher l’image';

  @override
  String get healthDecoderMissing =>
      'Cet ordinateur a d’abord besoin d’un décodeur vidéo';

  @override
  String get targetCable => 'Câble';

  @override
  String get targetWireless => 'Débogage Wi-Fi';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Installez les outils de plateforme d’Android (ils incluent adb) sur $_temp0. Cette page avance toute seule.';
  }

  @override
  String get setupDownloadToolTitle => 'Obtenir l’outil d’aide d’Android';

  @override
  String get setupDownloadToolBody =>
      'Ferret télécharge une seule fois les outils de plateforme d’Android depuis Google, environ 16 Mo.';

  @override
  String get download => 'Télécharger';

  @override
  String get downloading => 'Téléchargement…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'other': 'de cet ordinateur',
      },
    );
    return 'Le téléchargement ne s’est pas terminé. Vérifiez la connexion Internet $_temp0 et réessayez.';
  }

  @override
  String get setupStartToolTitle => 'Démarrer l’outil d’aide d’Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Ferret n’a pas le droit de démarrer adb sur $_temp0. Ouvrez Android Studio, ou exécutez adb start-server dans Terminal. Cette page avance toute seule.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Ferret a besoin de votre accord sur $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'other': 'de cet ordinateur',
      },
    );
    return 'Autorisez Ferret sous Réseau local dans les réglages de confidentialité $_temp0.';
  }

  @override
  String get buttonBack => 'Retour';

  @override
  String get buttonHome => 'Accueil';

  @override
  String get buttonRecents => 'Récents';

  @override
  String get receiverAirplayTitle =>
      'Afficher ici les écrans d’iPhone et d’iPad';

  @override
  String get receiverAirplayBody =>
      'Cet ordinateur apparaît sous Recopie de l’écran dans le Centre de contrôle de l’iPhone. On vous demande avant d’afficher quoi que ce soit.';

  @override
  String get receiverOtherTitle =>
      'Laisser d’autres appareils envoyer leur écran ici';

  @override
  String get receiverOtherBody =>
      'On vous demande avant d’afficher quoi que ce soit.';

  @override
  String allowTitle(String device) {
    return '$device souhaite afficher son écran ici';
  }

  @override
  String get allow => 'Afficher';

  @override
  String get dontAllow => 'Ne pas autoriser';

  @override
  String get close => 'Fermer';

  @override
  String get showAgain => 'Afficher à nouveau';

  @override
  String get askAgain => 'Redemander';

  @override
  String askAgainIn(String time) {
    return 'Vous pourrez redemander dans $time.';
  }

  @override
  String get how => 'Comment';

  @override
  String get why => 'Pourquoi ?';

  @override
  String get wake => 'Réveiller';

  @override
  String get notMine => 'Pas à moi';

  @override
  String get showIt => 'Afficher';

  @override
  String startingCableTitle(String device) {
    return 'Affichage de $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'Rien sur $device ? Ouvrez la notification de Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android demande à chaque fois. Ferret ne peut pas l’éviter, et ne le voudrait pas.';

  @override
  String timeLeft(String time) {
    return '$time restantes';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Reconnexion à $device…';
  }

  @override
  String lostTitle(String device) {
    return '$device perdu';
  }

  @override
  String lostBody(String device) {
    return 'L’affichage reprendra quand $device sera de retour.';
  }

  @override
  String lostCableBody(String device) {
    return 'Rebranchez $device. L’image reprend toute seule.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Cela démarre tout seul quand $device se connecte.';
  }

  @override
  String get orDivider => 'ou';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Branchez $device à $_temp0';
  }

  @override
  String get plugInBody =>
      'Vous pouvez aussi cliquer et saisir du texte dessus.';

  @override
  String get buttonRotate => 'Pivoter';

  @override
  String get buttonKeyboard => 'Clavier';

  @override
  String get buttonScreenshot => 'Capture d’écran';

  @override
  String screenshotSaved(String folder) {
    return 'Enregistrée dans $folder';
  }

  @override
  String get screenshotFailed =>
      'La capture d’écran n’a pas pu être enregistrée.';

  @override
  String get showInFinder => 'Afficher dans le Finder';

  @override
  String get showInFolder => 'Afficher dans le dossier';

  @override
  String get buttonNotifications => 'Panneau de notifications';

  @override
  String get buttonVolumeUp => 'Volume +';

  @override
  String get buttonVolumeDown => 'Volume −';

  @override
  String get buttonPower => 'Marche/Arrêt';

  @override
  String get more => 'Plus';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'clic droit';

  @override
  String get keyMiddleClick => 'clic central';

  @override
  String get viewOnly => 'Lecture seule';

  @override
  String viewOnlyBody(String device) {
    return '$device partage son image, pas ses commandes. Pour cliquer et saisir du texte, branchez-le.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'Un iPhone ou un iPad partage son image, pas ses commandes.';

  @override
  String get controlWithCable => 'Contrôler avec le câble';

  @override
  String get viewOnlyToast => 'Lecture seule.';

  @override
  String get keepToolbar => 'Garder la barre d’outils visible';

  @override
  String get phoneScreenOff => 'Écran du téléphone éteint';

  @override
  String get soundTitle => 'Son';

  @override
  String get soundDetailHere => 'Ici';

  @override
  String get soundDetailThere => 'Sur le téléphone';

  @override
  String get soundDetailNone => 'Aucun';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Sur $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'Sur $device';
  }

  @override
  String get soundVolume => 'Volume';

  @override
  String soundMovesNote(String device) {
    return '$device devient silencieux pendant que son son joue ici.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device continue aussi de jouer : baissez son volume pour l’entendre seulement ici. Les applis qui bloquent la capture, comme certaines applis de vidéo, restent silencieuses.';
  }

  @override
  String soundNextTime(String device) {
    return '$device doit accepter à nouveau, donc le son démarrera la prochaine fois.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device n’envoie pas son son. Sur le téléphone, ouvrez Ferret, puis Réglages → Écran, et activez Envoyer aussi le son.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device ne peut pas envoyer son son. Il faut Android 11 ou plus récent, et un écran déverrouillé au début de l’image.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device ne peut pas envoyer son son. Il faut Android 10 ou plus récent et la dernière version de Ferret dessus.';
  }

  @override
  String soundFailed(String device) {
    return '$device n’a pas pu capturer son son. Arrêtez, puis affichez à nouveau l’écran.';
  }

  @override
  String get soundNoOutput =>
      'Cet ordinateur n’a pas pu jouer le son. Vérifiez sa sortie audio.';

  @override
  String get soundAirplay =>
      'Le son par AirPlay n’est pas encore disponible. Il reste sur l’iPhone.';

  @override
  String get soundWaiting => 'En attente du son…';

  @override
  String get qualityGood => 'Bonne';

  @override
  String get qualitySlow => 'Lente';

  @override
  String get qualityPoor => 'Mauvaise';

  @override
  String get pictureTitle => 'Image';

  @override
  String pictureTooltip(String quality) {
    return 'Image : $quality';
  }

  @override
  String get presetAuto => 'Auto';

  @override
  String get presetAutoBody => 'Ferret s’adapte';

  @override
  String get presetSharp => 'Nette';

  @override
  String get presetSharpBody => 'Taille réelle';

  @override
  String get presetFast => 'Rapide';

  @override
  String get presetFastBody => 'Plus petite, fluide';

  @override
  String get presetRestarts => 'Le modifier relance l’image.';

  @override
  String presetNextTime(String device) {
    return '$device doit accepter à nouveau pour un changement, donc il s’appliquera la prochaine fois.';
  }

  @override
  String get presetAirplay => 'L’iPhone choisit la qualité.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Image de base sur $_temp0 pour l’instant (environ 10 par seconde).';
  }

  @override
  String get details => 'Détails';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Câble';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Affichage par le câble à la place.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Avec un câble, $device ne demande pas à chaque fois. Ne le faites qu’avec votre propre téléphone.';
  }

  @override
  String noticeSlow(String device) {
    return 'Connexion lente avec $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Connexion lente avec $device. Rapprochez-vous du Wi-Fi, ou branchez-le.';
  }

  @override
  String get useFast => 'Utiliser Rapide';

  @override
  String get textFieldHint => 'Saisissez ou collez, puis appuyez sur Entrée';

  @override
  String get send => 'Envoyer';

  @override
  String replaceTitle(String current, String next) {
    return 'Arrêter l’affichage de $current et afficher $next ?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Afficher $device';
  }

  @override
  String leaveTitle(String device) {
    return 'Arrêter l’affichage de $device ?';
  }

  @override
  String get leaveBody =>
      'Quitter cette page arrête le partage sur les deux appareils.';

  @override
  String get keepShowing => 'Continuer l’affichage';

  @override
  String setupTitle(String device) {
    return 'Afficher $device avec un câble';
  }

  @override
  String get setupSubtitle => 'Aucune appli nécessaire sur le téléphone.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Branchez le téléphone à $_temp0';
  }

  @override
  String get stepDebugging => 'Activez le débogage USB';

  @override
  String get stepDebuggingOn => 'Sur le téléphone :';

  @override
  String get stepDebugging1 => 'Paramètres → À propos du téléphone';

  @override
  String get stepDebugging2 => 'Appuyez 7 fois sur Numéro de build';

  @override
  String get stepDebugging3 =>
      'Paramètres → Système → Options pour les développeurs → Débogage USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, autres';

  @override
  String get brandsBody =>
      'Samsung : Numéro de build se trouve sous À propos du téléphone → Informations sur le logiciel.\nXiaomi : appuyez sur la version du système à la place de Numéro de build, et activez aussi le débogage USB (réglages de sécurité), sinon les clics ne fonctionneront pas.\nAutre téléphone : cherchez Numéro de build dans ses Paramètres.';

  @override
  String get stepAllow => 'Appuyez sur Autoriser sur le téléphone';

  @override
  String stepAllowNamed(String device) {
    return 'Sur $device : appuyez sur Autoriser. Cochez Toujours autoriser depuis cet ordinateur.';
  }

  @override
  String get setupWaiting => 'En attente du téléphone…';

  @override
  String get setupCables =>
      'Beaucoup de câbles ne font que charger. Essayez-en un autre.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Une fois autorisé, $_temp0 peut voir et contrôler le téléphone sans demander. Ne le faites qu’avec votre propre téléphone.';
  }

  @override
  String get setupUnsupported =>
      'Cet ordinateur ne peut pas afficher un téléphone par câble.';

  @override
  String airplayOn(String device) {
    return 'Sur $device :';
  }

  @override
  String get airplayStep1 =>
      'Ouvrez le Centre de contrôle (balayez vers le bas depuis le coin supérieur droit)';

  @override
  String get airplayStep2 => 'Appuyez sur Recopie de l’écran';

  @override
  String airplayStep3(String computer) {
    return 'Choisissez « $computer »';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'En écoute… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Lecture seule. Sans son. Beta : une mise à jour d’iOS peut la casser.';

  @override
  String get airplayMacTitle => 'Les Mac le font déjà';

  @override
  String airplayMacBody(String device) {
    return 'Sur $device, choisissez ce Mac sous Recopie de l’écran, ou utilisez la recopie de l’iPhone.';
  }

  @override
  String get useFerretAnyway => 'Utiliser Ferret quand même';

  @override
  String airplayConnecting(String device) {
    return '$device se connecte';
  }

  @override
  String get airplayConnectingBody =>
      'Le nom est celui que l’appareil se donne. N’acceptez que si c’est le vôtre.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Personne n’a choisi $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret a écouté pendant deux minutes, puis s’est arrêté.';

  @override
  String get listenAgain => 'Écouter à nouveau';

  @override
  String viewingDetail(String time, String way) {
    return 'Depuis $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Demande envoyée à $device…';
  }

  @override
  String get lookForCableTitle => 'Chercher les téléphones branchés par câble';

  @override
  String get lookForCableBody =>
      'Affiche tout téléphone Android branché avec le débogage USB activé.';

  @override
  String get summaryCable => 'Cherche un câble';

  @override
  String sharingReconnecting(String device) {
    return '$device a décroché. Patientez un instant, il revient.';
  }

  @override
  String get endStoppedHereTitle => 'Arrêté';

  @override
  String endStoppedHereBody(String device) {
    return '$device ne partage plus son écran.';
  }

  @override
  String get allowNoticeBody => 'N’acceptez que si c’est le vôtre.';

  @override
  String get controlAsk => 'Contrôler';

  @override
  String get controlAsking => 'Demande…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Sur $device, appuyez sur Une fois ou Toujours pour laisser $_temp0 cliquer et saisir du texte là-bas.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Vous pouvez maintenant cliquer et saisir du texte sur $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device a refusé le contrôle. Vous pouvez toujours regarder.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Personne n’a répondu sur $device. Cliquez sur Contrôler pour redemander.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device a arrêté le contrôle. Vous pouvez toujours regarder.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Pour cliquer et saisir du texte par Wi-Fi, activez le contrôle Ferret sur $device : ouvrez-y Ferret, puis Réglages → Vers votre ordinateur.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Autoriser $computer à contrôler $phone pendant l’affichage de son écran ?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Autoriser $computer à contrôler $phone ?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Pendant qu’il affiche cet écran, $computer peut appuyer, balayer et saisir du texte ici, jusqu’à ce que vous l’arrêtiez.';
  }

  @override
  String get controlAlways => 'Toujours';

  @override
  String get controlOnce => 'Une fois';

  @override
  String get controlNo => 'Non';

  @override
  String controlledTitle(String computer) {
    return 'Contrôlé par $computer';
  }

  @override
  String get controlledBody =>
      'Il peut appuyer et saisir du texte ici pendant qu’il affiche cet écran.';

  @override
  String get controlStop => 'Arrêter le contrôle';

  @override
  String get controlStopSharing => 'Arrêter le partage';

  @override
  String get noticeControlChannel => 'Contrôle depuis un ordinateur';

  @override
  String get settingsControlTitle => 'Contrôle depuis un ordinateur';

  @override
  String get settingsControlPowerUps =>
      'Un ordinateur qui affiche cet écran peut appuyer et saisir du texte ici, grâce aux options avancées. Il vous demande d’abord.';

  @override
  String get settingsControlService =>
      'Le contrôle Ferret est activé. Un ordinateur qui affiche cet écran peut appuyer et saisir du texte ici après vous avoir demandé.';

  @override
  String get settingsControlOff =>
      'Pour laisser un ordinateur qui affiche cet écran appuyer et saisir du texte ici, activez le contrôle Ferret dans les paramètres d’accessibilité d’Android.';

  @override
  String get settingsControlTurnOn => 'Activer le contrôle Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Activer le contrôle…';

  @override
  String get settingsControlOpen => 'Paramètres d’accessibilité';

  @override
  String get settingsControlOpenShort => 'Ouvrir les paramètres';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ordinateurs contrôlent',
      one: '$count ordinateur contrôle',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return '$_temp0 $_temp1 sans demander.';
  }

  @override
  String get settingsControlAskAgain => 'Demander à chaque fois';

  @override
  String get controlDisclosureTitle => 'Activer le contrôle Ferret ?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Le contrôle Ferret est un service d’accessibilité Android. Avec lui, un ordinateur que vous avez associé peut appuyer, balayer, appuyer sur Retour et Accueil, et saisir du texte sur $_temp0.\nIl n’agit que pendant que vous affichez cet écran à cet ordinateur et que vous avez accepté le contrôle. Une notification le signale en permanence, avec Arrêter.\nPour saisir du texte, il lit le champ de texte dans lequel vous écrivez. Il ne lit rien d’autre, ne garde rien et n’envoie rien nulle part.';
  }

  @override
  String get controlDisclosureSteps =>
      'Ensuite, dans Accessibilité, appuyez sur Contrôle Ferret et activez-le.';

  @override
  String get controlDisclosureOpen => 'Ouvrir les paramètres';

  @override
  String get notNow => 'Plus tard';

  @override
  String useCamera(String device) {
    return 'Utiliser l’appareil photo de $device';
  }

  @override
  String get useCameraShort => 'Utiliser l’appareil photo';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Appareil photo';
  }

  @override
  String get cameraSavePicture => 'Enregistrer une image';

  @override
  String get cameraSwitch => 'Changer d’appareil photo';

  @override
  String get cameraUseAgain => 'Réutiliser';

  @override
  String get cameraPictureNote =>
      '720p à 30 images par seconde, comme une webcam.';

  @override
  String cameraWaitingBody(String device) {
    return 'Sur $device, appuyez sur Une fois ou Toujours pour activer son appareil photo.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Rien sur $device ? Ouvrez-y Ferret.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Quelqu’un a appuyé sur Non sur $device.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device est occupé';
  }

  @override
  String get cameraBusyBody =>
      'Son écran ou son appareil photo est déjà activé pour un appareil. Arrêtez d’abord celui-là.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device ne peut pas partager son appareil photo';
  }

  @override
  String get cameraUnsupportedBody =>
      'Utiliser l’appareil photo d’un téléphone nécessite un téléphone Android avec la dernière version de Ferret.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'L’appareil photo est désactivé sur $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Sur $device : ouvrez Ferret → Réglages → Vers votre ordinateur et activez Autoriser mes ordinateurs à demander à utiliser cet appareil photo. Ouvrez ensuite $_temp0 là-bas et vérifiez qu’il a le droit de demander.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device n’a pas pu activer son appareil photo';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'Sur $device : ouvrez Ferret et autorisez l’appareil photo. Demandez ensuite à nouveau.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'L’appareil photo de $device est désactivé.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device a désactivé son appareil photo';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android a fermé l’appareil photo, ou une autre appli l’a pris. Réutilisez-le quand $device sera prêt.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device n’a pas pu démarrer son appareil photo.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Utilisation de l’appareil photo de $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Vous avez utilisé l’appareil photo de $device pendant $duration à $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return '$device a utilisé l’appareil photo $_temp0 pendant $duration à $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Arrêter d’utiliser l’appareil photo de $device ?';
  }

  @override
  String get cameraLeaveBody =>
      'Quitter cette page désactive l’appareil photo.';

  @override
  String get cameraKeep => 'Le garder activé';

  @override
  String cameraAskTitle(String computer) {
    return '$computer souhaite utiliser votre appareil photo';
  }

  @override
  String get cameraAskBody =>
      'Il verra par l’appareil photo et entendra par le micro, jusqu’à ce que vous l’arrêtiez.';

  @override
  String cameraOnTitle(String computer) {
    return 'Appareil photo activé pour $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Il voit et entend par $_temp0. Depuis $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return 'Il voit par l’appareil photo $_temp0. Le micro est désactivé. Depuis $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Il voit et entend par $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return 'Il voit par l’appareil photo $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Appareil photo pour un ordinateur';

  @override
  String get settingsCameraTitle => 'Appareil photo pour un ordinateur';

  @override
  String get settingsCameraAllow =>
      'Autoriser mes ordinateurs à demander à utiliser cet appareil photo';

  @override
  String get settingsCameraAllowBody =>
      'Vous répondez Une fois, Toujours ou Non. Une notification avec Arrêter reste affichée tant que l’appareil photo est activé.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ordinateurs utilisent cet appareil photo sans demander.',
      one: '$count ordinateur utilise cet appareil photo sans demander.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de cette tablette',
        'other': 'de ce téléphone',
      },
    );
    return 'Demander à utiliser l’appareil photo $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'L’appareil photo est désactivé pour tous les ordinateurs. Activez-le dans Réglages → Vers votre ordinateur.';

  @override
  String get cameraTitle => 'Appareil photo';

  @override
  String displayUse(String device) {
    return 'Utiliser $device comme écran';
  }

  @override
  String displayStopUsing(String device) {
    return 'Ne plus utiliser $device comme écran';
  }

  @override
  String get displayUseShort => 'Utiliser comme écran';

  @override
  String get displayStopShort => 'Arrêter l’écran';

  @override
  String displayAskingTitle(String device) {
    return 'Demande à $device de servir d’écran…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Quelqu’un doit accepter sur $device.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Création d’un écran pour $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device est un écran pour $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Depuis $time · Organisez-le dans Réglages Système → Moniteurs';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device a refusé de servir d’écran',
        'timedOut': 'Personne n’a répondu sur $device',
        'busy': '$device est déjà l’écran d’un autre ordinateur',
        'unsupported':
            '$device ne peut pas encore servir d’écran. Mettez-y Ferret à jour.',
        'notConnected': '$device n’est pas connecté',
        'noAnswer': '$device n’a pas répondu',
        'cannotExtend': 'Ce Mac ne peut pas créer d’écran supplémentaire. Il faut macOS 12.3 ou plus récent.',
        'needsScreenRecording':
            'Autorisez Ferret dans Enregistrement de l’écran pour utiliser $device comme écran',
        'stoppedHere': '$device n’est plus utilisé comme écran',
        'stoppedThere': '$device a cessé d’être un écran',
        'lostConnection': '$device perdu, son écran a disparu',
        'systemEnded': 'macOS a mis fin à l’écran sur $device',
        'other': 'L’écran sur $device a cessé de fonctionner',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Réglages Système → Confidentialité et sécurité → Enregistrement de l’écran. Activez Ferret, puis quittez-le et rouvrez-le. Interrupteur grisé ? Sur un Mac professionnel, c’est votre service informatique qui décide.';

  @override
  String get displayOpenSettings => 'Ouvrir les réglages';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'android': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    return '$device souhaite utiliser $_temp0 comme écran';
  }

  @override
  String get displayAllowBody =>
      'Votre souris et votre clavier fonctionneront sur son bureau. N’autorisez que si c’est le vôtre.';

  @override
  String get displayAllow => 'Autoriser';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'android': 'Ce téléphone',
        'tablet': 'Cette tablette',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 est l’écran de $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Depuis $time · Échap quitte le plein écran';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Écran';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Connexion à $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device crée un écran de la taille de celui-ci.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Écran de $device';
  }

  @override
  String get displayEscHint => 'Échap quitte le plein écran';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'android': 'ce téléphone',
        'tablet': 'cette tablette',
        'other': 'cet ordinateur',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device n’utilise plus $_temp0 comme écran',
        'stoppedHere': 'Vous n’êtes plus l’écran de $device',
        'lostConnection': '$device perdu',
        'noAnswer': '$device n’a pas envoyé son écran',
        'denied': '$device a retiré son offre',
        'other': 'L’écran de $device a cessé de fonctionner',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device ne peut pas encore recevoir vos clics : autorisez-y Ferret dans Accessibilité.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Vos doigts serviront de souris. N’autorisez que si c’est le vôtre.';

  @override
  String displayShowingSince(String time) {
    return 'Depuis $time';
  }

  @override
  String get displayTouchHint =>
      'Appuyer pour cliquer · Maintenir pour le clic droit · Deux doigts pour faire défiler';

  @override
  String displayHandleLabel(String device) {
    return 'Afficher la barre de l’écran de $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'Ne plus être l’écran de $device ?';
  }

  @override
  String displayStopBody(String device) {
    return 'Ses fenêtres sur cet écran retournent sur $device.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Fonctionne dans nos tests, pas encore sur assez d’appareils réels';

  @override
  String inBeta(String text) {
    return '$text (bêta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Cette tablette',
        'other': 'Ce téléphone',
      },
    );
    return '$_temp0 est l’écran de $device';
  }

  @override
  String get displayingBody =>
      'Appuyez pour le revoir. Il s’arrête tout seul après 10 minutes en arrière-plan.';

  @override
  String get desktop => 'Bureau';

  @override
  String get openAppShort => 'Ouvrir une app';

  @override
  String openAppOn(String device) {
    return 'Ouvrir une app de $device dans une fenêtre';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Bureau';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key quitte le plein écran';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Rechercher dans les apps de $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Ouvertes sur $device';
  }

  @override
  String get appKeepOnTop => 'Garder au premier plan';

  @override
  String appMoveToPhone(String device) {
    return 'Renvoyer sur $device';
  }

  @override
  String get appOpenOwnWindow => 'Ouvrir dans sa propre fenêtre';

  @override
  String get appMoveToDesktop => 'Placer sur le Bureau';

  @override
  String get desktopFavourites => 'Favoris';

  @override
  String get desktopRecent => 'Récentes';

  @override
  String get desktopAllApps => 'Toutes les apps';

  @override
  String desktopNoResults(String query) {
    return 'Aucune app ne correspond à « $query »';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Réglages';

  @override
  String get desktopSettingsApp => 'Réglages du Bureau';

  @override
  String get desktopWallpaperTracks => 'Traces';

  @override
  String get desktopWallpaperPaws => 'Pattes';

  @override
  String get desktopWallpaperRelay => 'Relais';

  @override
  String get desktopWallpaperOled => 'Noir (OLED)';

  @override
  String get desktopPhoneApps => 'Apps du téléphone';

  @override
  String get desktopAppSize => 'Taille des apps';

  @override
  String get desktopAppSizeKeywords =>
      'échelle zoom plus grand plus petit texte';

  @override
  String get desktopAppSizeNote =>
      'Les apps que vous ouvrez désormais prennent la nouvelle taille.';

  @override
  String get desktopPictures => 'Images';

  @override
  String get desktopAddFavourite => 'Ajouter aux favoris';

  @override
  String get desktopRemoveFavourite => 'Retirer des favoris';

  @override
  String desktopLoading(String device) {
    return 'Recherche des apps de $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Connectez $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Bureau ouvre les apps du téléphone via adb : un câble USB avec le débogage USB, ou le débogage sans fil sur le même Wi-Fi.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Bureau nécessite Android 10 ou plus récent';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device a Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Aucune app trouvée';

  @override
  String desktopNoAppsBody(String device) {
    return 'Déverrouillez $device et réessayez.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device ne peut pas envoyer plus d’apps à la fois';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Fermez une de ses fenêtres pour ouvrir $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app est de retour sur $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret n\'a pas pu l\'afficher au premier plan. Ouvre-la depuis les apps récentes du téléphone.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Les apps de $device sont dans le Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Cliquez sur l’une d’elles pour l’ouvrir dans une fenêtre, ou appuyez sur $keys pour les chercher toutes.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Cliquez sur l’une d’elles pour l’ouvrir dans une fenêtre, ou cherchez-les toutes avec la loupe.';

  @override
  String appOpening(String app) {
    return 'Ouverture de $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'Déplacement de $app depuis $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app est restée sur $device';
  }

  @override
  String get appStayedBody =>
      'Certaines apps ne s\'ouvrent que sur l\'écran du téléphone. En écran partagé ? Quittez-le et réessayez.';

  @override
  String appLockedTitle(String device) {
    return 'Déverrouillez $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app s’ouvrira ici dès qu’il sera déverrouillé.';
  }

  @override
  String get endPhoneLockedBody => 'Déverrouillez-le, puis réessayez.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device n’a pas pu envoyer $app';
  }

  @override
  String get appFailedBody => 'Réessayez, ou redémarrez le téléphone.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device n’est plus connecté';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Reconnectez-le, puis rouvrez $app.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Impossible de voir les apps de $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Déposez pour envoyer à $device';
  }

  @override
  String get dropHoverAdb =>
      'Les apps (.apk) s’installent. Les autres fichiers vont dans Téléchargements.';

  @override
  String get dropHoverFerret =>
      'Les fichiers vont là où Ferret range ce qu’il reçoit. Pour installer des apps, branchez un câble ou activez le Débogage Wi-Fi.';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Copie de $file vers $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copie de $count fichiers vers $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Envoi de $file à $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoi de $count fichiers à $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Copie de $app vers $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Installation de $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Installation de $app, $index sur $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Installation de $app… Regardez $device, il vous pose peut-être une question.';
  }

  @override
  String appInstalled(String app) {
    return '$app installée.';
  }

  @override
  String appUpdated(String app) {
    return '$app mise à jour.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps installées.',
      one: '1 app installée.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed apps installées',
      one: '1 app installée',
    );
    return '$_temp0, $failed non.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device a une version plus récente de $app. Ses données risquent de ne pas marcher avec cette version plus ancienne.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device garde la version plus récente de $app. Android ne permet de revenir à une version antérieure que pour les versions de test.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app sur $device vient de quelqu’un d’autre. Désinstallez-la d’abord là-bas pour installer celle-ci. Cela efface ses données : sauvegardez-les avant.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Pas assez d’espace sur $device pour $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app n’est pas faite pour $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app demande un Android plus récent.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device bloque les installations depuis un ordinateur.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Impossible d’installer $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android a répondu : $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file est dans Téléchargements sur $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers sont dans Téléchargements sur $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret ne sait pas encore installer les fichiers .$extension. Il est dans Téléchargements sur $device.';
  }

  @override
  String get foldersNotYet =>
      'Les dossiers ne peuvent pas encore être envoyés.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Impossible d’envoyer $file à $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossible d’envoyer $count fichiers à $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file est sur $device. Pour l’installer d’ici, branchez un câble ou activez le Débogage Wi-Fi.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file envoyé à $device.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers envoyés à $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Essayer quand même';

  @override
  String get openApp => 'Ouvrir';

  @override
  String get showDetails => 'Détails';

  @override
  String get showFailed => 'Afficher';

  @override
  String get sendFile => 'Envoyer un fichier…';

  @override
  String closeAppTitle(String app) {
    return 'Fermer $app ?';
  }

  @override
  String closeAppBody(String device) {
    return 'Elle se ferme aussi sur $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Fermer $app';
  }

  @override
  String get dontAskAgain => 'Ne plus demander';

  @override
  String get forceStop => 'Forcer l\'arrêt';

  @override
  String forceStopTitle(String app) {
    return 'Forcer l\'arrêt de $app ?';
  }

  @override
  String forceStopBody(String device) {
    return 'Tout ce qu\'elle fait sur $device s\'arrête, même en arrière-plan. Ce qui n\'est pas enregistré peut être perdu.';
  }

  @override
  String get desktopAskBeforeClosing => 'Demander avant de fermer une app';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'fermer quitter arrêter confirmer fenêtre';

  @override
  String get desktopOpenInWindow => 'Ouvrir dans une fenêtre';
}
