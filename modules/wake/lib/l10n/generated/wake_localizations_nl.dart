// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class WakeLocalizationsNl extends WakeLocalizations {
  WakeLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Wekken';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get wakingButton => 'Wekken…';

  @override
  String waking(String name) {
    return '$name wekken… (tot een minuut)';
  }

  @override
  String get didntWake => 'Werd niet wakker';

  @override
  String get couldntSend => 'Kon het wekssignaal niet versturen';

  @override
  String get howToTurnOn => 'Hoe zet je Wake-on-LAN aan';

  @override
  String get howToTurnOnShort => 'Hoe aanzetten';

  @override
  String get healthReady => 'Kan hem uit de slaapstand wekken';

  @override
  String get healthWiredUnknown => 'Kan proberen hem via de kabel te wekken';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN staat uit op $name';
  }

  @override
  String get healthWifiOnly => 'Alleen Wi-Fi: wordt misschien niet wakker';

  @override
  String healthHelp(String name) {
    return 'Op $name: Ferret → Instellingen → Bediening → Wake-on-LAN laat zien wat je moet aanzetten.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN start een computer in de slaapstand als een ander apparaat er via het netwerk een “magic packet” naartoe stuurt. Ferret stuurt er een als je op Wekken tikt. De computer moet het eerst één keer toestaan.';

  @override
  String helpToldTitle(String name) {
    return 'Wat $name aan Ferret heeft verteld';
  }

  @override
  String get helpThisComputer => 'Deze computer';

  @override
  String get cardWiredOn => 'Kabel · Wake-on-LAN staat aan';

  @override
  String get cardWiredOff => 'Kabel · Wake-on-LAN staat uit';

  @override
  String get cardWiredUnknown =>
      'Kabel · niet te zien of Wake-on-LAN aan staat';

  @override
  String get cardWifi => 'Wi-Fi · weinig computers worden via Wi-Fi wakker';

  @override
  String get cardNone =>
      'Nog geen netwerkkaart om hem mee te wekken. Open Ferret er één keer op.';

  @override
  String get helpBestTitle => 'Wat werkt';

  @override
  String get helpBest =>
      'Een kabel naar de router, in de slaapstand in plaats van uitgezet, en een ander apparaat van jou op hetzelfde netwerk. Via Wi-Fi worden de meeste computers helemaal niet wakker: met een kabel werkt het betrouwbaar.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Systeeminstellingen → Batterij → Opties → Activeren voor netwerktoegang (op een desktop-Mac: Systeeminstellingen → Energie). Een Mac op Wi-Fi wordt alleen wakker via een Bonjour Sleep Proxy, zoals een Apple TV of HomePod op hetzelfde netwerk.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Apparaatbeheer → Netwerkadapters → je ethernetkaart → Eigenschappen.\n2. Energiebeheer: zet “Dit apparaat mag de computer uit de slaapstand halen” en “Alleen een magic packet mag de computer uit de slaapstand halen” aan.\n3. Geavanceerd: zet “Wake on Magic Packet” op Enabled.\n4. Om hem na afsluiten te wekken, zet je Snel opstarten uit: Configuratiescherm → Energiebeheer → Het gedrag van de aan/uit-knoppen bepalen.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Zet het aan voor de kaart: sudo ethtool -s enp3s0 wol g (gebruik de naam van je kaart uit “ip link”).\nBehoud het na een herstart: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS of UEFI (pc’s met Windows en Linux)';

  @override
  String get helpFirmware =>
      'Druk op F2, Del of F12 terwijl de pc opstart. Zet “Wake on LAN”, “Power On by PCI-E” of een vergelijkbare instelling aan, en zet “ErP” of “Deep Sleep” uit, want die schakelen de stroom naar de netwerkkaart uit.';

  @override
  String get helpIphoneTitle => 'Vanaf een iPhone';

  @override
  String get helpIphone =>
      'iOS laat apps niet uitzenden op het netwerk, dus een iPhone kan het magic packet niet zelf versturen. Ferret vraagt een ander apparaat van jou dat aanstaat, zoals een Mac, een pc of ferret-cli op een thuisserver, het voor je te versturen.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Mijn apparaten $_temp0 laten wekken';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Geeft je gekoppelde apparaten, en alleen die, het adres (MAC) van de netwerkkaart van $_temp0, zodat ze hem kunnen wekken.';
  }

  @override
  String get settingsRelay => 'Computers wekken voor mijn telefoons';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Als een van je telefoons erom vraagt, stuurt $_temp0 het wekssignaal naar een andere computer van jou op dit netwerk.';
  }

  @override
  String get settingsReady => 'Klaar';

  @override
  String get settingsNotReady => 'Uit';

  @override
  String get settingsWifiOnly => 'Alleen Wi-Fi';
}
