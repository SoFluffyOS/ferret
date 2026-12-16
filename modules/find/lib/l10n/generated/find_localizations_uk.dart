// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class FindLocalizationsUk extends FindLocalizations {
  FindLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Знайти';

  @override
  String get ring => 'Подзвонити';

  @override
  String get foundIt => 'Знайшов';

  @override
  String get stop => 'Зупинити';

  @override
  String get ringAgain => 'Подзвонити ще раз';

  @override
  String get dismiss => 'Закрити';

  @override
  String get done => 'Готово';

  @override
  String get ringingTitle => 'Ferret дзвонить';

  @override
  String ringingBody(String name) {
    return '$name шукає цей пристрій.';
  }

  @override
  String get ringingMuted =>
      'На цьому пристрої вимкнено звук, тому він лише вібрує.';

  @override
  String get ringingHere => 'Цей пристрій дзвонить';

  @override
  String findDevice(String name) {
    return 'Знайти $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Запит до $name: подзвонити…';
  }

  @override
  String outgoingRinging(String name) {
    return 'Дзвінок на $name…';
  }

  @override
  String get outgoingRingingDetail =>
      'Дзвонить до 2 хвилин або доки хтось не торкнеться «Знайшов».';

  @override
  String outgoingRingingMuted(String name) {
    return 'На $name вимкнено звук, тому він лише вібрує. На $name відкрийте Ferret → Налаштування → Керування й увімкніть «Дзвінок без звуку».';
  }

  @override
  String outgoingFound(String name) {
    return '$name знайдено.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name перестав дзвонити сам.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Дзвінок на $name зупинено.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name зупинено з іншого пристрою.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name не зміг відтворити звук.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'На $name перевірте, чи працює звук. Потім подзвоніть ще раз.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name не відповів.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Переконайтеся, що $name увімкнено й він у тій самій мережі Wi-Fi, а потім подзвоніть ще раз.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name поки що не вміє дзвонити.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Оновіть Ferret на $name, а потім подзвоніть ще раз.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Зʼєднання з $name втрачено.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name дзвонить далі до 2 хвилин або доки хтось там не торкнеться «Знайшов».';
  }

  @override
  String get settingsRingOnSilent => 'Дзвінок без звуку';

  @override
  String get settingsRingOnSilentAndroid =>
      'Дзвонить на повну гучність, навіть коли звук вимкнено або ввімкнено «Не турбувати». Потім гучність повертається.';

  @override
  String get settingsRingOnSilentMac =>
      'Під час дзвінка збільшує гучність і вмикає звук, а потім повертає як було.';

  @override
  String get settingsFlashTorch => 'Блимати ліхтариком';

  @override
  String get settingsFlashTorchBody =>
      'Під час дзвінка блимає ліхтариком, щоб ви помітили пристрій у темряві.';

  @override
  String get settingsDndOn => 'Дзвонить навіть у режимі «Не турбувати».';

  @override
  String get settingsDndOff => 'Доступ до режиму «Не турбувати» вимкнено';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'цей планшет',
        'other': 'цей телефон',
      },
    );
    return 'Без нього $_temp0 дзвонить без звуку, але мовчить у режимі «Не турбувати». Торкніться «Дозволити в налаштуваннях», знайдіть Ferret у списку й увімкніть.';
  }

  @override
  String get settingsDndStillOff =>
      'Досі вимкнено. Знайдіть Ferret у списку, увімкніть його й поверніться.';

  @override
  String get settingsAllow => 'Дозволити в налаштуваннях';

  @override
  String get settingsOpenFailed =>
      'Не вдалося відкрити налаштування. Відкрийте «Налаштування», потім «Сповіщення», потім «Доступ до режиму Не турбувати» й увімкніть Ferret.';

  @override
  String get settingsFullScreenOff =>
      'Екран дзвінка не може відображатися на екрані блокування';

  @override
  String get settingsFullScreenHowTo =>
      'Ви все одно почуєте звук і отримаєте сповіщення. Дозвольте повноекранні сповіщення, щоб одразу бачити «Знайшов».';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Цей iPad',
        'other': 'Цей iPhone',
      },
    );
    return '$_temp0 дзвонить, навіть коли звук вимкнено, лише поки Ferret відкрито. iOS зупиняє застосунки невдовзі після того, як вони залишають екран.';
  }

  @override
  String get settingsLimitDesktop =>
      'Дзвонить на поточній гучності. Залиште звук увімкненим, щоб почути.';

  @override
  String get settingsLimitNoPlayer =>
      'Програвач звуку не знайдено, тому цей компʼютер не може дзвонити. Установіть pw-play, paplay або aplay.';

  @override
  String get settingsTestRing => 'Пробний дзвінок';

  @override
  String get settingsTestRingBody => 'Цей пристрій дзвонить 5 секунд.';

  @override
  String get summaryOnSilent => 'Дзвонить без звуку';

  @override
  String get summaryQuietOnSilent => 'Мовчить без звуку';

  @override
  String get summaryQuietInDnd => 'Мовчить у режимі «Не турбувати»';

  @override
  String get summaryCurrentVolume => 'Дзвонить на поточній гучності';

  @override
  String get summaryWhileOpen => 'Дзвонить, поки Ferret відкрито';

  @override
  String get summaryCantRing => 'Поки що не може дзвонити';

  @override
  String healthChecking(String name) {
    return 'Перевірка $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'На $name відкрийте Ferret → Налаштування → Керування й торкніться «Дозволити в налаштуваннях» під «Дзвінок без звуку».';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'На $name оновіть Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Дзвонить, навіть коли звук вимкнено';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Дзвонить, але мовчить без звуку';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Дзвонить, лише поки Ferret відкрито на $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Режим «Не турбувати» вимикає звук на $name';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name не відповів на останній дзвінок';
  }

  @override
  String healthNoSound(String name) {
    return '$name минулого разу не зміг відтворити звук';
  }

  @override
  String healthUnsupported(String name) {
    return 'Потрібне оновлення Ferret на $name';
  }

  @override
  String ringToFind(String name) {
    return 'Подзвонити на $name, щоб знайти';
  }
}
