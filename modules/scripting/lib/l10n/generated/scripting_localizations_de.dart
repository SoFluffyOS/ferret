// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ScriptingLocalizationsDe extends ScriptingLocalizations {
  ScriptingLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Skripte';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Hinweis von einem Skript auf $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Skripten auf $device erlauben, hier Hinweise anzuzeigen';
  }

  @override
  String get permissionDetail =>
      'Für ferret-cli notify. Aus, bis du es einschaltest.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Skripte auf $_temp0 können mit ferret-cli watch verfolgen, was Ferret tut, und mit Hooks darauf reagieren: eine ausführbare Datei, benannt nach einem Ereignis wie device.connected, im Ordner unten.';
  }

  @override
  String get hooksFolder => 'Hooks-Ordner';

  @override
  String get hooksNone => 'Noch keine Hooks.';

  @override
  String hooksActive(String events) {
    return 'Hooks, die laufen: $events';
  }

  @override
  String get hooksPrivacy =>
      'Hooks bekommen nie kopierten Text oder Text aus Benachrichtigungen und keine Namen, solange Vorschauen von diesem Gerät aus sind.';

  @override
  String get copyPath => 'Pfad kopieren';

  @override
  String get checkAgain => 'Erneut prüfen';

  @override
  String failureTitle(String source) {
    return '$source konnte das nicht ausführen';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret konnte $device nicht erreichen';
  }

  @override
  String failureNotConnected(String device) {
    return '$device ist gerade nicht verbunden.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Kein gekoppeltes Gerät heißt $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Mehrere Geräte passen zu $device. Gib mehr von seinem Namen an.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device nimmt hier noch keine Hinweise von Skripten an.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device hat keine Aktion mit diesem Namen.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'Auf $device läuft nichts.';
  }

  @override
  String failureLockOff(String device) {
    return '$device erlaubt diesem Telefon nicht, es zu sperren.';
  }

  @override
  String get failurePaused => 'Ferret ist pausiert.';

  @override
  String failureBusy(String device) {
    return '$device ist beschäftigt. Versuche es gleich noch einmal.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device kann das nicht.';
  }

  @override
  String get failureOther =>
      'Das hat nicht geklappt. Prüfe die Einstellungen der Aktion.';
}
