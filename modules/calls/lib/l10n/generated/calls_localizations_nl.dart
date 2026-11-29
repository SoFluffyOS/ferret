// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class CallsLocalizationsNl extends CallsLocalizations {
  CallsLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Gesprekken';

  @override
  String get back => 'Terug';

  @override
  String get unknownCaller => 'Onbekende beller';

  @override
  String incomingOn(String device) {
    return 'Inkomend gesprek op $device';
  }

  @override
  String callingOn(String device) {
    return 'Bellen vanaf $device';
  }

  @override
  String onCallOn(String device) {
    return 'In gesprek op $device';
  }

  @override
  String onHoldOn(String device) {
    return 'In de wacht op $device';
  }

  @override
  String get answer => 'Opnemen';

  @override
  String get decline => 'Weigeren';

  @override
  String get hangUp => 'Ophangen';

  @override
  String activityRinging(String caller, String device) {
    return '$caller belt $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'In gesprek met $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Bellen met $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'In de wacht met $caller';
  }

  @override
  String get silence => 'Dempen';

  @override
  String get silenced => 'Beltoon gedempt';

  @override
  String audioStays(String device) {
    return 'Het geluid blijft voorlopig op $device. Praat via $device of de headset.';
  }

  @override
  String get outcomeNoCall => 'Dat gesprek is al afgelopen.';

  @override
  String outcomeDisabled(String device) {
    return 'Gesprekken staan uit op $device. Op $device: Ferret → Meer doen → Gesprekken.';
  }

  @override
  String outcomePermission(String device) {
    return '$device heeft dit nog niet toegestaan. Op $device: Ferret → Instellingen → Naar je computer, en sta het toe onder Gesprekken.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'De Android-versie van $device kan dit niet.';
  }

  @override
  String get outcomeInvalidNumber => 'Dat lijkt niet op een telefoonnummer.';

  @override
  String outcomeFailed(String device) {
    return '$device kon dat niet doen. Probeer het op $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device heeft niet geantwoord. Controleer of het apparaat verbonden is.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Inkomend gesprek · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Gesprek op $device';
  }

  @override
  String get noticeMissedTitle => 'Gemist gesprek';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Bellen…';

  @override
  String dialerTitle(String device) {
    return 'Bellen vanaf $device';
  }

  @override
  String get numberLabel => 'Telefoonnummer';

  @override
  String get numberHint => 'Typ het nummer dat je wilt bellen';

  @override
  String get call => 'Bellen';

  @override
  String callStarted(String device) {
    return '$device belt. Het geluid blijft voorlopig op $device.';
  }

  @override
  String get dialSection => 'Nieuw gesprek';

  @override
  String get recentCalls => 'Recente gesprekken';

  @override
  String get recentEmpty => 'Geen recente gesprekken.';

  @override
  String get recentLoading => 'Recente gesprekken laden…';

  @override
  String logUnreachable(String device) {
    return '$device heeft niet geantwoord. Controleer of het apparaat verbonden is.';
  }

  @override
  String logPermission(String device) {
    return '$device laat Ferret de recente gesprekken niet lezen. Op $device: Ferret → Instellingen → Naar je computer, en sta Gespreksgeschiedenis toe onder Gesprekken.';
  }

  @override
  String logDisabled(String device) {
    return 'Gesprekken staan uit op $device. Op $device: Ferret → Meer doen → Gesprekken.';
  }

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get typeIncoming => 'Inkomend';

  @override
  String get typeOutgoing => 'Uitgaand';

  @override
  String get typeMissed => 'Gemist';

  @override
  String get typeRejected => 'Geweigerd';

  @override
  String get privateNumber => 'Privénummer';

  @override
  String get explainer => 'Zie wie er belt en neem op vanaf je computer.';

  @override
  String get explainerDetail =>
      'Android vraagt om toegang tot Telefoon, Gespreksgeschiedenis en Contacten. Gesprekken gaan alleen naar je eigen gekoppelde apparaten. Het geluid blijft voorlopig op deze telefoon.';

  @override
  String get turnOn => 'Aanzetten';

  @override
  String get turnOff => 'Uitzetten';

  @override
  String get setUp => 'Instellen';

  @override
  String get fix => 'Herstellen';

  @override
  String get phoneHomePaused =>
      'Gesprekken staan aan, maar Ferret kan de gesprekken van deze telefoon nog niet zien.';

  @override
  String get permissionOff => 'Ferret kan nog geen gesprekken zien';

  @override
  String get permissionStillOff =>
      'Nog steeds uit. Android vraagt het niet nog een keer, dus sta het toe in de instellingen van de app.';

  @override
  String get permissionHowTo =>
      'Sta Telefoon toe, zodat Ferret je computer kan laten weten wanneer er een gesprek binnenkomt.';

  @override
  String get permissionHowToSettings =>
      'Open in de instellingen van de app Rechten, dan Telefoon, en kies Toestaan. Doe hetzelfde voor Gespreksgeschiedenis en Contacten.';

  @override
  String get allow => 'Toegang toestaan';

  @override
  String get allowRest => 'De rest toestaan';

  @override
  String get openSettings => 'App-instellingen openen';

  @override
  String get openSettingsFailed =>
      'Kon Instellingen niet openen. Open Android-instellingen, dan Apps, dan Ferret, dan Rechten.';

  @override
  String get ready => 'Je computers zien de gesprekken van deze telefoon';

  @override
  String get capNumbers => 'Wie er belt, en recente gesprekken';

  @override
  String get capContacts => 'Namen en foto’s';

  @override
  String get capAnswer => 'Opnemen, weigeren en ophangen';

  @override
  String get capDial => 'Gesprekken starten vanaf je computer';

  @override
  String get audioOnPhone =>
      'Het gespreksgeluid blijft voorlopig op deze telefoon.';

  @override
  String get showIncoming => 'Inkomende gesprekken tonen';

  @override
  String get showIncomingDetail =>
      'Een melding met Opnemen en Weigeren als je telefoon overgaat.';

  @override
  String get settingsAudio =>
      'Het gespreksgeluid blijft voorlopig op de telefoon. Ferret neemt het gesprek op; jij praat via de telefoon of de headset.';

  @override
  String healthNoAnswer(String device) {
    return '$device heeft niet geantwoord';
  }

  @override
  String healthOff(String device) {
    return 'Uit op $device';
  }

  @override
  String get healthNeedsPermission =>
      'Android heeft de toegang van Ferret uitgezet';

  @override
  String healthLimited(String device) {
    return 'Toont gesprekken. Neem op via $device';
  }

  @override
  String get healthOk => 'Opnemen en weigeren';

  @override
  String get healthChecking => 'Controleren…';

  @override
  String healthOffHelp(String device) {
    return 'Op $device: Ferret → Meer doen → Gesprekken.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Open Ferret op $device en tik op Herstellen.';
  }

  @override
  String get healthLocalOffHelp =>
      'Op deze telefoon: Instellingen → Naar je computer → Gesprekken.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'Open Ferret op $device. Het volgende gesprek verschijnt daar.';
  }

  @override
  String get settingsNeedsAccess => 'Toegang nodig';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Toegang nodig op $device';
  }

  @override
  String get healthLocalOff => 'Uit op deze telefoon';

  @override
  String get healthLocalNeedsPermission =>
      'Android heeft de toegang van Ferret uitgezet';

  @override
  String healthLocalPushFailed(String device) {
    return 'Het laatste gesprek heeft $device niet bereikt';
  }

  @override
  String healthLocalOk(String device) {
    return '$device ziet de gesprekken van deze telefoon';
  }

  @override
  String get callBack => 'Terugbellen';
}
