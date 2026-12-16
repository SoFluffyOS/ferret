// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class ShelfLocalizationsPl extends ShelfLocalizations {
  ShelfLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Półka';

  @override
  String get barEmpty => 'Upuść tutaj, aby zachować na później';

  @override
  String get barDropOver => 'Upuść, aby zachować';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu, ukryte',
      many: '$count elementów, ukryte',
      few: '$count elementy, ukryte',
      one: '$count element, ukryty',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Otwórz listę';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeciągnij wszystkie $count',
      many: 'Przeciągnij wszystkie $count',
      few: 'Przeciągnij wszystkie $count',
      one: 'Przeciągnij go',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystkie $count',
      many: 'Wszystkie $count',
      few: 'Wszystkie $count',
      one: 'Wszystkie $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Wyczyść';

  @override
  String get clearTooltip => 'Zdejmij wszystko z półki';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyczyść $count',
      many: 'Wyczyść $count',
      few: 'Wyczyść $count',
      one: 'Wyczyść $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zdejmij wszystkie $count z półki. Pliki zostają tam, gdzie są.',
      many: 'Zdejmij wszystkie $count z półki. Pliki zostają tam, gdzie są.',
      few: 'Zdejmij wszystkie $count z półki. Pliki zostają tam, gdzie są.',
      one: 'Zdejmij go z półki. Plik zostaje tam, gdzie jest.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Anuluj';

  @override
  String get remove => 'Usuń';

  @override
  String removeTooltip(String name) {
    return 'Zdejmij „$name” z półki';
  }

  @override
  String get quickLook => 'Szybki podgląd';

  @override
  String get showInFinder => 'Pokaż w Finderze';

  @override
  String get copy => 'Kopiuj';

  @override
  String get missing => 'Przeniesiono lub usunięto';

  @override
  String get kindFile => 'Plik';

  @override
  String get kindFolder => 'Folder';

  @override
  String get kindImage => 'Obraz';

  @override
  String get kindText => 'Tekst';

  @override
  String get kindLink => 'Link';

  @override
  String get copiedHere => 'Skopiowano';

  @override
  String get droppedHere => 'Upuszczono';

  @override
  String fromDevice(String name) {
    return 'Z urządzenia $name';
  }

  @override
  String get hiddenItem => 'Ukryte';

  @override
  String get empty => 'Na półce nic jeszcze nie ma';

  @override
  String get emptyNote =>
      'Upuść pliki, zdjęcia, tekst lub linki na pole u dołu. Wszystko zostaje na tym komputerze.';

  @override
  String get hiddenNote =>
      'Ukryte, gdy prywatne podglądy są wyłączone na tym komputerze.';

  @override
  String get dragNote =>
      'Przeciągnij cokolwiek do innej aplikacji albo na urządzenie, aby to wysłać. Spacja pokazuje podgląd.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaznaczono: $count',
      many: 'Zaznaczono: $count',
      few: 'Zaznaczono: $count',
      one: 'Zaznaczono: $count',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Zachowaj kopie';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'To, co skopiujesz tutaj lub na innych urządzeniach, też trafia na półkę, do zamknięcia Ferret. Hasła nigdy.',
        'day': 'To, co skopiujesz tutaj lub na innych urządzeniach, też trafia na półkę, na jeden dzień. Hasła nigdy.',
        'other': 'To, co skopiujesz tutaj lub na innych urządzeniach, też trafia na półkę, na 7 dni. Hasła nigdy.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Zostaje tu tylko to, co upuścisz. Ferret nie obserwuje schowka na potrzeby półki.';

  @override
  String get copiesFor => 'Zachowaj na';

  @override
  String get copiesForTooltip =>
      'Jak długo kopie zostają na półce. To, co upuścisz, zostaje, dopóki tego nie zdejmiesz.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Do zamknięcia',
        'day': '1 dzień',
        'other': '7 dni',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Do zamknięcia Ferret',
        'day': 'Na jeden dzień',
        'other': 'Na 7 dni',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Zachowuje kopie';

  @override
  String get summaryDropped => 'Tylko to, co upuścisz';

  @override
  String get back => 'Wstecz';

  @override
  String get reachTitle => 'Podczas przeciągania';

  @override
  String get springOpen => 'Otwórz po najechaniu';

  @override
  String get springOpenBody =>
      'Zatrzymaj przeciągany element na ikonie na pasku menu, a Ferret otworzy się z półką po czasie otwierania Twojego Maca.';

  @override
  String get boxOnDrag => 'Pole przy przeciąganiu';

  @override
  String get boxOnDragBody =>
      'Mała półka wysuwa się z boku ekranu, gdy przeciągasz pliki lub zdjęcia. Przytrzymaj fn, aby raz ją pominąć.';

  @override
  String get boxShows => 'Pokazuj';

  @override
  String get boxShowsTooltip =>
      'Kiedy pole się wysuwa: gdy przeciągany element zbliży się do boku ekranu albo od razu po rozpoczęciu przeciągania.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Przy krawędzi',
        'other': 'Od razu',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Gdy przeciągnę do krawędzi',
        'other': 'Gdy zacznę przeciągać',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Potrząśnij, aby pokazać';

  @override
  String get shakeBody =>
      'Potrząśnij wskaźnikiem podczas przeciągania, a półka pojawi się tuż obok niego.';

  @override
  String get sensitivity => 'Czułość';

  @override
  String get sensitivityTooltip =>
      'Jak mocno trzeba potrząsnąć. Wysoka wymaga najmniej.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Niska',
        'normal': 'Normalna',
        'other': 'Wysoka',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Zamiast tego przytrzymaj ⇧';

  @override
  String get shiftSummonsBody =>
      'Przytrzymaj ⇧ podczas przeciągania, aby wywołać półkę bez potrząsania.';

  @override
  String get ignoredTitle => 'Ignoruj przeciąganie z';

  @override
  String get ignoredNone =>
      'Brak aplikacji. Przeciąganie z każdej aplikacji może wywołać półkę.';

  @override
  String get ignoredAdd => 'Dodaj aplikację';

  @override
  String get ignoredAddTooltip =>
      'Wybierz otwartą aplikację, z której przeciąganie nigdy nie wywoła półki.';

  @override
  String ignoredRemove(String app) {
    return 'Przestań ignorować: $app';
  }

  @override
  String get iconDropTitle => 'Upuszczanie na ikonie';

  @override
  String get iconDropTooltip =>
      'Co się dzieje, gdy puścisz element na ikonie na pasku menu, nie czekając na jej otwarcie.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Ostatnie urządzenie',
        'shelf': 'Półka',
        'other': 'Pytaj',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Wyślij na moje ostatnie urządzenie',
        'shelf': 'Połóż na półce',
        'other': 'Pytaj za każdym razem',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Pliki trafiają na jedyne połączone urządzenie albo na to, którego użyto ostatnio, z 3 sekundami na cofnięcie. Tekst i linki trafiają na półkę.',
        'shelf': 'Wszystko, co upuścisz, zostaje na tym Macu, na półce.',
        'other': 'Ferret otwiera się, gdy tylko przeciągany element dotrze do ikony, więc wybierasz urządzenie albo półkę.',
      },
    );
    return '$_temp0';
  }
}
