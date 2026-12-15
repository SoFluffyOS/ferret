// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class IphoneLocalizationsEs extends IphoneLocalizations {
  IphoneLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Reproduciendo en $device';
  }

  @override
  String pausedOn(String device) {
    return 'En pausa en $device';
  }

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausar';

  @override
  String get next => 'Siguiente';

  @override
  String get previous => 'Anterior';

  @override
  String get volumeUp => 'Subir volumen';

  @override
  String get volumeDown => 'Bajar volumen';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device no respondió. Mantenlo cerca de $_temp0 y vuelve a intentarlo.';
  }

  @override
  String get problemBluetoothOffTitle => 'El Bluetooth está desactivado';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Activa el Bluetooth en $_temp0 para ver aquí las notificaciones y el contenido multimedia de tu iPhone.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret no puede usar el Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Permite el Bluetooth para Ferret en los ajustes de privacidad de $_temp0 y vuelve a intentarlo.';
  }

  @override
  String get problemNoDeviceTitle => 'Elige tu iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Vincúlalo con $_temp0 y luego elígelo en Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device no comparte con $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'En $device: Ajustes → Bluetooth, toca ⓘ junto a $_temp0 y activa Compartir notificaciones del sistema. ¿No aparece en la lista? Vuelve a vincularlo.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Ajustes de Bluetooth';

  @override
  String get openFailed =>
      'No se pudieron abrir los ajustes de Bluetooth. Ábrelos desde los ajustes del sistema.';

  @override
  String get setUp => 'Configurar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get settingsEnable => 'Conectar un iPhone';

  @override
  String get settingsEnableBody =>
      'Muestra sus notificaciones y lo que reproduce, por Bluetooth. No hay que instalar nada en el iPhone.';

  @override
  String get worksTitle => 'Qué funciona con un iPhone';

  @override
  String get worksBody =>
      'Notificaciones según llegan, con Borrar, Responder y Rechazar. Reproducir, pausar, saltar y volumen de lo que reproduzca el iPhone.';

  @override
  String get limitsTitle => 'Todavía no';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Leer y enviar mensajes (SMS e iMessage) y atender llamadas en $_temp0. Apple reserva los archivos, el portapapeles y Handoff para sus propios dispositivos.';
  }

  @override
  String get macNoteTitle => 'Beta en Mac';

  @override
  String get macNote =>
      'Solo funciona mientras macOS esté conectado al iPhone por Bluetooth, y puede que macOS se quede con las notificaciones del iPhone.';

  @override
  String get statusUnsupported =>
      'Este equipo no tiene Bluetooth LE, que la conexión con el iPhone necesita.';

  @override
  String get statusNotConfigured =>
      'Esta versión de Ferret no tiene permiso para usar el Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Conectando con $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Conectado con $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device está fuera de alcance. Ferret se reconecta cuando vuelva.';
  }

  @override
  String statusFailed(String device) {
    return 'No se pudo comunicar con $device. Se volverá a intentar en breve.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'No disponible en $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device está fuera de alcance';
  }

  @override
  String summaryNotShared(String device) {
    return '$device no comparte';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device no comparte sus notificaciones. En $device: Ajustes → Bluetooth, toca ⓘ junto a $_temp0 y activa Compartir notificaciones del sistema.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device no comparte lo que reproduce con $_temp0.';
  }

  @override
  String get setupTitle => 'Vincula tu iPhone';

  @override
  String get setupStepUnlock =>
      'En el iPhone: desbloquéalo y abre Ajustes → Bluetooth. Mantén esa pantalla abierta.';

  @override
  String get setupStepPairWindows =>
      'En este PC, abre la configuración de Bluetooth, elige Agregar dispositivo → Bluetooth y selecciona el iPhone. Confirma el código en ambos.';

  @override
  String get setupStepPairMac =>
      'Mantén el iPhone con la sesión iniciada y cerca de este Mac con el Bluetooth activado, para que macOS se conecte con él.';

  @override
  String get setupStepPairLinux =>
      'Este equipo ya aparece en el iPhone, en Otros dispositivos. Tócalo allí y confirma el código en ambos.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Cuando el iPhone lo pregunte, permite que muestre notificaciones en $_temp0.';
  }

  @override
  String get setupStepChoose => 'Elige el iPhone abajo.';

  @override
  String get devicesTitle => 'Dispositivos vinculados';

  @override
  String get devicesEmpty => 'Aún no se ha encontrado ningún iPhone vinculado.';

  @override
  String get devicesRefresh => 'Buscar de nuevo';

  @override
  String get deviceUse => 'Usar';

  @override
  String get deviceConnected => 'Conectado';

  @override
  String get deviceUnnamed => 'Dispositivo sin nombre';

  @override
  String get forget => 'Usar otro iPhone';

  @override
  String get settingsNotifications => 'Mostrar notificaciones';

  @override
  String get settingsNotificationsBody =>
      'Solo las nuevas. Lo que ya estaba en el iPhone se queda allí.';

  @override
  String get settingsMedia => 'Controles multimedia';

  @override
  String get settingsMediaBody =>
      'Una tarjeta con lo que reproduce el iPhone y sus controles.';

  @override
  String get settingsHidePreviews =>
      'Ocultar el contenido de las notificaciones';

  @override
  String get settingsHidePreviewsBody =>
      'Muestra solo de qué app es, por si otros pueden ver tu pantalla.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Notificación nueva';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Borrar';

  @override
  String get actionAnswer => 'Responder';

  @override
  String get actionDecline => 'Rechazar';

  @override
  String get actionCallBack => 'Devolver llamada';

  @override
  String get actionAccept => 'Aceptar';

  @override
  String actionFailedTitle(String device) {
    return '$device no respondió';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Eso no llegó a $device. Mantenlo cerca de $_temp0 y vuelve a intentarlo.';
  }
}
