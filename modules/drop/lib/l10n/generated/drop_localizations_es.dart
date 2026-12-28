// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class DropLocalizationsEs extends DropLocalizations {
  DropLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Archivos';

  @override
  String get cardEmpty =>
      'Suelta archivos aquí para enviarlos a tus dispositivos.';

  @override
  String get cardEmptyPhone =>
      'Envía fotos y archivos a tus otros dispositivos.';

  @override
  String get otherApps => 'Deja que otros teléfonos te envíen archivos';

  @override
  String get sendFiles => 'Enviar archivos';

  @override
  String activityFrom(String what, String device) {
    return '$what de $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what a $device';
  }

  @override
  String get activityText => 'Texto';

  @override
  String activitySavedTo(String folder) {
    return 'Guardado en $folder';
  }

  @override
  String get activitySaved => 'Guardado';

  @override
  String get activitySent => 'Enviado';

  @override
  String activityProgress(String done, String total) {
    return '$done de $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done de $total · faltan $eta';
  }

  @override
  String get activityWaiting => 'Esperando respuesta…';

  @override
  String activityOffer(String device) {
    return '$device quiere enviar';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Mostrar en el Finder';

  @override
  String get guestTitle => 'Recibir un archivo con Quick Share o LocalSend';

  @override
  String get guestTitleLocalSend => 'Recibir un archivo con LocalSend';

  @override
  String get guestBody =>
      'Alguien sin vincular puede enviar un archivo aquí con Quick Share, LocalSend o Ferret. No puede ver nada más. Se cierra a los 10 minutos o cuando llegue el archivo.';

  @override
  String get guestBodyLocalSend =>
      'Alguien sin vincular puede enviar un archivo aquí con LocalSend o Ferret. No puede ver nada más. Se cierra a los 10 minutos o cuando llegue el archivo.';

  @override
  String get guestBodyFerret =>
      'Alguien sin vincular puede enviar un archivo aquí con Ferret. No puede ver nada más. Se cierra a los 10 minutos o cuando llegue el archivo.';

  @override
  String get guestBodyQuickShare =>
      'Alguien sin vincular puede enviar un archivo aquí con Quick Share o Ferret. No puede ver nada más. Se cierra a los 10 minutos o cuando llegue el archivo.';

  @override
  String get guestTitleQuickShare => 'Recibir un archivo con Quick Share';

  @override
  String get guestTitleFerret => 'Recibir un archivo con Ferret';

  @override
  String get guestAction => 'Permitir una vez';

  @override
  String get guestWaiting =>
      'Abierto para un archivo de un invitado. En su dispositivo elige el nombre de abajo, y tú dices que sí antes. Se cierra cuando llega el archivo.';

  @override
  String get guestUnseen =>
      '¿No te aparece? El Wi-Fi de hoteles y de invitados suele aislar los dispositivos. Prueba con el punto de acceso de un teléfono.';

  @override
  String get clearFinished => 'Quitar terminados';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Texto';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Esperando a que $device acepte…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device quiere enviar esto';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'A $device · $done de $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'De $device · $done de $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/s · faltan $eta';
  }

  @override
  String get statusVerifying => 'Comprobando el archivo…';

  @override
  String statusSent(String device) {
    return 'Enviado a $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Guardado ✓ · de $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'De $device';
  }

  @override
  String get statusCancelled => 'Cancelado';

  @override
  String get statusDeclined => 'Rechazado';

  @override
  String failureDeclined(String device) {
    return '$device lo rechazó.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device no respondió a tiempo.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device se quedó sin conexión. Continuará cuando $device vuelva.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device se quedó sin conexión. Seguirá cuando $device vuelva.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'En pausa en $done de $total. Seguirá cuando $device vuelva.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Esperando a $device. Saldrá en cuanto $device vuelva.';
  }

  @override
  String noticePaused(String device) {
    return 'En pausa con $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device no está conectado. En $device: abre Ferret y vuelve a intentarlo aquí.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device necesita una versión más reciente de Ferret para recibir archivos.';
  }

  @override
  String get failureStorage =>
      'No se pudo guardar el archivo. Revisa el espacio libre y la carpeta de recepción.';

  @override
  String failureStorageSending(String device) {
    return '$device no pudo guardar el archivo. Puede que se haya quedado sin espacio.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'No hay espacio suficiente para $name: necesita $needed, hay $free libres';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device no tiene espacio: necesita $needed, hay $free libres';
  }

  @override
  String get actionStorageSettings => 'Abrir Ajustes';

  @override
  String get failureChecksum => 'El archivo llegó dañado.';

  @override
  String get failureSourceChanged =>
      'El archivo cambió o se movió mientras se enviaba.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device canceló.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device perdió el rastro de esta transferencia. Envíala de nuevo.';
  }

  @override
  String failureProtocol(String device) {
    return 'Algo falló con $device.';
  }

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionReveal => 'Mostrar en carpeta';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionResume => 'Reanudar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionAccept => 'Aceptar';

  @override
  String get actionDecline => 'Rechazar';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionDismiss => 'Descartar';

  @override
  String noticeSending(String device) {
    return 'Enviando a $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Recibiendo de $device';
  }

  @override
  String noticeSent(String device) {
    return 'Enviado a $device';
  }

  @override
  String noticeText(String device) {
    return 'Texto de $device';
  }

  @override
  String noticeFailed(String device) {
    return 'La transferencia con $device se detuvo';
  }

  @override
  String noticeOffer(String device) {
    return '$device quiere enviarte algo';
  }

  @override
  String get noticeNoDevice => 'No hay dispositivo al que enviar';

  @override
  String get noticeNoDeviceBody =>
      'Abre Ferret en uno de tus dispositivos y vuelve a intentarlo.';

  @override
  String get noticeNothing => 'Nada que enviar';

  @override
  String get noticeNothingBody =>
      'Todavía no se pueden enviar carpetas. Elige los archivos que contienen.';

  @override
  String get pickerTitle => '¿A qué dispositivo enviar?';

  @override
  String get settingsReceiveFolder => 'Carpeta de recepción';

  @override
  String get settingsChange => 'Cambiar…';

  @override
  String get settingsUseDefault => 'Usar la predeterminada';

  @override
  String get settingsFolderName => 'Nombre de la carpeta en Descargas';

  @override
  String get settingsSave => 'Guardar';

  @override
  String get settingsAutoAccept => 'Aceptar de mis dispositivos';

  @override
  String get settingsAutoAcceptBody =>
      'Los archivos de tus dispositivos vinculados van directos a la carpeta de recepción. Desactívalo para aprobar cada uno.';

  @override
  String failurePinRequired(String device) {
    return '$device pide un PIN. Pídeselo a su dueño e introdúcelo.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Demasiados PIN incorrectos para $device. Espera un momento y vuelve a intentarlo.';
  }

  @override
  String failureBusy(String device) {
    return '$device está ocupado con otra transferencia. Inténtalo cuando termine.';
  }

  @override
  String failureUnreachable(String device) {
    return 'No se pudo conectar con $device. En $device: mantén LocalSend abierto, con el mismo Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device no es el dispositivo que decía ser. No se envió nada.';
  }

  @override
  String get actionEnterPin => 'Introducir PIN';

  @override
  String pinTitle(String device) {
    return 'PIN de $device';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'Enviar';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Huella $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más',
    );
    return '$names y $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device no está vinculado con Ferret. Acepta solo si lo esperabas.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Buscando dispositivos con LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'No se encontraron dispositivos con LocalSend. En el otro dispositivo: abre LocalSend, con el mismo Wi-Fi.';

  @override
  String get pickerNoDevices => 'Ninguno de tus dispositivos está conectado.';

  @override
  String get pickerSearchAgain => 'Buscar de nuevo';

  @override
  String get pickerLinkTitle => '¿A qué dispositivo enviar el enlace?';

  @override
  String get pickerOpenTitle => 'O ábrelo allí';

  @override
  String pickerOpenOn(String device) {
    return 'Abrir en $device';
  }

  @override
  String noticeGone(String device) {
    return 'No se encontró $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'En $device: abre LocalSend y vuelve a enviar.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Deja que dispositivos con la app LocalSend envíen aquí.';

  @override
  String get receiveStarting => 'Activando…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Visible como $alias · faltan $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Visible como $alias · siempre activo';
  }

  @override
  String get receiveCannotListen =>
      'No se pudo iniciar. Puede que un firewall u otra app lo esté bloqueando.';

  @override
  String get receiveNoIdentity =>
      'No se pudo preparar este dispositivo para LocalSend.';

  @override
  String get receiveTurnOn => 'Permitir 10 min';

  @override
  String get receiveTryAgain => 'Reintentar';

  @override
  String get receiveStop => 'Detener';

  @override
  String get settingsLocalSend => 'Usar con LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Envía archivos a dispositivos con la app LocalSend y recibe de ellos cuando lo actives. Cada archivo de LocalSend pregunta antes.';

  @override
  String get settingsReceiveAlways => 'Recibir siempre de LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Mantiene este dispositivo visible para los dispositivos LocalSend de tu red, también tras reiniciar. Si lo desactivas, es visible durante 10 minutos cuando lo pides.';

  @override
  String failureConnectionLost(String device) {
    return 'Se perdió la conexión con $device. En $device: envíalo de nuevo.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Algo falló con $device. En $device: envíalo de nuevo.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. Debe coincidir con el de $device.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Código $code. Debe coincidir con el de $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Código $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Comprueba que $device muestra el código $code.';
  }

  @override
  String get pickerGuest => 'Ferret, sin vincular';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Deja que teléfonos Android sin Ferret envíen aquí.';

  @override
  String get quickShareFinishing =>
      'Ya no es visible. Terminando una transferencia…';

  @override
  String get quickShareCannotAdvertise =>
      'No se pudo hacer visible. Puede que un firewall o una VPN lo esté bloqueando.';

  @override
  String get quickShareTurnOn => 'Mostrar 10 min';

  @override
  String get settingsQuickShare => 'Usar con Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Los teléfonos Android pueden enviar archivos a este dispositivo con Quick Share mientras lo haces visible. Cada archivo pregunta antes.';

  @override
  String get healthOk => 'Aún no se ha enviado nada';

  @override
  String healthArrive(String folder) {
    return 'Llegan a $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name recibió lo último que enviaste';
  }

  @override
  String healthLastReceived(String name) {
    return 'Llegó lo último que envió $name';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name rechazó lo último que enviaste';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Rechazaste lo último que envió $name';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name canceló la última transferencia';
  }

  @override
  String get healthCancelledHere => 'Cancelaste la última transferencia';

  @override
  String healthNoAnswerThere(String name) {
    return '$name no respondió la última vez que enviaste';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Lo último que envió $name no se aceptó a tiempo';
  }

  @override
  String get healthSendAgain => 'Vuelve a enviar los archivos desde aquí.';

  @override
  String healthSendAgainThere(String name) {
    return 'En $name: vuelve a enviar los archivos.';
  }

  @override
  String summaryFolder(String folder) {
    return 'A $folder';
  }

  @override
  String get summaryOff => 'Desactivado';

  @override
  String get summaryAlwaysReceives => 'Recibe siempre';

  @override
  String get summaryReceivingNow => 'Recibiendo ahora';

  @override
  String get summaryReceivesOnAsk => 'Recibe cuando lo permites';

  @override
  String get summaryCannotReceive => 'No puede recibir ahora';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return 'Suelta archivos aquí para enviarlos a $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Elige fotos y archivos para enviar a $device.';
  }

  @override
  String get filesChoose => 'Elegir archivos…';

  @override
  String filesOffline(String device) {
    return '$device no está conectado. Envíale archivos cuando lo esté.';
  }

  @override
  String get filesRecent => 'Enviados y recibidos';

  @override
  String filesNone(String device) {
    return 'Los archivos que envíes a $device y los que te envíe aparecen aquí.';
  }

  @override
  String get back => 'Atrás';

  @override
  String progressWeak(String progress) {
    return 'Conexión débil · $progress';
  }

  @override
  String get actionTryAll => 'Reintentar todo';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret en $device es demasiado antiguo para carpetas. Actualízalo o envía los archivos.';
  }

  @override
  String get actionSendLoose => 'Enviar los archivos';

  @override
  String get filesChooseFolder => 'Elegir una carpeta…';

  @override
  String get sendFolder => 'Enviar una carpeta';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total archivos',
      one: '1 archivo',
    );
    return '$done de $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enlaces o archivos especiales omitidos',
      one: '1 enlace o archivo especial omitido',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'Archivos › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este iPad',
        'other': 'este iPhone',
      },
    );
    return 'Mantén Ferret abierto en $_temp0 mientras envían.';
  }

  @override
  String get heldTitle =>
      '¿Enviar lo que llegó mientras Ferret estaba bloqueado?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se compartieron $count elementos con Ferret mientras estaba bloqueado.',
      one: 'Se compartió 1 elemento con Ferret mientras estaba bloqueado.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Enviar';

  @override
  String get heldDiscard => 'Descartar';
}
