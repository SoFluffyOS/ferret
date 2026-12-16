// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class WakeLocalizationsUk extends WakeLocalizations {
  WakeLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'Розбудити';

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String get wakingButton => 'Пробудження…';

  @override
  String waking(String name) {
    return 'Пробудження $name… (до хвилини)';
  }

  @override
  String get didntWake => 'Не прокинувся';

  @override
  String get couldntSend => 'Не вдалося надіслати сигнал пробудження';

  @override
  String get howToTurnOn => 'Як увімкнути Wake-on-LAN';

  @override
  String get howToTurnOnShort => 'Як увімкнути';

  @override
  String get healthReady => 'Може розбудити зі сну';

  @override
  String get healthWiredUnknown => 'Може спробувати розбудити через кабель';

  @override
  String healthWiredOff(String name) {
    return 'Wake-on-LAN вимкнено на $name';
  }

  @override
  String get healthWifiOnly => 'Лише Wi-Fi: може не прокинутися';

  @override
  String healthHelp(String name) {
    return 'На $name: Ferret → Налаштування → Керування → Wake-on-LAN показує, що потрібно ввімкнути.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN запускає компʼютер зі сну, коли інший пристрій надсилає йому «магічний пакет» через мережу. Ferret надсилає його, коли ви торкаєтеся «Розбудити». Спершу компʼютер має це дозволити, один раз.';

  @override
  String helpToldTitle(String name) {
    return 'Що $name повідомив Ferret';
  }

  @override
  String get helpThisComputer => 'Цей компʼютер';

  @override
  String get cardWiredOn => 'Кабель · Wake-on-LAN увімкнено';

  @override
  String get cardWiredOff => 'Кабель · Wake-on-LAN вимкнено';

  @override
  String get cardWiredUnknown => 'Кабель · невідомо, чи ввімкнено Wake-on-LAN';

  @override
  String get cardWifi =>
      'Wi-Fi · лише деякі компʼютери прокидаються через Wi-Fi';

  @override
  String get cardNone =>
      'Поки що немає мережевої картки, за допомогою якої його можна розбудити. Один раз відкрийте на ньому Ferret.';

  @override
  String get helpBestTitle => 'Що працює';

  @override
  String get helpBest =>
      'Кабель до маршрутизатора, сон замість вимкнення та інший ваш пристрій у тій самій мережі. Через Wi-Fi більшість компʼютерів не прокидається взагалі: кабель робить усе надійним.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      'Системні параметри → Акумулятор → Параметри → Прокидатися для доступу до мережі (на настільному Mac: Системні параметри → Енергія). Mac у мережі Wi-Fi прокидається лише через Bonjour Sleep Proxy, наприклад Apple TV або HomePod у тій самій мережі.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. Диспетчер пристроїв → Мережеві адаптери → ваша карта Ethernet → Властивості.\n2. Керування живленням: увімкніть «Дозволити цьому пристрою виводити компʼютер зі стану сну» і «Дозволити виводити компʼютер зі стану сну лише магічному пакету».\n3. Додатково: установіть «Wake on Magic Packet» у значення «Увімкнено».\n4. Щоб будити з вимкненого стану, вимкніть швидкий запуск: Панель керування → Електроживлення → Дії кнопок живлення.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'Увімкніть його для карти: sudo ethtool -s enp3s0 wol g (використайте назву вашої карти з «ip link»).\nЗбережіть після перезавантаження: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS або UEFI (ПК із Windows і Linux)';

  @override
  String get helpFirmware =>
      'Натисніть F2, Del або F12 під час запуску ПК. Увімкніть «Wake on LAN», «Power On by PCI-E» або подібний параметр і вимкніть «ErP» чи «Deep Sleep», які відключають живлення мережевої картки.';

  @override
  String get helpIphoneTitle => 'З iPhone';

  @override
  String get helpIphone =>
      'iOS не дозволяє застосункам розсилати дані в мережі, тому iPhone не може сам надіслати магічний пакет. Ferret просить це зробити інший ваш увімкнений пристрій, наприклад Mac, ПК або ferret-cli на домашньому сервері.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Дозволити моїм пристроям будити $_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цього Mac',
        'windows': 'цього ПК',
        'other': 'цього компʼютера',
      },
    );
    return 'Повідомляє вашим пристроям із парою, і лише їм, адресу (MAC) мережевої картки $_temp0, щоб вони могли його розбудити.';
  }

  @override
  String get settingsRelay => 'Будити компʼютери для моїх телефонів';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цей Mac',
        'windows': 'цей ПК',
        'other': 'цей компʼютер',
      },
    );
    return 'Коли один із ваших телефонів просить, $_temp0 надсилає сигнал пробудження іншому вашому компʼютеру в цій мережі.';
  }

  @override
  String get settingsReady => 'Готово';

  @override
  String get settingsNotReady => 'Вимкнено';

  @override
  String get settingsWifiOnly => 'Лише Wi-Fi';
}
