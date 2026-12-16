// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class WakeLocalizationsPl extends WakeLocalizations {
  WakeLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Obudź';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get wakingButton => 'Budzenie…';

  @override
  String waking(String name) {
    return 'Budzenie: $name… (do minuty)';
  }

  @override
  String get didntWake => 'Nie obudziło się';

  @override
  String get couldntSend => 'Nie udało się wysłać sygnału budzenia';

  @override
  String get howToTurnOn => 'Jak włączyć Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Jak włączyć';

  @override
  String get healthReady => 'Może je obudzić ze stanu uśpienia';

  @override
  String get healthWiredUnknown => 'Może spróbować obudzić je przez kabel';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN jest wyłączony na urządzeniu $name';
  }

  @override
  String get healthWifiOnly => 'Tylko Wi-Fi: może się nie obudzić';

  @override
  String healthHelp(String name) {
    return 'Na urządzeniu $name: Ferret → Ustawienia → Sterowanie → Wake-on-LAN pokazuje, co włączyć.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN uruchamia uśpiony komputer, gdy inne urządzenie wyśle mu przez sieć „magiczny pakiet”. Ferret wysyła go, gdy stukniesz Obudź. Komputer musi najpierw raz na to zezwolić.';

  @override
  String helpToldTitle(String name) {
    return 'Co $name powiedziało Ferret';
  }

  @override
  String get helpThisComputer => 'Ten komputer';

  @override
  String get cardWiredOn => 'Kabel · Wake-on-LAN jest włączony';

  @override
  String get cardWiredOff => 'Kabel · Wake-on-LAN jest wyłączony';

  @override
  String get cardWiredUnknown =>
      'Kabel · nie wiadomo, czy Wake-on-LAN jest włączony';

  @override
  String get cardWifi => 'Wi-Fi · niewiele komputerów budzi się przez Wi-Fi';

  @override
  String get cardNone =>
      'Brak jeszcze karty sieciowej, którą można go obudzić. Otwórz na nim raz Ferret.';

  @override
  String get helpBestTitle => 'Co działa';

  @override
  String get helpBest =>
      'Kabel do routera, komputer uśpiony, a nie wyłączony, i inne Twoje urządzenie w tej samej sieci. Przez Wi-Fi większość komputerów w ogóle się nie budzi: kabel zapewnia niezawodność.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Ustawienia systemowe → Bateria → Opcje → Wybudzaj na potrzeby dostępu do sieci (na Macu stacjonarnym: Ustawienia systemowe → Oszczędzanie energii). Mac w sieci Wi-Fi budzi się tylko przez Bonjour Sleep Proxy, na przykład Apple TV lub HomePod w tej samej sieci.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Menedżer urządzeń → Karty sieciowe → Twoja karta Ethernet → Właściwości.\n2. Zarządzanie energią: włącz „Zezwalaj temu urządzeniu na wybudzanie komputera” i „Zezwalaj tylko pakietowi Magic Packet na wybudzanie komputera”.\n3. Zaawansowane: ustaw „Wake on Magic Packet” na Enabled.\n4. Aby budzić go po wyłączeniu, wyłącz Szybkie uruchamianie: Panel sterowania → Opcje zasilania → Wybierz działanie przycisków zasilania.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Włącz to dla karty: sudo ethtool -s enp3s0 wol g (użyj nazwy swojej karty z „ip link”).\nZachowaj to po ponownym uruchomieniu: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle =>
      'BIOS lub UEFI (komputery z Windows i Linuxem)';

  @override
  String get helpFirmware =>
      'Naciśnij F2, Del lub F12 podczas uruchamiania komputera. Włącz „Wake on LAN”, „Power On by PCI-E” lub podobne ustawienie i wyłącz „ErP” lub „Deep Sleep”, które odcinają zasilanie karty sieciowej.';

  @override
  String get helpIphoneTitle => 'Z iPhone’a';

  @override
  String get helpIphone =>
      'iOS nie pozwala aplikacjom nadawać w sieci, więc iPhone nie może sam wysłać magicznego pakietu. Ferret prosi o to inne Twoje włączone urządzenie, na przykład Maca, komputer z Windows albo `ferret-cli` na domowym serwerze.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Pozwól moim urządzeniom budzić $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Podaje Twoim sparowanym urządzeniom, i tylko im, adres karty sieciowej (MAC) $_temp0, aby mogły go obudzić.';
  }

  @override
  String get settingsRelay => 'Budź komputery dla moich telefonów';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Gdy jeden z Twoich telefonów o to poprosi, $_temp0 wysyła sygnał budzenia do innego Twojego komputera w tej sieci.';
  }

  @override
  String get settingsReady => 'Gotowe';

  @override
  String get settingsNotReady => 'Wyłączone';

  @override
  String get settingsWifiOnly => 'Tylko Wi-Fi';
}
