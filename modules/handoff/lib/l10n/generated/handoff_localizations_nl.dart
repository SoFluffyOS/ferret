// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class HandoffLocalizationsNl extends HandoffLocalizations {
  HandoffLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Verdergaan';

  @override
  String get cardTitle => 'Verdergaan';

  @override
  String continueFrom(String title, String device) {
    return 'Verdergaan met “$title” van $device';
  }

  @override
  String get open => 'Open';

  @override
  String get dismiss => 'Sluiten';

  @override
  String get cancel => 'Annuleren';

  @override
  String get openFailed =>
      'Dit apparaat kan dat niet openen. Misschien is er een app nodig die hier niet is geïnstalleerd.';

  @override
  String get openDeferred => 'Open Ferret om verder te gaan.';

  @override
  String get actionSendLink => 'Een link sturen…';

  @override
  String get actionSendCurrentPage => 'Huidige pagina sturen';

  @override
  String sendLinkTitle(String device) {
    return 'Sturen naar $device';
  }

  @override
  String get sendLinkLabel => 'Link of tekst';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Versturen';

  @override
  String get sendEmpty => 'Niets om te sturen. Plak een link of wat tekst.';

  @override
  String sendOpened(String device) {
    return 'Geopend op $device';
  }

  @override
  String sendSuggested(String device) {
    return 'Tik op $device op de melding om het te openen.';
  }

  @override
  String sendFailed(String device) {
    return '$device kon het niet openen. Misschien is daar een app nodig die niet is geïnstalleerd.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Kon $device niet bereiken. Controleer of het apparaat aanstaat en op hetzelfde wifinetwerk zit.';
  }

  @override
  String get currentPageNone =>
      'Geen browserpagina gevonden. Open een pagina in Safari of een Chromium-browser en probeer het opnieuw.';

  @override
  String get currentPageDenied =>
      'macOS heeft Ferret geblokkeerd om je browser te lezen. Sta het toe in Systeeminstellingen, Privacy en beveiliging, Automatisering.';

  @override
  String get currentPageFailed =>
      'Kon de browserpagina niet lezen. Probeer het opnieuw, of stuur de link met “Een link sturen…”.';

  @override
  String get settingsPassive => 'Voorstellen waar ik mee bezig ben';

  @override
  String get settingsPassiveBody =>
      'Je andere apparaten bieden stilletjes aan om verder te gaan met de pagina waar je op zit. Voorstellen verdwijnen na 5 minuten.';

  @override
  String get settingsOpenAutomatically => 'Gestuurde links direct openen';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Als dit uit staat, wachten dingen die hierheen zijn gestuurd in een melding tot je ze opent.';

  @override
  String get settingsBrowserTab => 'De huidige browserpagina lezen';

  @override
  String get settingsBrowserTabBody =>
      'Voegt “Huidige pagina sturen” toe en stelt de pagina voor die je verlaat. macOS vraagt het één keer per browser.';

  @override
  String get settingsAssistantTitle => 'Verdergaan vanuit elke app';

  @override
  String get settingsAssistantBody =>
      'Maak Ferret je digitale assistent. Houd dan op elk scherm de thuisknop ingedrukt (of veeg omhoog vanuit een hoek onderin) om het naar een ander apparaat te sturen. Zet op dezelfde instellingenpagina “Tekst van scherm gebruiken” aan.';

  @override
  String get settingsAssistantOn => 'Ferret is je assistent';

  @override
  String get settingsAssistantOff => 'Ferret is nog niet je assistent';

  @override
  String get settingsAssistantOpen => 'Assistentinstellingen';

  @override
  String get settingsShareHint =>
      'Je kunt ook elke link delen via “Versturen met Ferret” en “Openen op…” kiezen.';

  @override
  String get summaryPassive => 'Stelt de pagina voor waar je op zit';

  @override
  String get summarySendsOnly => 'Alleen wat je stuurt';

  @override
  String get summaryBrowserOff => 'Uit';

  @override
  String get summaryNoBrowser => 'Nog geen browser';

  @override
  String healthUnsupported(String name) {
    return 'Ferret op $name heeft een update nodig';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Links van $name worden direct geopend';
  }

  @override
  String healthWaits(String name) {
    return 'Links van $name wachten in een melding';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name heeft de laatste link die je stuurde niet ontvangen';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'Open Ferret op $name en stuur de link opnieuw.';
  }

  @override
  String noticeTitle(String title) {
    return 'Verdergaan met “$title”';
  }

  @override
  String noticeFrom(String device) {
    return 'Van $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Tekst gekopieerd van $device';
  }

  @override
  String noticeSent(String device) {
    return 'Verstuurd naar $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Kon niet naar $device sturen';
  }

  @override
  String get noticeNotSentBody =>
      'Controleer of het apparaat aanstaat en op hetzelfde wifinetwerk zit, en deel het opnieuw.';

  @override
  String get noticeNothingToSend =>
      'Er was niets om mee verder te gaan in wat je hebt gedeeld.';

  @override
  String get pickDeviceTitle => 'Verdergaan op';

  @override
  String get pickDeviceEmpty =>
      'Er is nu geen apparaat verbonden. Open Ferret op je andere apparaat, op hetzelfde wifinetwerk.';

  @override
  String get back => 'Terug';

  @override
  String browserPairTitle(String browser) {
    return '$browser toestaan om Ferret te gebruiken?';
  }

  @override
  String browserPairBody(String code) {
    return 'Controleer of je browser $code toont. Daarna kan de browser tabbladen naar je apparaten sturen en de pagina’s openen die zij hierheen sturen.';
  }

  @override
  String get browserPairAllow => 'Toestaan';

  @override
  String get browserPairDeny => 'Niet toestaan';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Code $code. Open Ferret om het toe te staan.';
  }

  @override
  String get settingsBrowserBridge => 'Browserextensie';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Laat de Ferret-extensie in Chrome, Edge, Brave of Firefox tabbladen sturen en pagina’s van je apparaten openen. Hij luistert alleen op $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Om nog een browser toe te voegen, koppel je via de instellingenpagina van de extensie.';

  @override
  String get browserBridgeFailed =>
      'Ferret kon de browserverbinding niet starten. Misschien draait er al een andere Ferret: sluit die af en probeer het opnieuw.';

  @override
  String get browserBridgeRetry => 'Opnieuw proberen';

  @override
  String get browserClientsEmpty =>
      'Nog geen browser. Installeer de extensie, open de instellingen en kies “Koppelen met Ferret”.';

  @override
  String get browserClientConnected => 'Verbonden';

  @override
  String get browserClientOffline => 'Niet verbonden';

  @override
  String get browserClientRemove => 'Verwijderen';

  @override
  String continueUntitledFrom(String device) {
    return 'Verdergaan van $device';
  }

  @override
  String get settingsHistory => 'Geschiedenis';

  @override
  String get settingsHistoryBody =>
      'Wat je tussen apparaten hebt voortgezet, maximaal 30 dagen op dit apparaat bewaard.';

  @override
  String get settingsHistoryClear => 'Wissen';

  @override
  String healthLastOpenFailed(String name) {
    return '$name kon de laatste link die je stuurde niet openen';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Hij wacht in Activiteit op $name, met Kopiëren en Open.';
  }

  @override
  String get copy => 'Kopiëren';

  @override
  String get copied => 'Gekopieerd';

  @override
  String activityReceived(String device) {
    return 'Van $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Kon niet openen wat $device stuurde';
  }

  @override
  String activitySent(String device) {
    return 'Verstuurd naar $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device kon het niet openen';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Kon “$title” niet openen';
  }
}
