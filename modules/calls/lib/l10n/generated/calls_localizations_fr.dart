// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class CallsLocalizationsFr extends CallsLocalizations {
  CallsLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Appels';

  @override
  String get back => 'Retour';

  @override
  String get unknownCaller => 'Appelant inconnu';

  @override
  String incomingOn(String device) {
    return 'Appel entrant sur $device';
  }

  @override
  String callingOn(String device) {
    return 'Appel depuis $device';
  }

  @override
  String onCallOn(String device) {
    return 'En appel sur $device';
  }

  @override
  String onHoldOn(String device) {
    return 'En attente sur $device';
  }

  @override
  String get answer => 'Répondre';

  @override
  String get decline => 'Refuser';

  @override
  String get hangUp => 'Raccrocher';

  @override
  String activityRinging(String caller, String device) {
    return '$caller appelle $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'En appel avec $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Appel de $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'En attente avec $caller';
  }

  @override
  String get silence => 'Couper la sonnerie';

  @override
  String get silenced => 'Sonnerie coupée';

  @override
  String audioStays(String device) {
    return 'Pour l’instant, le son reste sur $device. Parlez sur $device ou son kit mains libres.';
  }

  @override
  String get outcomeNoCall => 'Cet appel est déjà terminé.';

  @override
  String outcomeDisabled(String device) {
    return 'Les appels sont désactivés sur $device. Sur $device : Ferret → Aller plus loin → Appels.';
  }

  @override
  String outcomePermission(String device) {
    return '$device ne l’a pas encore autorisé. Sur $device : Ferret → Réglages → Vers votre ordinateur, puis autorisez-le sous Appels.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'La version d’Android de $device ne permet pas cela.';
  }

  @override
  String get outcomeInvalidNumber =>
      'Cela ne ressemble pas à un numéro de téléphone.';

  @override
  String outcomeFailed(String device) {
    return '$device n’a pas pu le faire. Essayez depuis $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device n’a pas répondu. Vérifiez qu’il est connecté.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Appel entrant · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Appel sur $device';
  }

  @override
  String get noticeMissedTitle => 'Appel manqué';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Appeler…';

  @override
  String dialerTitle(String device) {
    return 'Appel depuis $device';
  }

  @override
  String get numberLabel => 'Numéro de téléphone';

  @override
  String get numberHint => 'Saisissez le numéro à appeler';

  @override
  String get call => 'Appeler';

  @override
  String callStarted(String device) {
    return '$device appelle. Pour l’instant, le son reste sur $device.';
  }

  @override
  String get dialSection => 'Nouvel appel';

  @override
  String get recentCalls => 'Appels récents';

  @override
  String get recentEmpty => 'Aucun appel récent.';

  @override
  String get recentLoading => 'Chargement des appels récents…';

  @override
  String logUnreachable(String device) {
    return '$device n’a pas répondu. Vérifiez qu’il est connecté.';
  }

  @override
  String logPermission(String device) {
    return '$device ne permet pas à Ferret de lire ses appels récents. Sur $device : Ferret → Réglages → Vers votre ordinateur, puis autorisez Journal d’appels sous Appels.';
  }

  @override
  String logDisabled(String device) {
    return 'Les appels sont désactivés sur $device. Sur $device : Ferret → Aller plus loin → Appels.';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get typeIncoming => 'Entrant';

  @override
  String get typeOutgoing => 'Sortant';

  @override
  String get typeMissed => 'Manqué';

  @override
  String get typeRejected => 'Refusé';

  @override
  String get privateNumber => 'Numéro masqué';

  @override
  String get explainer =>
      'Voyez qui appelle et répondez depuis votre ordinateur.';

  @override
  String get explainerDetail =>
      'Android vous demandera l’accès à Téléphone, Journal d’appels et Contacts. Les appels ne vont qu’à vos propres appareils associés. Pour l’instant, le son reste sur ce téléphone.';

  @override
  String get turnOn => 'Activer';

  @override
  String get turnOff => 'Désactiver';

  @override
  String get setUp => 'Configurer';

  @override
  String get fix => 'Réparer';

  @override
  String get phoneHomePaused =>
      'Les appels sont activés, mais Ferret ne voit pas encore les appels de ce téléphone.';

  @override
  String get permissionOff => 'Ferret ne voit pas encore les appels';

  @override
  String get permissionStillOff =>
      'Toujours désactivé. Android ne redemandera pas, autorisez-le donc dans les paramètres de l’appli.';

  @override
  String get permissionHowTo =>
      'Autorisez Téléphone pour que Ferret puisse prévenir votre ordinateur quand un appel arrive.';

  @override
  String get permissionHowToSettings =>
      'Dans les paramètres de l’appli, ouvrez Autorisations, puis Téléphone, puis Autoriser. Faites de même pour Journal d’appels et Contacts.';

  @override
  String get allow => 'Autoriser l’accès';

  @override
  String get allowRest => 'Autoriser le reste';

  @override
  String get openSettings => 'Ouvrir les paramètres de l’appli';

  @override
  String get openSettingsFailed =>
      'Impossible d’ouvrir les paramètres. Ouvrez les paramètres d’Android, puis Applications, puis Ferret, puis Autorisations.';

  @override
  String get ready => 'Vos ordinateurs voient les appels de ce téléphone';

  @override
  String get capNumbers => 'Qui appelle, et les appels récents';

  @override
  String get capContacts => 'Noms et photos';

  @override
  String get capAnswer => 'Répondre, refuser et raccrocher';

  @override
  String get capDial => 'Passer des appels depuis votre ordinateur';

  @override
  String get audioOnPhone =>
      'Pour l’instant, le son des appels reste sur ce téléphone.';

  @override
  String get showIncoming => 'Afficher les appels entrants';

  @override
  String get showIncomingDetail =>
      'Une notification avec Répondre et Refuser quand votre téléphone sonne.';

  @override
  String get settingsAudio =>
      'Pour l’instant, le son des appels reste sur le téléphone. Ferret décroche l’appel ; vous parlez sur le téléphone ou son kit mains libres.';

  @override
  String healthNoAnswer(String device) {
    return '$device n’a pas répondu';
  }

  @override
  String healthOff(String device) {
    return 'Désactivé sur $device';
  }

  @override
  String get healthNeedsPermission => 'Android a coupé l’accès de Ferret';

  @override
  String healthLimited(String device) {
    return 'Affiche les appels. Répondez sur $device';
  }

  @override
  String get healthOk => 'Répondre et refuser';

  @override
  String get healthChecking => 'Vérification…';

  @override
  String healthOffHelp(String device) {
    return 'Sur $device : Ferret → Aller plus loin → Appels.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Sur $device : ouvrez Ferret et appuyez sur Réparer.';
  }

  @override
  String get healthLocalOffHelp =>
      'Sur ce téléphone : Réglages → Vers votre ordinateur → Appels.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'Sur $device : ouvrez Ferret. Le prochain appel s’y affichera.';
  }

  @override
  String get settingsNeedsAccess => 'Accès requis';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Accès requis sur $device';
  }

  @override
  String get healthLocalOff => 'Désactivé sur ce téléphone';

  @override
  String get healthLocalNeedsPermission => 'Android a coupé l’accès de Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'Le dernier appel n’est pas arrivé sur $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device voit les appels de ce téléphone';
  }

  @override
  String get callBack => 'Rappeler';
}
