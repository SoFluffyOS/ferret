// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class ShelfLocalizationsNl extends ShelfLocalizations {
  ShelfLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Plank';

  @override
  String get barEmpty => 'Zet hier neer om het te bewaren';

  @override
  String get barDropOver => 'Laat los om te bewaren';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items, verborgen',
      one: '1 item, verborgen',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'De lijst openen';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sleep alle $count eruit',
      one: 'Sleep het eruit',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Wissen';

  @override
  String get clearTooltip => 'Alles van de plank halen';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wissen',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haal alle $count van de plank. Bestanden blijven waar ze zijn.',
      one: 'Haal het van de plank. Het bestand blijft waar het is.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Annuleren';

  @override
  String get remove => 'Verwijderen';

  @override
  String removeTooltip(String name) {
    return 'Haal $name van de plank';
  }

  @override
  String get quickLook => 'Quick Look';

  @override
  String get showInFinder => 'Toon in Finder';

  @override
  String get copy => 'Kopiëren';

  @override
  String get missing => 'Verplaatst of verwijderd';

  @override
  String get kindFile => 'Bestand';

  @override
  String get kindFolder => 'Map';

  @override
  String get kindImage => 'Afbeelding';

  @override
  String get kindText => 'Tekst';

  @override
  String get kindLink => 'Link';

  @override
  String get copiedHere => 'Gekopieerd';

  @override
  String get droppedHere => 'Neergezet';

  @override
  String fromDevice(String name) {
    return 'Van $name';
  }

  @override
  String get hiddenItem => 'Verborgen';

  @override
  String get empty => 'Nog niets op de plank';

  @override
  String get emptyNote =>
      'Zet bestanden, foto’s, tekst of links neer op het vak onderin. Alles blijft op deze computer.';

  @override
  String get hiddenNote =>
      'Verborgen zolang privévoorvertoningen uit staan op deze computer.';

  @override
  String get dragNote =>
      'Sleep iets naar een andere app, of naar een apparaat om het te sturen. Met de spatiebalk zie je een voorvertoning.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Kopieën bewaren';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Wat je hier of op je andere apparaten kopieert, komt ook op de plank, tot je Ferret afsluit. Wachtwoorden nooit.',
        'day': 'Wat je hier of op je andere apparaten kopieert, komt ook op de plank, een dag lang. Wachtwoorden nooit.',
        'other': 'Wat je hier of op je andere apparaten kopieert, komt ook op de plank, 7 dagen lang. Wachtwoorden nooit.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Alleen wat je neerzet, blijft hier. Ferret let niet op je klembord voor de plank.';

  @override
  String get copiesFor => 'Bewaren';

  @override
  String get copiesForTooltip =>
      'Hoe lang kopieën op de plank blijven. Wat je neerzet, blijft tot je het weghaalt.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Tot afsluiten',
        'day': '1 dag',
        'other': '7 dagen',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Tot je Ferret afsluit',
        'day': 'Een dag',
        'other': '7 dagen',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Bewaart kopieën';

  @override
  String get summaryDropped => 'Alleen wat je neerzet';

  @override
  String get back => 'Terug';

  @override
  String get reachTitle => 'Tijdens het slepen';

  @override
  String get springOpen => 'Openen bij zweven';

  @override
  String get springOpenBody =>
      'Laat een sleepbeweging op het symbool in de menubalk rusten en Ferret opent met de plank, na de wachttijd van je Mac voor automatisch openen.';

  @override
  String get boxOnDrag => 'Vak tijdens slepen';

  @override
  String get boxOnDragBody =>
      'Een kleine plank schuift aan de zijkant van het scherm in terwijl je bestanden of foto’s sleept. Houd fn ingedrukt om het één keer over te slaan.';

  @override
  String get boxShows => 'Verschijnt';

  @override
  String get boxShowsTooltip =>
      'Wanneer het vak inschuift: zodra je sleepbeweging de rand van het scherm nadert, of zodra je begint met slepen.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Aan de rand',
        'other': 'Meteen',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Als ik naar de rand sleep',
        'other': 'Zodra ik begin met slepen',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Schudden om te tonen';

  @override
  String get shakeBody =>
      'Schud met de aanwijzer tijdens het slepen en de plank verschijnt vlak naast je aanwijzer.';

  @override
  String get sensitivity => 'Gevoeligheid';

  @override
  String get sensitivityTooltip =>
      'Hoeveel schudden nodig is. Hoog heeft het minste nodig.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Laag',
        'normal': 'Normaal',
        'other': 'Hoog',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Houd ⇧ ingedrukt';

  @override
  String get shiftSummonsBody =>
      'Houd ⇧ ingedrukt tijdens het slepen om de plank te tonen zonder te schudden.';

  @override
  String get ignoredTitle => 'Negeer slepen vanuit';

  @override
  String get ignoredNone =>
      'Geen apps. Slepen vanuit elke app kan de plank tonen.';

  @override
  String get ignoredAdd => 'App toevoegen';

  @override
  String get ignoredAddTooltip =>
      'Kies een geopende app waarvan slepen de plank nooit toont.';

  @override
  String ignoredRemove(String app) {
    return '$app niet meer negeren';
  }

  @override
  String get iconDropTitle => 'Loslaten op het symbool';

  @override
  String get iconDropTooltip =>
      'Wat er gebeurt als je loslaat op het symbool in de menubalk zonder te wachten tot het opent.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Laatste apparaat',
        'shelf': 'Plank',
        'other': 'Vragen',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Naar mijn laatste apparaat sturen',
        'shelf': 'Op de plank zetten',
        'other': 'Elke keer vragen',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Bestanden gaan naar je enige verbonden apparaat, of naar het apparaat dat je het laatst gebruikte, met 3 seconden om het ongedaan te maken. Tekst en links komen op de plank.',
        'shelf': 'Alles wat je neerzet, blijft op deze Mac, op de plank.',
        'other': 'Ferret opent zodra je sleepbeweging het symbool bereikt, zodat je een apparaat of de plank kiest.',
      },
    );
    return '$_temp0';
  }
}
