// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ActionsLocalizationsDe extends ActionsLocalizations {
  ActionsLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Computer-Aktionen';

  @override
  String get dismiss => 'Schließen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get allowOnce => 'Einmal erlauben';

  @override
  String get allowAlways => 'Immer erlauben';

  @override
  String get dontAllow => 'Nicht erlauben';

  @override
  String get actionLock => 'Sperren';

  @override
  String get actionSleep => 'Ruhezustand';

  @override
  String get actionRestart => 'Neustart';

  @override
  String get actionShutDown => 'Ausschalten';

  @override
  String get actionMute => 'Stummschalten oder aufheben';

  @override
  String get actionVolumeUp => 'Lauter';

  @override
  String get actionVolumeDown => 'Leiser';

  @override
  String get actionVolume => 'Lautstärke';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Soll $device $_temp0 in den Ruhezustand versetzen dürfen?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Soll $device $_temp0 neu starten dürfen?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Soll $device $_temp0 ausschalten dürfen?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Soll $device die Lautstärke von $_temp0 ändern dürfen?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Soll $device „$name“ auf $_temp0 ausführen dürfen?';
  }

  @override
  String consentBody(String device) {
    return 'Wenn du „Immer erlauben“ wählst, macht $device das beim nächsten Mal ohne Nachfrage. Du kannst das auf der Seite des Geräts zurücknehmen.';
  }

  @override
  String get consentCountsDown => 'Du hast 10 Sekunden Zeit, um abzubrechen.';

  @override
  String get consentCommandLabel => 'Ausgeführt wird genau dies:';

  @override
  String consentCommandNotice(String command) {
    return 'Führt aus: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0 wird in $_temp1 neu gestartet';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0 wird in $_temp1 ausgeschaltet';
  }

  @override
  String countdownBody(String device) {
    return '$device hat das angefordert. Speichere deine Arbeit oder brich ab.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device startet $_temp0 neu';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device schaltet $_temp0 aus';
  }

  @override
  String get countdownNoticeBody =>
      'Das passiert in 10 Sekunden. Tippe auf „Abbrechen“, um es zu stoppen.';

  @override
  String recordTitle(String action, String device) {
    return '$action, angefordert von $device';
  }

  @override
  String get recordDone => 'Fertig';

  @override
  String get recordDenied => 'Du hast abgelehnt.';

  @override
  String get recordNotAnswered => 'Hier hat niemand geantwortet.';

  @override
  String get recordCancelled => 'Hier abgebrochen.';

  @override
  String get recordFailed => 'Das hat nicht geklappt.';

  @override
  String recordExitCode(int code) {
    return 'Mit Code $code beendet.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Gestoppt: Es hat länger als $seconds Sekunden gedauert.';
  }

  @override
  String get recordNotStarted =>
      'Es konnte nicht gestartet werden. Prüfe den Befehl in den Einstellungen.';

  @override
  String get groupTitle => 'Energie und Ton';

  @override
  String groupHint(String device) {
    return 'Beim ersten Mal fragt $device auf dem eigenen Bildschirm nach.';
  }

  @override
  String get groupYourActions => 'Deine Aktionen';

  @override
  String get restartEllipsis => 'Neu starten …';

  @override
  String get shutDownEllipsis => 'Ausschalten …';

  @override
  String confirmRestartTitle(String device) {
    return '$device neu starten?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Zuerst läuft ein Countdown von 10 Sekunden, und jeder an $device kann abbrechen. Ferret verbindet sich wieder, sobald das Gerät zurück ist.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '$device ausschalten?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Zuerst läuft ein Countdown von 10 Sekunden, und jeder an $device kann abbrechen. Danach kann Ferret das Gerät nicht erreichen, bis es jemand einschaltet.';
  }

  @override
  String outAsking(String device, String action) {
    return '$device wird gefragt: $action …';
  }

  @override
  String outAskingDetail(String device) {
    return 'Falls nachgefragt wird, antworte auf $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device zählt zuerst 10 Sekunden herunter.';
  }

  @override
  String outSleep(String device) {
    return '$device geht in den Ruhezustand';
  }

  @override
  String outRestart(String device) {
    return '$device startet neu';
  }

  @override
  String outShutDown(String device) {
    return '$device wird ausgeschaltet';
  }

  @override
  String outCustom(String device, String name) {
    return '$device hat „$name“ ausgeführt';
  }

  @override
  String outDenied(String device) {
    return '$device hat abgelehnt';
  }

  @override
  String outNotAnswered(String device) {
    return 'Auf $device hat niemand geantwortet';
  }

  @override
  String get outNotAnsweredDetail =>
      'Die Frage bleibt eine Minute lang auf dem Bildschirm. Versuche es erneut, wenn jemand da ist.';

  @override
  String outBusy(String device) {
    return '$device ist mit einer anderen Anfrage beschäftigt';
  }

  @override
  String outTurnedOff(String device) {
    return 'Aktionen sind auf $device ausgeschaltet';
  }

  @override
  String get outTurnedOffDetail =>
      'Schalte sie dort ein: Einstellungen → Steuerung.';

  @override
  String outUnknown(String device) {
    return '$device hat diese Aktion nicht mehr';
  }

  @override
  String outFailed(String device) {
    return 'Auf $device hat das nicht geklappt';
  }

  @override
  String outFailedCode(String name, int code) {
    return '„$name“ wurde dort mit Code $code beendet.';
  }

  @override
  String outCancelled(String device) {
    return 'Auf $device abgebrochen';
  }

  @override
  String outTimedOut(String name, String device) {
    return '„$name“ hat auf $device zu lange gedauert';
  }

  @override
  String get outTimedOutDetail => 'Es wurde dort gestoppt.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Deine Geräte dürfen Aktionen auf $_temp0 ausführen';
  }

  @override
  String get settingsEnabledBody =>
      'Ruhezustand, Neustart, Ausschalten, Lautstärke und deine eigenen Aktionen. Jedes Gerät fragt beim ersten Mal hier nach.';

  @override
  String get settingsPerDevice =>
      'Was ein Gerät ohne Nachfrage darf, findest du auf seiner Seite.';

  @override
  String get yourActionsTitle => 'Deine Aktionen';

  @override
  String get yourActionsEmpty =>
      'Ein Befehl, ein Skript oder ein Kurzbefehl von dir, unter einem Namen. Deine Geräte sehen immer nur den Namen.';

  @override
  String get addAction => 'Aktion hinzufügen';

  @override
  String get editAction => 'Bearbeiten';

  @override
  String get editNewTitle => 'Neue Aktion';

  @override
  String get editTitle => 'Aktion bearbeiten';

  @override
  String get editName => 'Name';

  @override
  String get editNameHint => 'Gute Nacht';

  @override
  String get editCommand => 'Befehl, Skript oder Kurzbefehl';

  @override
  String editCommandHelp(int seconds) {
    return 'Er wird als du ausgeführt, ohne Shell: keine Pipes, kein &&. Packe das in ein Skript und gib dessen Pfad an. Nach $seconds Sekunden wird er gestoppt.';
  }

  @override
  String get editCommandChanged =>
      'Bei einem neuen Befehl fragt jedes Gerät erneut nach.';

  @override
  String get save => 'Speichern';

  @override
  String get remove => 'Entfernen';

  @override
  String get historyTitle => 'Hier ausgeführte Aktionen';

  @override
  String get historyEmpty => 'Noch nichts ausgeführt.';

  @override
  String get clearHistory => 'Verlauf löschen';

  @override
  String get summaryOff => 'Aus';

  @override
  String get summaryOn => 'Fragt zuerst';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eigene',
      one: '1 eigene',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$_temp0 mit einem Tippen sperren';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$_temp0 ohne Nachfrage in den Ruhezustand versetzen';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$_temp0 ohne Nachfrage neu starten';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$_temp0 ohne Nachfrage ausschalten';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Die Lautstärke von $_temp0 ohne Nachfrage ändern';
  }

  @override
  String permissionCustom(String name) {
    return '„$name“ ohne Nachfrage ausführen';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktionen',
      one: '1 Aktion',
    );
    return '$_temp0. $device fragt beim ersten Mal nach.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Aktionen sind auf $device ausgeschaltet';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'Öffne auf $device die Einstellungen → Steuerung und schalte „Computer-Aktionen“ ein.';
  }

  @override
  String get healthHostAsks => 'Fragt beim ersten Mal hier nach';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Aktionen sind auf $_temp0 ausgeschaltet';
  }

  @override
  String get healthHostOffHelp =>
      'Schalte „Computer-Aktionen“ unter Einstellungen → Steuerung ein.';

  @override
  String get leaveTitle => 'Sperren, wenn dein Telefon weg ist';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$_temp0 sperren, wenn $device weg ist';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return 'Wenn $device das Wi-Fi verlässt und $_temp0 lang weg bleibt.';
  }

  @override
  String get leaveAfter => 'Sperren nach';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Ferret wartet, bis eine Minute lang niemand Tastatur oder Maus berührt hat, und gibt dir dann 10 Sekunden zum Abbrechen. Es entsperrt nie. Wenn du Ferret auf dem Telefon pausierst, zählt das nicht als weg.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Koppele ein Android-Telefon, um $_temp0 zu sperren, wenn es weg ist. Mit dem iPhone geht das nicht: iOS stoppt Ferret im Hintergrund, es würde also ständig weg wirken.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0 wird in $_temp1 gesperrt';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device ist weg. Brich ab, wenn du noch da bist.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return '$_temp0 wird gesperrt: $device ist weg';
  }

  @override
  String get leaveNoticeBody =>
      'Tippe auf „Abbrechen“, damit er entsperrt bleibt.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return '$_temp0 gesperrt: $device ist weg';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return '$_temp0 weg, und niemand an der Tastatur';
  }

  @override
  String leaveCancelled(String device) {
    return 'Blieb entsperrt, nachdem $device weg war';
  }

  @override
  String get leaveCancelledDetail => 'Du hast das Sperren abgebrochen';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return '$_temp0 konnte nicht gesperrt werden, nachdem $device weg war';
  }

  @override
  String get leaveFailedDetail => 'Das System hat abgelehnt. Sperre manuell.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return 'Nach $_temp0 Abwesenheit, wenn niemand an der Tastatur ist';
  }
}
