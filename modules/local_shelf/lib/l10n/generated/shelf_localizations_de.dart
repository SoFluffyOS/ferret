// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ShelfLocalizationsDe extends ShelfLocalizations {
  ShelfLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Ablagefach';

  @override
  String get barEmpty => 'Hier ablegen, um es aufzuheben';

  @override
  String get barDropOver => 'Loslassen zum Aufheben';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente, ausgeblendet',
      one: '1 Element, ausgeblendet',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Liste öffnen';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count herausziehen',
      one: 'Herausziehen',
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
  String get clear => 'Leeren';

  @override
  String get clearTooltip => 'Alles aus dem Ablagefach entfernen';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leeren',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Alle $count aus dem Ablagefach entfernen. Dateien bleiben, wo sie sind.',
      one: 'Aus dem Ablagefach entfernen. Die Datei bleibt, wo sie ist.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get remove => 'Entfernen';

  @override
  String removeTooltip(String name) {
    return '$name aus dem Ablagefach entfernen';
  }

  @override
  String get quickLook => 'Übersicht';

  @override
  String get showInFinder => 'Im Finder anzeigen';

  @override
  String get copy => 'Kopieren';

  @override
  String get missing => 'Verschoben oder gelöscht';

  @override
  String get kindFile => 'Datei';

  @override
  String get kindFolder => 'Ordner';

  @override
  String get kindImage => 'Bild';

  @override
  String get kindText => 'Text';

  @override
  String get kindLink => 'Link';

  @override
  String get copiedHere => 'Kopiert';

  @override
  String get droppedHere => 'Abgelegt';

  @override
  String fromDevice(String name) {
    return 'Von $name';
  }

  @override
  String get hiddenItem => 'Ausgeblendet';

  @override
  String get empty => 'Noch nichts im Ablagefach';

  @override
  String get emptyNote =>
      'Lege Dateien, Fotos, Text oder Links auf dem Feld unten ab. Alles bleibt auf diesem Computer.';

  @override
  String get hiddenNote =>
      'Ausgeblendet, solange private Vorschauen auf diesem Computer aus sind.';

  @override
  String get dragNote =>
      'Ziehe etwas in eine andere App oder auf ein Gerät, um es zu senden. Mit der Leertaste siehst du eine Vorschau.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Kopien behalten';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Was du hier oder auf deinen anderen Geräten kopierst, landet auch im Ablagefach, bis du Ferret beendest. Passwörter nie.',
        'day': 'Was du hier oder auf deinen anderen Geräten kopierst, landet auch im Ablagefach, einen Tag lang. Passwörter nie.',
        'other': 'Was du hier oder auf deinen anderen Geräten kopierst, landet auch im Ablagefach, 7 Tage lang. Passwörter nie.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Nur was du ablegst, bleibt hier. Ferret beobachtet deine Zwischenablage nicht fürs Ablagefach.';

  @override
  String get copiesFor => 'Behalten';

  @override
  String get copiesForTooltip =>
      'Wie lange Kopien im Ablagefach bleiben. Was du ablegst, bleibt, bis du es entfernst.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Bis Ende',
        'day': '1 Tag',
        'other': '7 Tage',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Bis du Ferret beendest',
        'day': 'Einen Tag lang',
        'other': '7 Tage lang',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Behält Kopien';

  @override
  String get summaryDropped => 'Nur Abgelegtes';

  @override
  String get back => 'Zurück';

  @override
  String get reachTitle => 'Beim Ziehen';

  @override
  String get springOpen => 'Beim Darüberhalten öffnen';

  @override
  String get springOpenBody =>
      'Halte etwas beim Ziehen über das Symbol in der Menüleiste, und Ferret öffnet sich mit dem Ablagefach, nach der Wartezeit deines Mac fürs automatische Öffnen.';

  @override
  String get boxOnDrag => 'Feld beim Ziehen';

  @override
  String get boxOnDragBody =>
      'Ein kleines Ablagefach gleitet am Bildschirmrand ein, während du Dateien oder Fotos ziehst. Halte fn gedrückt, um es einmal zu überspringen.';

  @override
  String get boxShows => 'Erscheint';

  @override
  String get boxShowsTooltip =>
      'Wann das Feld einblendet: sobald du in die Nähe des Bildschirmrands ziehst oder sobald du anfängst zu ziehen.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Am Rand',
        'other': 'Sofort',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Wenn ich an den Rand ziehe',
        'other': 'Sobald ich ziehe',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Schütteln zum Anzeigen';

  @override
  String get shakeBody =>
      'Schüttle beim Ziehen den Zeiger, und das Ablagefach erscheint direkt daneben.';

  @override
  String get sensitivity => 'Empfindlichkeit';

  @override
  String get sensitivityTooltip =>
      'Wie stark du schütteln musst. Bei „Hoch“ genügt am wenigsten.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Niedrig',
        'normal': 'Normal',
        'other': 'Hoch',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Stattdessen ⇧ halten';

  @override
  String get shiftSummonsBody =>
      'Halte beim Ziehen ⇧ gedrückt, um das Ablagefach ohne Schütteln einzublenden.';

  @override
  String get ignoredTitle => 'Ziehen ignorieren aus';

  @override
  String get ignoredNone =>
      'Keine Apps. Ziehen aus jeder App kann das Ablagefach einblenden.';

  @override
  String get ignoredAdd => 'App hinzufügen';

  @override
  String get ignoredAddTooltip =>
      'Wähle eine geöffnete App, deren Ziehen das Ablagefach nie einblendet.';

  @override
  String ignoredRemove(String app) {
    return '$app nicht mehr ignorieren';
  }

  @override
  String get iconDropTitle => 'Ablegen auf dem Symbol';

  @override
  String get iconDropTooltip =>
      'Was passiert, wenn du auf dem Symbol in der Menüleiste loslässt, ohne zu warten, bis es sich öffnet.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Letztes Gerät',
        'shelf': 'Ablagefach',
        'other': 'Fragen',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'An mein letztes Gerät senden',
        'shelf': 'Im Ablagefach ablegen',
        'other': 'Jedes Mal fragen',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Dateien gehen an dein einziges verbundenes Gerät oder an das, das du zuletzt genutzt hast, mit 3 Sekunden zum Rückgängigmachen. Text und Links landen im Ablagefach.',
        'shelf': 'Alles, was du ablegst, bleibt auf diesem Mac, im Ablagefach.',
        'other': 'Ferret öffnet sich, sobald du mit dem Ziehen das Symbol erreichst, und du wählst ein Gerät oder das Ablagefach.',
      },
    );
    return '$_temp0';
  }
}
