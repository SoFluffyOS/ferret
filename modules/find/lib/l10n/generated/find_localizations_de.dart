// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class FindLocalizationsDe extends FindLocalizations {
  FindLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Gerät finden';

  @override
  String get ring => 'Klingeln lassen';

  @override
  String get foundIt => 'Gefunden';

  @override
  String get stop => 'Stopp';

  @override
  String get ringAgain => 'Erneut klingeln lassen';

  @override
  String get dismiss => 'Schließen';

  @override
  String get done => 'Fertig';

  @override
  String get ringingTitle => 'Ferret klingelt';

  @override
  String ringingBody(String name) {
    return '$name sucht dieses Gerät.';
  }

  @override
  String get ringingMuted =>
      'Dieses Gerät ist stummgeschaltet und vibriert deshalb nur.';

  @override
  String get ringingHere => 'Dieses Gerät klingelt';

  @override
  String findDevice(String name) {
    return '$name finden';
  }

  @override
  String outgoingRequesting(String name) {
    return '$name wird gebeten zu klingeln …';
  }

  @override
  String outgoingRinging(String name) {
    return '$name klingelt …';
  }

  @override
  String get outgoingRingingDetail =>
      'Es klingelt bis zu 2 Minuten oder bis jemand auf „Gefunden“ tippt.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name ist stummgeschaltet und vibriert deshalb nur. Öffne auf $name Ferret → Einstellungen → Steuerung und schalte „Auch lautlos klingeln“ ein.';
  }

  @override
  String outgoingFound(String name) {
    return '$name wurde gefunden.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name hat von allein aufgehört zu klingeln.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Das Klingeln von $name wurde gestoppt.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name wurde von einem anderen Gerät gestoppt.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name konnte keinen Ton abspielen.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'Prüfe auf $name, ob der Ton funktioniert. Lass es dann erneut klingeln.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name hat nicht geantwortet.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Stelle sicher, dass $name eingeschaltet und im selben Wi-Fi ist, und lass es dann erneut klingeln.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name kann noch nicht klingeln.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Aktualisiere Ferret auf $name und lass es dann erneut klingeln.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Die Verbindung zu $name ist abgebrochen.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name klingelt weiter, bis zu 2 Minuten oder bis dort jemand auf „Gefunden“ tippt.';
  }

  @override
  String get settingsRingOnSilent => 'Auch lautlos klingeln';

  @override
  String get settingsRingOnSilentAndroid =>
      'Klingelt mit voller Lautstärke, auch bei Stumm oder „Bitte nicht stören“. Danach wird die Lautstärke zurückgesetzt.';

  @override
  String get settingsRingOnSilentMac =>
      'Stellt beim Klingeln die Lautstärke hoch und hebt die Stummschaltung auf, danach wird alles zurückgesetzt.';

  @override
  String get settingsFlashTorch => 'Taschenlampe blinken lassen';

  @override
  String get settingsFlashTorchBody =>
      'Lässt beim Klingeln die Taschenlampe blinken, damit du das Gerät im Dunkeln findest.';

  @override
  String get settingsDndOn => 'Klingelt auch bei „Bitte nicht stören“.';

  @override
  String get settingsDndOff => 'Der Zugriff auf „Bitte nicht stören“ ist aus';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablet',
        'other': 'dieses Telefon',
      },
    );
    return 'Ohne diesen Zugriff klingelt $_temp0 bei Stumm, bleibt bei „Bitte nicht stören“ aber leise. Tippe auf „In den Einstellungen erlauben“, suche Ferret in der Liste und schalte es ein.';
  }

  @override
  String get settingsDndStillOff =>
      'Immer noch aus. Suche Ferret in der Liste, schalte es ein und komm dann zurück.';

  @override
  String get settingsAllow => 'In den Einstellungen erlauben';

  @override
  String get settingsOpenFailed =>
      'Die Einstellungen konnten nicht geöffnet werden. Öffne die Einstellungen, dann „Benachrichtigungen“ und „Zugriff auf „Bitte nicht stören““, und schalte Ferret ein.';

  @override
  String get settingsFullScreenOff =>
      'Der Klingelbildschirm kann nicht über dem Sperrbildschirm angezeigt werden';

  @override
  String get settingsFullScreenHowTo =>
      'Du hörst es trotzdem und bekommst eine Benachrichtigung. Erlaube Benachrichtigungen im Vollbild, um „Gefunden“ sofort zu sehen.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Dieses iPad',
        'other': 'Dieses iPhone',
      },
    );
    return '$_temp0 klingelt, auch bei Stumm, nur solange Ferret geöffnet ist. iOS stoppt Apps kurz nachdem sie den Bildschirm verlassen.';
  }

  @override
  String get settingsLimitDesktop =>
      'Klingelt mit der aktuellen Lautstärke. Lass den Ton an, um es zu hören.';

  @override
  String get settingsLimitNoPlayer =>
      'Kein Audioplayer gefunden, deshalb kann dieser Computer nicht klingeln. Installiere pw-play, paplay oder aplay.';

  @override
  String get settingsTestRing => 'Klingeln testen';

  @override
  String get settingsTestRingBody =>
      'Lässt dieses Gerät 5 Sekunden lang klingeln.';

  @override
  String get summaryOnSilent => 'Klingelt auch lautlos';

  @override
  String get summaryQuietOnSilent => 'Leise bei Stumm';

  @override
  String get summaryQuietInDnd => 'Leise bei „Bitte nicht stören“';

  @override
  String get summaryCurrentVolume => 'Klingelt mit der aktuellen Lautstärke';

  @override
  String get summaryWhileOpen => 'Klingelt, solange Ferret geöffnet ist';

  @override
  String get summaryCantRing => 'Kann noch nicht klingeln';

  @override
  String healthChecking(String name) {
    return '$name wird geprüft …';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'Öffne auf $name Ferret → Einstellungen → Steuerung und tippe unter „Auch lautlos klingeln“ auf „In den Einstellungen erlauben“.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'Aktualisiere auf $name Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Klingelt, auch lautlos';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Klingelt, leise bei Stumm';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Klingelt nur, solange Ferret auf $name geöffnet ist';
  }

  @override
  String healthNeedsPermission(String name) {
    return '„Bitte nicht stören“ hält $name leise';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name hat beim letzten Klingeln nicht geantwortet';
  }

  @override
  String healthNoSound(String name) {
    return '$name konnte beim letzten Mal keinen Ton abspielen';
  }

  @override
  String healthUnsupported(String name) {
    return 'Auf $name ist ein Ferret-Update nötig';
  }

  @override
  String ringToFind(String name) {
    return '$name klingeln lassen, um es zu finden';
  }
}
