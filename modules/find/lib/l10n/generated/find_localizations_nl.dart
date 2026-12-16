// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class FindLocalizationsNl extends FindLocalizations {
  FindLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Zoeken';

  @override
  String get ring => 'Laten rinkelen';

  @override
  String get foundIt => 'Gevonden';

  @override
  String get stop => 'Stoppen';

  @override
  String get ringAgain => 'Opnieuw laten rinkelen';

  @override
  String get dismiss => 'Sluiten';

  @override
  String get done => 'Gereed';

  @override
  String get ringingTitle => 'Ferret rinkelt';

  @override
  String ringingBody(String name) {
    return '$name zoekt dit apparaat.';
  }

  @override
  String get ringingMuted =>
      'Dit apparaat staat op stil, dus het trilt alleen.';

  @override
  String get ringingHere => 'Dit apparaat rinkelt';

  @override
  String findDevice(String name) {
    return '$name zoeken';
  }

  @override
  String outgoingRequesting(String name) {
    return '$name vragen te rinkelen…';
  }

  @override
  String outgoingRinging(String name) {
    return '$name rinkelt…';
  }

  @override
  String get outgoingRingingDetail =>
      'Het rinkelt maximaal 2 minuten, of tot iemand op Gevonden tikt.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name staat op stil, dus het trilt alleen. Open op $name Ferret → Instellingen → Bediening en zet Rinkelen bij stil aan.';
  }

  @override
  String outgoingFound(String name) {
    return '$name is gevonden.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name is zelf gestopt met rinkelen.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return '$name rinkelt niet meer.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name is gestopt via een ander apparaat.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name kon geen geluid afspelen.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'Controleer op $name of het geluid werkt. Laat het daarna opnieuw rinkelen.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name heeft niet geantwoord.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Controleer of $name aanstaat en op hetzelfde wifinetwerk zit. Laat het daarna opnieuw rinkelen.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name kan nog niet rinkelen.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Werk Ferret bij op $name en laat het daarna opnieuw rinkelen.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'De verbinding met $name is verbroken.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name blijft maximaal 2 minuten rinkelen, of tot iemand daar op Gevonden tikt.';
  }

  @override
  String get settingsRingOnSilent => 'Rinkelen bij stil';

  @override
  String get settingsRingOnSilentAndroid =>
      'Rinkelt op volle sterkte, ook bij stil of Niet storen. Daarna gaat het volume terug.';

  @override
  String get settingsRingOnSilentMac =>
      'Zet het volume omhoog en het geluid aan tijdens het rinkelen, en zet het daarna terug.';

  @override
  String get settingsFlashTorch => 'Zaklamp laten knipperen';

  @override
  String get settingsFlashTorchBody =>
      'Laat de zaklamp knipperen tijdens het rinkelen, zodat je het apparaat in het donker ziet.';

  @override
  String get settingsDndOn => 'Rinkelt ook bij Niet storen.';

  @override
  String get settingsDndOff => 'Toegang tot Niet storen staat uit';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Zonder die toegang rinkelt $_temp0 wel bij stil, maar blijft het stil bij Niet storen. Tik op Toestaan in Instellingen, zoek Ferret in de lijst en zet het aan.';
  }

  @override
  String get settingsDndStillOff =>
      'Nog steeds uit. Zoek Ferret in de lijst, zet het aan en kom dan terug.';

  @override
  String get settingsAllow => 'Toestaan in Instellingen';

  @override
  String get settingsOpenFailed =>
      'Kon Instellingen niet openen. Open Instellingen, dan Meldingen, dan Toegang tot Niet storen, en zet Ferret aan.';

  @override
  String get settingsFullScreenOff =>
      'Het rinkelscherm kan niet boven het vergrendelscherm verschijnen';

  @override
  String get settingsFullScreenHowTo =>
      'Je hoort het nog steeds en krijgt een melding. Sta schermvullende meldingen toe om Gevonden meteen te zien.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Deze iPad',
        'other': 'Deze iPhone',
      },
    );
    return '$_temp0 rinkelt, ook bij stil, alleen terwijl Ferret open is. iOS stopt apps kort nadat ze van het scherm zijn.';
  }

  @override
  String get settingsLimitDesktop =>
      'Rinkelt op het huidige volume. Laat het geluid aan om het te horen.';

  @override
  String get settingsLimitNoPlayer =>
      'Geen geluidsspeler gevonden, dus deze computer kan niet rinkelen. Installeer pw-play, paplay of aplay.';

  @override
  String get settingsTestRing => 'Rinkeltest';

  @override
  String get settingsTestRingBody => 'Laat dit apparaat 5 seconden rinkelen.';

  @override
  String get summaryOnSilent => 'Rinkelt bij stil';

  @override
  String get summaryQuietOnSilent => 'Blijft stil bij stil';

  @override
  String get summaryQuietInDnd => 'Stil bij Niet storen';

  @override
  String get summaryCurrentVolume => 'Rinkelt op het huidige volume';

  @override
  String get summaryWhileOpen => 'Rinkelt terwijl Ferret open is';

  @override
  String get summaryCantRing => 'Kan nog niet rinkelen';

  @override
  String healthChecking(String name) {
    return '$name controleren…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'Open op $name Ferret → Instellingen → Bediening en tik op Toestaan in Instellingen onder Rinkelen bij stil.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'Werk Ferret bij op $name.';
  }

  @override
  String healthLoud(String name) {
    return 'Rinkelt, ook bij stil';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Rinkelt, maar stil bij stil';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Rinkelt alleen terwijl Ferret open is op $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Niet storen houdt $name stil';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name heeft de laatste keer niet geantwoord';
  }

  @override
  String healthNoSound(String name) {
    return '$name kon de vorige keer geen geluid afspelen';
  }

  @override
  String healthUnsupported(String name) {
    return 'Ferret op $name heeft een update nodig';
  }

  @override
  String ringToFind(String name) {
    return '$name laten rinkelen om het te vinden';
  }
}
