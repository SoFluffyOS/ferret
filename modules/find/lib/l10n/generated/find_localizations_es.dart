// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class FindLocalizationsEs extends FindLocalizations {
  FindLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Buscar';

  @override
  String get ring => 'Hacer sonar';

  @override
  String get foundIt => 'Lo encontré';

  @override
  String get stop => 'Detener';

  @override
  String get ringAgain => 'Sonar otra vez';

  @override
  String get dismiss => 'Descartar';

  @override
  String get done => 'Listo';

  @override
  String get ringingTitle => 'Ferret está sonando';

  @override
  String ringingBody(String name) {
    return '$name está buscando este dispositivo.';
  }

  @override
  String get ringingMuted =>
      'Este dispositivo está en silencio, así que solo vibra.';

  @override
  String get ringingHere => 'Este dispositivo está sonando';

  @override
  String findDevice(String name) {
    return 'Buscar $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Pidiendo a $name que suene…';
  }

  @override
  String outgoingRinging(String name) {
    return 'Haciendo sonar $name…';
  }

  @override
  String get outgoingRingingDetail =>
      'Suena hasta 2 minutos o hasta que alguien toque Lo encontré.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name está en silencio, así que solo vibra. En $name: abre Ferret → Ajustes → Control y activa Sonar en silencio.';
  }

  @override
  String outgoingFound(String name) {
    return '$name se ha encontrado.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name dejó de sonar por sí solo.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Dejó de sonar $name.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name se detuvo desde otro dispositivo.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name no pudo reproducir sonido.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'En $name: comprueba que el sonido funciona. Luego vuelve a hacerlo sonar.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name no respondió.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Comprueba que $name esté encendido y en el mismo Wi-Fi, y vuelve a hacerlo sonar.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name aún no puede sonar.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Actualiza Ferret en $name y vuelve a hacerlo sonar.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Se perdió la conexión con $name.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name sigue sonando hasta 2 minutos o hasta que alguien toque Lo encontré allí.';
  }

  @override
  String get settingsRingOnSilent => 'Sonar en silencio';

  @override
  String get settingsRingOnSilentAndroid =>
      'Suena a todo volumen, incluso en silencio o con No molestar. Después el volumen vuelve a como estaba.';

  @override
  String get settingsRingOnSilentMac =>
      'Sube el volumen y activa el sonido mientras suena, y luego lo deja como estaba.';

  @override
  String get settingsFlashTorch => 'Parpadear con la linterna';

  @override
  String get settingsFlashTorchBody =>
      'Hace parpadear la linterna mientras suena, para verlo en la oscuridad.';

  @override
  String get settingsDndOn => 'Suena aunque esté activado No molestar.';

  @override
  String get settingsDndOff => 'El acceso a No molestar está desactivado';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Sin él, $_temp0 suena en silencio, pero no con No molestar. Toca Permitir en Ajustes, busca Ferret en la lista y actívalo.';
  }

  @override
  String get settingsDndStillOff =>
      'Sigue desactivado. Busca Ferret en la lista, actívalo y vuelve.';

  @override
  String get settingsAllow => 'Permitir en Ajustes';

  @override
  String get settingsOpenFailed =>
      'No se pudo abrir Ajustes. Abre Ajustes, luego Notificaciones, luego Acceso a No molestar, y activa Ferret.';

  @override
  String get settingsFullScreenOff =>
      'La pantalla de aviso no puede mostrarse sobre la pantalla de bloqueo';

  @override
  String get settingsFullScreenHowTo =>
      'Lo oirás igualmente y recibirás una notificación. Permite las notificaciones a pantalla completa para ver Lo encontré al instante.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Este iPad',
        'other': 'Este iPhone',
      },
    );
    return '$_temp0 suena, incluso en silencio, solo mientras Ferret está abierto. iOS detiene las apps poco después de que salgan de la pantalla.';
  }

  @override
  String get settingsLimitDesktop =>
      'Suena al volumen actual. Mantén el sonido activado para oírlo.';

  @override
  String get settingsLimitNoPlayer =>
      'No se encontró ningún reproductor de sonido, así que este equipo no puede sonar. Instala pw-play, paplay o aplay.';

  @override
  String get settingsTestRing => 'Probar sonido';

  @override
  String get settingsTestRingBody =>
      'Hace sonar este dispositivo durante 5 segundos.';

  @override
  String get summaryOnSilent => 'Suena en silencio';

  @override
  String get summaryQuietOnSilent => 'Callado en silencio';

  @override
  String get summaryQuietInDnd => 'Callado con No molestar';

  @override
  String get summaryCurrentVolume => 'Suena al volumen actual';

  @override
  String get summaryWhileOpen => 'Suena con Ferret abierto';

  @override
  String get summaryCantRing => 'Aún no puede sonar';

  @override
  String healthChecking(String name) {
    return 'Comprobando $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'En $name: abre Ferret → Ajustes → Control y toca Permitir en Ajustes, en Sonar en silencio.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'En $name: actualiza Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Suena, incluso en silencio';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Suena, pero no en silencio';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Solo suena con Ferret abierto en $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'No molestar mantiene callado a $name';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name no respondió la última vez';
  }

  @override
  String healthNoSound(String name) {
    return '$name no pudo reproducir sonido la última vez';
  }

  @override
  String healthUnsupported(String name) {
    return 'Necesita actualizar Ferret en $name';
  }

  @override
  String ringToFind(String name) {
    return 'Hacer sonar $name para encontrarlo';
  }
}
