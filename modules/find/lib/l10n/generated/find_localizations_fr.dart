// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class FindLocalizationsFr extends FindLocalizations {
  FindLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Localiser';

  @override
  String get ring => 'Faire sonner';

  @override
  String get foundIt => 'Trouvé';

  @override
  String get stop => 'Arrêter';

  @override
  String get ringAgain => 'Faire sonner à nouveau';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get done => 'OK';

  @override
  String get ringingTitle => 'Ferret sonne';

  @override
  String ringingBody(String name) {
    return '$name cherche cet appareil.';
  }

  @override
  String get ringingMuted =>
      'Cet appareil est en mode silencieux, il ne fait donc que vibrer.';

  @override
  String get ringingHere => 'Cet appareil sonne';

  @override
  String findDevice(String name) {
    return 'Localiser $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Demande de sonnerie à $name…';
  }

  @override
  String outgoingRinging(String name) {
    return '$name sonne…';
  }

  @override
  String get outgoingRingingDetail =>
      'Il sonne jusqu’à 2 minutes, ou jusqu’à ce que quelqu’un appuie sur Trouvé.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name est en mode silencieux, il ne fait donc que vibrer. Sur $name : ouvrez Ferret → Réglages → Contrôle et activez Sonner en mode silencieux.';
  }

  @override
  String outgoingFound(String name) {
    return '$name a été trouvé.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name a cessé de sonner tout seul.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Sonnerie de $name arrêtée.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return 'La sonnerie de $name a été arrêtée depuis un autre appareil.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name n’a pas pu émettre de son.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'Sur $name : vérifiez que le son fonctionne. Puis faites sonner à nouveau.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name n’a pas répondu.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Vérifiez que $name est allumé et sur le même Wi-Fi, puis faites sonner à nouveau.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name ne peut pas encore sonner.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Mettez Ferret à jour sur $name, puis faites sonner à nouveau.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Connexion perdue avec $name.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name continue de sonner jusqu’à 2 minutes, ou jusqu’à ce que quelqu’un appuie sur Trouvé là-bas.';
  }

  @override
  String get settingsRingOnSilent => 'Sonner en mode silencieux';

  @override
  String get settingsRingOnSilentAndroid =>
      'Sonne à plein volume, même en mode silencieux ou Ne pas déranger. Le volume revient ensuite à son niveau d’origine.';

  @override
  String get settingsRingOnSilentMac =>
      'Monte le volume et réactive le son pendant la sonnerie, puis remet tout comme avant.';

  @override
  String get settingsFlashTorch => 'Faire clignoter la lampe torche';

  @override
  String get settingsFlashTorchBody =>
      'Fait clignoter la lampe torche pendant la sonnerie, pour le repérer dans le noir.';

  @override
  String get settingsDndOn => 'Sonne même en mode Ne pas déranger.';

  @override
  String get settingsDndOff => 'L’accès à Ne pas déranger est désactivé';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Sans cet accès, $_temp0 sonne en mode silencieux mais reste muet en mode Ne pas déranger. Appuyez sur Autoriser dans les paramètres, trouvez Ferret dans la liste et activez-le.';
  }

  @override
  String get settingsDndStillOff =>
      'Toujours désactivé. Trouvez Ferret dans la liste, activez-le, puis revenez.';

  @override
  String get settingsAllow => 'Autoriser dans les paramètres';

  @override
  String get settingsOpenFailed =>
      'Impossible d’ouvrir les paramètres. Ouvrez Paramètres, puis Notifications, puis Accès à Ne pas déranger, et activez Ferret.';

  @override
  String get settingsFullScreenOff =>
      'L’écran de sonnerie ne peut pas s’afficher sur l’écran verrouillé';

  @override
  String get settingsFullScreenHowTo =>
      'Vous l’entendez toujours et vous recevez une notification. Autorisez les notifications en plein écran pour voir Trouvé tout de suite.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Cet iPad sonne',
        'other': 'Cet iPhone sonne',
      },
    );
    return '$_temp0, même en mode silencieux, seulement tant que Ferret est ouvert. iOS arrête les applis peu après leur sortie de l’écran.';
  }

  @override
  String get settingsLimitDesktop =>
      'Sonne au volume actuel. Gardez le son activé pour l’entendre.';

  @override
  String get settingsLimitNoPlayer =>
      'Aucun lecteur audio trouvé, cet ordinateur ne peut donc pas sonner. Installez pw-play, paplay ou aplay.';

  @override
  String get settingsTestRing => 'Tester la sonnerie';

  @override
  String get settingsTestRingBody =>
      'Fait sonner cet appareil pendant 5 secondes.';

  @override
  String get summaryOnSilent => 'Sonne en mode silencieux';

  @override
  String get summaryQuietOnSilent => 'Muet en mode silencieux';

  @override
  String get summaryQuietInDnd => 'Muet en mode Ne pas déranger';

  @override
  String get summaryCurrentVolume => 'Sonne au volume actuel';

  @override
  String get summaryWhileOpen => 'Sonne tant que Ferret est ouvert';

  @override
  String get summaryCantRing => 'Ne peut pas encore sonner';

  @override
  String healthChecking(String name) {
    return 'Vérification de $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'Sur $name : ouvrez Ferret → Réglages → Contrôle et appuyez sur Autoriser dans les paramètres sous Sonner en mode silencieux.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'Sur $name : mettez Ferret à jour.';
  }

  @override
  String healthLoud(String name) {
    return 'Sonne, même en mode silencieux';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Sonne, muet en mode silencieux';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Ne sonne que si Ferret est ouvert sur $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Ne pas déranger garde $name muet';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name n’a pas répondu à la dernière sonnerie';
  }

  @override
  String healthNoSound(String name) {
    return '$name n’a pas pu émettre de son la dernière fois';
  }

  @override
  String healthUnsupported(String name) {
    return 'Une mise à jour de Ferret est nécessaire sur $name';
  }

  @override
  String ringToFind(String name) {
    return 'Faire sonner $name pour le trouver';
  }
}
