// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class CallsLocalizationsEs extends CallsLocalizations {
  CallsLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Llamadas';

  @override
  String get back => 'Atrás';

  @override
  String get unknownCaller => 'Llamante desconocido';

  @override
  String incomingOn(String device) {
    return 'Llamada entrante en $device';
  }

  @override
  String callingOn(String device) {
    return 'Llamando desde $device';
  }

  @override
  String onCallOn(String device) {
    return 'En una llamada en $device';
  }

  @override
  String onHoldOn(String device) {
    return 'En espera en $device';
  }

  @override
  String get answer => 'Responder';

  @override
  String get decline => 'Rechazar';

  @override
  String get hangUp => 'Colgar';

  @override
  String activityRinging(String caller, String device) {
    return '$caller está llamando a $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'En una llamada con $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Llamando a $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'En espera con $caller';
  }

  @override
  String get silence => 'Silenciar';

  @override
  String get silenced => 'Tono silenciado';

  @override
  String audioStays(String device) {
    return 'Por ahora el audio se queda en $device. Habla desde $device o sus auriculares.';
  }

  @override
  String get outcomeNoCall => 'Esa llamada ya ha terminado.';

  @override
  String outcomeDisabled(String device) {
    return 'Las llamadas están desactivadas en $device. En $device: Ferret → Más funciones → Llamadas.';
  }

  @override
  String outcomePermission(String device) {
    return '$device aún no lo ha permitido. En $device: Ferret → Ajustes → Hacia tu equipo y permítelo en Llamadas.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'La versión de Android de $device no permite esto.';
  }

  @override
  String get outcomeInvalidNumber => 'Eso no parece un número de teléfono.';

  @override
  String outcomeFailed(String device) {
    return '$device no pudo hacerlo. Pruébalo en $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device no respondió. Comprueba que esté conectado.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Llamada entrante · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Llamada en $device';
  }

  @override
  String get noticeMissedTitle => 'Llamada perdida';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Llamar…';

  @override
  String dialerTitle(String device) {
    return 'Llamar desde $device';
  }

  @override
  String get numberLabel => 'Número de teléfono';

  @override
  String get numberHint => 'Escribe el número al que llamar';

  @override
  String get call => 'Llamar';

  @override
  String callStarted(String device) {
    return '$device está llamando. Por ahora el audio se queda en $device.';
  }

  @override
  String get dialSection => 'Nueva llamada';

  @override
  String get recentCalls => 'Llamadas recientes';

  @override
  String get recentEmpty => 'No hay llamadas recientes.';

  @override
  String get recentLoading => 'Cargando llamadas recientes…';

  @override
  String logUnreachable(String device) {
    return '$device no respondió. Comprueba que esté conectado.';
  }

  @override
  String logPermission(String device) {
    return '$device no deja que Ferret lea sus llamadas recientes. En $device: Ferret → Ajustes → Hacia tu equipo y permite Registro de llamadas en Llamadas.';
  }

  @override
  String logDisabled(String device) {
    return 'Las llamadas están desactivadas en $device. En $device: Ferret → Más funciones → Llamadas.';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get typeIncoming => 'Entrante';

  @override
  String get typeOutgoing => 'Saliente';

  @override
  String get typeMissed => 'Perdida';

  @override
  String get typeRejected => 'Rechazada';

  @override
  String get privateNumber => 'Número privado';

  @override
  String get explainer => 'Mira quién llama y responde desde tu equipo.';

  @override
  String get explainerDetail =>
      'Android pedirá permiso para Teléfono, Registro de llamadas y Contactos. Las llamadas solo van a tus propios dispositivos vinculados. Por ahora el audio se queda en este teléfono.';

  @override
  String get turnOn => 'Activar';

  @override
  String get turnOff => 'Desactivar';

  @override
  String get setUp => 'Configurar';

  @override
  String get fix => 'Reparar';

  @override
  String get phoneHomePaused =>
      'Las llamadas están activadas, pero Ferret aún no ve las llamadas de este teléfono.';

  @override
  String get permissionOff => 'Ferret aún no ve las llamadas';

  @override
  String get permissionStillOff =>
      'Sigue desactivado. Android no volverá a preguntar, así que permítelo en los ajustes de la app.';

  @override
  String get permissionHowTo =>
      'Permite Teléfono para que Ferret avise a tu equipo cuando entre una llamada.';

  @override
  String get permissionHowToSettings =>
      'En los ajustes de la app, abre Permisos, luego Teléfono y toca Permitir. Haz lo mismo con Registro de llamadas y Contactos.';

  @override
  String get allow => 'Permitir acceso';

  @override
  String get allowRest => 'Permitir el resto';

  @override
  String get openSettings => 'Abrir ajustes de la app';

  @override
  String get openSettingsFailed =>
      'No se pudo abrir Ajustes. Abre Ajustes de Android, luego Aplicaciones, Ferret y Permisos.';

  @override
  String get ready => 'Tus equipos ven las llamadas de este teléfono';

  @override
  String get capNumbers => 'Quién llama y llamadas recientes';

  @override
  String get capContacts => 'Nombres y fotos';

  @override
  String get capAnswer => 'Responder, rechazar y colgar';

  @override
  String get capDial => 'Iniciar llamadas desde tu equipo';

  @override
  String get audioOnPhone =>
      'Por ahora el audio de la llamada se queda en este teléfono.';

  @override
  String get showIncoming => 'Mostrar llamadas entrantes';

  @override
  String get showIncomingDetail =>
      'Una notificación con Responder y Rechazar cuando suena tu teléfono.';

  @override
  String get settingsAudio =>
      'Por ahora el audio de la llamada se queda en el teléfono. Ferret responde la llamada; tú hablas desde el teléfono o sus auriculares.';

  @override
  String healthNoAnswer(String device) {
    return '$device no respondió';
  }

  @override
  String healthOff(String device) {
    return 'Desactivado en $device';
  }

  @override
  String get healthNeedsPermission => 'Android desactivó el acceso de Ferret';

  @override
  String healthLimited(String device) {
    return 'Muestra llamadas. Responde en $device';
  }

  @override
  String get healthOk => 'Responder y rechazar';

  @override
  String get healthChecking => 'Comprobando…';

  @override
  String healthOffHelp(String device) {
    return 'En $device: Ferret → Más funciones → Llamadas.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'En $device: abre Ferret y toca Reparar.';
  }

  @override
  String get healthLocalOffHelp =>
      'En este teléfono: Ajustes → Hacia tu equipo → Llamadas.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'En $device: abre Ferret. La próxima llamada se mostrará allí.';
  }

  @override
  String get settingsNeedsAccess => 'Necesita acceso';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Necesita acceso en $device';
  }

  @override
  String get healthLocalOff => 'Desactivado en este teléfono';

  @override
  String get healthLocalNeedsPermission =>
      'Android desactivó el acceso de Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'La última llamada no llegó a $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device ve las llamadas de este teléfono';
  }

  @override
  String get callBack => 'Devolver llamada';
}
