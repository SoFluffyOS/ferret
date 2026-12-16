// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class MediaLocalizationsNl extends MediaLocalizations {
  MediaLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Media';

  @override
  String nowPlayingOn(String device) {
    return 'Speelt nu af op $device';
  }

  @override
  String pausedOn(String device) {
    return 'Gepauzeerd op $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app op $device';
  }

  @override
  String get settingsPauseOnCall => 'Pauzeren tijdens gesprekken';

  @override
  String get settingsPauseOnCallBody =>
      'Pauzeert wat er op dit apparaat speelt zolang een gesprek overgaat of bezig is, en speelt het daarna weer af.';

  @override
  String get play => 'Afspelen';

  @override
  String get pause => 'Pauzeren';

  @override
  String get next => 'Volgende';

  @override
  String get previous => 'Vorige';

  @override
  String get continueHere => 'Hier verdergaan';

  @override
  String get continueOpening => 'Openen…';

  @override
  String get continueFromStart => 'Opent vanaf het begin';

  @override
  String continueNoLink(String app) {
    return 'Dit kan hier niet worden geopend. $app heeft er geen link voor gedeeld.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Geen enkele app hier kon het openen. Het blijft afspelen op $device.';
  }

  @override
  String playerGone(String device) {
    return 'Die speler is gesloten op $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device heeft niet geantwoord. Open Ferret op $device en probeer het opnieuw.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device deelt de media niet meer. Ga op $device naar Instellingen → Verdergaan en media → Mijn media delen.';
  }

  @override
  String get commandUnsupported => 'Deze speler kan dat niet.';

  @override
  String commandFailed(String device) {
    return 'De speler op $device reageerde niet. Probeer het opnieuw.';
  }

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get settingsShare => 'Mijn media delen';

  @override
  String get settingsShareBody =>
      'Je andere apparaten zien wat hier speelt en kunnen het bedienen.';

  @override
  String get settingsShowRemote => 'Media van andere apparaten tonen';

  @override
  String get settingsShowRemoteBody =>
      'Wat er op je andere apparaten speelt, met bediening en Hier verdergaan.';

  @override
  String get summaryShowsAndShares => 'Toont en deelt wat er speelt';

  @override
  String get summaryShows => 'Toont wat je apparaten afspelen';

  @override
  String get summaryShares => 'Deelt wat hier speelt';

  @override
  String get summaryOff => 'Uit';

  @override
  String healthUnsupported(String name) {
    return 'Ferret op $name heeft een update nodig';
  }

  @override
  String get healthShowsTheirs => 'Deelt wat er speelt.';

  @override
  String get healthNothingPlaying => 'Er speelt nu niets';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'deze Mac',
        'android': 'deze telefoon',
        'ios': 'deze iPhone',
        'windows': 'deze pc',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$name ziet wat er speelt op $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'deze Mac',
        'android': 'deze telefoon',
        'ios': 'deze iPhone',
        'windows': 'deze pc',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Deelt wat er speelt. $name ziet wat er speelt op $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'deze Mac',
        'android': 'deze telefoon',
        'ios': 'deze iPhone',
        'windows': 'deze pc',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Ferret kan niet zien wat er speelt op $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'deze Mac',
        'android': 'deze telefoon',
        'ios': 'deze iPhone',
        'windows': 'deze pc',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Uit op $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'deze Mac',
        'android': 'deze telefoon',
        'ios': 'deze iPhone',
        'windows': 'deze pc',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Niet gedeeld vanaf $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Instellingen → Verdergaan en media → Media van andere apparaten tonen';

  @override
  String get healthShareHelp =>
      'Instellingen → Verdergaan en media → Mijn media delen';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Ferret heeft toegang tot meldingen nodig om te zien wat er op $_temp0 speelt. Het leest hier alleen mediabediening.';
  }

  @override
  String get accessMacos =>
      'macOS vraagt één keer of Ferret Muziek en Spotify mag bedienen.';

  @override
  String get accessDenied =>
      'Ferret kan Muziek of Spotify nog niet bedienen. Sta het toe in Systeeminstellingen, Privacy en beveiliging, Automatisering.';

  @override
  String get accessAllow => 'Toegang toestaan';

  @override
  String get accessOpenSettings => 'Instellingen openen';

  @override
  String get accessCheckAgain => 'Opnieuw controleren';

  @override
  String get limitMacos =>
      'Op een Mac ziet Ferret Muziek en Spotify. macOS laat apps geen andere spelers zien.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return 'Een $_temp0 laat apps niet zien wat andere apps afspelen. Je kunt wel media op je andere apparaten zien en bedienen.';
  }

  @override
  String get limitWindows =>
      'Ferret ziet spelers die in de mediabediening van Windows staan. Het volume blijft op deze pc.';

  @override
  String get limitLinux =>
      'Ferret ziet spelers die MPRIS ondersteunen, zoals de meeste Linux-spelers.';

  @override
  String get back => 'Terug';

  @override
  String get nowPlayingShort => 'Speelt nu af';

  @override
  String controlMediaOn(String device) {
    return 'Bedien wat er op $device speelt';
  }
}
