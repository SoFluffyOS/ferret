// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class ShelfLocalizationsIt extends ShelfLocalizations {
  ShelfLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Area temporanea';

  @override
  String get barEmpty => 'Rilascia qui per tenerlo da parte';

  @override
  String get barDropOver => 'Rilascia per tenerlo';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi, nascosti',
      one: '1 elemento, nascosto',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Apri l’elenco';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trascina fuori tutti e $count',
      one: 'Trascinalo fuori',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutti e $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Svuota';

  @override
  String get clearTooltip => 'Togli tutto dall’area temporanea';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svuota $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Togli tutti e $count dall’area temporanea. I file restano dove sono.',
      one: 'Toglilo dall’area temporanea. Il file resta dov’è.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get remove => 'Rimuovi';

  @override
  String removeTooltip(String name) {
    return 'Togli $name dall’area temporanea';
  }

  @override
  String get quickLook => 'Quick Look';

  @override
  String get showInFinder => 'Mostra nel Finder';

  @override
  String get copy => 'Copia';

  @override
  String get missing => 'Spostato o eliminato';

  @override
  String get kindFile => 'File';

  @override
  String get kindFolder => 'Cartella';

  @override
  String get kindImage => 'Immagine';

  @override
  String get kindText => 'Testo';

  @override
  String get kindLink => 'Link';

  @override
  String get copiedHere => 'Copiato';

  @override
  String get droppedHere => 'Rilasciato';

  @override
  String fromDevice(String name) {
    return 'Da $name';
  }

  @override
  String get hiddenItem => 'Nascosto';

  @override
  String get empty => 'Ancora niente nell’area temporanea';

  @override
  String get emptyNote =>
      'Rilascia file, foto, testo o link sul riquadro in basso. Resta tutto su questo computer.';

  @override
  String get hiddenNote =>
      'Nascosto finché le anteprime private sono disattivate su questo computer.';

  @override
  String get dragNote =>
      'Trascina qualsiasi cosa in un’altra app, o su un dispositivo per inviarla. La barra spaziatrice mostra un’anteprima.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selezionati',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Mantieni le copie';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Anche ciò che copi qui o sugli altri tuoi dispositivi finisce nell’area temporanea, finché non chiudi Ferret. Le password mai.',
        'day': 'Anche ciò che copi qui o sugli altri tuoi dispositivi finisce nell’area temporanea, per un giorno. Le password mai.',
        'other': 'Anche ciò che copi qui o sugli altri tuoi dispositivi finisce nell’area temporanea, per 7 giorni. Le password mai.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Resta qui solo ciò che rilasci. Ferret non controlla i tuoi appunti per l’area temporanea.';

  @override
  String get copiesFor => 'Tienile';

  @override
  String get copiesForTooltip =>
      'Per quanto tempo le copie restano nell’area temporanea. Ciò che rilasci resta finché non lo togli.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Fino alla chiusura',
        'day': '1 giorno',
        'other': '7 giorni',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Finché non chiudi Ferret',
        'day': 'Per un giorno',
        'other': 'Per 7 giorni',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Mantiene le copie';

  @override
  String get summaryDropped => 'Solo ciò che rilasci';

  @override
  String get back => 'Indietro';

  @override
  String get reachTitle => 'Mentre trascini';

  @override
  String get springOpen => 'Apri al passaggio';

  @override
  String get springOpenBody =>
      'Tieni un elemento trascinato sull’icona nella barra dei menu e Ferret si apre con l’area temporanea, dopo il ritardo di apertura automatica del tuo Mac.';

  @override
  String get boxOnDrag => 'Riquadro al trascinamento';

  @override
  String get boxOnDragBody =>
      'Un piccolo riquadro scorre dal lato dello schermo mentre trascini file o foto. Tieni premuto fn per saltarlo una volta.';

  @override
  String get boxShows => 'Compare';

  @override
  String get boxShowsTooltip =>
      'Quando compare il riquadro: quando il trascinamento si avvicina al lato dello schermo, o appena inizi a trascinare.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Sul bordo',
        'other': 'Subito',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Quando trascino fino al bordo',
        'other': 'Appena inizio a trascinare',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Scuoti per mostrare';

  @override
  String get shakeBody =>
      'Scuoti il puntatore mentre trascini e l’area temporanea compare proprio accanto.';

  @override
  String get sensitivity => 'Sensibilità';

  @override
  String get sensitivityTooltip =>
      'Quanto bisogna scuotere. Alta richiede meno.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Bassa',
        'normal': 'Normale',
        'other': 'Alta',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Tieni premuto ⇧';

  @override
  String get shiftSummonsBody =>
      'Tieni premuto ⇧ mentre trascini per far comparire l’area temporanea senza scuotere.';

  @override
  String get ignoredTitle => 'Ignora i trascinamenti da';

  @override
  String get ignoredNone =>
      'Nessuna app. I trascinamenti da ogni app possono far comparire l’area temporanea.';

  @override
  String get ignoredAdd => 'Aggiungi app';

  @override
  String get ignoredAddTooltip =>
      'Scegli un’app aperta i cui trascinamenti non devono mai far comparire l’area temporanea.';

  @override
  String ignoredRemove(String app) {
    return 'Non ignorare più $app';
  }

  @override
  String get iconDropTitle => 'Rilascio sull’icona';

  @override
  String get iconDropTooltip =>
      'Cosa succede quando rilasci sull’icona nella barra dei menu senza aspettare che si apra.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Ultimo dispositivo',
        'shelf': 'Area temporanea',
        'other': 'Chiedi',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Invia al mio ultimo dispositivo',
        'shelf': 'Mettilo nell’area temporanea',
        'other': 'Chiedi ogni volta',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'I file vanno all’unico dispositivo connesso, o a quello usato per ultimo, con 3 secondi per annullare. Testo e link vanno nell’area temporanea.',
        'shelf':
            'Tutto ciò che rilasci resta su questo Mac, nell’area temporanea.',
        'other': 'Ferret si apre appena il trascinamento raggiunge l’icona, così scegli un dispositivo o l’area temporanea.',
      },
    );
    return '$_temp0';
  }
}
