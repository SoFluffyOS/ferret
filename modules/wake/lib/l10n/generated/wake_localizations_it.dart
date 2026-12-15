// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class WakeLocalizationsIt extends WakeLocalizations {
  WakeLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Riattiva';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get wakingButton => 'Riattivazione…';

  @override
  String waking(String name) {
    return 'Riattivazione di $name… (fino a un minuto)';
  }

  @override
  String get didntWake => 'Non si è riattivato';

  @override
  String get couldntSend => 'Impossibile inviare il segnale di riattivazione';

  @override
  String get howToTurnOn => 'Come attivare Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Come attivare';

  @override
  String get healthReady => 'Può riattivarlo dalla sospensione';

  @override
  String get healthWiredUnknown => 'Può provare a riattivarlo via cavo';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN è disattivato su $name';
  }

  @override
  String get healthWifiOnly => 'Solo Wi-Fi: potrebbe non riattivarsi';

  @override
  String healthHelp(String name) {
    return 'Su $name: Ferret → Impostazioni → Controllo → Wake-on-LAN mostra cosa attivare.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN avvia un computer in sospensione quando un altro dispositivo gli invia un «magic packet» sulla rete. Ferret ne invia uno quando tocchi Riattiva. Prima il computer deve permetterlo, una sola volta.';

  @override
  String helpToldTitle(String name) {
    return 'Cosa ha detto $name a Ferret';
  }

  @override
  String get helpThisComputer => 'Questo computer';

  @override
  String get cardWiredOn => 'Cavo · Wake-on-LAN è attivo';

  @override
  String get cardWiredOff => 'Cavo · Wake-on-LAN è disattivato';

  @override
  String get cardWiredUnknown => 'Cavo · non si sa se Wake-on-LAN sia attivo';

  @override
  String get cardWifi => 'Wi-Fi · pochi computer si riattivano via Wi-Fi';

  @override
  String get cardNone =>
      'Ancora nessuna scheda di rete con cui riattivarlo. Apri Ferret su di esso una volta.';

  @override
  String get helpBestTitle => 'Cosa funziona';

  @override
  String get helpBest =>
      'Un cavo collegato al router, il computer in sospensione e non spento, e un altro tuo dispositivo sulla stessa rete. Via Wi-Fi la maggior parte dei computer non si riattiva affatto: un cavo lo rende affidabile.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Impostazioni di Sistema → Batteria → Opzioni → Riattiva per accesso alla rete (su un Mac desktop: Impostazioni di Sistema → Energia). Un Mac in Wi-Fi si riattiva solo tramite un Bonjour Sleep Proxy, come un Apple TV o un HomePod sulla stessa rete.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Gestione dispositivi → Schede di rete → la tua scheda Ethernet → Proprietà.\n2. Risparmio energia: attiva «Consenti al dispositivo di riattivare il computer» e «Consenti solo ai magic packet di riattivare il computer».\n3. Avanzate: imposta «Wake on Magic Packet» su Abilitato.\n4. Per riattivarlo dallo spegnimento, disattiva l’avvio rapido: Pannello di controllo → Opzioni risparmio energia → Specifica cosa fanno i pulsanti di alimentazione.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Attivalo per la scheda: sudo ethtool -s enp3s0 wol g (usa il nome della tua scheda da «ip link»).\nMantienilo dopo un riavvio: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS o UEFI (PC Windows e Linux)';

  @override
  String get helpFirmware =>
      'Premi F2, Canc o F12 all’avvio del PC. Attiva «Wake on LAN», «Power On by PCI-E» o un’impostazione simile, e disattiva «ErP» o «Deep Sleep», che tolgono l’alimentazione alla scheda di rete.';

  @override
  String get helpIphoneTitle => 'Da un iPhone';

  @override
  String get helpIphone =>
      'iOS non permette alle app di trasmettere in broadcast sulla rete, quindi un iPhone non può inviare da solo il magic packet. Ferret lo chiede a un altro dei tuoi dispositivi acceso, come un Mac, un PC o ferret-cli su un server di casa, che lo invia per te.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Permetti ai miei dispositivi di riattivare $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Comunica ai tuoi dispositivi accoppiati, e solo a loro, l’indirizzo (MAC) della scheda di rete di $_temp0, così possono riattivarlo.';
  }

  @override
  String get settingsRelay => 'Riattiva i computer per i miei telefoni';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Quando uno dei tuoi telefoni lo chiede, $_temp0 invia il segnale di riattivazione a un altro dei tuoi computer su questa rete.';
  }

  @override
  String get settingsReady => 'Pronto';

  @override
  String get settingsNotReady => 'Disattivato';

  @override
  String get settingsWifiOnly => 'Solo Wi-Fi';
}
