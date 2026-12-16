// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class MessagesLocalizationsEs extends MessagesLocalizations {
  MessagesLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Mensajes';

  @override
  String cardTitle(String phone) {
    return 'Mensajes · $phone';
  }

  @override
  String get back => 'Atrás';

  @override
  String get explainer => 'Lee y responde tus SMS desde tu equipo.';

  @override
  String get explainerDetail =>
      'Ferret lee los SMS de este teléfono y los muestra solo en tus propios equipos. Nada sale de tu red. Los contactos dan nombre y foto a las conversaciones.';

  @override
  String get rcsNote =>
      'Otras apps no pueden leer los chats de Google Mensajes (RCS, los que muestran puntos al escribir). Aun así llegan a tu equipo como notificaciones y puedes responderlos allí.';

  @override
  String get turnOn => 'Activar';

  @override
  String get turnOff => 'Desactivar';

  @override
  String get noTelephony =>
      'Este dispositivo no puede enviar ni recibir SMS, así que no hay nada que compartir.';

  @override
  String get accessOff => 'El acceso a SMS está desactivado';

  @override
  String get accessStillOff =>
      'Sigue desactivado. Permite SMS para que Ferret pueda leer tus mensajes.';

  @override
  String get accessHowTo =>
      'Ferret necesita SMS para leer y enviar mensajes, y Contactos para mostrar nombres.';

  @override
  String get allowAccess => 'Permitir acceso';

  @override
  String get accessBlocked =>
      'Android no volverá a preguntar. Abre los ajustes de Ferret, toca Permisos y permite SMS y Contactos.';

  @override
  String get openAppSettings => 'Abrir ajustes';

  @override
  String get openSettingsFailed =>
      'No se pudo abrir Ajustes. Abre tú mismo Ajustes de Android → Aplicaciones → Ferret → Permisos.';

  @override
  String get accessOn => 'Tus equipos pueden leer y responder tus SMS';

  @override
  String get contactsOff =>
      'Los contactos están desactivados, así que las conversaciones muestran números en vez de nombres.';

  @override
  String get sendOff =>
      'El envío está desactivado, así que las respuestas desde tu equipo no saldrán.';

  @override
  String get offerDescription => 'Lee y responde SMS desde tu equipo.';

  @override
  String get phoneCardNeedsAccess =>
      'Mensajes está activado, pero Ferret aún no puede leer los SMS de este teléfono.';

  @override
  String get fix => 'Reparar';

  @override
  String get setUp => 'Configurar';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SMS sin leer',
      one: '1 SMS sin leer',
      zero: 'Ningún SMS sin leer',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Abrir';

  @override
  String get conversationsEmpty => 'Aún no hay conversaciones.';

  @override
  String statusOffline(String name) {
    return '$name no tiene conexión. Puedes leer los SMS guardados y responder cuando vuelva.';
  }

  @override
  String statusChecking(String name) {
    return 'Conectando con $name…';
  }

  @override
  String statusOff(String name) {
    return 'Mensajes está desactivado en $name. En $name: Ferret → Más funciones → Mensajes.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret en $name aún no puede leer SMS. En $name: abre Ferret y permite SMS.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name no respondió. En $name: abre Ferret y vuelve a intentarlo.';
  }

  @override
  String get healthOk => 'SMS y respuestas';

  @override
  String healthOff(String name) {
    return 'Desactivado en $name';
  }

  @override
  String get healthNoAccess => 'Android desactivó el acceso de Ferret';

  @override
  String get healthChecking => 'Comprobando…';

  @override
  String healthOffHelp(String name) {
    return 'En $name: Ferret → Más funciones → Mensajes.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'En $name: abre Ferret y permite SMS.';
  }

  @override
  String get healthOffThisPhone => 'Desactivado en este teléfono';

  @override
  String get healthOffThisPhoneHelp =>
      'En este teléfono: Ajustes → Hacia tu equipo → Mensajes.';

  @override
  String get settingsNeedsAccess => 'Necesita acceso';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Necesita acceso en $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name no respondió';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get syncing => 'Sincronizando conversaciones recientes…';

  @override
  String get loadingOlder => 'Cargando SMS anteriores…';

  @override
  String loadFailed(String name) {
    return 'No se pudieron cargar los SMS de $name.';
  }

  @override
  String get pickConversation => 'Elige una conversación';

  @override
  String get composerHint => 'Mensaje SMS';

  @override
  String get send => 'Enviar';

  @override
  String composerOffline(String name) {
    return 'Responde cuando $name vuelva.';
  }

  @override
  String composerGroup(String name) {
    return 'Los mensajes de grupo necesitan MMS, que solo puede enviar la app de mensajes de $name. Responde en $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'El envío está desactivado en $name. En $name: abre Ferret y permite SMS para responder desde aquí.';
  }

  @override
  String get sending => 'Enviando…';

  @override
  String notSentBecause(String reason) {
    return 'No enviado. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name no está conectado.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret no tiene permiso para enviar SMS en $name. En $name: abre Ferret y permite SMS.';
  }

  @override
  String get outcomeNoRecipient =>
      'Esta conversación no tiene a nadie a quien enviar.';

  @override
  String outcomeGroup(String name) {
    return 'Los mensajes de grupo solo se pueden enviar desde $name.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name no tiene señal.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name no lo confirmó a tiempo. Revisa la conversación en $name antes de volver a enviar.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name no pudo enviarlo. Envíalo de nuevo o hazlo desde $name.';
  }

  @override
  String get retrySend => 'Enviar de nuevo';

  @override
  String get discard => 'Descartar';

  @override
  String get kindFailed => 'No entregado';

  @override
  String get kindQueued => 'Esperando para enviar';

  @override
  String get kindOutbox => 'Enviando…';

  @override
  String get photo => 'Foto';

  @override
  String get video => 'Vídeo';

  @override
  String get audio => 'Audio';

  @override
  String get contactCard => 'Contacto';

  @override
  String get attachment => 'Adjunto';

  @override
  String attachmentFrom(String name) {
    return '$name: Adjunto';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get you => 'Tú';

  @override
  String imageFailed(String name) {
    return 'No se pudo cargar la imagen de $name.';
  }

  @override
  String get rcsComputerNote =>
      'Los chats RCS no se muestran aquí. Llegan con las notificaciones de tu teléfono, donde puedes responderlos.';

  @override
  String get replyAction => 'Responder';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'SMS nuevo en $device';
  }

  @override
  String get markReadAction => 'Marcar como leído';

  @override
  String get replyFailedTitle => 'Respuesta no enviada';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevos',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Mostrar los SMS nuevos como notificaciones';

  @override
  String get notifyDetail =>
      'Con Responder, salvo que la conversación ya esté abierta aquí.';

  @override
  String get forgetHistory => 'Olvidar SMS guardados';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Ferret guarda los SMS recientes en $_temp0 para mostrarlos mientras el teléfono no tiene conexión.';
  }

  @override
  String get forgetConfirmTitle => '¿Olvidar los SMS guardados?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Esto elimina los SMS guardados en $_temp0. Tu teléfono los conserva todos.';
  }

  @override
  String get forgetConfirm => 'Olvidar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get searchHint => 'Buscar nombres, números y SMS';

  @override
  String get searchNoMatch => 'Ninguna conversación coincide.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se revisaron $count conversaciones en este equipo.',
      one: 'Se revisó 1 conversación en este equipo.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Buscar más atrás';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get codeCopied => 'Copiado';
}
