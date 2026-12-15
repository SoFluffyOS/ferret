// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class ClipboardLocalizationsNl extends ClipboardLocalizations {
  ClipboardLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Klembord';

  @override
  String sentTo(String devices) {
    return 'Verstuurd naar $devices';
  }

  @override
  String get sentNowhere => 'Hier gekopieerd, geen apparaat verbonden';

  @override
  String get sentWaiting => 'Wachten tot een apparaat verbinding maakt';

  @override
  String sentWhenBack(String devices) {
    return 'Verstuurd naar $devices toen het weer online was';
  }

  @override
  String get skippedSensitive => 'Niet gesynchroniseerd: als privé gemarkeerd';

  @override
  String get skippedImagesOff =>
      'Niet gesynchroniseerd: afbeeldingen staan uit';

  @override
  String get skippedTooLarge => 'Niet gesynchroniseerd: te groot';

  @override
  String writeFailed(String device) {
    return 'Van $device, nog niet op dit klembord. Tik op Kopiëren.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Gekopieerd op $device';
  }

  @override
  String get activityNotSent => 'Klembord niet verstuurd';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => 'Afbeelding';

  @override
  String get privateCleared => 'Privé-item, uit het geheugen gewist';

  @override
  String get privateHidden => 'Privé-item';

  @override
  String get copy => 'Kopiëren';

  @override
  String get copied => 'Gekopieerd';

  @override
  String get sendClipboard => 'Klembord versturen';

  @override
  String get offerBackgroundSend =>
      'Verstuur wat je kopieert automatisch, ook op de achtergrond.';

  @override
  String get offerTurnOn => 'Aanzetten';

  @override
  String get offerTile =>
      'Verstuur je klembord met één tik via de Ferret-tegel in Snelle instellingen.';

  @override
  String get offerAddTile => 'Tegel toevoegen';

  @override
  String get resultSent => 'Verstuurd.';

  @override
  String get resultNothingToSend =>
      'Het klembord is leeg, of bevat iets anders dan tekst of een afbeelding.';

  @override
  String get resultDuplicate => 'Al verstuurd.';

  @override
  String get resultSensitive =>
      'Niet verstuurd: de app waaruit je kopieerde heeft het als privé gemarkeerd. Zet Wachtwoorden meenemen aan in Instellingen → Klembord om deze te versturen.';

  @override
  String get resultImagesOff =>
      'Niet verstuurd: afbeeldingen staan uit. Zet Afbeeldingen aan in Instellingen → Klembord om ze te versturen.';

  @override
  String get resultTooLarge => 'Niet verstuurd: het is groter dan de limiet.';

  @override
  String get resultNoDevices =>
      'Er is geen apparaat verbonden. Open Ferret op je andere apparaat, op hetzelfde wifinetwerk.';

  @override
  String get resultFailed =>
      'Kon je apparaten niet bereiken. Controleer of ze op hetzelfde wifinetwerk zitten en probeer het opnieuw.';

  @override
  String get summarySyncs => 'Synchroniseert automatisch';

  @override
  String get summarySends => 'Verstuurt automatisch';

  @override
  String get summaryByHand => 'Zelf versturen';

  @override
  String get healthSyncs => 'Synchroniseert automatisch';

  @override
  String get healthByHand => 'Zelf versturen';

  @override
  String healthOnlyHereSends(String name) {
    return 'Verstuurt automatisch. $name verstuurt zelf.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name verstuurt automatisch. Verstuur zelf vanaf hier.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Ferret op $name heeft een update nodig';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Versturen op de achtergrond is gestopt: Shizuku of root staat niet meer aan. Stel het opnieuw in via Instellingen → Bediening → Power-ups.';

  @override
  String get settingsAutoSend => 'Automatisch versturen';

  @override
  String get settingsAutoSendBody =>
      'Verstuur wat je hier kopieert naar je verbonden apparaten.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Deze tablet',
        'other': 'Deze telefoon',
      },
    );
    return '$_temp0 staat dit alleen toe voor wat je binnen Ferret kopieert. Gebruik Klembord versturen voor de rest.';
  }

  @override
  String get settingsBackgroundSend =>
      'Automatisch versturen op de achtergrond';

  @override
  String get settingsBackgroundSendBody =>
      'Verstuur tekst die je in elke app kopieert, ook als Ferret gesloten is. Gebruikt je power-up (Shizuku of root). Afbeeldingen vragen nog steeds Klembord versturen.';

  @override
  String get settingsWhyManual => 'Waarom Klembord versturen?';

  @override
  String get settingsWhyManualAndroid =>
      'Android laat apps je klembord niet op de achtergrond lezen. Kopieer, en tik dan op Klembord versturen in Ferret, in de melding of in de tegel in Snelle instellingen.';

  @override
  String get settingsWhyManualIos =>
      'Een iPhone laat apps je klembord alleen lezen als jij erom vraagt. Kopieer, en tik dan op Klembord versturen.';

  @override
  String get settingsBackgroundSendLocked =>
      'Vraagt Shizuku of root. Stel er een in via Instellingen → Bediening → Power-ups.';

  @override
  String get settingsAutoReceive => 'Automatisch ontvangen';

  @override
  String get settingsAutoReceiveBody =>
      'Zet wat je apparaten sturen meteen op dit klembord. Als dit uit staat, tik je op Kopiëren naast wat er is binnengekomen.';

  @override
  String get settingsImages => 'Afbeeldingen';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Synchroniseer gekopieerde afbeeldingen tot $megabytes MB.';
  }

  @override
  String get settingsSensitive => 'Wachtwoorden meenemen';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Standaard uit: gekopieerde wachtwoorden worden overgeslagen. Als het aan staat, worden ze gesynchroniseerd en na $_temp0 gewist.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items in de geschiedenis, alleen in het geheugen.',
      one: '1 item in de geschiedenis, alleen in het geheugen.',
      zero: 'De geschiedenis is leeg. Ze blijft in het geheugen, nooit op de schijf.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Geschiedenis wissen';

  @override
  String get settingsWhyManualWayland =>
      'Onder Wayland hoort alleen het voorste venster van een nieuwe kopie. GNOME heeft daar geen omweg voor, dus Ferret verstuurt wat je kopieerde zodra het venster weer vooraan staat, of als je Klembord versturen kiest bij een apparaat of in het systeemvak. Installeer op KDE Plasma en Sway wl-clipboard (2.3 of nieuwer op Plasma 6.5 en later), dan let Ferret zelf op.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Op deze desktop worden kopieën verstuurd zolang het venster van Ferret vooraan staat. Gebruik Klembord versturen voor de rest.';

  @override
  String get recentClips => 'Recent gekopieerd';

  @override
  String get recentClipsMenu => 'Recent gekopieerd…';

  @override
  String get recentClipsEmpty =>
      'Nog niets gekopieerd. Wat je hier of op je apparaten kopieert, verschijnt hier.';

  @override
  String get recentClipsNote =>
      'De laatste 20, in het geheugen bewaard tot je Ferret afsluit. Privé-items verschijnen hier nooit.';

  @override
  String recentClipsKeys(String keys) {
    return 'Open dit vanuit elke app met $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'Van $device';
  }

  @override
  String get recentCopiedHere => 'Hier gekopieerd';

  @override
  String get recentHidden =>
      'Voorvertoningen van dit apparaat zijn hier verborgen. Kopiëren werkt nog steeds.';

  @override
  String get recentClipsDrag =>
      'Sleep er een naar een app om het daar neer te zetten.';
}
