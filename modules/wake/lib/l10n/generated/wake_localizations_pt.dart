// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class WakeLocalizationsPt extends WakeLocalizations {
  WakeLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Reativar';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get wakingButton => 'Reativando…';

  @override
  String waking(String name) {
    return 'Reativando $name… (até um minuto)';
  }

  @override
  String get didntWake => 'Não reativou';

  @override
  String get couldntSend => 'Não foi possível enviar o sinal';

  @override
  String get howToTurnOn => 'Como ativar o Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Como ativar';

  @override
  String get healthReady => 'Pode reativá-lo do repouso';

  @override
  String get healthWiredUnknown => 'Pode tentar reativá-lo pelo cabo';

  @override
  String healthWiredOff(String name) {
    return 'O Wake-on-LAN está desativado em $name';
  }

  @override
  String get healthWifiOnly => 'Só Wi-Fi: pode não reativar';

  @override
  String healthHelp(String name) {
    return 'Em $name: Ferret → Configurações → Controle → Wake-on-LAN mostra o que ativar.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'O Wake-on-LAN liga um computador em repouso quando outro dispositivo envia a ele um “pacote mágico” pela rede. O Ferret envia um quando você toca em Reativar. Antes, o computador precisa permitir isso, uma vez.';

  @override
  String helpToldTitle(String name) {
    return 'O que $name contou ao Ferret';
  }

  @override
  String get helpThisComputer => 'Este computador';

  @override
  String get cardWiredOn => 'Cabo · Wake-on-LAN ativado';

  @override
  String get cardWiredOff => 'Cabo · Wake-on-LAN desativado';

  @override
  String get cardWiredUnknown =>
      'Cabo · não dá para saber se o Wake-on-LAN está ativado';

  @override
  String get cardWifi => 'Wi-Fi · poucos computadores reativam por Wi-Fi';

  @override
  String get cardNone =>
      'Ainda não há placa de rede para reativá-lo. Abra o Ferret nele uma vez.';

  @override
  String get helpBestTitle => 'O que funciona';

  @override
  String get helpBest =>
      'Um cabo até o roteador, o computador em repouso em vez de desligado, e outro dos seus dispositivos na mesma rede. Por Wi-Fi, a maioria dos computadores não reativa: um cabo deixa isso confiável.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Ajustes do Sistema → Bateria → Opções → Ativar para acesso à rede (em um Mac de mesa: Ajustes do Sistema → Energia). Um Mac no Wi-Fi só reativa por um Bonjour Sleep Proxy, como uma Apple TV ou um HomePod na mesma rede.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Gerenciador de Dispositivos → Adaptadores de rede → sua placa Ethernet → Propriedades.\n2. Gerenciamento de Energia: ative “Permitir que este dispositivo ative o computador” e “Permitir somente que um pacote mágico ative o computador”.\n3. Avançado: defina “Wake on Magic Packet” como Habilitado.\n4. Para reativá-lo quando está desligado, desative a Inicialização rápida: Painel de Controle → Opções de Energia → Escolher o comportamento dos botões de energia.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Ative para a placa: sudo ethtool -s enp3s0 wol g (use o nome da sua placa em “ip link”).\nMantenha após reiniciar: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS ou UEFI (PCs com Windows e Linux)';

  @override
  String get helpFirmware =>
      'Pressione F2, Del ou F12 enquanto o PC liga. Ative “Wake on LAN”, “Power On by PCI-E” ou algo parecido, e desative “ErP” ou “Deep Sleep”, que cortam a energia da placa de rede.';

  @override
  String get helpIphoneTitle => 'A partir de um iPhone';

  @override
  String get helpIphone =>
      'O iOS não deixa apps transmitirem na rede, então um iPhone não consegue enviar o pacote mágico sozinho. O Ferret pede a outro dos seus dispositivos que esteja ligado, como um Mac, um PC ou o ferret-cli em um servidor doméstico, para enviar por você.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Deixar meus dispositivos reativarem $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Informa aos seus dispositivos pareados, e só a eles, o endereço (MAC) da placa de rede $_temp0, para que possam reativá-lo.';
  }

  @override
  String get settingsRelay => 'Reativar computadores para meus celulares';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Quando um dos seus celulares pede, $_temp0 envia o sinal para outro dos seus computadores nesta rede.';
  }

  @override
  String get settingsReady => 'Pronto';

  @override
  String get settingsNotReady => 'Desativado';

  @override
  String get settingsWifiOnly => 'Só Wi-Fi';
}
