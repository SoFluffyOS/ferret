// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class WakeLocalizationsRu extends WakeLocalizations {
  WakeLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Разбудить';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get wakingButton => 'Пробуждение…';

  @override
  String waking(String name) {
    return 'Будим $name… (до минуты)';
  }

  @override
  String get didntWake => 'Не проснулся';

  @override
  String get couldntSend => 'Не удалось отправить сигнал пробуждения';

  @override
  String get howToTurnOn => 'Как включить Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Как включить';

  @override
  String get healthReady => 'Можно разбудить из режима сна';

  @override
  String get healthWiredUnknown => 'Можно попробовать разбудить по кабелю';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN выключен на $name';
  }

  @override
  String get healthWifiOnly => 'Только Wi-Fi: может не проснуться';

  @override
  String healthHelp(String name) {
    return 'На $name: Ferret → Настройки → Управление → Wake-on-LAN покажет, что нужно включить.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN запускает спящий компьютер, когда другое устройство отправляет ему по сети «магический пакет». Ferret отправляет его, когда вы нажимаете «Разбудить». Сначала компьютер нужно один раз это разрешить.';

  @override
  String helpToldTitle(String name) {
    return 'Что сообщил $name';
  }

  @override
  String get helpThisComputer => 'Этот компьютер';

  @override
  String get cardWiredOn => 'Кабель · Wake-on-LAN включён';

  @override
  String get cardWiredOff => 'Кабель · Wake-on-LAN выключен';

  @override
  String get cardWiredUnknown => 'Кабель · неизвестно, включён ли Wake-on-LAN';

  @override
  String get cardWifi => 'Wi-Fi · по Wi-Fi просыпаются немногие компьютеры';

  @override
  String get cardNone =>
      'Пока нет сетевой карты, по которой можно разбудить. Один раз откройте на нём Ferret.';

  @override
  String get helpBestTitle => 'Что работает';

  @override
  String get helpBest =>
      'Кабель до роутера, компьютер в режиме сна, а не выключенный, и другое ваше устройство в той же сети. По Wi-Fi большинство компьютеров не просыпается вообще: с кабелем всё надёжнее.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Системные настройки → Аккумулятор → Параметры → Пробуждение для доступа по сети (на настольном Mac: Системные настройки → Экономия энергии). Mac, подключённый по Wi-Fi, просыпается только через Bonjour Sleep Proxy, например Apple TV или HomePod в той же сети.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Диспетчер устройств → Сетевые адаптеры → ваша карта Ethernet → Свойства.\n2. Управление электропитанием: включите «Разрешить этому устройству выводить компьютер из ждущего режима» и «Разрешить вывод компьютера из ждущего режима только магическим пакетом».\n3. Дополнительно: для «Wake on Magic Packet» выберите «Включено».\n4. Чтобы будить выключенный компьютер, отключите быстрый запуск: Панель управления → Электропитание → Действия кнопок питания.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Включите это для карты: sudo ethtool -s enp3s0 wol g (подставьте имя своей карты из «ip link»).\nЧтобы настройка сохранилась после перезагрузки: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle =>
      'BIOS или UEFI (компьютеры с Windows и Linux)';

  @override
  String get helpFirmware =>
      'Нажмите F2, Del или F12 при запуске компьютера. Включите «Wake on LAN», «Power On by PCI-E» или похожую настройку и отключите «ErP» или «Deep Sleep», которые отключают питание сетевой карты.';

  @override
  String get helpIphoneTitle => 'С iPhone';

  @override
  String get helpIphone =>
      'iOS не позволяет приложениям рассылать пакеты по сети, поэтому iPhone не может сам отправить магический пакет. Ferret просит сделать это за него другое включённое устройство: Mac, компьютер с Windows или ferret-cli на домашнем сервере.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Разрешить моим устройствам будить $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этого Mac',
        'windows': 'этого компьютера',
        'other': 'этого компьютера',
      },
    );
    return 'Сообщает вашим подключённым устройствам, и только им, адрес (MAC) сетевой карты $_temp0, чтобы они могли его разбудить.';
  }

  @override
  String get settingsRelay => 'Будить компьютеры для моих телефонов';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'этот Mac',
        'windows': 'этот компьютер',
        'other': 'этот компьютер',
      },
    );
    return 'Когда ваш телефон просит, $_temp0 отправляет сигнал пробуждения другому вашему компьютеру в этой сети.';
  }

  @override
  String get settingsReady => 'Готово';

  @override
  String get settingsNotReady => 'Выкл.';

  @override
  String get settingsWifiOnly => 'Только Wi-Fi';
}
