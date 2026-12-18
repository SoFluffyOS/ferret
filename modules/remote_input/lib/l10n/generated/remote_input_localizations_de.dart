// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class RemoteInputLocalizationsDe extends RemoteInputLocalizations {
  RemoteInputLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Steuerung';

  @override
  String get useAsTouchpad => 'Steuern';

  @override
  String get back => 'Zurück';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Soll $device $_temp0 steuern dürfen?';
  }

  @override
  String consentBody(String device) {
    return '$device kann hier den Zeiger bewegen, klicken und tippen, bis du es beendest. Du siehst es die ganze Zeit.';
  }

  @override
  String get allowOnce => 'Einmal erlauben';

  @override
  String get allowAlways => 'Immer erlauben';

  @override
  String get dontAllow => 'Nicht erlauben';

  @override
  String controlledBy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device steuert $_temp0';
  }

  @override
  String controlledSince(String time) {
    return 'Seit $time. Zeiger und Tastatur lassen sich steuern.';
  }

  @override
  String get stop => 'Steuerung beenden';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device steuert $_temp0';
  }

  @override
  String get activityStop => 'Stopp';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device hat $_temp0 gesteuert';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
      zero: 'Weniger als eine Minute',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Tippe auf „Steuerung beenden“, um $_temp0 zurückzuholen.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device kann $_temp0 noch nicht steuern';
  }

  @override
  String permissionBody(String device) {
    return 'Erlaube Ferret in den Bedienungshilfen und versuche es dann erneut auf $device.';
  }

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get dismiss => 'Ausblenden';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min.',
      one: '1 Min.',
      zero: 'weniger als eine Minute',
    );
    return '$device hat $_temp0 für $_temp1 um $time gesteuert';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Meine Geräte dürfen $_temp0 steuern';
  }

  @override
  String get settingsEnabledBody =>
      'Ein Telefon wird zum Touchpad und zur Tastatur, oder ein anderer Computer stellt seine eigenen zur Verfügung. Jedes Gerät fragt vorher bei dir nach.';

  @override
  String get statusReadyQuartz =>
      'An. Nutzt den Zugriff über die Bedienungshilfen.';

  @override
  String get statusReadySendInput =>
      'An. Apps, die als Administrator laufen, können nicht gesteuert werden.';

  @override
  String get statusReadyUinput => 'An. Nutzt ein virtuelles Eingabegerät.';

  @override
  String get statusReadyXdotool =>
      'An. Nutzt xdotool, das nur unter X11 funktioniert.';

  @override
  String get statusReadyYdotool => 'An. Nutzt ydotool.';

  @override
  String get statusNeedsPermission =>
      'Zugriff über die Bedienungshilfen ist aus';

  @override
  String get statusNeedsPermissionBody =>
      'macOS fragt nach, bevor eine App den Zeiger bewegen oder tippen darf. Schalte Ferret in der Liste ein und komm dann zurück. Der Schalter ist ausgegraut? Auf einem Arbeits-Mac entscheidet deine IT-Abteilung.';

  @override
  String get allowAccess => 'Zugriff erlauben';

  @override
  String get statusNoLinuxBackend =>
      'Dieser Computer kann noch nicht gesteuert werden';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret braucht Schreibzugriff auf /dev/uinput oder xdotool (X11) oder ydotool (Wayland). Installiere eines davon mit deiner Paketverwaltung und prüfe dann erneut.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool ist installiert, aber sein Dienst läuft nicht';

  @override
  String get statusYdotoolNotRunningBody =>
      'Starte den Dienst ydotoold und prüfe dann erneut.';

  @override
  String get statusFailed => 'Noch nicht geprüft';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Ferret weiß noch nicht, ob es $_temp0 steuern darf. Prüfe erneut.';
  }

  @override
  String get checkAgain => 'Erneut prüfen';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Damit ein Telefon oder Computer $_temp0 ohne Nachfrage steuern darf, öffne es auf der Startseite.';
  }

  @override
  String get settingsHostTitle => 'Zeiger und Tastatur';

  @override
  String get settingsTouchpadTitle => 'Touchpad';

  @override
  String get summaryOn => 'An';

  @override
  String get summaryOff => 'Aus';

  @override
  String get summaryNeedsAccess => 'Braucht Zugriff';

  @override
  String get summaryUnavailable => 'Noch nicht verfügbar';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Diesen Mac',
        'windows': 'Diesen PC',
        'other': 'Diesen Computer',
      },
    );
    return '$_temp0 ohne Nachfrage steuern';
  }

  @override
  String get permissionAlwaysDetail =>
      'Du siehst es trotzdem die ganze Zeit, mit „Steuerung beenden“.';

  @override
  String get permissionAlwaysOff =>
      'Die Steuerung ist aus. Schalte sie unter Einstellungen → Steuerung ein.';

  @override
  String get settingsHistoryTitle => 'Wer gesteuert hat';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Noch kein Gerät hat $_temp0 gesteuert.';
  }

  @override
  String get clearHistory => 'Verlauf löschen';

  @override
  String get settingsSpeed => 'Touchpad-Geschwindigkeit';

  @override
  String get settingsSpeedBody =>
      'Wie weit sich der Zeiger bei gleicher Fingerbewegung bewegt.';

  @override
  String get settingsNaturalScroll => 'Natürliches Scrollen';

  @override
  String get settingsNaturalScrollBody =>
      'Bewege zwei Finger nach oben, um nach unten zu scrollen, wie auf dem Bildschirm deines Telefons.';

  @override
  String requesting(String device) {
    return '$device wird gefragt …';
  }

  @override
  String waitingTitle(String device) {
    return 'Warte auf $device';
  }

  @override
  String waitingBody(String device) {
    return 'Klicke auf $device auf „Einmal erlauben“. Wähle „Immer erlauben“, dann wird nicht mehr gefragt.';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get touchpadHint =>
      'Ein Finger bewegt. Tippen zum Klicken, halten für Rechtsklick. Zwei Finger scrollen. Tippen, dann schieben zum Ziehen.';

  @override
  String get leftButton => 'Linksklick';

  @override
  String get rightButton => 'Rechtsklick';

  @override
  String get keyboardHint => 'Hier tippen';

  @override
  String get showKeyboard => 'Tastatur';

  @override
  String get hideKeyboard => 'Tastatur ausblenden';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Eingabe';

  @override
  String get keyBackspace => 'Rücktaste';

  @override
  String get keyLeft => 'Pfeil links';

  @override
  String get keyRight => 'Pfeil rechts';

  @override
  String get keyUp => 'Pfeil nach oben';

  @override
  String get keyDown => 'Pfeil nach unten';

  @override
  String get mediaPrevious => 'Vorheriger Titel';

  @override
  String get mediaPlayPause => 'Wiedergabe oder Pause';

  @override
  String get mediaNext => 'Nächster Titel';

  @override
  String get volumeDown => 'Leiser';

  @override
  String get volumeMute => 'Stumm';

  @override
  String get volumeUp => 'Lauter';

  @override
  String get modShift => 'Umschalt';

  @override
  String get modControl => 'Strg';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Wahl';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Befehl';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device hat abgelehnt.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Niemand hat auf $device geantwortet.';
  }

  @override
  String deniedBusy(String device) {
    return 'Ein anderes Gerät steuert $device gerade.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device braucht zuerst Zugriff über die Bedienungshilfen. Öffne auf $device Ferret und erlaube ihn.',
        'linux':
            '$device braucht zuerst Schreibzugriff auf /dev/uinput oder xdotool oder ydotool. Öffne auf $device Ferret → Einstellungen → Steuerung, um zu sehen, was fehlt.',
        'other':
            '$device braucht zuerst die Erlaubnis, den Zeiger zu bewegen und zu tippen. Öffne auf $device Ferret → Einstellungen → Steuerung und klicke auf „Zugriff erlauben“.',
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
            '$device kann noch nicht gesteuert werden. Es braucht Schreibzugriff auf /dev/uinput oder xdotool oder ydotool. Öffne auf $device Ferret → Einstellungen → Steuerung, um zu sehen, was fehlt.',
        'other':
            '$device kann noch nicht gesteuert werden. Öffne auf $device Ferret → Einstellungen → Steuerung, um zu sehen, warum.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'Die Steuerung ist auf $device aus. Öffne auf $device Ferret → Einstellungen → Steuerung und schalte sie ein.';
  }

  @override
  String deniedVersion(String device) {
    return 'Auf $device läuft eine ältere Ferret-Version. Aktualisiere Ferret auf $device und versuche es dann erneut.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Jemand hat es auf $device beendet.';
  }

  @override
  String get stoppedIdle => 'Beendet nach langer Zeit ohne Eingabe.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return '$device erlaubt $_temp0 nicht mehr, es zu steuern.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device kann den Zeiger nicht mehr bewegen und nicht mehr tippen. Prüfe auf $device den Zugriff über die Bedienungshilfen.',
        'linux':
            '$device kann den Zeiger nicht mehr bewegen und nicht mehr tippen. Öffne auf $device Ferret → Einstellungen → Steuerung und prüfe /dev/uinput, xdotool oder ydotool.',
        'other':
            '$device kann den Zeiger nicht mehr bewegen und nicht mehr tippen. Öffne auf $device Ferret → Einstellungen → Steuerung, um zu sehen, warum.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Verbindung zu $device verloren.';
  }

  @override
  String unreachable(String device) {
    return '$device hat nicht geantwortet. Öffne auf $device Ferret.';
  }

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String healthAsksFirst(String device) {
    return 'Fragt zuerst auf $device';
  }

  @override
  String healthAlways(String device) {
    return 'Auf $device ohne Nachfrage erlaubt';
  }

  @override
  String healthControlling(String device) {
    return 'Steuert $device gerade';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Öffne auf $device Ferret → Einstellungen → Steuerung und klicke auf „Zugriff erlauben“.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'Öffne auf $device Ferret → Einstellungen → Steuerung, um zu sehen, was fehlt.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Öffne auf $device Ferret → Einstellungen → Steuerung und schalte „Meine Geräte dürfen $_temp0 steuern“ ein.';
  }

  @override
  String healthVersion(String device) {
    return 'Ferret muss auf $device aktualisiert werden';
  }

  @override
  String healthVersionHelp(String device) {
    return 'Aktualisiere auf $device Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device hat beim letzten Mal nicht geantwortet';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'Öffne auf $device Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Fragt, bevor es $_temp0 steuert';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Darf $_temp0 ohne Nachfrage steuern';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Steuert $_temp0 gerade';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Aus auf $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Öffne Einstellungen → Steuerung und schalte „Meine Geräte dürfen $_temp0 steuern“ ein.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Braucht Zugriff über die Bedienungshilfen auf diesem Mac',
        'windows': 'Braucht eine Erlaubnis auf diesem PC',
        'other': 'Braucht eine Erlaubnis auf diesem Computer',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Öffne Einstellungen → Steuerung und klicke auf „Zugriff erlauben“.';

  @override
  String get healthHostUnavailable => 'Kann noch nicht gesteuert werden';

  @override
  String get healthHostUnavailableHelp =>
      'Öffne Einstellungen → Steuerung, um zu sehen, was fehlt.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Braucht Zugriff über die Bedienungshilfen auf $device',
        'linux': 'Braucht uinput, xdotool oder ydotool auf $device',
        'other': 'Braucht eine Erlaubnis auf $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device kann nicht gesteuert werden';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Aus auf $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Soll $device $_temp0 sperren dürfen?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device bittet darum, den Bildschirm jetzt zu sperren. Mit „Immer erlauben“ wird beim nächsten Mal sofort gesperrt.';
  }

  @override
  String lockDevice(String device) {
    return '$device sperren';
  }

  @override
  String get lockShort => 'Sperren';

  @override
  String lockAsking(String device) {
    return '$device wird gesperrt …';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Falls gefragt wird, antworte auf $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device gesperrt';
  }

  @override
  String lockDenied(String device) {
    return '$device hat das Sperren abgelehnt';
  }

  @override
  String lockTimedOut(String device) {
    return '$device hat nicht geantwortet';
  }

  @override
  String get lockTimedOutDetail =>
      'Niemand hat dort rechtzeitig zugestimmt, oder es ging offline.';

  @override
  String lockBusy(String device) {
    return '$device fragt wegen eines anderen Geräts';
  }

  @override
  String lockTurnedOff(String device) {
    return 'Die Steuerung ist auf $device aus';
  }

  @override
  String get lockTurnedOffDetail =>
      'Schalte sie dort unter Einstellungen → Steuerung ein.';

  @override
  String lockFailed(String device) {
    return '$device konnte nicht gesperrt werden';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Diesen Mac',
        'windows': 'Diesen PC',
        'other': 'Diesen Computer',
      },
    );
    return '$_temp0 ohne Nachfrage sperren';
  }

  @override
  String get permissionLockDetail =>
      'Vom Telefon aus sperren, ohne hier zu fragen.';

  @override
  String presentOn(String device) {
    return 'Auf $device präsentieren';
  }

  @override
  String get presentShort => 'Präsentieren';

  @override
  String get presentTitle => 'Präsentation';

  @override
  String get presentNext => 'Weiter';

  @override
  String get presentPrevious => 'Zurück';

  @override
  String get presentBlackScreen => 'Schwarzer Bildschirm';

  @override
  String get presentShowSlides => 'Folien anzeigen';

  @override
  String get presentTimerHint => 'Der Timer startet mit der ersten Folie';

  @override
  String get presentRestartTimer => 'Tippe auf die Zeit, um neu zu starten';

  @override
  String get presentWorksWith =>
      'Funktioniert mit PowerPoint, Keynote, Google Slides und PDFs im Vollbild, wie ein Presenter.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Soll $device $_temp0 mit seiner Tastatur und Maus nutzen dürfen?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Sobald du auf $device wechselst, steuern dessen Tastatur und Maus hier den Zeiger, klicken und tippen, bis du es beendest. Du siehst es die ganze Zeit.';
  }

  @override
  String get settingsScreenTitle => 'Eine Tastatur und Maus';

  @override
  String get shortcutScreenNext => 'Tastatur und Maus zum nächsten Computer';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Tastatur und Maus zurück zu $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieses Macs',
        'windows': 'dieses PCs',
        'other': 'dieses Computers',
      },
    );
    return 'Tastatur und Maus $_temp0 auf meinen anderen Computern nutzen';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next schickt sie zum nächsten verbundenen Computer, $home holt sie zurück. Jeder Computer fragt beim ersten Mal nach.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ ist Strg auf einem PC oder Linux-Computer';

  @override
  String get settingsScreenSwapPc => 'Strg ist ⌘ auf einem Mac';

  @override
  String get settingsScreenSwapBody =>
      'Kopieren und Einfügen funktionieren auf beiden gleich. Hast du Strg und ⌘ schon in den macOS-Einstellungen getauscht? Dann schalte das aus.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'An. $next wechselt zu $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'An. Noch kein Computer zum Wechseln: Öffne Ferret auf deinem anderen Computer.';

  @override
  String get settingsScreenAccess =>
      'Braucht „Eingabeüberwachung“ und „Bedienungshilfen“';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieses Macs',
        'windows': 'dieses PCs',
        'other': 'dieses Computers',
      },
    );
    return 'Damit Ferret die Tasten und den Zeiger $_temp0 festhalten kann, während sie auf einem anderen Computer sind. Falls das nach dem Erlauben beider bleibt, beende Ferret und öffne es erneut.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Eine andere App nutzt $next oder $home, deshalb erreichen sie Ferret nicht.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next zum nächsten Computer, $home zurück hierher';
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
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return '$next schickt auf $_temp0 die Tastatur und Maus zum nächsten verbundenen Computer, nach Namen sortiert. Drücke es erneut, bis du $device erreichst. $home holt sie zurück. $device fragt beim ersten Mal nach.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieses Macs',
        'windows': 'dieses PCs',
        'other': 'dieses Computers',
      },
    );
    return 'Öffne Einstellungen → Steuerung und schalte „Tastatur und Maus $_temp0 auf meinen anderen Computern nutzen“ ein.';
  }

  @override
  String activityScreenAway(String device) {
    return 'Tastatur und Maus auf $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home holt sie zurück';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Warte darauf, dass $device deine Tastatur und Maus erlaubt';
  }

  @override
  String get screenBringBack => 'Zurückholen';

  @override
  String get screenNoComputer => 'Kein Computer zum Wechseln';

  @override
  String get screenNoComputerBody =>
      'Verbinde zuerst einen Mac, PC oder Linux-Computer mit Ferret.';

  @override
  String get screenNeedsAccess => 'Ferret braucht zwei Berechtigungen';

  @override
  String get screenNeedsAccessBody =>
      'Erlaube „Eingabeüberwachung“ und „Bedienungshilfen“ unter Systemeinstellungen → Datenschutz & Sicherheit und drücke dann erneut ⌃⌥→. Der Schalter ist ausgegraut? Auf einem Arbeits-Mac entscheidet deine IT-Abteilung.';

  @override
  String get settingsScreenAccessLinux => 'Muss Tastatur und Maus lesen können';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret liest sie aus /dev/input, dafür braucht es die Gruppe input. Führe sudo usermod -aG input \$USER in einem Terminal aus, melde dich dann ab und wieder an.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret kann Tastatur und Maus nicht lesen';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Führe sudo usermod -aG input \$USER in einem Terminal aus, melde dich ab und wieder an und drücke dann erneut $next.';
  }

  @override
  String get screenSecureInput => 'Ein Passwortfeld ist geöffnet';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Schließe es ab oder zu und drücke dann erneut ⌃⌥→. Solange es offen ist, verbirgt macOS deine Eingaben vor Ferret, deshalb bleiben deine Tasten auf $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app hält deine Tasten fest';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Beende $app oder schließe sein Passwortfeld und drücke dann erneut ⌃⌥→. Es hat die sichere Eingabe von macOS eingeschaltet, die deine Eingaben vor Ferret verbirgt.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieses Macs',
        'windows': 'dieses PCs',
        'other': 'dieses Computers',
      },
    );
    return 'Tastatur und Maus $_temp0 konnten nicht festgehalten werden';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Deine Tastatur und Maus sind wieder auf $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device hat deine Tastatur und Maus nicht übernommen';
  }

  @override
  String screenLost(String device) {
    return 'Verbindung zu $device verloren';
  }

  @override
  String screenStopped(String device) {
    return '$device hat es beendet';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Funktioniert in unseren Tests, aber noch nicht auf genug echten Geräten';

  @override
  String inBeta(String text) {
    return '$text (Beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return '$device mit Touchpad und Tastatur steuern';
  }
}
