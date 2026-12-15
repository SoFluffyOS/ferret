// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class ScriptingLocalizationsUk extends ScriptingLocalizations {
  ScriptingLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Скрипти';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Сповіщення від скрипта на $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Дозволити скриптам на $device показувати тут сповіщення';
  }

  @override
  String get permissionDetail =>
      'Для ferret-cli notify. Вимкнено, доки ви не ввімкнете.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'цьому Mac',
        'windows': 'цьому ПК',
        'other': 'цьому компʼютері',
      },
    );
    return 'Скрипти на $_temp0 можуть стежити за діями Ferret за допомогою ferret-cli watch і реагувати на них за допомогою хуків: виконуваного файлу з назвою події, наприклад device.connected, у папці нижче.';
  }

  @override
  String get hooksFolder => 'Папка хуків';

  @override
  String get hooksNone => 'Хуків поки що немає.';

  @override
  String hooksActive(String events) {
    return 'Хуки, що запускаються: $events';
  }

  @override
  String get hooksPrivacy =>
      'Хуки ніколи не отримують скопійованого тексту чи тексту сповіщень і не отримують імен, поки попередній перегляд з цього пристрою вимкнено.';

  @override
  String get copyPath => 'Копіювати шлях';

  @override
  String get checkAgain => 'Перевірити ще раз';

  @override
  String failureTitle(String source) {
    return '$source не зміг це зробити';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret не зміг звʼязатися з $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device зараз не підʼєднано.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Немає пристрою з парою під назвою $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Назві $device відповідає кілька пристроїв. Вкажіть більше від назви.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device ще не приймає сповіщення від скриптів тут.';
  }

  @override
  String failureUnknownAction(String device) {
    return 'На $device немає дії з такою назвою.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'На $device нічого не відтворюється.';
  }

  @override
  String failureLockOff(String device) {
    return '$device не дозволяє цьому телефону себе блокувати.';
  }

  @override
  String get failurePaused => 'Ferret призупинено.';

  @override
  String failureBusy(String device) {
    return '$device зайнятий. Спробуйте за мить.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device не може цього зробити.';
  }

  @override
  String get failureOther => 'Не вдалося. Перевірте налаштування дії.';
}
