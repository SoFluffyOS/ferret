// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class ScriptingLocalizationsNl extends ScriptingLocalizations {
  ScriptingLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Scripts';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Melding van een script op $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Scripts op $device meldingen hier laten tonen';
  }

  @override
  String get permissionDetail =>
      'Voor ferret-cli notify. Uit tot je het aanzet.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Scripts op $_temp0 kunnen met ferret-cli watch volgen wat Ferret doet, en erop reageren met hooks: een uitvoerbaar bestand met de naam van een gebeurtenis, zoals device.connected, in de map hieronder.';
  }

  @override
  String get hooksFolder => 'Hooks-map';

  @override
  String get hooksNone => 'Nog geen hooks.';

  @override
  String hooksActive(String events) {
    return 'Hooks die draaien: $events';
  }

  @override
  String get hooksPrivacy =>
      'Hooks krijgen nooit gekopieerde tekst of meldingstekst, en krijgen geen namen zolang voorvertoningen van dat apparaat uit staan.';

  @override
  String get copyPath => 'Pad kopiëren';

  @override
  String get checkAgain => 'Opnieuw controleren';

  @override
  String failureTitle(String source) {
    return '$source kon dat niet';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret kon $device niet bereiken';
  }

  @override
  String failureNotConnected(String device) {
    return '$device is nu niet verbonden.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Er is geen gekoppeld apparaat met de naam $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Meerdere apparaten passen bij $device. Gebruik meer van de naam.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device accepteert hier nog geen meldingen van scripts.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device heeft geen actie met die naam.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'Er speelt niets op $device.';
  }

  @override
  String failureLockOff(String device) {
    return '$device laat deze telefoon het niet vergrendelen.';
  }

  @override
  String get failurePaused => 'Ferret is gepauzeerd.';

  @override
  String failureBusy(String device) {
    return '$device is bezig. Probeer het zo opnieuw.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device kan dat niet.';
  }

  @override
  String get failureOther =>
      'Het is niet gelukt. Controleer de instellingen van de actie.';
}
