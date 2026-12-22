// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class MirroringLocalizationsEs extends MirroringLocalizations {
  MirroringLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Pantalla';

  @override
  String get showScreen => 'Ver pantalla';

  @override
  String windowTitle(String device) {
    return '$device — Pantalla';
  }

  @override
  String inWindowTitle(String device) {
    return 'La pantalla de $device tiene su propia ventana';
  }

  @override
  String get bringToFront => 'Traer al frente';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Ver la pantalla de $device en $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device te pregunta cada vez, salvo que esté conectado con un cable que hayas permitido.';
  }

  @override
  String get stop => 'Detener';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get back => 'Atrás';

  @override
  String get dismiss => 'Descartar';

  @override
  String get fullScreen => 'Pantalla completa';

  @override
  String get exitFullScreen => 'Salir de pantalla completa';

  @override
  String requestingTitle(String device) {
    return 'Preguntando a $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Responde en $device';
  }

  @override
  String waitingBody(String device) {
    return 'En $device, elige compartir toda la pantalla y toca Iniciar.';
  }

  @override
  String startingTitle(String device) {
    return '$device dijo que sí';
  }

  @override
  String get startingBody => 'Esperando la primera imagen…';

  @override
  String screenOffTitle(String device) {
    return 'La pantalla de $device está apagada';
  }

  @override
  String screenOffBody(String device) {
    return 'Reactiva $device para volver a verla.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device dijo que no';
  }

  @override
  String endDeniedBody(String device) {
    return 'Alguien tocó Cancelar en $device.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Nadie respondió en $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'La pregunta se queda en $device durante un minuto. Reactiva $device y vuelve a preguntar.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device ya está compartiendo su pantalla';
  }

  @override
  String get endBusyBody =>
      'Un teléfono comparte su pantalla con un solo dispositivo a la vez. Detén primero el otro.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device no puede compartir su pantalla';
  }

  @override
  String get endUnsupportedBody =>
      'Para ver una pantalla hace falta un teléfono Android con Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Compartir pantalla está desactivado en $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'En $device: abre Ferret → Ajustes → Hacia tu equipo y activa Permitir que mis equipos pidan ver esta pantalla. Después abre allí $_temp0 y comprueba que puede preguntar.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device no pudo mostrar la pregunta';
  }

  @override
  String endCannotAskBody(String device) {
    return 'En $device: abre Ferret o permite sus notificaciones. Después vuelve a preguntar.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device necesita una versión más reciente de Ferret';
  }

  @override
  String endVersionBody(String device) {
    return 'Actualiza Ferret en $device y vuelve a intentarlo.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device no puede enviar una imagen que $_temp0 pueda mostrar';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Actualiza Ferret en $device y en $_temp0 y vuelve a intentarlo.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device no está conectado';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'En $device: abre Ferret. ¿Está en la misma red Wi-Fi que $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device no respondió';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'En $device: abre Ferret. Después vuelve a intentarlo.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Detenido en $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Alguien tocó Detener en $device.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device dejó de compartir';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android deja de compartir cuando $device se bloquea o cuando alguien lo detiene desde la barra de estado. Desbloquea $device y vuelve a mostrarlo.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Se perdió la conexión con $device';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Comprueba que $device esté encendido y en la misma red Wi-Fi que $_temp0.';
  }

  @override
  String get endFailedTitle => 'La imagen se detuvo';

  @override
  String endFailedBody(String device) {
    return '$device no pudo capturar su pantalla.';
  }

  @override
  String get endDecoderFailedTitle => 'Este equipo no pudo mostrar la imagen';

  @override
  String endDecoderFailedBody(String device) {
    return 'El vídeo de $device no se reprodujo aquí.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Este equipo aún no puede reproducir el vídeo';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Para ver $device aquí, instala $package y vuelve a intentarlo.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Para ver $device aquí, Windows necesita el Media Feature Pack. Windows 11: Configuración → Sistema → Características opcionales → Ver características. Windows 10: Configuración → Aplicaciones → Aplicaciones y características → Características opcionales → Agregar una característica. Instálalo, reinicia el PC y vuelve a intentarlo.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perdidos',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Viendo la pantalla de $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Compartiendo pantalla con $device';
  }

  @override
  String sharingBody(String time) {
    return 'Todo lo que hay en esta pantalla se ve allí. Desde $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device quiere ver esta pantalla';
  }

  @override
  String get askingBody =>
      'Responde al aviso de Android. Si no lo ves, toca la notificación de Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return '$device vio la pantalla de $_temp0 durante $duration a las $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Viste la pantalla de $device durante $duration a las $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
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
  String get noticeAskBody => 'Toca para responder';

  @override
  String get noticeAskChannel => 'Solicitudes de compartir pantalla';

  @override
  String get noticeSharingBody => 'Todo lo que hay en esta pantalla se ve allí';

  @override
  String get noticeSharingChannel => 'Compartir pantalla';

  @override
  String get settingsAllow =>
      'Permitir que mis equipos pidan ver esta pantalla';

  @override
  String get settingsAllowBody =>
      'Android te pregunta cada vez. No se comparte nada antes de que digas que sí.';

  @override
  String sharingTitleSound(String device) {
    return 'Compartiendo pantalla y sonido con $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Todo lo que hay en esta pantalla se ve allí, con sonido. Desde $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Todo lo que hay en esta pantalla se ve allí, con sonido';

  @override
  String get settingsSendSound => 'Enviar también el sonido';

  @override
  String get settingsSendSoundBody =>
      'Los equipos que muestran esta pantalla también oyen lo que suena: música, vídeos, juegos. Solo mientras la pantalla está compartida, y nunca el micrófono. Algunas apps lo bloquean y se quedan en silencio.';

  @override
  String get settingsSendSoundPermission =>
      'Android llama a este permiso “grabar audio” y lo incluye en Micrófono. Ferret solo captura lo que reproduce el teléfono.';

  @override
  String get settingsSendSoundDenied =>
      'Android no lo permitió. Para cambiarlo, abre Ferret en los ajustes de apps de Android y ve a Permisos → Micrófono.';

  @override
  String get settingsSendSoundUnsupported =>
      'Enviar sonido requiere Android 10 o posterior.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Esta tableta',
        'other': 'Este teléfono',
      },
    );
    return '$_temp0 no puede capturar su pantalla';
  }

  @override
  String get settingsHistoryTitle => 'Historial';

  @override
  String get settingsHistoryEmptyShared =>
      'Nadie ha visto esta pantalla todavía.';

  @override
  String get clearHistory => 'Borrar historial';

  @override
  String get settingsPerDevice =>
      'Para que un equipo deje de preguntar, ábrelo desde Inicio.';

  @override
  String get summaryOff => 'Desactivado';

  @override
  String get summaryAsks => 'Pregunta cada vez';

  @override
  String get summaryCantCapture => 'No puede capturar';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Pedir ver la pantalla de $_temp0';
  }

  @override
  String get permissionAskOff =>
      'La pantalla está desactivada para todos los equipos. Actívala en Ajustes → Hacia tu equipo.';

  @override
  String healthAsks(String device) {
    return 'Pregunta en $device cada vez';
  }

  @override
  String get healthTryAgainHelp =>
      'Elige Ver pantalla para volver a intentarlo.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Desactivado en $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Abre Ajustes → Hacia tu equipo y activa Permitir que mis equipos pidan ver esta pantalla.';

  @override
  String healthShareBlocked(String device) {
    return 'Desactivado para $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Activa Pedir ver la pantalla de $_temp0 para $device, más abajo en esta página.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Ve ahora la pantalla de $_temp0';
  }

  @override
  String get healthShareAsks => 'Te pregunta cada vez';

  @override
  String get healthViewing => 'Mostrando su pantalla aquí';

  @override
  String healthTurnedOff(String device) {
    return 'Desactivado en $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device no puede compartir su pantalla';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device no pudo mostrar la pregunta';
  }

  @override
  String healthFailed(String device) {
    return '$device no pudo capturar su pantalla';
  }

  @override
  String get healthDecoderFailed => 'Este equipo no pudo mostrar la imagen';

  @override
  String get healthDecoderMissing =>
      'Este equipo necesita primero un decodificador de vídeo';

  @override
  String get targetCable => 'Cable';

  @override
  String get targetWireless => 'Depuración por Wi-Fi';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Instala las herramientas de plataforma de Android (incluyen adb) en $_temp0. Esta página avanza sola.';
  }

  @override
  String get setupDownloadToolTitle =>
      'Obtener la herramienta auxiliar de Android';

  @override
  String get setupDownloadToolBody =>
      'Ferret descarga una sola vez las herramientas de plataforma de Android desde Google, unos 16 MB.';

  @override
  String get download => 'Descargar';

  @override
  String get downloading => 'Descargando…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'La descarga no terminó. Comprueba la conexión a internet de $_temp0 y vuelve a intentarlo.';
  }

  @override
  String get setupStartToolTitle =>
      'Iniciar la herramienta auxiliar de Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Ferret no puede iniciar adb en $_temp0. Abre Android Studio o ejecuta adb start-server en Terminal. Esta página avanza sola.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Ferret necesita tu permiso en $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Permite Ferret en Red local, dentro de los ajustes de privacidad de $_temp0.';
  }

  @override
  String get buttonBack => 'Atrás';

  @override
  String get buttonHome => 'Inicio';

  @override
  String get buttonRecents => 'Recientes';

  @override
  String get receiverAirplayTitle =>
      'Ver aquí las pantallas del iPhone y el iPad';

  @override
  String get receiverAirplayBody =>
      'Este equipo aparece en Duplicar pantalla, en el Centro de control del iPhone. Te preguntamos antes de mostrar nada.';

  @override
  String get receiverOtherTitle =>
      'Permitir que otros dispositivos envíen su pantalla aquí';

  @override
  String get receiverOtherBody => 'Te preguntamos antes de mostrar nada.';

  @override
  String allowTitle(String device) {
    return '$device quiere mostrar aquí su pantalla';
  }

  @override
  String get allow => 'Mostrar';

  @override
  String get dontAllow => 'No permitir';

  @override
  String get close => 'Cerrar';

  @override
  String get showAgain => 'Mostrar de nuevo';

  @override
  String get askAgain => 'Preguntar de nuevo';

  @override
  String askAgainIn(String time) {
    return 'Podrás volver a preguntar en $time.';
  }

  @override
  String get how => 'Cómo';

  @override
  String get why => '¿Por qué?';

  @override
  String get wake => 'Reactivar';

  @override
  String get notMine => 'No es mío';

  @override
  String get showIt => 'Mostrar';

  @override
  String startingCableTitle(String device) {
    return 'Mostrando $device…';
  }

  @override
  String waitingNothing(String device) {
    return '¿No ves nada en $device? Abre la notificación de Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android pregunta cada vez. Ferret no puede saltárselo, ni querría.';

  @override
  String timeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Reconectando con $device…';
  }

  @override
  String lostTitle(String device) {
    return 'Se perdió $device';
  }

  @override
  String lostBody(String device) {
    return 'Se retomará cuando $device vuelva.';
  }

  @override
  String lostCableBody(String device) {
    return 'Vuelve a conectar $device. La imagen se retoma sola.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Esto empieza solo cuando $device se conecte.';
  }

  @override
  String get orDivider => 'o';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Conecta $device a $_temp0';
  }

  @override
  String get plugInBody => 'También podrás hacer clic y escribir en él.';

  @override
  String get buttonRotate => 'Girar';

  @override
  String get buttonKeyboard => 'Teclado';

  @override
  String get buttonScreenshot => 'Captura de pantalla';

  @override
  String screenshotSaved(String folder) {
    return 'Guardada en $folder';
  }

  @override
  String get screenshotFailed => 'No se pudo guardar la captura de pantalla.';

  @override
  String get showInFinder => 'Mostrar en el Finder';

  @override
  String get showInFolder => 'Mostrar en la carpeta';

  @override
  String get buttonNotifications => 'Panel de notificaciones';

  @override
  String get buttonVolumeUp => 'Subir volumen';

  @override
  String get buttonVolumeDown => 'Bajar volumen';

  @override
  String get buttonPower => 'Encendido';

  @override
  String get more => 'Más';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'clic derecho';

  @override
  String get keyMiddleClick => 'clic central';

  @override
  String get viewOnly => 'Solo ver';

  @override
  String viewOnlyBody(String device) {
    return '$device comparte su imagen, no sus controles. Para hacer clic y escribir, conéctalo con un cable.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'Un iPhone o iPad comparte su imagen, no sus controles.';

  @override
  String get controlWithCable => 'Controlar con el cable';

  @override
  String get viewOnlyToast => 'Solo ver.';

  @override
  String get keepToolbar => 'Mantener visible la barra de herramientas';

  @override
  String get phoneScreenOff => 'Pantalla del móvil apagada';

  @override
  String get soundTitle => 'Sonido';

  @override
  String get soundDetailHere => 'Aquí';

  @override
  String get soundDetailThere => 'En el teléfono';

  @override
  String get soundDetailNone => 'Ninguno';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'En $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'En $device';
  }

  @override
  String get soundVolume => 'Volumen';

  @override
  String soundMovesNote(String device) {
    return '$device se queda en silencio mientras su sonido suena aquí.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device también sigue sonando: baja su volumen para oírlo solo aquí. Las apps que bloquean la captura, como algunas de vídeo, se quedan en silencio.';
  }

  @override
  String soundNextTime(String device) {
    return '$device tiene que decir que sí otra vez, así que el sonido empezará la próxima vez.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device no está enviando su sonido. En el teléfono, abre Ferret, ve a Ajustes → Pantalla y activa Enviar también el sonido.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device no puede enviar su sonido. Hace falta Android 11 o posterior, y la pantalla desbloqueada cuando empieza la imagen.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device no puede enviar su sonido. Hace falta Android 10 o posterior y la última versión de Ferret en él.';
  }

  @override
  String soundFailed(String device) {
    return '$device no pudo capturar su sonido. Detén y vuelve a mostrar la pantalla.';
  }

  @override
  String get soundNoOutput =>
      'Este equipo no pudo reproducir el sonido. Comprueba su salida de sonido.';

  @override
  String get soundAirplay =>
      'El sonido por AirPlay aún no está disponible. Se queda en el iPhone.';

  @override
  String get soundWaiting => 'Esperando el sonido…';

  @override
  String get qualityGood => 'Buena';

  @override
  String get qualitySlow => 'Lenta';

  @override
  String get qualityPoor => 'Mala';

  @override
  String get pictureTitle => 'Imagen';

  @override
  String pictureTooltip(String quality) {
    return 'Imagen: $quality';
  }

  @override
  String get presetAuto => 'Auto';

  @override
  String get presetAutoBody => 'Ferret se adapta';

  @override
  String get presetSharp => 'Nítida';

  @override
  String get presetSharpBody => 'Tamaño completo';

  @override
  String get presetFast => 'Rápida';

  @override
  String get presetFastBody => 'Más pequeña, fluida';

  @override
  String get presetRestarts => 'Al cambiarla, la imagen se reinicia.';

  @override
  String presetNextTime(String device) {
    return '$device tiene que decir que sí otra vez para un cambio, así que se aplicará la próxima vez.';
  }

  @override
  String get presetAirplay => 'El iPhone elige la calidad.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Imagen básica en $_temp0 por ahora (unas 10 por segundo).';
  }

  @override
  String get details => 'Detalles';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Cable';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Mostrando por cable en su lugar.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Con cable, $device no pregunta cada vez. Hazlo solo con tu propio teléfono.';
  }

  @override
  String noticeSlow(String device) {
    return 'Conexión lenta con $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Conexión lenta con $device. Acércate al router Wi-Fi o conéctalo con un cable.';
  }

  @override
  String get useFast => 'Usar Rápida';

  @override
  String get textFieldHint => 'Escribe o pega y luego Intro';

  @override
  String get send => 'Enviar';

  @override
  String replaceTitle(String current, String next) {
    return '¿Dejar de mostrar $current y mostrar $next?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Mostrar $device';
  }

  @override
  String leaveTitle(String device) {
    return '¿Dejar de mostrar $device?';
  }

  @override
  String get leaveBody =>
      'Si sales de esta página, se deja de compartir en ambos dispositivos.';

  @override
  String get keepShowing => 'Seguir mostrando';

  @override
  String setupTitle(String device) {
    return 'Mostrar $device con un cable';
  }

  @override
  String get setupSubtitle => 'No hace falta ninguna app en el teléfono.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Conecta el teléfono a $_temp0';
  }

  @override
  String get stepDebugging => 'Activa la depuración por USB';

  @override
  String get stepDebuggingOn => 'En el teléfono:';

  @override
  String get stepDebugging1 => 'Ajustes → Información del teléfono';

  @override
  String get stepDebugging2 => 'Toca 7 veces Número de compilación';

  @override
  String get stepDebugging3 =>
      'Ajustes → Sistema → Opciones para desarrolladores → Depuración por USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi y otros';

  @override
  String get brandsBody =>
      'Samsung: Número de compilación está en Información del teléfono → Información del software.\nXiaomi: toca la versión del sistema en lugar de Número de compilación y activa también la depuración por USB (ajustes de Seguridad), o los clics no funcionarán.\nCualquier otro teléfono: busca Número de compilación en sus Ajustes.';

  @override
  String get stepAllow => 'Toca Permitir en el teléfono';

  @override
  String stepAllowNamed(String device) {
    return 'En $device: toca Permitir. Marca Permitir siempre desde este equipo.';
  }

  @override
  String get setupWaiting => 'Esperando el teléfono…';

  @override
  String get setupCables => 'Muchos cables solo cargan. Prueba con otro.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Una vez permitido, $_temp0 podrá ver y controlar el teléfono sin preguntar. Hazlo solo con tu propio teléfono.';
  }

  @override
  String get setupUnsupported =>
      'Este equipo no puede mostrar un teléfono por cable.';

  @override
  String airplayOn(String device) {
    return 'En $device:';
  }

  @override
  String get airplayStep1 =>
      'Abre el Centro de control (desliza hacia abajo desde la esquina superior derecha)';

  @override
  String get airplayStep2 => 'Toca Duplicar pantalla';

  @override
  String airplayStep3(String computer) {
    return 'Elige “$computer”';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Escuchando… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Solo ver. Sin sonido. Beta: una actualización de iOS puede dejar de funcionar.';

  @override
  String get airplayMacTitle => 'Los Mac ya lo hacen';

  @override
  String airplayMacBody(String device) {
    return 'En $device, elige este Mac en Duplicar pantalla o usa la función Pantalla del iPhone.';
  }

  @override
  String get useFerretAnyway => 'Usar Ferret de todos modos';

  @override
  String airplayConnecting(String device) {
    return '$device se está conectando';
  }

  @override
  String get airplayConnectingBody =>
      'El nombre es el que el dispositivo se pone a sí mismo. Di que sí solo si es tuyo.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Nadie eligió $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret estuvo escuchando dos minutos y luego se detuvo.';

  @override
  String get listenAgain => 'Escuchar de nuevo';

  @override
  String viewingDetail(String time, String way) {
    return 'Desde $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Preguntando a $device…';
  }

  @override
  String get lookForCableTitle => 'Buscar teléfonos por cable';

  @override
  String get lookForCableBody =>
      'Muestra cualquier teléfono Android conectado con la depuración por USB activada.';

  @override
  String get summaryCable => 'Busca un cable';

  @override
  String sharingReconnecting(String device) {
    return '$device se desconectó. Espera un momento a que vuelva.';
  }

  @override
  String get endStoppedHereTitle => 'Detenido';

  @override
  String endStoppedHereBody(String device) {
    return '$device ya no comparte su pantalla.';
  }

  @override
  String get allowNoticeBody => 'Di que sí solo si es tuyo.';

  @override
  String get controlAsk => 'Control';

  @override
  String get controlAsking => 'Preguntando…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'En $device, toca Una vez o Siempre para que $_temp0 pueda hacer clic y escribir allí.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Ya puedes hacer clic y escribir en $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device dijo que no al control. Aún puedes mirar.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Nadie respondió en $device. Haz clic en Control para volver a preguntar.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device detuvo el control. Aún puedes mirar.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Para hacer clic y escribir por Wi-Fi, activa el control de Ferret en $device: abre Ferret allí y ve a Ajustes → Hacia tu equipo.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return '¿Permitir que $computer controle $phone mientras muestra su pantalla?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return '¿Permitir que $computer controle $phone?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Mientras muestra esta pantalla, $computer puede tocar, deslizar y escribir aquí, hasta que lo detengas.';
  }

  @override
  String get controlAlways => 'Siempre';

  @override
  String get controlOnce => 'Una vez';

  @override
  String get controlNo => 'No';

  @override
  String controlledTitle(String computer) {
    return '$computer te está controlando';
  }

  @override
  String get controlledBody =>
      'Puede tocar y escribir aquí mientras muestra esta pantalla.';

  @override
  String get controlStop => 'Detener control';

  @override
  String get controlStopSharing => 'Dejar de compartir';

  @override
  String get noticeControlChannel => 'Control desde un equipo';

  @override
  String get settingsControlTitle => 'Control desde un equipo';

  @override
  String get settingsControlPowerUps =>
      'Un equipo que muestra esta pantalla puede tocar y escribir aquí, con Potenciadores. Te pregunta antes.';

  @override
  String get settingsControlService =>
      'El control de Ferret está activado. Un equipo que muestra esta pantalla puede tocar y escribir aquí después de preguntarte.';

  @override
  String get settingsControlOff =>
      'Para que un equipo que muestra esta pantalla pueda tocar y escribir aquí, activa el control de Ferret en los ajustes de Accesibilidad de Android.';

  @override
  String get settingsControlTurnOn => 'Activar el control de Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Activar control…';

  @override
  String get settingsControlOpen => 'Ajustes de Accesibilidad';

  @override
  String get settingsControlOpenShort => 'Abrir ajustes';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count equipos controlan',
      one: '1 equipo controla',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return '$_temp0 $_temp1 sin preguntar.';
  }

  @override
  String get settingsControlAskAgain => 'Preguntar cada vez';

  @override
  String get controlDisclosureTitle => '¿Activar el control de Ferret?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'El control de Ferret es un servicio de accesibilidad de Android. Con él, un equipo que hayas vinculado puede tocar, deslizar, usar Atrás e Inicio y escribir en $_temp0.\n\nSolo actúa mientras muestras esta pantalla a ese equipo y has dicho que sí al control. Una notificación lo indica todo el tiempo, con Detener.\n\nPara escribir, lee el campo de texto en el que escribes. No lee nada más, no guarda nada y no envía nada a ningún sitio.';
  }

  @override
  String get controlDisclosureSteps =>
      'Después, en Accesibilidad, toca Control de Ferret y actívalo.';

  @override
  String get controlDisclosureOpen => 'Abrir ajustes';

  @override
  String get notNow => 'Ahora no';

  @override
  String useCamera(String device) {
    return 'Usar la cámara de $device';
  }

  @override
  String get useCameraShort => 'Usar cámara';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Cámara';
  }

  @override
  String get cameraSavePicture => 'Guardar una foto';

  @override
  String get cameraSwitch => 'Cambiar de cámara';

  @override
  String get cameraUseAgain => 'Usar de nuevo';

  @override
  String get cameraPictureNote =>
      '720p a 30 fotogramas por segundo, como una cámara web.';

  @override
  String cameraWaitingBody(String device) {
    return 'En $device, toca Una vez o Siempre para encender su cámara.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return '¿No ves nada en $device? Abre Ferret allí.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Alguien tocó No en $device.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device está ocupado';
  }

  @override
  String get cameraBusyBody =>
      'Su pantalla o su cámara ya están en uso por otro dispositivo. Detén primero ese.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device no puede compartir su cámara';
  }

  @override
  String get cameraUnsupportedBody =>
      'Para usar la cámara de un teléfono hace falta un teléfono Android con la última versión de Ferret.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'La cámara está desactivada en $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'En $device: abre Ferret → Ajustes → Hacia tu equipo y activa Permitir que mis equipos pidan usar esta cámara. Después abre allí $_temp0 y comprueba que puede preguntar.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device no pudo encender su cámara';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'En $device: abre Ferret y permite la cámara. Después vuelve a preguntar.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'La cámara de $device está apagada.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device apagó su cámara';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android cerró la cámara o la tomó otra app. Vuelve a usarla cuando $device esté listo.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device no pudo iniciar su cámara.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Usando la cámara de $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Usaste la cámara de $device durante $duration a las $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return '$device usó la cámara de $_temp0 durante $duration a las $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return '¿Dejar de usar la cámara de $device?';
  }

  @override
  String get cameraLeaveBody => 'Si sales de esta página, la cámara se apaga.';

  @override
  String get cameraKeep => 'Mantener encendida';

  @override
  String cameraAskTitle(String computer) {
    return '$computer quiere usar tu cámara';
  }

  @override
  String get cameraAskBody =>
      'Verá lo que capta la cámara y oirá el micrófono, hasta que lo detengas.';

  @override
  String cameraOnTitle(String computer) {
    return 'Cámara encendida para $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Ve y oye a través de $_temp0. Desde $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Ve a través de la cámara de $_temp0. El micrófono está apagado. Desde $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Ve y oye a través de $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Ve a través de la cámara de $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Cámara para un equipo';

  @override
  String get settingsCameraTitle => 'Cámara para un equipo';

  @override
  String get settingsCameraAllow =>
      'Permitir que mis equipos pidan usar esta cámara';

  @override
  String get settingsCameraAllowBody =>
      'Respondes Una vez, Siempre o No. Una notificación con Detener se queda visible mientras la cámara está encendida.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count equipos usan esta cámara sin preguntar.',
      one: '1 equipo usa esta cámara sin preguntar.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Pedir usar la cámara de $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'La cámara está desactivada para todos los equipos. Actívala en Ajustes → Hacia tu equipo.';

  @override
  String get cameraTitle => 'Cámara';

  @override
  String displayUse(String device) {
    return 'Usar $device como pantalla';
  }

  @override
  String displayStopUsing(String device) {
    return 'Dejar de usar $device como pantalla';
  }

  @override
  String get displayUseShort => 'Usar como pantalla';

  @override
  String get displayStopShort => 'Detener pantalla';

  @override
  String displayAskingTitle(String device) {
    return 'Pidiendo a $device que sea una pantalla…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Alguien en $device tiene que decir que sí allí.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Creando una pantalla para $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device es una pantalla de $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Desde $time · Organízala en Ajustes del Sistema → Pantallas';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device dijo que no a ser una pantalla',
        'timedOut': 'Nadie respondió en $device',
        'busy': '$device ya es la pantalla de otro equipo',
        'unsupported':
            '$device aún no puede ser una pantalla. Actualiza Ferret allí.',
        'notConnected': '$device no está conectado',
        'noAnswer': '$device no respondió',
        'cannotExtend': 'Este Mac no puede crear una pantalla adicional. Requiere macOS 12.3 o posterior.',
        'needsScreenRecording':
            'Permite Ferret en Grabación de pantalla para usar $device como pantalla',
        'stoppedHere': 'Se dejó de usar $device como pantalla',
        'stoppedThere': '$device dejó de ser una pantalla',
        'lostConnection': 'Se perdió $device, así que su pantalla desapareció',
        'systemEnded': 'macOS terminó la pantalla en $device',
        'other': 'La pantalla de $device dejó de funcionar',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Ajustes del Sistema → Privacidad y seguridad → Grabación de pantalla. Activa Ferret, ciérralo y vuelve a abrirlo. ¿El interruptor está atenuado? En un Mac de trabajo, lo decide tu equipo de TI.';

  @override
  String get displayOpenSettings => 'Abrir Ajustes';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'android': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$device quiere usar $_temp0 como pantalla';
  }

  @override
  String get displayAllowBody =>
      'El ratón y el teclado funcionarán en su escritorio. Permítelo solo si es tuyo.';

  @override
  String get displayAllow => 'Permitir';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Este Mac',
        'windows': 'Este PC',
        'android': 'Este teléfono',
        'tablet': 'Esta tableta',
        'other': 'Este equipo',
      },
    );
    return '$_temp0 es la pantalla de $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Desde $time · Esc sale de pantalla completa';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Pantalla';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Conectando con $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device está creando una pantalla del tamaño de esta.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Pantalla de $device';
  }

  @override
  String get displayEscHint => 'Esc sale de pantalla completa';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'android': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device dejó de usar $_temp0 como pantalla',
        'stoppedHere': 'Se dejó de ser la pantalla de $device',
        'lostConnection': 'Se perdió $device',
        'noAnswer': '$device no envió su pantalla',
        'denied': '$device retiró su oferta',
        'other': 'La pantalla de $device dejó de funcionar',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device aún no puede recibir tus clics: permite Ferret en Accesibilidad allí.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Tus dedos funcionarán como su ratón. Permítelo solo si es tuyo.';

  @override
  String displayShowingSince(String time) {
    return 'Desde $time';
  }

  @override
  String get displayTouchHint =>
      'Toca para hacer clic · Mantén para clic derecho · Dos dedos desplazan';

  @override
  String displayHandleLabel(String device) {
    return 'Mostrar la barra de la pantalla de $device';
  }

  @override
  String displayStopTitle(String device) {
    return '¿Dejar de ser la pantalla de $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'Sus ventanas en esta pantalla vuelven a $device.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Funciona en nuestras pruebas, pero aún no en suficientes dispositivos reales';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Esta tableta',
        'other': 'Este teléfono',
      },
    );
    return '$_temp0 es la pantalla de $device';
  }

  @override
  String get displayingBody =>
      'Toca para volver a verla. Se detiene sola tras 10 minutos en segundo plano.';

  @override
  String get desktop => 'Escritorio';

  @override
  String get openAppShort => 'Abrir app';

  @override
  String openAppOn(String device) {
    return 'Abrir una app de $device en una ventana';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Escritorio';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key sale de pantalla completa';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Buscar apps de $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Abiertas en $device';
  }

  @override
  String get appKeepOnTop => 'Mantener encima';

  @override
  String appMoveToPhone(String device) {
    return 'Pasar a $device';
  }

  @override
  String get appOpenOwnWindow => 'Abrir en su propia ventana';

  @override
  String get appMoveToDesktop => 'Pasar al Escritorio';

  @override
  String get desktopFavourites => 'Favoritas';

  @override
  String get desktopRecent => 'Recientes';

  @override
  String get desktopAllApps => 'Todas las apps';

  @override
  String desktopNoResults(String query) {
    return 'Ninguna app coincide con «$query»';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Ajustes';

  @override
  String get desktopSettingsApp => 'Ajustes del Escritorio';

  @override
  String get desktopWallpaperTracks => 'Rastro';

  @override
  String get desktopWallpaperPaws => 'Patitas';

  @override
  String get desktopWallpaperRelay => 'Relevo';

  @override
  String get desktopWallpaperOled => 'Negro (OLED)';

  @override
  String get desktopPhoneApps => 'Apps del teléfono';

  @override
  String get desktopAppSize => 'Tamaño de las apps';

  @override
  String get desktopAppSizeKeywords =>
      'escala zoom más grande más pequeño texto';

  @override
  String get desktopAppSizeNote =>
      'Las apps que abras a partir de ahora tendrán el nuevo tamaño.';

  @override
  String get desktopPictures => 'Imágenes';

  @override
  String get desktopAddFavourite => 'Añadir a favoritas';

  @override
  String get desktopRemoveFavourite => 'Quitar de favoritas';

  @override
  String desktopLoading(String device) {
    return 'Buscando las apps de $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Conecta $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Escritorio abre las apps del teléfono por adb: un cable USB con depuración USB, o depuración inalámbrica en la misma red Wi-Fi.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Escritorio necesita Android 10 o posterior';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device tiene Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'No se encontraron apps';

  @override
  String desktopNoAppsBody(String device) {
    return 'Desbloquea $device y vuelve a intentarlo.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device no puede enviar más apps a la vez';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Cierra una de sus ventanas para abrir $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app ha vuelto a $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret no pudo traerla al frente. Ábrela desde las apps recientes del teléfono.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Las apps de $device están en el Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Haz clic en una para abrirla en una ventana, o pulsa $keys para buscar entre todas.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Haz clic en una para abrirla en una ventana, o busca entre todas con la lupa.';

  @override
  String appOpening(String app) {
    return 'Abriendo $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'Trayendo $app desde $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app se quedó en $device';
  }

  @override
  String get appStayedBody =>
      'Algunas apps solo se abren en la pantalla del propio teléfono. ¿En pantalla dividida? Sal de ella y vuelve a intentarlo.';

  @override
  String appLockedTitle(String device) {
    return 'Desbloquea $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app se abrirá aquí en cuanto se desbloquee.';
  }

  @override
  String get endPhoneLockedBody => 'Desbloquéalo y vuelve a intentarlo.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device no pudo enviar $app';
  }

  @override
  String get appFailedBody => 'Vuelve a intentarlo o reinicia el teléfono.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device ya no está conectado';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Vuelve a conectarlo y abre $app de nuevo.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'No se pudieron ver las apps de $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Suelta para enviar a $device';
  }

  @override
  String get dropHoverAdb =>
      'Las apps (.apk) se instalan. Los demás archivos van a Descargas.';

  @override
  String get dropHoverFerret =>
      'Los archivos van a donde Ferret guarda lo que recibe. Para instalar apps, conecta un cable o activa la Depuración por Wi-Fi.';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Copiando $file a $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiando $count archivos a $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Enviando $file a $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviando $count archivos a $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Copiando $app a $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Instalando $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Instalando $app, $index de $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Instalando $app… Mira $device, puede que te esté preguntando algo.';
  }

  @override
  String appInstalled(String app) {
    return '$app instalada.';
  }

  @override
  String appUpdated(String app) {
    return '$app actualizada.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps instaladas.',
      one: '1 app instalada.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed apps instaladas',
      one: '1 app instalada',
    );
    return '$_temp0, $failed no.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device tiene una versión más nueva de $app. Sus datos pueden no funcionar con esta más antigua.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device conserva la versión más reciente de $app. Android solo permite volver a una versión anterior en compilaciones de prueba.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app en $device viene de otra persona. Desinstálala allí primero para instalar esta. Eso borra sus datos, así que haz una copia antes.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'No hay espacio suficiente en $device para $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app no está hecha para $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app necesita un Android más reciente.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device bloquea las instalaciones desde un equipo.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'No se pudo instalar $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android dijo: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file está en Descargas en $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos están en Descargas en $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret aún no puede instalar archivos .$extension. Está en Descargas en $device.';
  }

  @override
  String get foldersNotYet => 'Aún no se pueden enviar carpetas.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'No se pudo enviar $file a $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron enviar $count archivos a $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file está en $device. Para instalarlo desde aquí, conecta un cable o activa la Depuración por Wi-Fi.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file enviado a $device.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos enviados a $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Intentar de todos modos';

  @override
  String get openApp => 'Abrir';

  @override
  String get showDetails => 'Detalles';

  @override
  String get showFailed => 'Ver';

  @override
  String get sendFile => 'Enviar archivo…';

  @override
  String closeAppTitle(String app) {
    return '¿Cerrar $app?';
  }

  @override
  String closeAppBody(String device) {
    return 'También se cierra en $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Cerrar $app';
  }

  @override
  String get dontAskAgain => 'No volver a preguntar';

  @override
  String get forceStop => 'Forzar detención';

  @override
  String forceStopTitle(String app) {
    return '¿Forzar la detención de $app?';
  }

  @override
  String forceStopBody(String device) {
    return 'Todo lo que hace en $device se detiene, incluso en segundo plano. Lo que no esté guardado puede perderse.';
  }

  @override
  String get desktopAskBeforeClosing => 'Preguntar antes de cerrar una app';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'cerrar salir detener confirmar ventana';

  @override
  String get desktopOpenInWindow => 'Abrir en una ventana';
}
