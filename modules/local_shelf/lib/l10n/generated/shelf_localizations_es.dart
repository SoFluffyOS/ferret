// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ShelfLocalizationsEs extends ShelfLocalizations {
  ShelfLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Bandeja';

  @override
  String get barEmpty => 'Suelta aquí para guardarlo';

  @override
  String get barDropOver => 'Suelta para guardarlo';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos, ocultos',
      one: '1 elemento, oculto',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Abrir la lista';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arrastra los $count fuera',
      one: 'Arrástralo fuera',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todos ($count)',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Vaciar';

  @override
  String get clearTooltip => 'Quitar todo de la bandeja';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vaciar $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Quitar los $count de la bandeja. Los archivos se quedan donde están.',
      one: 'Quitarlo de la bandeja. El archivo se queda donde está.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get remove => 'Quitar';

  @override
  String removeTooltip(String name) {
    return 'Quitar $name de la bandeja';
  }

  @override
  String get quickLook => 'Vista rápida';

  @override
  String get showInFinder => 'Mostrar en el Finder';

  @override
  String get copy => 'Copiar';

  @override
  String get missing => 'Movido o eliminado';

  @override
  String get kindFile => 'Archivo';

  @override
  String get kindFolder => 'Carpeta';

  @override
  String get kindImage => 'Imagen';

  @override
  String get kindText => 'Texto';

  @override
  String get kindLink => 'Enlace';

  @override
  String get copiedHere => 'Copiado';

  @override
  String get droppedHere => 'Soltado';

  @override
  String fromDevice(String name) {
    return 'De $name';
  }

  @override
  String get hiddenItem => 'Oculto';

  @override
  String get empty => 'Aún no hay nada en la bandeja';

  @override
  String get emptyNote =>
      'Suelta archivos, fotos, texto o enlaces en el recuadro de abajo. Todo se queda en este equipo.';

  @override
  String get hiddenNote =>
      'Oculto mientras las vistas previas privadas están desactivadas en este equipo.';

  @override
  String get dragNote =>
      'Arrastra lo que quieras a otra app, o a un dispositivo para enviarlo. La barra espaciadora muestra una vista previa.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionados',
      one: '1 seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Conservar copias';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Lo que copies aquí o en tus otros dispositivos también va a la bandeja, hasta que cierres Ferret. Las contraseñas nunca.',
        'day': 'Lo que copies aquí o en tus otros dispositivos también va a la bandeja, durante un día. Las contraseñas nunca.',
        'other': 'Lo que copies aquí o en tus otros dispositivos también va a la bandeja, durante 7 días. Las contraseñas nunca.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Solo se queda aquí lo que sueltas. Ferret no vigila tu portapapeles para la bandeja.';

  @override
  String get copiesFor => 'Conservarlas';

  @override
  String get copiesForTooltip =>
      'Cuánto tiempo se quedan las copias en la bandeja. Lo que sueltas se queda hasta que lo quites.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Hasta cerrar',
        'day': '1 día',
        'other': '7 días',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Hasta que cierres Ferret',
        'day': 'Un día',
        'other': '7 días',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Conserva copias';

  @override
  String get summaryDropped => 'Solo lo que sueltas';

  @override
  String get back => 'Atrás';

  @override
  String get reachTitle => 'Mientras arrastras';

  @override
  String get springOpen => 'Abrir al pasar';

  @override
  String get springOpenBody =>
      'Deja un arrastre sobre el icono de la barra de menús y Ferret se abre con la bandeja, tras el retardo de apertura automática de tu Mac.';

  @override
  String get boxOnDrag => 'Recuadro al arrastrar';

  @override
  String get boxOnDragBody =>
      'Una pequeña bandeja aparece en el lado de la pantalla mientras arrastras archivos o fotos. Mantén fn para omitirla una vez.';

  @override
  String get boxShows => 'Se muestra';

  @override
  String get boxShowsTooltip =>
      'Cuándo aparece el recuadro: cuando el arrastre se acerca al lado de la pantalla o en cuanto empiezas a arrastrar.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'En el borde',
        'other': 'Al instante',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Cuando arrastro hasta el borde',
        'other': 'En cuanto arrastro',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Agitar para mostrar';

  @override
  String get shakeBody =>
      'Agita el puntero mientras arrastras y la bandeja aparece junto a él.';

  @override
  String get sensitivity => 'Sensibilidad';

  @override
  String get sensitivityTooltip =>
      'Cuánto hay que agitar. Alta es la que menos necesita.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Baja',
        'normal': 'Normal',
        'other': 'Alta',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Mantener ⇧ en su lugar';

  @override
  String get shiftSummonsBody =>
      'Mantén ⇧ mientras arrastras para traer la bandeja sin agitar.';

  @override
  String get ignoredTitle => 'Ignorar arrastres desde';

  @override
  String get ignoredNone =>
      'Ninguna app. Los arrastres de cualquier app pueden traer la bandeja.';

  @override
  String get ignoredAdd => 'Añadir app';

  @override
  String get ignoredAddTooltip =>
      'Elige una app abierta cuyos arrastres nunca traigan la bandeja.';

  @override
  String ignoredRemove(String app) {
    return 'Dejar de ignorar $app';
  }

  @override
  String get iconDropTitle => 'Al soltar en el icono';

  @override
  String get iconDropTooltip =>
      'Qué pasa cuando sueltas sobre el icono de la barra de menús sin esperar a que se abra.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Último dispositivo',
        'shelf': 'Bandeja',
        'other': 'Preguntar',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Enviar a mi último dispositivo',
        'shelf': 'Ponerlo en la bandeja',
        'other': 'Preguntar siempre',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Los archivos van a tu único dispositivo conectado, o al que usaste por última vez, con 3 segundos para deshacer. El texto y los enlaces van a la bandeja.',
        'shelf': 'Todo lo que sueltas se queda en este Mac, en la bandeja.',
        'other': 'Ferret se abre en cuanto el arrastre llega al icono, para que elijas un dispositivo o la bandeja.',
      },
    );
    return '$_temp0';
  }
}
