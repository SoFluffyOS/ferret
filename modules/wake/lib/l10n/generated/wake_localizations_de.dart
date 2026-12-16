// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class WakeLocalizationsDe extends WakeLocalizations {
  WakeLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Aufwecken';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get wakingButton => 'Wird geweckt …';

  @override
  String waking(String name) {
    return '$name wird geweckt … (bis zu einer Minute)';
  }

  @override
  String get didntWake => 'Nicht aufgewacht';

  @override
  String get couldntSend => 'Das Wecksignal konnte nicht gesendet werden';

  @override
  String get howToTurnOn => 'Wake-on-LAN einschalten';

  @override
  String get howToTurnOnShort => 'Einschalten';

  @override
  String get healthReady => 'Kann es aus dem Ruhezustand aufwecken';

  @override
  String get healthWiredUnknown => 'Kann versuchen, es per Kabel aufzuwecken';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN ist auf $name aus';
  }

  @override
  String get healthWifiOnly => 'Nur Wi-Fi: Es wacht vielleicht nicht auf';

  @override
  String healthHelp(String name) {
    return 'Auf $name: Ferret → Einstellungen → Steuerung → Wake-on-LAN zeigt, was einzuschalten ist.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN startet einen Computer im Ruhezustand, wenn ein anderes Gerät ihm ein „Magic Packet“ über das Netzwerk sendet. Ferret sendet eines, wenn du auf „Aufwecken“ tippst. Der Computer muss das vorher einmal erlauben.';

  @override
  String helpToldTitle(String name) {
    return 'Was $name Ferret gemeldet hat';
  }

  @override
  String get helpThisComputer => 'Dieser Computer';

  @override
  String get cardWiredOn => 'Kabel · Wake-on-LAN ist an';

  @override
  String get cardWiredOff => 'Kabel · Wake-on-LAN ist aus';

  @override
  String get cardWiredUnknown => 'Kabel · unklar, ob Wake-on-LAN an ist';

  @override
  String get cardWifi => 'Wi-Fi · wenige Computer wachen über Wi-Fi auf';

  @override
  String get cardNone =>
      'Noch keine Netzwerkkarte, über die er aufgeweckt werden kann. Öffne Ferret einmal darauf.';

  @override
  String get helpBestTitle => 'Was funktioniert';

  @override
  String get helpBest =>
      'Ein Kabel zum Router, ein Computer im Ruhezustand statt ausgeschaltet und ein anderes deiner Geräte im selben Netzwerk. Über Wi-Fi wachen die meisten Computer gar nicht auf: Mit einem Kabel klappt es zuverlässig.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Systemeinstellungen → Batterie → Optionen → Für Netzwerkzugriff aktivieren (bei einem Mac-Desktop: Systemeinstellungen → Energie sparen). Ein Mac im Wi-Fi wacht nur über einen Bonjour-Sleep-Proxy auf, etwa ein Apple TV oder HomePod im selben Netzwerk.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Geräte-Manager → Netzwerkadapter → deine Ethernet-Karte → Eigenschaften.\n2. Energieverwaltung: Schalte „Gerät kann den Computer aus dem Ruhezustand aktivieren“ und „Nur Magic Packet kann den Computer aus dem Ruhezustand aktivieren“ ein.\n3. Erweitert: Setze „Wake on Magic Packet“ auf „Aktiviert“.\n4. Um ihn aus dem ausgeschalteten Zustand aufzuwecken, schalte den Schnellstart aus: Systemsteuerung → Energieoptionen → Auswählen, was beim Drücken von Netzschaltern geschehen soll.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Schalte es für die Karte ein: sudo ethtool -s enp3s0 wol g (nimm den Namen deiner Karte aus „ip link“).\nBehalte es nach einem Neustart bei: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS oder UEFI (Windows- und Linux-PCs)';

  @override
  String get helpFirmware =>
      'Drücke beim Start des PCs F2, Entf oder F12. Schalte „Wake on LAN“, „Power On by PCI-E“ oder eine ähnliche Einstellung ein und schalte „ErP“ oder „Deep Sleep“ aus, die der Netzwerkkarte den Strom abschalten.';

  @override
  String get helpIphoneTitle => 'Vom iPhone aus';

  @override
  String get helpIphone =>
      'iOS erlaubt Apps nicht, im Netzwerk zu senden, deshalb kann ein iPhone das Magic Packet nicht selbst senden. Ferret bittet ein anderes deiner Geräte, das eingeschaltet ist, etwa einen Mac, einen PC oder ferret-cli auf einem Heimserver, es für dich zu senden.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Meinen Geräten erlauben, $_temp0 aufzuwecken';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Teilt deinen gekoppelten Geräten, und nur ihnen, die Adresse (MAC) der Netzwerkkarte von $_temp0 mit, damit sie ihn aufwecken können.';
  }

  @override
  String get settingsRelay => 'Computer für meine Telefone aufwecken';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return 'Wenn eines deiner Telefone fragt, sendet $_temp0 das Wecksignal an einen anderen deiner Computer in diesem Netzwerk.';
  }

  @override
  String get settingsReady => 'Bereit';

  @override
  String get settingsNotReady => 'Aus';

  @override
  String get settingsWifiOnly => 'Nur Wi-Fi';
}
