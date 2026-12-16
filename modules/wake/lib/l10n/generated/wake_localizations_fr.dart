// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class WakeLocalizationsFr extends WakeLocalizations {
  WakeLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Réveiller';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get wakingButton => 'Réveil…';

  @override
  String waking(String name) {
    return 'Réveil de $name… (jusqu’à une minute)';
  }

  @override
  String get didntWake => 'Ne s’est pas réveillé';

  @override
  String get couldntSend => 'Impossible d’envoyer le signal de réveil';

  @override
  String get howToTurnOn => 'Comment activer Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Comment l’activer';

  @override
  String get healthReady => 'Peut le réveiller de la veille';

  @override
  String get healthWiredUnknown => 'Peut essayer de le réveiller par son câble';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN est désactivé sur $name';
  }

  @override
  String get healthWifiOnly =>
      'Wi-Fi seulement : il risque de ne pas se réveiller';

  @override
  String healthHelp(String name) {
    return 'Sur $name : Ferret → Réglages → Contrôle → Wake-on-LAN indique quoi activer.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN démarre un ordinateur en veille quand un autre appareil lui envoie un « paquet magique » sur le réseau. Ferret en envoie un quand vous appuyez sur Réveiller. L’ordinateur doit d’abord l’autoriser, une seule fois.';

  @override
  String helpToldTitle(String name) {
    return 'Ce que $name a dit à Ferret';
  }

  @override
  String get helpThisComputer => 'Cet ordinateur';

  @override
  String get cardWiredOn => 'Câble · Wake-on-LAN est activé';

  @override
  String get cardWiredOff => 'Câble · Wake-on-LAN est désactivé';

  @override
  String get cardWiredUnknown =>
      'Câble · impossible de savoir si Wake-on-LAN est activé';

  @override
  String get cardWifi => 'Wi-Fi · peu d’ordinateurs se réveillent par Wi-Fi';

  @override
  String get cardNone =>
      'Pas encore de carte réseau pour le réveiller. Ouvrez Ferret dessus une fois.';

  @override
  String get helpBestTitle => 'Ce qui fonctionne';

  @override
  String get helpBest =>
      'Un câble vers le routeur, un ordinateur en veille plutôt qu’éteint, et un autre de vos appareils sur le même réseau. En Wi-Fi, la plupart des ordinateurs ne se réveillent pas du tout : un câble le rend fiable.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Réglages Système → Batterie → Options → Réactiver pour l’accès au réseau (sur un Mac de bureau : Réglages Système → Énergie). Un Mac en Wi-Fi ne se réveille que par un proxy de veille Bonjour, comme une Apple TV ou un HomePod sur le même réseau.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Gestionnaire de périphériques → Cartes réseau → votre carte Ethernet → Propriétés.\n2. Gestion de l’alimentation : activez « Autoriser ce périphérique à sortir l’ordinateur du mode veille » et « Autoriser uniquement un paquet magique à sortir l’ordinateur du mode veille ».\n3. Avancé : réglez « Wake on Magic Packet » sur Activé.\n4. Pour le réveiller quand il est éteint, désactivez le démarrage rapide : Panneau de configuration → Options d’alimentation → Choisir l’action des boutons d’alimentation.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Activez-le pour la carte : sudo ethtool -s enp3s0 wol g (utilisez le nom de votre carte donné par « ip link »).\nConservez-le après un redémarrage : nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS ou UEFI (PC Windows et Linux)';

  @override
  String get helpFirmware =>
      'Appuyez sur F2, Suppr ou F12 au démarrage du PC. Activez « Wake on LAN », « Power On by PCI-E » ou un réglage similaire, et désactivez « ErP » ou « Deep Sleep », qui coupent l’alimentation de la carte réseau.';

  @override
  String get helpIphoneTitle => 'Depuis un iPhone';

  @override
  String get helpIphone =>
      'iOS ne permet pas aux applis de diffuser sur le réseau, un iPhone ne peut donc pas envoyer lui-même le paquet magique. Ferret demande à un autre de vos appareils allumés, comme un Mac, un PC ou ferret-cli sur un serveur à la maison, de l’envoyer pour vous.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Laisser mes appareils réveiller $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Indique à vos appareils associés, et à eux seuls, l’adresse (MAC) de la carte réseau de $_temp0, pour qu’ils puissent le réveiller.';
  }

  @override
  String get settingsRelay => 'Réveiller des ordinateurs pour mes téléphones';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Quand l’un de vos téléphones le demande, $_temp0 envoie le signal de réveil à un autre de vos ordinateurs sur ce réseau.';
  }

  @override
  String get settingsReady => 'Prêt';

  @override
  String get settingsNotReady => 'Désactivé';

  @override
  String get settingsWifiOnly => 'Wi-Fi seulement';
}
