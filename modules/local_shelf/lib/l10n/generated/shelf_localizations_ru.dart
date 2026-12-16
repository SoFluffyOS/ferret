// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class ShelfLocalizationsRu extends ShelfLocalizations {
  ShelfLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Полка';

  @override
  String get barEmpty => 'Перетащите сюда, чтобы сохранить на потом';

  @override
  String get barDropOver => 'Отпустите, чтобы сохранить';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента, скрыты',
      many: '$count элементов, скрыты',
      few: '$count элемента, скрыты',
      one: '$count элемент, скрыт',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Открыть список';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вытащить все $count',
      many: 'Вытащить все $count',
      few: 'Вытащить все $count',
      one: 'Вытащить',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Очистить';

  @override
  String get clearTooltip => 'Убрать всё с полки';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очистить $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Убрать все $count с полки. Файлы останутся на месте.',
      many: 'Убрать все $count с полки. Файлы останутся на месте.',
      few: 'Убрать все $count с полки. Файлы останутся на месте.',
      one: 'Убрать с полки. Файл останется на месте.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get remove => 'Убрать';

  @override
  String removeTooltip(String name) {
    return 'Убрать «$name» с полки';
  }

  @override
  String get quickLook => 'Быстрый просмотр';

  @override
  String get showInFinder => 'Показать в Finder';

  @override
  String get copy => 'Копировать';

  @override
  String get missing => 'Перемещён или удалён';

  @override
  String get kindFile => 'Файл';

  @override
  String get kindFolder => 'Папка';

  @override
  String get kindImage => 'Изображение';

  @override
  String get kindText => 'Текст';

  @override
  String get kindLink => 'Ссылка';

  @override
  String get copiedHere => 'Скопировано';

  @override
  String get droppedHere => 'Перетащено';

  @override
  String fromDevice(String name) {
    return 'С $name';
  }

  @override
  String get hiddenItem => 'Скрыто';

  @override
  String get empty => 'На полке пока ничего нет';

  @override
  String get emptyNote =>
      'Перетащите файлы, фото, текст или ссылки в окошко внизу. Всё остаётся на этом компьютере.';

  @override
  String get hiddenNote =>
      'Скрыто, пока на этом компьютере выключен просмотр личных данных.';

  @override
  String get dragNote =>
      'Перетащите что угодно в другое приложение или на устройство, чтобы отправить. Пробел показывает быстрый просмотр.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано: $count',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Хранить копии';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Всё, что вы копируете здесь и на других устройствах, тоже попадает на полку, пока вы не закроете Ferret. Пароли — никогда.',
        'day': 'Всё, что вы копируете здесь и на других устройствах, тоже попадает на полку на сутки. Пароли — никогда.',
        'other': 'Всё, что вы копируете здесь и на других устройствах, тоже попадает на полку на 7 дней. Пароли — никогда.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Здесь остаётся только то, что вы перетащили. Ferret не следит за вашим буфером обмена ради полки.';

  @override
  String get copiesFor => 'Хранить';

  @override
  String get copiesForTooltip =>
      'Как долго копии остаются на полке. То, что вы перетащили, остаётся, пока вы его не уберёте.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'До выхода',
        'day': '1 день',
        'other': '7 дней',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Пока вы не закроете Ferret',
        'day': 'Сутки',
        'other': '7 дней',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Хранит копии';

  @override
  String get summaryDropped => 'Только перетащенное';

  @override
  String get back => 'Назад';

  @override
  String get reachTitle => 'Во время перетаскивания';

  @override
  String get springOpen => 'Открывать при наведении';

  @override
  String get springOpenBody =>
      'Задержите перетаскиваемое над значком в строке меню, и Ferret откроется с полкой после задержки, заданной на вашем Mac.';

  @override
  String get boxOnDrag => 'Окошко при перетаскивании';

  @override
  String get boxOnDragBody =>
      'Небольшая полка выезжает сбоку экрана, пока вы перетаскиваете файлы или фото. Удерживайте fn, чтобы один раз пропустить её.';

  @override
  String get boxShows => 'Появляется';

  @override
  String get boxShowsTooltip =>
      'Когда выезжает окошко: когда вы подтащили файлы к краю экрана или сразу, как начали перетаскивать.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'У края',
        'other': 'Сразу',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Когда я подтащу к краю',
        'other': 'Как только я начну перетаскивать',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Встряхнуть, чтобы показать';

  @override
  String get shakeBody =>
      'Встряхните указатель во время перетаскивания, и полка появится рядом с ним.';

  @override
  String get sensitivity => 'Чувствительность';

  @override
  String get sensitivityTooltip =>
      'Насколько сильно нужно трясти. При высокой нужно меньше всего.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Низкая',
        'normal': 'Обычная',
        'other': 'Высокая',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Вместо этого ⇧';

  @override
  String get shiftSummonsBody =>
      'Удерживайте ⇧ во время перетаскивания, чтобы вызвать полку без встряхивания.';

  @override
  String get ignoredTitle => 'Не реагировать на перетаскивание из';

  @override
  String get ignoredNone =>
      'Приложений нет. Перетаскивание из любого приложения может вызвать полку.';

  @override
  String get ignoredAdd => 'Добавить';

  @override
  String get ignoredAddTooltip =>
      'Выберите открытое приложение, перетаскивание из которого не должно вызывать полку.';

  @override
  String ignoredRemove(String app) {
    return 'Больше не игнорировать $app';
  }

  @override
  String get iconDropTitle => 'Перетаскивание на значок';

  @override
  String get iconDropTooltip =>
      'Что происходит, если отпустить файлы на значке в строке меню, не дожидаясь, пока он откроется.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Прошлое устройство',
        'shelf': 'Полка',
        'other': 'Спросить',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Отправить на прошлое устройство',
        'shelf': 'Положить на полку',
        'other': 'Спрашивать каждый раз',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Файлы уходят на единственное подключённое устройство или на то, которым вы пользовались в последний раз, и у вас есть 3 секунды, чтобы отменить. Текст и ссылки попадают на полку.',
        'shelf': 'Всё, что вы перетащили, остаётся на этом Mac, на полке.',
        'other': 'Ferret открывается, как только вы доведёте файлы до значка, и вы выбираете устройство или полку.',
      },
    );
    return '$_temp0';
  }
}
