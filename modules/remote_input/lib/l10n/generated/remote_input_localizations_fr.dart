// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class RemoteInputLocalizationsFr extends RemoteInputLocalizations {
  RemoteInputLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Contrôle';

  @override
  String get useAsTouchpad => 'Contrôle';

  @override
  String get back => 'Retour';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à contrôler $_temp0 ?';
  }

  @override
  String consentBody(String device) {
    return '$device peut déplacer le pointeur, cliquer et saisir du texte ici jusqu’à ce que vous l’arrêtiez. Vous le verrez en permanence.';
  }

  @override
  String get allowOnce => 'Autoriser une fois';

  @override
  String get allowAlways => 'Toujours autoriser';

  @override
  String get dontAllow => 'Ne pas autoriser';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'Depuis $time. Il peut déplacer le pointeur et saisir du texte.';
  }

  @override
  String get stop => 'Arrêter le contrôle';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device contrôle $_temp0';
  }

  @override
  String get activityStop => 'Arrêter';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device a contrôlé $_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Pendant $minutes min',
      one: 'Pendant $minutes min',
      zero: 'Pendant moins d’une minute',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Appuyez sur Arrêter le contrôle pour reprendre la main sur $_temp0.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device ne peut pas encore contrôler $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Autorisez Ferret dans les réglages d’Accessibilité, puis réessayez sur $device.';
  }

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get dismiss => 'Ignorer';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '$minutes min',
      zero: 'moins d’une minute',
    );
    return '$device a contrôlé $_temp0 pendant $_temp1 à $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser mes appareils à contrôler $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Un téléphone devient son pavé tactile et son clavier, ou un autre ordinateur prête les siens. Chacun vous demande d’abord.';

  @override
  String get statusReadyQuartz => 'Activé. Utilise l’accès à l’Accessibilité.';

  @override
  String get statusReadySendInput =>
      'Activé. Les applis exécutées en administrateur ne peuvent pas être contrôlées.';

  @override
  String get statusReadyUinput =>
      'Activé. Utilise un périphérique d’entrée virtuel.';

  @override
  String get statusReadyXdotool =>
      'Activé. Utilise xdotool, qui ne fonctionne que sous X11.';

  @override
  String get statusReadyYdotool => 'Activé. Utilise ydotool.';

  @override
  String get statusNeedsPermission => 'L’accès à l’Accessibilité est désactivé';

  @override
  String get statusNeedsPermissionBody =>
      'macOS demande avant qu’une appli puisse déplacer le pointeur ou saisir du texte. Activez Ferret dans la liste, puis revenez. Interrupteur grisé ? Sur un Mac professionnel, c’est votre service informatique qui décide.';

  @override
  String get allowAccess => 'Autoriser l’accès';

  @override
  String get statusNoLinuxBackend =>
      'Cet ordinateur ne peut pas encore être contrôlé';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret a besoin d’un accès en écriture à /dev/uinput, ou de xdotool (X11) ou ydotool (Wayland). Installez l’un d’eux avec votre gestionnaire de paquets, puis vérifiez à nouveau.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool est installé, mais son service ne tourne pas';

  @override
  String get statusYdotoolNotRunningBody =>
      'Démarrez le service ydotoold, puis vérifiez à nouveau.';

  @override
  String get statusFailed => 'Pas encore vérifié';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Ferret ne sait pas encore s’il peut contrôler $_temp0. Vérifiez à nouveau.';
  }

  @override
  String get checkAgain => 'Vérifier à nouveau';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Pour laisser un téléphone ou un ordinateur contrôler $_temp0 sans demander, ouvrez-le depuis l’accueil.';
  }

  @override
  String get settingsHostTitle => 'Pointeur et clavier';

  @override
  String get settingsTouchpadTitle => 'Pavé tactile';

  @override
  String get summaryOn => 'Activé';

  @override
  String get summaryOff => 'Désactivé';

  @override
  String get summaryNeedsAccess => 'Accès requis';

  @override
  String get summaryUnavailable => 'Pas encore disponible';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Contrôler $_temp0 sans demander';
  }

  @override
  String get permissionAlwaysDetail =>
      'Vous le voyez en permanence, avec Arrêter le contrôle.';

  @override
  String get permissionAlwaysOff =>
      'Le contrôle est désactivé. Activez-le dans Réglages → Contrôle.';

  @override
  String get settingsHistoryTitle => 'Qui l’a contrôlé';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Aucun appareil n’a encore contrôlé $_temp0.';
  }

  @override
  String get clearHistory => 'Effacer l’historique';

  @override
  String get settingsSpeed => 'Vitesse du pavé tactile';

  @override
  String get settingsSpeedBody =>
      'La distance que parcourt le pointeur pour un même mouvement du doigt.';

  @override
  String get settingsNaturalScroll => 'Défilement naturel';

  @override
  String get settingsNaturalScrollBody =>
      'Déplacez deux doigts vers le haut pour faire défiler vers le bas, comme sur l’écran de votre téléphone.';

  @override
  String requesting(String device) {
    return 'Demande envoyée à $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'En attente de $device';
  }

  @override
  String waitingBody(String device) {
    return 'Sur $device : cliquez sur Autoriser une fois. Choisissez Toujours autoriser pour qu’il ne redemande plus.';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get touchpadHint =>
      'Un doigt déplace. Appuyez pour cliquer, maintenez pour le clic droit. Deux doigts font défiler. Appuyez, puis glissez pour faire glisser.';

  @override
  String get leftButton => 'Clic gauche';

  @override
  String get rightButton => 'Clic droit';

  @override
  String get keyboardHint => 'Saisissez ici';

  @override
  String get showKeyboard => 'Clavier';

  @override
  String get hideKeyboard => 'Masquer le clavier';

  @override
  String get keyEscape => 'Échap';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Entrée';

  @override
  String get keyBackspace => 'Retour arrière';

  @override
  String get keyLeft => 'Gauche';

  @override
  String get keyRight => 'Droite';

  @override
  String get keyUp => 'Haut';

  @override
  String get keyDown => 'Bas';

  @override
  String get mediaPrevious => 'Précédent';

  @override
  String get mediaPlayPause => 'Lecture ou pause';

  @override
  String get mediaNext => 'Suivant';

  @override
  String get volumeDown => 'Volume −';

  @override
  String get volumeMute => 'Muet';

  @override
  String get volumeUp => 'Volume +';

  @override
  String get modShift => 'Maj';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device a refusé.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Personne n’a répondu sur $device.';
  }

  @override
  String deniedBusy(String device) {
    return 'Un autre appareil contrôle $device en ce moment.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device a d’abord besoin de l’accès à l’Accessibilité. Sur $device : ouvrez Ferret et autorisez-le.',
        'linux':
            '$device a d’abord besoin d’un accès en écriture à /dev/uinput, ou de xdotool ou ydotool. Sur $device : ouvrez Ferret → Réglages → Contrôle pour voir ce qu’il faut.',
        'other':
            '$device a d’abord besoin de l’autorisation de déplacer le pointeur et de saisir du texte. Sur $device : ouvrez Ferret → Réglages → Contrôle et cliquez sur Autoriser l’accès.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device ne peut pas encore être contrôlé. Il a besoin d’un accès en écriture à /dev/uinput, ou de xdotool ou ydotool. Sur $device : ouvrez Ferret → Réglages → Contrôle pour voir lequel.',
        'other':
            '$device ne peut pas encore être contrôlé. Sur $device : ouvrez Ferret → Réglages → Contrôle pour voir pourquoi.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'Le contrôle est désactivé sur $device. Sur $device : ouvrez Ferret → Réglages → Contrôle et activez-le.';
  }

  @override
  String deniedVersion(String device) {
    return '$device a une ancienne version de Ferret. Mettez Ferret à jour sur $device, puis réessayez.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Quelqu’un l’a arrêté sur $device.';
  }

  @override
  String get stoppedIdle => 'Arrêté après un long moment sans saisie.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return '$device n’autorise plus $_temp0 à le contrôler.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device ne peut plus déplacer le pointeur ni saisir du texte. Sur $device : vérifiez l’accès à l’Accessibilité.',
        'linux':
            '$device ne peut plus déplacer le pointeur ni saisir du texte. Sur $device : ouvrez Ferret → Réglages → Contrôle et vérifiez /dev/uinput, xdotool ou ydotool.',
        'other':
            '$device ne peut plus déplacer le pointeur ni saisir du texte. Sur $device : ouvrez Ferret → Réglages → Contrôle pour voir pourquoi.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Connexion perdue avec $device.';
  }

  @override
  String unreachable(String device) {
    return '$device n’a pas répondu. Sur $device : ouvrez Ferret.';
  }

  @override
  String get tryAgain => 'Réessayer';

  @override
  String healthAsksFirst(String device) {
    return 'Demande d’abord sur $device';
  }

  @override
  String healthAlways(String device) {
    return 'Autorisé sur $device sans demander';
  }

  @override
  String healthControlling(String device) {
    return 'Contrôle $device en ce moment';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Sur $device : ouvrez Ferret → Réglages → Contrôle et cliquez sur Autoriser l’accès.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'Sur $device : ouvrez Ferret → Réglages → Contrôle pour voir ce qu’il faut.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Sur $device : ouvrez Ferret → Réglages → Contrôle et activez Autoriser mes appareils à contrôler $_temp0.';
  }

  @override
  String healthVersion(String device) {
    return 'Mise à jour de Ferret nécessaire sur $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'Sur $device : mettez Ferret à jour.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device n’a pas répondu la dernière fois';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'Sur $device : ouvrez Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Demande avant de contrôler $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Peut contrôler $_temp0 sans demander';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Contrôle $_temp0 en ce moment';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Désactivé sur $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Ouvrez Réglages → Contrôle et activez Autoriser mes appareils à contrôler $_temp0.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Accès à l’Accessibilité requis sur ce Mac',
        'windows': 'Autorisation requise sur cet ordinateur',
        'other': 'Autorisation requise sur cet ordinateur',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Ouvrez Réglages → Contrôle et cliquez sur Autoriser l’accès.';

  @override
  String get healthHostUnavailable => 'Ne peut pas encore être contrôlé';

  @override
  String get healthHostUnavailableHelp =>
      'Ouvrez Réglages → Contrôle pour voir ce qu’il faut.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Accès à l’Accessibilité requis sur $device',
        'linux': 'uinput, xdotool ou ydotool requis sur $device',
        'other': 'Autorisation requise sur $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device ne peut pas être contrôlé';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Désactivé sur $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à verrouiller $_temp0 ?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device demande à verrouiller l’écran maintenant. Choisissez Toujours autoriser, et il se verrouillera aussitôt la prochaine fois.';
  }

  @override
  String lockDevice(String device) {
    return 'Verrouiller $device';
  }

  @override
  String get lockShort => 'Verrouiller';

  @override
  String lockAsking(String device) {
    return 'Verrouillage de $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'S’il demande, répondez sur $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device verrouillé';
  }

  @override
  String lockDenied(String device) {
    return '$device a refusé le verrouillage';
  }

  @override
  String lockTimedOut(String device) {
    return '$device n’a pas répondu';
  }

  @override
  String get lockTimedOutDetail =>
      'Personne n’a accepté à temps, ou il s’est déconnecté.';

  @override
  String lockBusy(String device) {
    return '$device pose une question à propos d’un autre appareil';
  }

  @override
  String lockTurnedOff(String device) {
    return 'Le contrôle est désactivé sur $device';
  }

  @override
  String get lockTurnedOffDetail =>
      'Activez-le là-bas dans Réglages → Contrôle.';

  @override
  String lockFailed(String device) {
    return '$device n’a pas pu se verrouiller';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Verrouiller $_temp0 sans demander';
  }

  @override
  String get permissionLockDetail =>
      'Verrouiller depuis le téléphone, sans question ici.';

  @override
  String presentOn(String device) {
    return 'Présenter sur $device';
  }

  @override
  String get presentShort => 'Présenter';

  @override
  String get presentTitle => 'Présentation';

  @override
  String get presentNext => 'Suivant';

  @override
  String get presentPrevious => 'Précédent';

  @override
  String get presentBlackScreen => 'Écran noir';

  @override
  String get presentShowSlides => 'Afficher les diapositives';

  @override
  String get presentTimerHint =>
      'Le minuteur démarre avec la première diapositive';

  @override
  String get presentRestartTimer => 'Appuyez sur l’heure pour recommencer';

  @override
  String get presentWorksWith =>
      'Fonctionne avec PowerPoint, Keynote, Google Slides et les PDF en plein écran, comme une télécommande de présentation.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à utiliser $_temp0 avec son clavier et sa souris ?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Quand vous basculez sur $device, son clavier et sa souris déplacent le pointeur, cliquent et saisissent du texte ici jusqu’à ce que vous les arrêtiez. Vous le verrez en permanence.';
  }

  @override
  String get settingsScreenTitle => 'Un seul clavier et une seule souris';

  @override
  String get shortcutScreenNext =>
      'Clavier et souris vers l’ordinateur suivant';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Clavier et souris de retour sur $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'other': 'de cet ordinateur',
      },
    );
    return 'Utiliser le clavier et la souris $_temp0 sur mes autres ordinateurs';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next les envoie vers l’ordinateur connecté suivant, $home les ramène. Chaque ordinateur demande la première fois.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ devient Ctrl sur un PC ou un ordinateur Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl devient ⌘ sur un Mac';

  @override
  String get settingsScreenSwapBody =>
      'Copier et coller marchent pareil des deux côtés. Tu as déjà inversé Ctrl et ⌘ dans les réglages de macOS ? Désactive ceci.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Activé. $next va vers $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Activé. Aucun ordinateur vers lequel basculer pour l’instant : ouvrez Ferret sur votre autre ordinateur.';

  @override
  String get settingsScreenAccess =>
      'Surveillance de l’entrée et Accessibilité requises';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'other': 'de cet ordinateur',
      },
    );
    return 'Pour que Ferret puisse retenir les touches et le pointeur $_temp0 pendant qu’ils sont sur un autre ordinateur. Si ce message reste après avoir tout autorisé, quittez Ferret et rouvrez-le.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Une autre appli utilise $next ou $home, donc ils n’arrivent pas jusqu’à Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next vers l’ordinateur suivant, $home pour revenir ici';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$next sur $_temp0 envoie son clavier et sa souris vers l’ordinateur connecté suivant, par ordre de nom. Appuyez à nouveau jusqu’à atteindre $device. $home les ramène. $device demande la première fois.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'other': 'de cet ordinateur',
      },
    );
    return 'Ouvrez Réglages → Contrôle et activez Utiliser le clavier et la souris $_temp0 sur mes autres ordinateurs.';
  }

  @override
  String activityScreenAway(String device) {
    return 'Clavier et souris sur $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home les ramène';
  }

  @override
  String activityScreenAsking(String device) {
    return 'En attente que $device autorise votre clavier et votre souris';
  }

  @override
  String get screenBringBack => 'Ramener';

  @override
  String get screenNoComputer => 'Aucun ordinateur vers lequel basculer';

  @override
  String get screenNoComputerBody =>
      'Connectez d’abord un Mac, un PC ou un ordinateur Linux avec Ferret.';

  @override
  String get screenNeedsAccess => 'Ferret a besoin de deux autorisations';

  @override
  String get screenNeedsAccessBody =>
      'Autorisez Surveillance de l’entrée et Accessibilité dans Réglages Système → Confidentialité et sécurité, puis appuyez à nouveau sur ⌃⌥→. Interrupteur grisé ? Sur un Mac professionnel, c’est votre service informatique qui décide.';

  @override
  String get settingsScreenAccessLinux =>
      'Doit pouvoir lire le clavier et la souris';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret les lit dans /dev/input, ce qui demande le groupe input. Lance sudo usermod -aG input \$USER dans un terminal, puis déconnecte-toi et reconnecte-toi.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret ne peut pas lire le clavier et la souris';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Lance sudo usermod -aG input \$USER dans un terminal, déconnecte-toi et reconnecte-toi, puis appuie de nouveau sur $next.';
  }

  @override
  String get screenSecureInput => 'Un champ de mot de passe est ouvert';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Terminez ou fermez-le, puis appuyez à nouveau sur ⌃⌥→. Tant qu’il est ouvert, macOS cache votre saisie à Ferret, donc vos touches restent sur $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app retient vos touches';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Quittez $app ou fermez son champ de mot de passe, puis appuyez à nouveau sur ⌃⌥→. Elle a activé la saisie sécurisée de macOS, qui cache votre saisie à Ferret.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'de ce Mac',
        'windows': 'de cet ordinateur',
        'other': 'de cet ordinateur',
      },
    );
    return 'Impossible de retenir le clavier et la souris $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Votre clavier et votre souris sont de retour sur $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device n’a pas pris votre clavier et votre souris';
  }

  @override
  String screenLost(String device) {
    return '$device perdu';
  }

  @override
  String screenStopped(String device) {
    return '$device l’a arrêté';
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
  String controlWithTouchpad(String device) {
    return 'Contrôler $device avec un pavé tactile et un clavier';
  }
}
