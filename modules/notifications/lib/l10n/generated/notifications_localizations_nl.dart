// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class NotificationsLocalizationsNl extends NotificationsLocalizations {
  NotificationsLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Meldingen';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Toont de meldingen van $_temp0 op je computer. Elke app komt door, en je kunt de apps dempen die je niet wilt.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Zie de meldingen van $_temp0 op je computer.';
  }

  @override
  String get explainerDetail =>
      'Alleen nieuwe meldingen. Ze gaan rechtstreeks naar je computer, nooit via internet.';

  @override
  String get turnOn => 'Aanzetten';

  @override
  String get turnOff => 'Uitzetten';

  @override
  String get accessOn => 'Toegang tot meldingen staat aan';

  @override
  String get accessOff => 'Toegang tot meldingen staat uit';

  @override
  String get accessStillOff =>
      'Nog steeds uit. Zet Ferret aan op het scherm Toegang tot meldingen en kom dan terug.';

  @override
  String get accessHowTo =>
      'Zet op het volgende scherm Ferret aan en kom dan hier terug.';

  @override
  String get openAccessSettings => 'Toegang tot meldingen openen';

  @override
  String get openAccessShort => 'Instellingen openen';

  @override
  String get openSettingsFailed =>
      'Kon Instellingen niet openen. Open zelf Instellingen → Meldingen → Toegang tot meldingen.';

  @override
  String get restrictedTitle => 'Android heeft deze instelling geblokkeerd';

  @override
  String get restrictedBody =>
      'Android blokkeert dit voor apps die buiten een appstore zijn geïnstalleerd. Sta het één keer toe:';

  @override
  String get restrictedStepOne => 'Open App-info.';

  @override
  String get restrictedStepTwo =>
      'Tik op ⋮ in de hoek bovenin en dan op Beperkte instellingen toestaan.';

  @override
  String get restrictedStepThree =>
      'Kom terug en open Toegang tot meldingen opnieuw.';

  @override
  String get openAppInfo => 'App-info openen';

  @override
  String get skipWhileUsing => 'Pauzeren terwijl ik de telefoon gebruik';

  @override
  String get skipWhileUsingDetail =>
      'Als het scherm aan en ontgrendeld is, zie je ze daar al.';

  @override
  String get chooseApps => 'Apps kiezen';

  @override
  String get appsAll => 'Alle apps';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle apps behalve $count',
      one: 'Alle apps behalve 1',
      zero: 'Alle apps',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
      zero: 'Geen apps gekozen',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Alle apps';

  @override
  String get filterAllDetail =>
      'De meldingen van elke app komen naar je computer.';

  @override
  String get filterAllExcept => 'Alle apps behalve…';

  @override
  String get filterAllExceptDetail => 'Demp een paar apps die veel melden.';

  @override
  String get filterOnly => 'Alleen deze apps…';

  @override
  String get filterOnlyDetail => 'Kies de paar apps die je wilt.';

  @override
  String get filterBuiltIn =>
      'De eigen meldingen van Ferret, mediabediening en stille of lopende meldingen blijven altijd op de telefoon.';

  @override
  String get appPickerMuteHint =>
      'Zet de apps uit die je niet op je computer wilt.';

  @override
  String get appPickerOnlyHint => 'Zet de apps aan die je op je computer wilt.';

  @override
  String get appPickerApps => 'Apps, meest recente eerst';

  @override
  String get selectAll => 'Alles selecteren';

  @override
  String get selectNone => 'Niets selecteren';

  @override
  String get appPickerTitle => 'Apps kiezen';

  @override
  String get appPickerSearch => 'Apps zoeken';

  @override
  String get appPickerLoading => 'Apps ophalen…';

  @override
  String get appPickerEmpty => 'Geen apps gevonden.';

  @override
  String appPickerFailed(String device) {
    return 'Kon de apps van $device niet ophalen. Controleer of het apparaat verbonden is.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Kon die wijziging niet bewaren op $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get back => 'Terug';

  @override
  String get noPhone =>
      'Verbind je Android-telefoon om de meldingen hier te zien.';

  @override
  String phoneMirroring(String apps) {
    return 'Aan · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Uit op $device';
  }

  @override
  String get phoneAccessOff => 'Android heeft de toegang van Ferret uitgezet';

  @override
  String get phoneChecking => 'Controleren…';

  @override
  String phoneUnreachable(String device) {
    return '$device heeft niet geantwoord';
  }

  @override
  String get homeEmpty =>
      'Nog geen meldingen. Nieuwe meldingen van je telefoon verschijnen hier.';

  @override
  String homeEmptyFrom(String device) {
    return 'Nog geen meldingen. Nieuwe meldingen van $device verschijnen hier.';
  }

  @override
  String get clearAll => 'Alles wissen';

  @override
  String get reply => 'Beantwoorden';

  @override
  String get dismiss => 'Sluiten';

  @override
  String get offline => 'offline';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meldingen tijdens je afwezigheid',
      one: '1 melding tijdens je afwezigheid',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meldingen tijdens je afwezigheid',
      one: '1 melding tijdens je afwezigheid',
    );
    return '$_temp0, van $apps';
  }

  @override
  String get replyFailedTitle => 'Antwoord niet verstuurd';

  @override
  String replyFailedBody(String device) {
    return '$device is offline of de melding is weg. Antwoord op $device.';
  }

  @override
  String get setUp => 'Instellen';

  @override
  String get fix => 'Herstellen';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Toegang tot meldingen staat uit op $_temp0, dus je computer krijgt geen meldingen.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Zet Meldingen aan op $device om de meldingen hier te zien.';
  }

  @override
  String homeOffline(String device) {
    return '$device is offline. Meldingen verschijnen hier zodra het apparaat terug is.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android heeft de toegang van Ferret op $device uitgezet. Open Ferret op $device en tik op Herstellen.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device heeft niet geantwoord. Open Ferret op $device.';
  }

  @override
  String howTitle(String device) {
    return 'Zet Meldingen aan op $device';
  }

  @override
  String howBody(String device) {
    return 'Op $device: Ferret → Meer doen → Meldingen. Ferret vraagt om toegang tot meldingen, en dan verschijnen de meldingen van elke app hier.';
  }

  @override
  String get how => 'Hoe?';

  @override
  String get ok => 'Begrepen';

  @override
  String get settingsNeedsAccess => 'Toegang nodig';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Toegang nodig op $device';
  }

  @override
  String get settingsPerPhone =>
      'Elke app komt door tenzij je dat wijzigt. Om apps te dempen of een telefoon hier niet meer te tonen, open je de telefoon vanuit Home.';

  @override
  String get permissionShow => 'De meldingen hier tonen';

  @override
  String get permissionHold =>
      'Ze tegenhouden terwijl de telefoon in gebruik is';

  @override
  String get actionChooseApps => 'Apps voor meldingen kiezen';

  @override
  String get actionChooseAppsShort => 'Apps kiezen';

  @override
  String get healthHiddenHere => 'Hier uitgezet';

  @override
  String get healthHiddenHelp => 'Zet hieronder “De meldingen hier tonen” aan.';

  @override
  String healthAccessHelp(String device) {
    return 'Open Ferret op $device en tik op Herstellen.';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Uit op $_temp0';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Op $_temp0: Instellingen → Naar je computer → Meldingen.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meldingen van $device',
      one: '1 melding van $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Nieuwe melding van $device';
  }

  @override
  String get hideCodes => 'Eenmalige codes verbergen';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Codes voor inloggen, bank en bezorging blijven op $_temp0. Computers tonen de app en “Code verborgen”.';
  }

  @override
  String get codeHidden => 'Code verborgen. Open hem op de telefoon.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Meer van $apps en nog $others apps.',
      one: 'Meer van $apps en nog 1 app.',
      zero: 'Meer van $apps.',
    );
    return '$_temp0 Stil gehouden in Ferret.';
  }

  @override
  String get replyHint => 'Je antwoord';

  @override
  String get replySent => 'Verstuurd';
}
