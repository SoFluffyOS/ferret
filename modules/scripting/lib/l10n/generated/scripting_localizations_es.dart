// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ScriptingLocalizationsEs extends ScriptingLocalizations {
  ScriptingLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Scripts';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Aviso de un script en $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Permitir que los scripts de $device muestren avisos aquí';
  }

  @override
  String get permissionDetail =>
      'Para ferret-cli notify. Desactivado hasta que lo actives.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Los scripts de $_temp0 pueden seguir lo que hace Ferret con ferret-cli watch y reaccionar con hooks: un ejecutable con el nombre de un evento, como device.connected, en la carpeta de abajo.';
  }

  @override
  String get hooksFolder => 'Carpeta de hooks';

  @override
  String get hooksNone => 'Aún no hay hooks.';

  @override
  String hooksActive(String events) {
    return 'Hooks que se ejecutan: $events';
  }

  @override
  String get hooksPrivacy =>
      'Los hooks nunca reciben texto copiado ni texto de notificaciones, y no reciben nombres mientras las vistas previas de ese dispositivo estén desactivadas.';

  @override
  String get copyPath => 'Copiar ruta';

  @override
  String get checkAgain => 'Comprobar de nuevo';

  @override
  String failureTitle(String source) {
    return '$source no pudo hacerlo';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret no pudo conectar con $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device no está conectado ahora mismo.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Ningún dispositivo vinculado se llama $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Varios dispositivos coinciden con $device. Usa más de su nombre.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device aún no acepta avisos de scripts aquí.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device no tiene ninguna acción con ese nombre.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'No se reproduce nada en $device.';
  }

  @override
  String failureLockOff(String device) {
    return '$device no permite que este teléfono lo bloquee.';
  }

  @override
  String get failurePaused => 'Ferret está en pausa.';

  @override
  String failureBusy(String device) {
    return '$device está ocupado. Inténtalo de nuevo en un momento.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device no puede hacer eso.';
  }

  @override
  String get failureOther =>
      'No ha funcionado. Revisa los ajustes de la acción.';
}
