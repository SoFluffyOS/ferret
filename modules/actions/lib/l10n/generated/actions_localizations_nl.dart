// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class ActionsLocalizationsNl extends ActionsLocalizations {
  ActionsLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Computeracties';

  @override
  String get dismiss => 'Sluiten';

  @override
  String get cancel => 'Annuleren';

  @override
  String get allowOnce => 'Eén keer toestaan';

  @override
  String get allowAlways => 'Altijd toestaan';

  @override
  String get dontAllow => 'Niet toestaan';

  @override
  String get actionLock => 'Vergrendelen';

  @override
  String get actionSleep => 'Slaapstand';

  @override
  String get actionRestart => 'Opnieuw opstarten';

  @override
  String get actionShutDown => 'Afsluiten';

  @override
  String get actionMute => 'Geluid uit of aan';

  @override
  String get actionVolumeUp => 'Volume omhoog';

  @override
  String get actionVolumeDown => 'Volume omlaag';

  @override
  String get actionVolume => 'Volume';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device $_temp0 in de slaapstand zet?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device $_temp0 opnieuw opstart?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device $_temp0 afsluit?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device het volume van $_temp0 aanpast?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device “$name” uitvoert op $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Kies Altijd toestaan, dan doet $device dit de volgende keer zonder te vragen. Je kunt dat intrekken op de pagina van het apparaat.';
  }

  @override
  String get consentCountsDown =>
      'Je hebt 10 seconden om te annuleren voordat het gebeurt.';

  @override
  String get consentCommandLabel => 'Dit wordt precies uitgevoerd:';

  @override
  String consentCommandNotice(String command) {
    return 'Voert uit: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '1 seconde',
    );
    return '$_temp0 start opnieuw op over $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '1 seconde',
    );
    return '$_temp0 sluit af over $_temp1';
  }

  @override
  String countdownBody(String device) {
    return '$device heeft erom gevraagd. Bewaar je werk, of annuleer.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device start $_temp0 opnieuw op';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device sluit $_temp0 af';
  }

  @override
  String get countdownNoticeBody =>
      'Het gebeurt over 10 seconden. Annuleer om het te stoppen.';

  @override
  String recordTitle(String action, String device) {
    return '$action, gevraagd door $device';
  }

  @override
  String get recordDone => 'Gereed';

  @override
  String get recordDenied => 'Je hebt nee gezegd.';

  @override
  String get recordNotAnswered => 'Niemand heeft hier geantwoord.';

  @override
  String get recordCancelled => 'Hier geannuleerd.';

  @override
  String get recordFailed => 'Het is niet gelukt.';

  @override
  String recordExitCode(int code) {
    return 'Beëindigd met code $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Gestopt: het duurde langer dan $seconds seconden.';
  }

  @override
  String get recordNotStarted =>
      'Het kon niet starten. Controleer de opdracht in Instellingen.';

  @override
  String get groupTitle => 'Energie en geluid';

  @override
  String groupHint(String device) {
    return 'De eerste keer vraagt $device het op het eigen scherm.';
  }

  @override
  String get groupYourActions => 'Jouw acties';

  @override
  String get restartEllipsis => 'Opnieuw opstarten…';

  @override
  String get shutDownEllipsis => 'Afsluiten…';

  @override
  String confirmRestartTitle(String device) {
    return '$device opnieuw opstarten?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Eerst telt het 10 seconden af, en iedereen bij $device kan annuleren. Ferret maakt weer verbinding zodra het apparaat terug is.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '$device afsluiten?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Eerst telt het 10 seconden af, en iedereen bij $device kan annuleren. Als het apparaat uit is, kan Ferret het niet meer bereiken tot iemand het weer aanzet.';
  }

  @override
  String outAsking(String device, String action) {
    return '$device wordt gevraagd: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Als $device het vraagt, antwoord dan op $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device telt eerst 10 seconden af.';
  }

  @override
  String outSleep(String device) {
    return '$device gaat in de slaapstand';
  }

  @override
  String outRestart(String device) {
    return '$device start opnieuw op';
  }

  @override
  String outShutDown(String device) {
    return '$device sluit af';
  }

  @override
  String outCustom(String device, String name) {
    return '$device heeft “$name” uitgevoerd';
  }

  @override
  String outDenied(String device) {
    return '$device heeft nee gezegd';
  }

  @override
  String outNotAnswered(String device) {
    return 'Niemand heeft geantwoord op $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'De vraag blijft een minuut op het scherm staan. Probeer het opnieuw als er iemand is.';

  @override
  String outBusy(String device) {
    return '$device is bezig met een ander verzoek';
  }

  @override
  String outTurnedOff(String device) {
    return 'Acties staan uit op $device';
  }

  @override
  String get outTurnedOffDetail => 'Zet ze daar aan: Instellingen → Bediening.';

  @override
  String outUnknown(String device) {
    return '$device heeft die actie niet meer';
  }

  @override
  String outFailed(String device) {
    return 'Het is niet gelukt op $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '“$name” is daar beëindigd met code $code.';
  }

  @override
  String outCancelled(String device) {
    return 'Geannuleerd op $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '“$name” duurde te lang op $device';
  }

  @override
  String get outTimedOutDetail => 'Het is daar gestopt.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Laat je apparaten acties uitvoeren op $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Slaapstand, opnieuw opstarten, afsluiten, volume en je eigen acties. Elk apparaat vraagt de eerste keer hier toestemming.';

  @override
  String get settingsPerDevice =>
      'Wat een apparaat zonder vragen mag doen, staat op de pagina van dat apparaat.';

  @override
  String get yourActionsTitle => 'Jouw acties';

  @override
  String get yourActionsEmpty =>
      'Een opdracht, script of snelkoppeling van jou, onder een naam. Je apparaten zien alleen de naam.';

  @override
  String get addAction => 'Actie toevoegen';

  @override
  String get editAction => 'Wijzigen';

  @override
  String get editNewTitle => 'Nieuwe actie';

  @override
  String get editTitle => 'Actie wijzigen';

  @override
  String get editName => 'Naam';

  @override
  String get editNameHint => 'Welterusten';

  @override
  String get editCommand => 'Opdracht, script of snelkoppeling';

  @override
  String editCommandHelp(int seconds) {
    return 'Wordt uitgevoerd als jij, zonder shell: geen pipes, geen &&. Zet die in een script en geef het pad op. Na $seconds seconden wordt het gestopt.';
  }

  @override
  String get editCommandChanged =>
      'Bij een nieuwe opdracht vraagt elk apparaat opnieuw toestemming.';

  @override
  String get save => 'Bewaren';

  @override
  String get remove => 'Verwijderen';

  @override
  String get historyTitle => 'Acties die hier zijn uitgevoerd';

  @override
  String get historyEmpty => 'Er is nog niets uitgevoerd.';

  @override
  String get clearHistory => 'Geschiedenis wissen';

  @override
  String get summaryOff => 'Uit';

  @override
  String get summaryOn => 'Vraagt eerst';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count van jou',
      one: '1 van jou',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 met één tik vergrendelen';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 zonder vragen in de slaapstand zetten';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 zonder vragen opnieuw opstarten';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 zonder vragen afsluiten';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Het volume van $_temp0 zonder vragen aanpassen';
  }

  @override
  String permissionCustom(String name) {
    return '“$name” zonder vragen uitvoeren';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acties',
      one: '1 actie',
    );
    return '$_temp0. $device vraagt het de eerste keer.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Acties staan uit op $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'Open op $device Instellingen → Bediening en zet Computeracties aan.';
  }

  @override
  String get healthHostAsks => 'Vraagt je de eerste keer hier';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Acties staan uit op $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Zet Computeracties aan in Instellingen → Bediening.';

  @override
  String get leaveTitle => 'Vergrendelen als je telefoon weggaat';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 vergrendelen als $device weggaat';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return 'Als $device van het wifinetwerk valt en $_temp0 weg blijft.';
  }

  @override
  String get leaveAfter => 'Vergrendelen na';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Ferret wacht tot er een minuut niemand het toetsenbord of de muis heeft aangeraakt en geeft je dan 10 seconden om te annuleren. Het ontgrendelt nooit. Ferret pauzeren op de telefoon telt niet als weggaan.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Koppel een Android-telefoon om $_temp0 te vergrendelen als de telefoon weggaat. Een iPhone kan dat niet: iOS stopt Ferret op de achtergrond, dus hij zou steeds weg lijken.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '1 seconde',
    );
    return '$_temp0 vergrendelt over $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device is weggegaan. Annuleer als je er nog bent.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 wordt vergrendeld: $device is weggegaan';
  }

  @override
  String get leaveNoticeBody => 'Annuleer om ontgrendeld te blijven.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 vergrendeld: $device is weggegaan';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return '$_temp0 weg, met niemand aan het toetsenbord';
  }

  @override
  String leaveCancelled(String device) {
    return 'Ontgrendeld gebleven nadat $device wegging';
  }

  @override
  String get leaveCancelledDetail => 'Je hebt het vergrendelen geannuleerd';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Kon $_temp0 niet vergrendelen nadat $device wegging';
  }

  @override
  String get leaveFailedDetail => 'Het systeem weigerde. Vergrendel het zelf.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return 'Na $_temp0 weg, als er niemand aan het toetsenbord zit';
  }
}
