// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class WakeLocalizationsEs extends WakeLocalizations {
  WakeLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Reactivar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get wakingButton => 'Reactivando…';

  @override
  String waking(String name) {
    return 'Reactivando $name… (hasta un minuto)';
  }

  @override
  String get didntWake => 'No se reactivó';

  @override
  String get couldntSend => 'No se pudo enviar la señal de reactivación';

  @override
  String get howToTurnOn => 'Cómo activar Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Cómo activar';

  @override
  String get healthReady => 'Puede reactivarse desde la suspensión';

  @override
  String get healthWiredUnknown => 'Puede intentar reactivarlo por cable';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN está desactivado en $name';
  }

  @override
  String get healthWifiOnly => 'Solo Wi-Fi: puede que no se reactive';

  @override
  String healthHelp(String name) {
    return 'En $name: Ferret → Ajustes → Control → Wake-on-LAN indica qué activar.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN enciende un equipo suspendido cuando otro dispositivo le envía un “paquete mágico” por la red. Ferret envía uno cuando tocas Reactivar. Antes, el equipo tiene que permitirlo, una sola vez.';

  @override
  String helpToldTitle(String name) {
    return 'Lo que $name le dijo a Ferret';
  }

  @override
  String get helpThisComputer => 'Este equipo';

  @override
  String get cardWiredOn => 'Cable · Wake-on-LAN activado';

  @override
  String get cardWiredOff => 'Cable · Wake-on-LAN desactivado';

  @override
  String get cardWiredUnknown =>
      'Cable · no se sabe si Wake-on-LAN está activado';

  @override
  String get cardWifi => 'Wi-Fi · pocos equipos se reactivan por Wi-Fi';

  @override
  String get cardNone =>
      'Aún no hay tarjeta de red para reactivarlo. Abre Ferret en él una vez.';

  @override
  String get helpBestTitle => 'Lo que funciona';

  @override
  String get helpBest =>
      'Un cable al router, el equipo suspendido en vez de apagado y otro de tus dispositivos en la misma red. Por Wi-Fi la mayoría de los equipos no se reactivan: con cable es fiable.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Ajustes del Sistema → Batería → Opciones → Reactivar para acceso a la red (en un Mac de sobremesa: Ajustes del Sistema → Energía). Un Mac con Wi-Fi solo se reactiva mediante un Bonjour Sleep Proxy, como un Apple TV o un HomePod en la misma red.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Administrador de dispositivos → Adaptadores de red → tu tarjeta Ethernet → Propiedades.\n2. Administración de energía: activa “Permitir que este dispositivo reactive el equipo” y “Permitir solo que un paquete mágico reactive el equipo”.\n3. Opciones avanzadas: pon “Reactivación mediante Magic Packet” en Habilitado.\n4. Para reactivarlo desde el apagado, desactiva el Inicio rápido: Panel de control → Opciones de energía → Elegir el comportamiento de los botones de inicio y apagado.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Actívalo para la tarjeta: sudo ethtool -s enp3s0 wol g (usa el nombre de tu tarjeta que muestra “ip link”).\nMantenlo tras reiniciar: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS o UEFI (PC con Windows y Linux)';

  @override
  String get helpFirmware =>
      'Pulsa F2, Supr o F12 mientras arranca el PC. Activa “Wake on LAN”, “Power On by PCI-E” o un ajuste parecido, y desactiva “ErP” o “Deep Sleep”, que cortan la corriente a la tarjeta de red.';

  @override
  String get helpIphoneTitle => 'Desde un iPhone';

  @override
  String get helpIphone =>
      'iOS no deja que las apps emitan en la red, así que un iPhone no puede enviar el paquete mágico por sí solo. Ferret se lo pide a otro de tus dispositivos que esté encendido, como un Mac, un PC o ferret-cli en un servidor doméstico, para que lo envíe por ti.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Permitir que mis dispositivos reactiven $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Indica a tus dispositivos vinculados, y solo a ellos, la dirección (MAC) de la tarjeta de red de $_temp0, para que puedan reactivarlo.';
  }

  @override
  String get settingsRelay => 'Reactivar equipos para mis teléfonos';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Cuando uno de tus teléfonos lo pide, $_temp0 envía la señal de reactivación a otro de tus equipos en esta red.';
  }

  @override
  String get settingsReady => 'Listo';

  @override
  String get settingsNotReady => 'Desactivado';

  @override
  String get settingsWifiOnly => 'Solo Wi-Fi';
}
