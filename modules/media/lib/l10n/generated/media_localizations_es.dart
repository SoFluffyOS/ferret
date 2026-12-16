// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class MediaLocalizationsEs extends MediaLocalizations {
  MediaLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Multimedia';

  @override
  String nowPlayingOn(String device) {
    return 'Reproduciendo en $device';
  }

  @override
  String pausedOn(String device) {
    return 'En pausa en $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app en $device';
  }

  @override
  String get settingsPauseOnCall => 'Pausar durante llamadas';

  @override
  String get settingsPauseOnCallBody =>
      'Pausa lo que se reproduce en este dispositivo mientras suena o dura una llamada, y lo reanuda después.';

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausar';

  @override
  String get next => 'Siguiente';

  @override
  String get previous => 'Anterior';

  @override
  String get continueHere => 'Continuar aquí';

  @override
  String get continueOpening => 'Abriendo…';

  @override
  String get continueFromStart => 'Se abre desde el principio';

  @override
  String continueNoLink(String app) {
    return 'No se puede abrir aquí. $app no compartió un enlace.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Ninguna app de aquí pudo abrirlo. Sigue reproduciéndose en $device.';
  }

  @override
  String playerGone(String device) {
    return 'Ese reproductor se cerró en $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device no respondió. En $device: abre Ferret y vuelve a intentarlo.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device dejó de compartir su contenido multimedia. En $device: Ajustes → Continuar y multimedia → Compartir mi multimedia.';
  }

  @override
  String get commandUnsupported => 'Este reproductor no puede hacer eso.';

  @override
  String commandFailed(String device) {
    return 'El reproductor de $device no respondió. Inténtalo de nuevo.';
  }

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get settingsShare => 'Compartir mi multimedia';

  @override
  String get settingsShareBody =>
      'Tus otros dispositivos ven lo que se reproduce aquí y pueden controlarlo.';

  @override
  String get settingsShowRemote => 'Mostrar multimedia de otros dispositivos';

  @override
  String get settingsShowRemoteBody =>
      'Lo que se reproduce en tus otros dispositivos, con controles y Continuar aquí.';

  @override
  String get summaryShowsAndShares => 'Muestra y comparte lo que se reproduce';

  @override
  String get summaryShows => 'Muestra lo que reproducen tus dispositivos';

  @override
  String get summaryShares => 'Comparte lo que se reproduce aquí';

  @override
  String get summaryOff => 'Desactivado';

  @override
  String healthUnsupported(String name) {
    return 'Necesita actualizar Ferret en $name';
  }

  @override
  String get healthShowsTheirs => 'Comparte lo que se reproduce.';

  @override
  String get healthNothingPlaying => 'No se reproduce nada ahora mismo';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'este Mac',
        'android': 'este teléfono',
        'ios': 'este iPhone',
        'windows': 'este PC',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$name ve lo que se reproduce en $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'este Mac',
        'android': 'este teléfono',
        'ios': 'este iPhone',
        'windows': 'este PC',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Comparte lo que se reproduce. $name ve lo que se reproduce en $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'este Mac',
        'android': 'este teléfono',
        'ios': 'este iPhone',
        'windows': 'este PC',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Ferret no ve lo que se reproduce en $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'este Mac',
        'android': 'este teléfono',
        'ios': 'este iPhone',
        'windows': 'este PC',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Desactivado en $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'este Mac',
        'android': 'este teléfono',
        'ios': 'este iPhone',
        'windows': 'este PC',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'No se comparte desde $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Ajustes → Continuar y multimedia → Mostrar multimedia de otros dispositivos';

  @override
  String get healthShareHelp =>
      'Ajustes → Continuar y multimedia → Compartir mi multimedia';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Ferret necesita acceso a las notificaciones para ver lo que se reproduce en $_temp0. Aquí solo lee los controles multimedia.';
  }

  @override
  String get accessMacos =>
      'macOS pregunta una vez si permites que Ferret controle Música y Spotify.';

  @override
  String get accessDenied =>
      'Ferret aún no puede controlar Música ni Spotify. Permítelo en Ajustes del Sistema, Privacidad y seguridad, Automatización.';

  @override
  String get accessAllow => 'Permitir acceso';

  @override
  String get accessOpenSettings => 'Abrir ajustes';

  @override
  String get accessCheckAgain => 'Comprobar de nuevo';

  @override
  String get limitMacos =>
      'En un Mac, Ferret ve Música y Spotify. macOS no deja que las apps vean otros reproductores.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'El iPad',
        'other': 'El iPhone',
      },
    );
    return '$_temp0 no deja que las apps vean lo que reproducen otras apps. Aun así, puedes ver y controlar la multimedia de tus otros dispositivos.';
  }

  @override
  String get limitWindows =>
      'Ferret ve los reproductores que aparecen en los controles multimedia de Windows. El volumen se queda en este PC.';

  @override
  String get limitLinux =>
      'Ferret ve los reproductores compatibles con MPRIS, como la mayoría de los de Linux.';

  @override
  String get back => 'Atrás';

  @override
  String get nowPlayingShort => 'Reproduciendo';

  @override
  String controlMediaOn(String device) {
    return 'Controlar lo que se reproduce en $device';
  }
}
