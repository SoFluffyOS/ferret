// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class MediaLocalizationsDe extends MediaLocalizations {
  MediaLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Medien';

  @override
  String nowPlayingOn(String device) {
    return 'Wiedergabe auf $device';
  }

  @override
  String pausedOn(String device) {
    return 'Pausiert auf $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app auf $device';
  }

  @override
  String get settingsPauseOnCall => 'Bei Anrufen pausieren';

  @override
  String get settingsPauseOnCallBody =>
      'Pausiert, was auf diesem Gerät läuft, solange ein Anruf klingelt oder läuft, und spielt es danach wieder ab.';

  @override
  String get play => 'Wiedergabe';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Nächster Titel';

  @override
  String get previous => 'Vorheriger Titel';

  @override
  String get continueHere => 'Hier fortsetzen';

  @override
  String get continueOpening => 'Wird geöffnet …';

  @override
  String get continueFromStart => 'Wird von vorn geöffnet';

  @override
  String continueNoLink(String app) {
    return 'Das lässt sich hier nicht öffnen. $app hat keinen Link dazu geteilt.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Keine App hier konnte es öffnen. Es läuft weiter auf $device.';
  }

  @override
  String playerGone(String device) {
    return 'Dieser Player wurde auf $device geschlossen.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device hat nicht geantwortet. Öffne auf $device Ferret und versuche es dann erneut.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device teilt seine Medien nicht mehr. Auf $device: Einstellungen → Fortsetzen & Medien → Meine Medien teilen.';
  }

  @override
  String get commandUnsupported => 'Dieser Player kann das nicht.';

  @override
  String commandFailed(String device) {
    return 'Der Player auf $device hat nicht reagiert. Versuche es erneut.';
  }

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get settingsShare => 'Meine Medien teilen';

  @override
  String get settingsShareBody =>
      'Deine anderen Geräte sehen, was hier läuft, und können es steuern.';

  @override
  String get settingsShowRemote => 'Medien von anderen Geräten anzeigen';

  @override
  String get settingsShowRemoteBody =>
      'Was auf deinen anderen Geräten läuft, mit Steuerung und „Hier fortsetzen“.';

  @override
  String get summaryShowsAndShares => 'Zeigt und teilt, was läuft';

  @override
  String get summaryShows => 'Zeigt, was deine Geräte abspielen';

  @override
  String get summaryShares => 'Teilt, was hier läuft';

  @override
  String get summaryOff => 'Aus';

  @override
  String healthUnsupported(String name) {
    return 'Auf $name ist ein Ferret-Update nötig';
  }

  @override
  String get healthShowsTheirs => 'Teilt, was gerade läuft.';

  @override
  String get healthNothingPlaying => 'Gerade läuft nichts';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'diesem Mac',
        'android': 'diesem Telefon',
        'ios': 'diesem iPhone',
        'windows': 'diesem PC',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return '$name sieht, was auf $_temp0 läuft.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'diesem Mac',
        'android': 'diesem Telefon',
        'ios': 'diesem iPhone',
        'windows': 'diesem PC',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Teilt, was gerade läuft. $name sieht, was auf $_temp0 läuft.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'diesem Mac',
        'android': 'diesem Telefon',
        'ios': 'diesem iPhone',
        'windows': 'diesem PC',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Ferret sieht nicht, was auf $_temp0 läuft';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'diesem Mac',
        'android': 'diesem Telefon',
        'ios': 'diesem iPhone',
        'windows': 'diesem PC',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Aus auf $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'diesem Mac',
        'android': 'diesem Telefon',
        'ios': 'diesem iPhone',
        'windows': 'diesem PC',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Nicht geteilt von $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Einstellungen → Fortsetzen & Medien → Medien von anderen Geräten anzeigen';

  @override
  String get healthShareHelp =>
      'Einstellungen → Fortsetzen & Medien → Meine Medien teilen';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Ferret braucht Benachrichtigungszugriff, um zu sehen, was auf $_temp0 läuft. Es liest hier nur die Mediensteuerung.';
  }

  @override
  String get accessMacos =>
      'macOS fragt einmal, ob Ferret Musik und Spotify steuern darf.';

  @override
  String get accessDenied =>
      'Ferret kann Musik oder Spotify noch nicht steuern. Erlaube es in den Systemeinstellungen unter „Datenschutz & Sicherheit“ → „Automation“.';

  @override
  String get accessAllow => 'Zugriff erlauben';

  @override
  String get accessOpenSettings => 'Einstellungen öffnen';

  @override
  String get accessCheckAgain => 'Erneut prüfen';

  @override
  String get limitMacos =>
      'Auf einem Mac sieht Ferret Musik und Spotify. macOS lässt Apps keine anderen Player sehen.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Das iPad',
        'other': 'Das iPhone',
      },
    );
    return '$_temp0 lässt Apps nicht sehen, was andere Apps abspielen. Du kannst Medien auf deinen anderen Geräten aber weiterhin sehen und steuern.';
  }

  @override
  String get limitWindows =>
      'Ferret sieht Player, die in der Windows-Mediensteuerung erscheinen. Die Lautstärke bleibt auf diesem PC.';

  @override
  String get limitLinux =>
      'Ferret sieht Player, die MPRIS unterstützen, was die meisten Linux-Player tun.';

  @override
  String get back => 'Zurück';

  @override
  String get nowPlayingShort => 'Wiedergabe';

  @override
  String controlMediaOn(String device) {
    return 'Wiedergabe auf $device steuern';
  }
}
