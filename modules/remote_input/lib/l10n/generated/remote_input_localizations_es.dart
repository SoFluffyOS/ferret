// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class RemoteInputLocalizationsEs extends RemoteInputLocalizations {
  RemoteInputLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Control';

  @override
  String get useAsTouchpad => 'Control';

  @override
  String get back => 'Atrás';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device controle $_temp0?';
  }

  @override
  String consentBody(String device) {
    return '$device puede mover el puntero, hacer clic y escribir aquí hasta que lo detengas. Lo verás todo el tiempo.';
  }

  @override
  String get allowOnce => 'Permitir una vez';

  @override
  String get allowAlways => 'Permitir siempre';

  @override
  String get dontAllow => 'No permitir';

  @override
  String controlledBy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device está controlando $_temp0';
  }

  @override
  String controlledSince(String time) {
    return 'Desde $time. Puede mover el puntero y escribir.';
  }

  @override
  String get stop => 'Detener control';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device está controlando $_temp0';
  }

  @override
  String get activityStop => 'Detener';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device controló $_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Durante $minutes min',
      one: 'Durante 1 min',
      zero: 'Durante menos de un minuto',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Toca Detener control para recuperar $_temp0.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device aún no puede controlar $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Permite Ferret en los ajustes de Accesibilidad y vuelve a intentarlo en $device.';
  }

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get dismiss => 'Descartar';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
      zero: 'menos de un minuto',
    );
    return '$device controló $_temp0 durante $_temp1 a las $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Permitir que mis dispositivos controlen $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Un teléfono se convierte en su panel táctil y teclado, o bien otro equipo presta los suyos. Cada uno te pregunta antes.';

  @override
  String get statusReadyQuartz => 'Activado. Usa el acceso de Accesibilidad.';

  @override
  String get statusReadySendInput =>
      'Activado. No se pueden controlar las apps que se ejecutan como administrador.';

  @override
  String get statusReadyUinput =>
      'Activado. Usa un dispositivo de entrada virtual.';

  @override
  String get statusReadyXdotool =>
      'Activado. Usa xdotool, que solo funciona en X11.';

  @override
  String get statusReadyYdotool => 'Activado. Usa ydotool.';

  @override
  String get statusNeedsPermission =>
      'El acceso de Accesibilidad está desactivado';

  @override
  String get statusNeedsPermissionBody =>
      'macOS pregunta antes de que una app pueda mover el puntero o escribir. Activa Ferret en la lista y vuelve. ¿El interruptor está atenuado? En un Mac de trabajo, lo decide tu equipo de TI.';

  @override
  String get allowAccess => 'Permitir acceso';

  @override
  String get statusNoLinuxBackend => 'Este equipo aún no se puede controlar';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret necesita acceso de escritura a /dev/uinput, o bien xdotool (X11) o ydotool (Wayland). Instala uno con tu gestor de paquetes y vuelve a comprobar.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool está instalado, pero su servicio no se está ejecutando';

  @override
  String get statusYdotoolNotRunningBody =>
      'Inicia el servicio ydotoold y vuelve a comprobar.';

  @override
  String get statusFailed => 'Aún sin comprobar';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Ferret aún no sabe si puede controlar $_temp0. Vuelve a comprobar.';
  }

  @override
  String get checkAgain => 'Comprobar de nuevo';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Para que un teléfono o equipo controle $_temp0 sin preguntar, ábrelo desde Inicio.';
  }

  @override
  String get settingsHostTitle => 'Puntero y teclado';

  @override
  String get settingsTouchpadTitle => 'Panel táctil';

  @override
  String get summaryOn => 'Activado';

  @override
  String get summaryOff => 'Desactivado';

  @override
  String get summaryNeedsAccess => 'Requiere acceso';

  @override
  String get summaryUnavailable => 'Aún no disponible';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Controlar $_temp0 sin preguntar';
  }

  @override
  String get permissionAlwaysDetail =>
      'Lo seguirás viendo todo el tiempo, con Detener control.';

  @override
  String get permissionAlwaysOff =>
      'El control está desactivado. Actívalo en Ajustes → Control.';

  @override
  String get settingsHistoryTitle => 'Quién lo controló';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Ningún dispositivo ha controlado $_temp0 todavía.';
  }

  @override
  String get clearHistory => 'Borrar historial';

  @override
  String get settingsSpeed => 'Velocidad del panel táctil';

  @override
  String get settingsSpeedBody =>
      'Cuánto se mueve el puntero con el mismo movimiento del dedo.';

  @override
  String get settingsNaturalScroll => 'Desplazamiento natural';

  @override
  String get settingsNaturalScrollBody =>
      'Mueve dos dedos hacia arriba para bajar, como en la pantalla del teléfono.';

  @override
  String requesting(String device) {
    return 'Preguntando a $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Esperando a $device';
  }

  @override
  String waitingBody(String device) {
    return 'En $device: haz clic en Permitir una vez. Elige Permitir siempre y no volverá a preguntar.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get touchpadHint =>
      'Un dedo mueve el puntero. Toca para hacer clic, mantén para clic derecho. Dos dedos desplazan. Toca y desliza para arrastrar.';

  @override
  String get leftButton => 'Clic izquierdo';

  @override
  String get rightButton => 'Clic derecho';

  @override
  String get keyboardHint => 'Escribe aquí';

  @override
  String get showKeyboard => 'Teclado';

  @override
  String get hideKeyboard => 'Ocultar teclado';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Intro';

  @override
  String get keyBackspace => 'Retroceso';

  @override
  String get keyLeft => 'Izquierda';

  @override
  String get keyRight => 'Derecha';

  @override
  String get keyUp => 'Arriba';

  @override
  String get keyDown => 'Abajo';

  @override
  String get mediaPrevious => 'Anterior';

  @override
  String get mediaPlayPause => 'Reproducir o pausar';

  @override
  String get mediaNext => 'Siguiente';

  @override
  String get volumeDown => 'Bajar volumen';

  @override
  String get volumeMute => 'Silenciar';

  @override
  String get volumeUp => 'Subir volumen';

  @override
  String get modShift => 'Mayús';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Opción';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Súper';

  @override
  String deniedDenied(String device) {
    return '$device dijo que no.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Nadie respondió en $device.';
  }

  @override
  String deniedBusy(String device) {
    return 'Otro dispositivo está controlando $device ahora mismo.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device necesita primero el acceso de Accesibilidad. En $device: abre Ferret y permítelo.',
        'linux':
            '$device necesita primero acceso de escritura a /dev/uinput, o bien xdotool o ydotool. En $device: abre Ferret → Ajustes → Control para ver qué necesita.',
        'other':
            '$device necesita primero permiso para mover el puntero y escribir. En $device: abre Ferret → Ajustes → Control y haz clic en Permitir acceso.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device aún no se puede controlar. Necesita acceso de escritura a /dev/uinput, o bien xdotool o ydotool. En $device: abre Ferret → Ajustes → Control para ver cuál.',
        'other':
            '$device aún no se puede controlar. En $device: abre Ferret → Ajustes → Control para ver por qué.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'El control está desactivado en $device. En $device: abre Ferret → Ajustes → Control y actívalo.';
  }

  @override
  String deniedVersion(String device) {
    return '$device tiene una versión anterior de Ferret. Actualiza Ferret en $device y vuelve a intentarlo.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Alguien lo detuvo en $device.';
  }

  @override
  String get stoppedIdle => 'Se detuvo tras mucho tiempo sin actividad.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return '$device ya no permite que $_temp0 lo controle.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device ya no puede mover el puntero ni escribir. En $device: comprueba el acceso de Accesibilidad.',
        'linux':
            '$device ya no puede mover el puntero ni escribir. En $device: abre Ferret → Ajustes → Control y comprueba /dev/uinput, xdotool o ydotool.',
        'other':
            '$device ya no puede mover el puntero ni escribir. En $device: abre Ferret → Ajustes → Control para ver por qué.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Se perdió la conexión con $device.';
  }

  @override
  String unreachable(String device) {
    return '$device no respondió. En $device: abre Ferret.';
  }

  @override
  String get tryAgain => 'Reintentar';

  @override
  String healthAsksFirst(String device) {
    return 'Pregunta antes en $device';
  }

  @override
  String healthAlways(String device) {
    return 'Permitido en $device sin preguntar';
  }

  @override
  String healthControlling(String device) {
    return 'Controlando $device ahora';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'En $device: abre Ferret → Ajustes → Control y haz clic en Permitir acceso.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'En $device: abre Ferret → Ajustes → Control para ver qué necesita.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'En $device: abre Ferret → Ajustes → Control y activa Permitir que mis dispositivos controlen $_temp0.';
  }

  @override
  String healthVersion(String device) {
    return 'Requiere actualizar Ferret en $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'En $device: actualiza Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device no respondió la última vez';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'En $device: abre Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Pregunta antes de controlar $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Puede controlar $_temp0 sin preguntar';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Controlando $_temp0 ahora';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Desactivado en $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Abre Ajustes → Control y activa Permitir que mis dispositivos controlen $_temp0.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Requiere el acceso de Accesibilidad en este Mac',
        'windows': 'Requiere permiso en este PC',
        'other': 'Requiere permiso en este equipo',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Abre Ajustes → Control y haz clic en Permitir acceso.';

  @override
  String get healthHostUnavailable => 'Aún no se puede controlar';

  @override
  String get healthHostUnavailableHelp =>
      'Abre Ajustes → Control para ver qué necesita.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Requiere el acceso de Accesibilidad en $device',
        'linux': 'Requiere uinput, xdotool o ydotool en $device',
        'other': 'Requiere permiso en $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device no se puede controlar';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Desactivado en $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device bloquee $_temp0?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device quiere bloquear la pantalla ahora. Elige Permitir siempre y la próxima vez se bloqueará al instante.';
  }

  @override
  String lockDevice(String device) {
    return 'Bloquear $device';
  }

  @override
  String get lockShort => 'Bloquear';

  @override
  String lockAsking(String device) {
    return 'Bloqueando $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Si pregunta, responde en $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device bloqueado';
  }

  @override
  String lockDenied(String device) {
    return '$device no permitió el bloqueo';
  }

  @override
  String lockTimedOut(String device) {
    return '$device no respondió';
  }

  @override
  String get lockTimedOutDetail =>
      'Nadie dijo que sí a tiempo, o se quedó sin conexión.';

  @override
  String lockBusy(String device) {
    return '$device está preguntando por otro dispositivo';
  }

  @override
  String lockTurnedOff(String device) {
    return 'El control está desactivado en $device';
  }

  @override
  String get lockTurnedOffDetail => 'Actívalo allí en Ajustes → Control.';

  @override
  String lockFailed(String device) {
    return '$device no se pudo bloquear';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Bloquear $_temp0 sin preguntar';
  }

  @override
  String get permissionLockDetail =>
      'Bloquea desde el teléfono, sin preguntar aquí.';

  @override
  String presentOn(String device) {
    return 'Presentar en $device';
  }

  @override
  String get presentShort => 'Presentar';

  @override
  String get presentTitle => 'Presentación';

  @override
  String get presentNext => 'Siguiente';

  @override
  String get presentPrevious => 'Anterior';

  @override
  String get presentBlackScreen => 'Pantalla en negro';

  @override
  String get presentShowSlides => 'Ver diapositivas';

  @override
  String get presentTimerHint =>
      'El cronómetro empieza con la primera diapositiva';

  @override
  String get presentRestartTimer => 'Toca el tiempo para empezar de nuevo';

  @override
  String get presentWorksWith =>
      'Funciona con PowerPoint, Keynote, Presentaciones de Google y PDF a pantalla completa, como un mando de presentación.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device use $_temp0 con su teclado y ratón?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Cuando cambies a $device, su teclado y ratón moverán el puntero, harán clic y escribirán aquí hasta que lo detengas. Lo verás todo el tiempo.';
  }

  @override
  String get settingsScreenTitle => 'Un solo teclado y ratón';

  @override
  String get shortcutScreenNext => 'Teclado y ratón al siguiente equipo';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Teclado y ratón de vuelta a $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Usar el teclado y ratón de $_temp0 en mis otros equipos';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next los envía al siguiente equipo conectado, $home los trae de vuelta. Cada equipo pregunta la primera vez.';
  }

  @override
  String get settingsScreenSwapMac => '⌘ es Ctrl en un PC o un equipo Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl es ⌘ en un Mac';

  @override
  String get settingsScreenSwapBody =>
      'Copiar y pegar funcionan igual en ambos. ¿Ya intercambiaste Ctrl y ⌘ en los ajustes de macOS? Desactiva esto.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Activado. $next va a $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Activado. Aún no hay ningún equipo al que cambiar: abre Ferret en tu otro equipo.';

  @override
  String get settingsScreenAccess =>
      'Requiere Monitorización de entradas y Accesibilidad';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Así Ferret puede retener el teclado y el puntero de $_temp0 mientras están en otro equipo. Si este aviso sigue tras permitir ambos, cierra Ferret y vuelve a abrirlo.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Otra app usa $next o $home, así que no llegan a Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next al siguiente equipo, $home de vuelta aquí';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$next en $_temp0 envía su teclado y ratón al siguiente equipo conectado, por orden de nombre. Úsalo de nuevo hasta llegar a $device. $home los trae de vuelta. $device pregunta la primera vez.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Abre Ajustes → Control y activa Usar el teclado y ratón de $_temp0 en mis otros equipos.';
  }

  @override
  String activityScreenAway(String device) {
    return 'Teclado y ratón en $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home los trae de vuelta';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Esperando a que $device permita tu teclado y ratón';
  }

  @override
  String get screenBringBack => 'Traer de vuelta';

  @override
  String get screenNoComputer => 'No hay ningún equipo al que cambiar';

  @override
  String get screenNoComputerBody =>
      'Primero conecta con Ferret un Mac, un PC o un equipo Linux.';

  @override
  String get screenNeedsAccess => 'Ferret necesita dos permisos';

  @override
  String get screenNeedsAccessBody =>
      'Permite Monitorización de entradas y Accesibilidad en Ajustes del Sistema → Privacidad y seguridad y vuelve a usar ⌃⌥→. ¿El interruptor está atenuado? En un Mac de trabajo, lo decide tu equipo de TI.';

  @override
  String get settingsScreenAccessLinux => 'Necesita leer el teclado y el ratón';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret los lee de /dev/input, lo que requiere el grupo input. Ejecuta sudo usermod -aG input \$USER en una terminal y luego cierra sesión y vuelve a entrar.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret no puede leer el teclado y el ratón';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Ejecuta sudo usermod -aG input \$USER en una terminal, cierra sesión y vuelve a entrar, y pulsa $next otra vez.';
  }

  @override
  String get screenSecureInput => 'Hay un campo de contraseña abierto';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Termina o ciérralo y vuelve a usar ⌃⌥→. Mientras está abierto, macOS oculta lo que escribes a Ferret, así que tus teclas se quedan en $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app está reteniendo tus teclas';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Cierra $app o su campo de contraseña y vuelve a usar ⌃⌥→. Activó la entrada segura de macOS, que oculta lo que escribes a Ferret.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'No se pudo retener el teclado y ratón de $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Tu teclado y ratón han vuelto a $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device no tomó tu teclado y ratón';
  }

  @override
  String screenLost(String device) {
    return 'Se perdió $device';
  }

  @override
  String screenStopped(String device) {
    return '$device lo detuvo';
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
  String controlWithTouchpad(String device) {
    return 'Controlar $device con panel táctil y teclado';
  }
}
