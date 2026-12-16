// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class IphoneLocalizationsNl extends IphoneLocalizations {
  IphoneLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Speelt nu af op $device';
  }

  @override
  String pausedOn(String device) {
    return 'Gepauzeerd op $device';
  }

  @override
  String get play => 'Afspelen';

  @override
  String get pause => 'Pauzeren';

  @override
  String get next => 'Volgende';

  @override
  String get previous => 'Vorige';

  @override
  String get volumeUp => 'Volume omhoog';

  @override
  String get volumeDown => 'Volume omlaag';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device heeft niet geantwoord. Houd het dicht bij $_temp0 en probeer het opnieuw.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth staat uit';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Zet Bluetooth aan op $_temp0 om de meldingen en media van je iPhone hier te krijgen.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret mag Bluetooth niet gebruiken';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Sta Bluetooth toe voor Ferret in de privacy-instellingen van $_temp0 en probeer het opnieuw.';
  }

  @override
  String get problemNoDeviceTitle => 'Kies je iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Koppel hem met $_temp0 en kies hem dan in Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device deelt niet met $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Ga op $device naar Instellingen → Bluetooth, tik op ⓘ naast $_temp0 en zet Systeemmeldingen delen aan. Staat hij daar niet bij? Koppel hem opnieuw.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Bluetooth-instellingen';

  @override
  String get openFailed =>
      'Kon de Bluetooth-instellingen niet openen. Open ze via de systeeminstellingen.';

  @override
  String get setUp => 'Instellen';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get settingsEnable => 'Een iPhone verbinden';

  @override
  String get settingsEnableBody =>
      'Toont de meldingen en wat de iPhone afspeelt, via Bluetooth. Je hoeft niets op de iPhone te installeren.';

  @override
  String get worksTitle => 'Wat werkt er met een iPhone';

  @override
  String get worksBody =>
      'Meldingen zodra ze binnenkomen, met Wissen, Opnemen en Weigeren. Afspelen, pauzeren, overslaan en volume voor alles wat de iPhone afspeelt.';

  @override
  String get limitsTitle => 'Nog niet';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Berichten lezen en sturen (sms en iMessage) en gesprekken aannemen op $_temp0. Apple houdt bestanden, klembord en Handoff voor de eigen apparaten.';
  }

  @override
  String get macNoteTitle => 'Beta op een Mac';

  @override
  String get macNote =>
      'Het werkt alleen zolang macOS zelf via Bluetooth met de iPhone is verbonden, en macOS kan de meldingen van de iPhone voor zichzelf houden.';

  @override
  String get statusUnsupported =>
      'Deze computer heeft geen Bluetooth LE, en die is nodig voor de iPhone-verbinding.';

  @override
  String get statusNotConfigured =>
      'Deze versie van Ferret mag Bluetooth niet gebruiken.';

  @override
  String statusConnecting(String device) {
    return 'Verbinden met $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Verbonden met $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device is buiten bereik. Ferret maakt weer verbinding zodra het terug is.';
  }

  @override
  String statusFailed(String device) {
    return 'Kon niet met $device praten. Ferret probeert het zo opnieuw.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Niet beschikbaar op $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device is buiten bereik';
  }

  @override
  String summaryNotShared(String device) {
    return '$device deelt niet';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device deelt de meldingen niet. Ga op $device naar Instellingen → Bluetooth, tik op ⓘ naast $_temp0 en zet Systeemmeldingen delen aan.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device deelt niet wat het afspeelt met $_temp0.';
  }

  @override
  String get setupTitle => 'Koppel je iPhone';

  @override
  String get setupStepUnlock =>
      'Op de iPhone: ontgrendel hem en open Instellingen → Bluetooth. Laat dat scherm open staan.';

  @override
  String get setupStepPairWindows =>
      'Open op deze pc de Bluetooth-instellingen, kies Apparaat toevoegen → Bluetooth en kies de iPhone. Bevestig de code op beide apparaten.';

  @override
  String get setupStepPairMac =>
      'Houd de iPhone ingelogd en dicht bij deze Mac met Bluetooth aan, zodat macOS er verbinding mee maakt.';

  @override
  String get setupStepPairLinux =>
      'Deze computer verschijnt nu op de iPhone onder Andere apparaten. Tik hem daar aan en bevestig de code op beide apparaten.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Als de iPhone erom vraagt, sta dan toe dat hij meldingen toont op $_temp0.';
  }

  @override
  String get setupStepChoose => 'Kies hieronder de iPhone.';

  @override
  String get devicesTitle => 'Gekoppelde apparaten';

  @override
  String get devicesEmpty => 'Nog geen gekoppelde iPhone gevonden.';

  @override
  String get devicesRefresh => 'Opnieuw zoeken';

  @override
  String get deviceUse => 'Gebruiken';

  @override
  String get deviceConnected => 'Verbonden';

  @override
  String get deviceUnnamed => 'Apparaat zonder naam';

  @override
  String get forget => 'Een andere iPhone gebruiken';

  @override
  String get settingsNotifications => 'Meldingen tonen';

  @override
  String get settingsNotificationsBody =>
      'Alleen nieuwe. Wat al op de iPhone stond, blijft daar.';

  @override
  String get settingsMedia => 'Mediabediening';

  @override
  String get settingsMediaBody =>
      'Een kaart met wat de iPhone afspeelt, en de bediening ervan.';

  @override
  String get settingsHidePreviews => 'Inhoud van meldingen verbergen';

  @override
  String get settingsHidePreviewsBody =>
      'Toon alleen welke app het is, voor als anderen je scherm kunnen zien.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Nieuwe melding';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Wissen';

  @override
  String get actionAnswer => 'Opnemen';

  @override
  String get actionDecline => 'Weigeren';

  @override
  String get actionCallBack => 'Terugbellen';

  @override
  String get actionAccept => 'Accepteren';

  @override
  String actionFailedTitle(String device) {
    return '$device heeft niet geantwoord';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Dat is niet bij $device aangekomen. Houd het dicht bij $_temp0 en probeer het opnieuw.';
  }
}
