// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class ShelfLocalizationsUk extends ShelfLocalizations {
  ShelfLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Полиця';

  @override
  String get barEmpty => 'Перетягніть сюди, щоб зберегти на потім';

  @override
  String get barDropOver => 'Відпустіть, щоб зберегти';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента, приховано',
      many: '$count елементів, приховано',
      few: '$count елементи, приховано',
      one: '$count елемент, приховано',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Відкрити список';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Витягнути все: $count',
      one: 'Витягнути',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усі $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Очистити';

  @override
  String get clearTooltip => 'Зняти все з полиці';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очистити $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зняти з полиці всі елементи: $count. Файли залишаються на місці.',
      one: 'Зняти з полиці. Файл залишається на місці.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Скасувати';

  @override
  String get remove => 'Вилучити';

  @override
  String removeTooltip(String name) {
    return 'Зняти «$name» з полиці';
  }

  @override
  String get quickLook => 'Швидкий перегляд';

  @override
  String get showInFinder => 'Показати у Finder';

  @override
  String get copy => 'Копіювати';

  @override
  String get missing => 'Переміщено або видалено';

  @override
  String get kindFile => 'Файл';

  @override
  String get kindFolder => 'Папка';

  @override
  String get kindImage => 'Зображення';

  @override
  String get kindText => 'Текст';

  @override
  String get kindLink => 'Посилання';

  @override
  String get copiedHere => 'Скопійовано';

  @override
  String get droppedHere => 'Перетягнуто';

  @override
  String fromDevice(String name) {
    return 'З $name';
  }

  @override
  String get hiddenItem => 'Приховано';

  @override
  String get empty => 'На полиці поки нічого немає';

  @override
  String get emptyNote =>
      'Перетягуйте файли, фото, текст або посилання на поле внизу. Усе залишається на цьому компʼютері.';

  @override
  String get hiddenNote =>
      'Приховано, поки на цьому компʼютері вимкнено приватний перегляд.';

  @override
  String get dragNote =>
      'Перетягніть що завгодно в інший застосунок або на пристрій, щоб надіслати. Пробіл показує перегляд.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вибрано: $count',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Зберігати копії';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Усе, що ви копіюєте тут або на інших пристроях, також потрапляє на полицю, доки ви не закриєте Ferret. Паролі — ніколи.',
        'day': 'Усе, що ви копіюєте тут або на інших пристроях, також потрапляє на полицю на одну добу. Паролі — ніколи.',
        'other': 'Усе, що ви копіюєте тут або на інших пристроях, також потрапляє на полицю на 7 днів. Паролі — ніколи.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Тут залишається лише те, що ви перетягнули. Ferret не стежить за вашим буфером обміну заради полиці.';

  @override
  String get copiesFor => 'Зберігати';

  @override
  String get copiesForTooltip =>
      'Як довго копії залишаються на полиці. Те, що ви перетягнули, залишається, доки ви його не знімете.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'До закриття',
        'day': '1 добу',
        'other': '7 днів',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Доки ви не закриєте Ferret',
        'day': 'Одну добу',
        'other': '7 днів',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Зберігає копії';

  @override
  String get summaryDropped => 'Лише перетягнуте';

  @override
  String get back => 'Назад';

  @override
  String get reachTitle => 'Під час перетягування';

  @override
  String get springOpen => 'Відкривати при наведенні';

  @override
  String get springOpenBody =>
      'Затримайте перетягування над значком у смузі меню, і Ferret відкриється з полицею після затримки відкриття вашого Mac.';

  @override
  String get boxOnDrag => 'Поле під час перетягування';

  @override
  String get boxOnDragBody =>
      'Невелика полиця висувається збоку екрана, коли ви перетягуєте файли чи фото. Утримуйте fn, щоб один раз її пропустити.';

  @override
  String get boxShows => 'Показувати';

  @override
  String get boxShowsTooltip =>
      'Коли поле висувається: коли перетягування наближається до краю екрана або одразу, щойно ви починаєте перетягувати.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'На краю',
        'other': 'Одразу',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Коли я тягну до краю',
        'other': 'Щойно я починаю тягнути',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Струснути, щоб показати';

  @override
  String get shakeBody =>
      'Струсніть вказівник під час перетягування, і полиця зʼявиться поруч із ним.';

  @override
  String get sensitivity => 'Чутливість';

  @override
  String get sensitivityTooltip =>
      'Наскільки сильно треба струшувати. Висока потребує найменше.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Низька',
        'normal': 'Звичайна',
        'other': 'Висока',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Натомість утримуйте ⇧';

  @override
  String get shiftSummonsBody =>
      'Утримуйте ⇧ під час перетягування, щоб викликати полицю без струшування.';

  @override
  String get ignoredTitle => 'Ігнорувати перетягування з';

  @override
  String get ignoredNone =>
      'Застосунків немає. Перетягування з будь-якого застосунку може викликати полицю.';

  @override
  String get ignoredAdd => 'Додати застосунок';

  @override
  String get ignoredAddTooltip =>
      'Виберіть відкритий застосунок, перетягування з якого ніколи не викликає полицю.';

  @override
  String ignoredRemove(String app) {
    return 'Більше не ігнорувати $app';
  }

  @override
  String get iconDropTitle => 'Перетягування на значок';

  @override
  String get iconDropTooltip =>
      'Що відбувається, коли ви відпускаєте на значку в смузі меню, не чекаючи його відкриття.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Останній пристрій',
        'shelf': 'Полиця',
        'other': 'Запитувати',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Надіслати на останній пристрій',
        'shelf': 'Покласти на полицю',
        'other': 'Запитувати щоразу',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Файли надходять на єдиний підʼєднаний пристрій або на той, яким ви користувалися востаннє, із 3 секундами, щоб скасувати. Текст і посилання потрапляють на полицю.',
        'shelf': 'Усе, що ви перетягнули, залишається на цьому Mac, на полиці.',
        'other': 'Ferret відкривається, щойно перетягування досягає значка, тож ви вибираєте пристрій або полицю.',
      },
    );
    return '$_temp0';
  }
}
