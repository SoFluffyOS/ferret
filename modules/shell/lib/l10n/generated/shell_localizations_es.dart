// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ShellLocalizationsEs extends ShellLocalizations {
  ShellLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Tus dispositivos';

  @override
  String get homeNearby => 'Cercanos';

  @override
  String get homePairDevice => 'Añadir dispositivo';

  @override
  String get deviceConnected => 'Conectado';

  @override
  String get deviceOffline => 'Sin conexión';

  @override
  String get deviceReconnecting => 'Reconectando…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Conectado · conexión débil';

  @override
  String get deviceNeedsAttention => 'Conectado, requiere atención';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Desactivado';

  @override
  String get spokenWarning => 'Requiere atención';

  @override
  String get spokenProblem => 'Problema';

  @override
  String get spokenChecking => 'Comprobando';

  @override
  String get deviceConnectsWhenOpen =>
      'Se conecta cuando Ferret está abierto en él';

  @override
  String get pairTitle => 'Añadir dispositivo';

  @override
  String get pairShowCode => 'Vincular con un código QR';

  @override
  String get pairShowCodeShort => 'Usar código QR';

  @override
  String get pairEnterCode => 'Otras formas';

  @override
  String get pairIphoneBody =>
      'Tu equipo aparece en Cercanos mientras Ferret está abierto en ambos. ¿No aparece? En tu equipo, abre Ferret, haz clic en + y después en Vincular con un código QR. Escanéalo aquí o con la app Cámara.';

  @override
  String get pairShowCodeBody =>
      'En tu teléfono, abre Ferret, toca + y después Vincular con un código QR.';

  @override
  String get pairCopyLink => 'Copiar enlace';

  @override
  String get pairLinkCopied => 'Copiado';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Caduca en $_temp0';
  }

  @override
  String get pairNewCode => 'Código nuevo';

  @override
  String get pairLinkLabel => 'Pegar un enlace';

  @override
  String get pairLinkHint => 'Pega un enlace ferret://pair';

  @override
  String get pairLinkInvalid => 'Ese no es un enlace de vinculación de Ferret.';

  @override
  String get pairAddressLabel => 'Dirección del otro dispositivo';

  @override
  String get pairAddressHint => 'p. ej. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Comprueba que tu otro dispositivo muestra este código y toca Vincular allí.';

  @override
  String get pairWaiting => 'Esperando a tu otro dispositivo…';

  @override
  String pairSuccess(String device) {
    return 'Vinculado con $device';
  }

  @override
  String get pairFailedUnreachable =>
      'No se pudo conectar con ese dispositivo. Pon ambos en la misma red Wi-Fi y vuelve a intentarlo.';

  @override
  String get pairFailedUnreachableIphone =>
      'No se pudo conectar con ese equipo. Comprueba que ambos estén en la misma red Wi-Fi y que Ferret pueda usar la red local en Ajustes.';

  @override
  String get pairFailedRejected => 'Tu otro dispositivo dijo que ahora no.';

  @override
  String get pairFailedExpired =>
      'Ese código caducó. Haz clic en Código nuevo en tu equipo y vuelve a escanear.';

  @override
  String get pairFailedBadProof =>
      'Los códigos no coincidían, así que no se vinculó nada. Inténtalo de nuevo, cerca del otro dispositivo.';

  @override
  String get pairFailedWrongDevice =>
      'Respondió un dispositivo distinto. La vinculación se detuvo para protegerte.';

  @override
  String get pairFailedTimedOut => 'Tu otro dispositivo no respondió.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name tiene una versión más reciente de Ferret. Actualiza Ferret aquí y vuelve a escanear.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name necesita una versión más reciente de Ferret. Actualízalo allí y vuelve a mostrar el código.';
  }

  @override
  String get pairFailedProtocol =>
      'La vinculación se detuvo antes de terminar. Vuelve a intentarlo.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Código: $digits';
  }

  @override
  String promptTitle(String device) {
    return '¿Vincular con $device?';
  }

  @override
  String promptBody(String device) {
    return 'Vincula solo si $device muestra el mismo código.';
  }

  @override
  String get promptAccept => 'Vincular';

  @override
  String get promptReject => 'Ahora no';

  @override
  String deviceIdLine(String id) {
    return 'ID del dispositivo $id';
  }

  @override
  String get deviceActions => 'Acciones';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsThisDevice => 'Este dispositivo';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get settingsPrivacyBody =>
      'Lo que compartes va solo a los dispositivos que vinculaste, directamente por tu red y con cifrado de extremo a extremo. Sin cuenta, sin nube, sin telemetría.';

  @override
  String get settingsQuit => 'Salir de Ferret';

  @override
  String get settingsClose => 'Cerrar Ferret';

  @override
  String get settingsCloseTip =>
      'Cierra esta pantalla. Ferret sigue funcionando en segundo plano, así que tus dispositivos siguen conectados.';

  @override
  String get back => 'Atrás';

  @override
  String get cancel => 'Cancelar';

  @override
  String get menuOpen => 'Abrir Ferret';

  @override
  String get menuOpenWindow => 'Abrir ventana de Ferret';

  @override
  String get homeOpenWindow => 'Abrir ventana de Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Mostrar siempre en el Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Desactivado, Ferret está en el Dock solo mientras su ventana está abierta.';

  @override
  String get menuPair => 'Añadir dispositivo…';

  @override
  String get menuSettings => 'Ajustes…';

  @override
  String get menuQuit => 'Salir de Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Conectado con $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos conectados',
      one: '1 dispositivo conectado',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Ningún dispositivo conectado';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Enviando a $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Recibiendo de $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Enviando';

  @override
  String get menubarTipReceiving => 'Ferret · Recibiendo';

  @override
  String get menubarTipDone => 'Ferret · Listo';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device quiere vincularse';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device quiere enviarte algo';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes te están esperando',
      one: '1 solicitud te está esperando',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · En pausa';

  @override
  String get welcomeTitle => 'Tus dispositivos, trabajando juntos';

  @override
  String get welcomePrivacy => 'Sin cuenta. Sin nube. Se queda en tu red.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Visto por última vez ahora mismo';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Visto por última vez hace $_temp0';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '1 hora',
    );
    return 'Visto por última vez hace $_temp0';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Visto por última vez hace $_temp0';
  }

  @override
  String get resume => 'Reanudar';

  @override
  String get pause => 'Pausar';

  @override
  String get pauseOneHour => 'Pausar la sincronización 1 hora';

  @override
  String get pauseUntilTomorrow => 'Pausar la sincronización hasta mañana';

  @override
  String get pauseUntilResume =>
      'Pausar la sincronización hasta que la reanude';

  @override
  String get doctorTitle => 'Reparar conexión';

  @override
  String doctorIntro(String device) {
    return 'Comprobando por qué $device no está conectado.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac está en una red Wi-Fi o con cable',
        'windows': 'Este PC está en una red Wi-Fi o con cable',
        'phone': 'Este teléfono está en una red Wi-Fi',
        'tablet': 'Esta tableta está en una red Wi-Fi',
        'other': 'Este equipo está en una red Wi-Fi o con cable',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este teléfono',
        'tablet': 'Esta tableta',
        'other': 'Este equipo',
      },
    );
    return '$_temp0 no está en ninguna red. Conéctate a una red Wi-Fi o Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este teléfono',
        'tablet': 'Esta tableta',
        'other': 'Este equipo',
      },
    );
    return '$_temp0 está usando datos móviles, y Ferret necesita Wi-Fi para encontrar tus dispositivos. Conéctate a la misma red Wi-Fi que ellos.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este teléfono',
        'tablet': 'Esta tableta',
        'other': 'Este equipo',
      },
    );
    return '$_temp0 está usando datos móviles, y Ferret necesita Wi-Fi para encontrar $device. Conéctate a la misma red Wi-Fi o llega a $device con tu propia VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este teléfono',
        'tablet': 'Esta tableta',
        'other': 'Este equipo',
      },
    );
    return '$_temp0 está usando datos móviles. Ferret probará con $device a través de tu VPN.';
  }

  @override
  String doctorVpn(String name) {
    return 'Hay una VPN activada ($name). Puede ocultar dispositivos de tu red Wi-Fi. Permite el acceso a la red local en la app de la VPN o desactívala. En un equipo de trabajo, pregunta a tu equipo de TI.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret está usando el puerto $port porque el habitual estaba ocupado. No pasa nada.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$device y $_temp0 estaban en la misma red Wi-Fi la última vez';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$device se vio por última vez en una red distinta ($address). Pon $device y $_temp0 en la misma red Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Llamando a $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device respondió';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device no responde.';
  }

  @override
  String get doctorAcceptedRunning => 'Conectando…';

  @override
  String get doctorAcceptedOk => 'Conectado. Todo en orden.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$device respondió pero ya no reconoce $_temp0. Puede que se haya restablecido o reinstalado. Vuelve a vincularlos.';
  }

  @override
  String get doctorFixTryAgain => 'Reintentar';

  @override
  String get doctorFixConnectByAddress => 'Conectar por dirección';

  @override
  String get doctorFixPairAgain => 'Vincular de nuevo';

  @override
  String get doctorFixCopy => 'Copiar detalles para un ayudante';

  @override
  String get connectTitle => 'Conectar por dirección';

  @override
  String get connectBody =>
      'En el otro dispositivo, abre Ferret y ve a Ajustes y Avanzado. Escribe la dirección que muestra.';

  @override
  String get stayTitle => 'Mantener conexión';

  @override
  String get stayBody =>
      'Android detiene las apps en segundo plano para ahorrar batería. Estos pasos mantienen Ferret conectado. Usa cerca de un 1 % de batería al día.';

  @override
  String get stayNotifications =>
      'Permite la notificación de Ferret para que Android lo deje seguir funcionando.';

  @override
  String get stayNotificationsFix => 'Permitir';

  @override
  String get stayBattery =>
      'Android puede detener Ferret en segundo plano. Deja que siga funcionando.';

  @override
  String get stayBatteryFix => 'Arreglar';

  @override
  String get stayRestricted =>
      'El uso de batería de Ferret está en Restringido, así que Android detiene Ferret cada vez que sales de la app.';

  @override
  String get stayRestrictedSteps =>
      'Abre Uso de batería de la app y elige Sin restricciones.';

  @override
  String get stayRestrictedFix => 'Arreglar';

  @override
  String get stayStepsXiaomi =>
      'Ajustes → Aplicaciones → Administrar aplicaciones → Ferret: activa Inicio automático y pon Ahorro de batería en Sin restricciones.';

  @override
  String get stayStepsSamsung =>
      'Ajustes → Batería → Límites de uso en segundo plano → Apps que nunca se suspenden: añade Ferret.';

  @override
  String get stayStepsOneplus =>
      'Ajustes → Aplicaciones → Ferret → Uso de batería: activa Permitir actividad en segundo plano. Después fija Ferret en la vista de apps recientes.';

  @override
  String get stayStepsHuawei =>
      'Ajustes → Batería → Inicio de aplicaciones → Ferret: desactiva Administrar automáticamente y deja los tres interruptores activados.';

  @override
  String get stayStepsOppo =>
      'Ajustes → Aplicaciones → Ferret → Uso de batería: activa Permitir actividad en segundo plano y Permitir inicio automático.';

  @override
  String get stayStepsVivo =>
      'Ajustes → Batería → Gestión del consumo en segundo plano → Ferret: permítelo. Activa también Inicio automático para Ferret.';

  @override
  String stayMaker(String maker) {
    return 'Tu teléfono $maker también tiene su propio ahorro de batería. Permite Ferret allí.';
  }

  @override
  String get stayMakerFix => 'Abrir ajustes';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: 'una vez',
    );
    return 'Android detuvo Ferret $_temp0 hoy.';
  }

  @override
  String stayBootAsk(String device) {
    return '¿Iniciar Ferret cuando $device se reinicie? Si no, solo se reconecta cuando lo abres.';
  }

  @override
  String get stayBootYes => 'Sí';

  @override
  String get stayBootNotNow => 'Ahora no';

  @override
  String get settingsBackground => 'Segundo plano';

  @override
  String get settingsKeepRunning => 'Seguir funcionando en segundo plano';

  @override
  String get settingsKeepRunningBody =>
      'Se mantiene conectado con Ferret cerrado. Muestra una notificación discreta.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'la tableta',
        'other': 'el teléfono',
      },
    );
    return 'Iniciar cuando $_temp0 se inicie';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar $count archivos a…',
      one: 'Enviar un archivo a…',
      zero: 'Enviar archivos a…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Suelta para enviar';

  @override
  String get dropTilePick => 'Enviar aquí';

  @override
  String get dropTileOffline => 'Sin conexión';

  @override
  String get dropAllDevices => 'Todos mis dispositivos';

  @override
  String get dropNobody => 'No hay dispositivos a los que enviar';

  @override
  String get dropNobodyDetail => 'Abre antes Ferret en tu otro dispositivo.';

  @override
  String dropSendingTo(String name) {
    return 'Enviando a $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Enviado a $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'No se pudo enviar a $name';
  }

  @override
  String get dropFailedDetail =>
      'Los archivos no se enviaron. Vuelve a intentarlo en un momento.';

  @override
  String get dropAllDevicesName => 'todos mis dispositivos';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carpetas',
      one: '1 carpeta',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files y $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Enviar texto a…';

  @override
  String get dropTitleLink => 'Abrir enlace en…';

  @override
  String get dropKindText => 'Texto, a su portapapeles';

  @override
  String get dropKindLink => 'Enlace, se abre allí';

  @override
  String get dropTryAgain => 'Reintentar';

  @override
  String get dropResume => 'Reanudar';

  @override
  String get dropClose => 'Cerrar';

  @override
  String get dropCancel => 'Cancelar';

  @override
  String get dropHide => 'Ocultar';

  @override
  String dropSendTo(String name) {
    return 'Enviar a $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos',
    );
    return 'Enviar a $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Suelta para enviar a $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name está sin conexión';
  }

  @override
  String get scanTitle => 'Escanea el código';

  @override
  String get scanBody =>
      'En tu equipo, abre Ferret y elige Vincular con un código QR. Después apunta tu cámara hacia él.';

  @override
  String get scanButton => 'Escanear el código de tu equipo';

  @override
  String get scanButtonShort => 'Escanear código';

  @override
  String get scanNotFerret =>
      'Ese no es un código de Ferret. En tu equipo, abre Ferret, haz clic en + y después en Vincular con un código QR.';

  @override
  String get scanCameraOff =>
      'Ferret no puede usar la cámara. Permítelo en Ajustes y vuelve aquí.';

  @override
  String get offersTitle => 'Más funciones';

  @override
  String get offersSubtitle => 'Extras que puedes activar. Todos opcionales.';

  @override
  String get offersNotNow => 'Ahora no';

  @override
  String get offersNotNowTooltip => 'Ahora no. Más funciones sigue en Ajustes.';

  @override
  String get offersAllOn =>
      'Todo lo de aquí está activado. Los extras nuevos aparecerán aquí.';

  @override
  String get onboardNameLabel => 'Nombre del dispositivo';

  @override
  String get settingsRename => 'Renombrar';

  @override
  String get settingsRenameTitle => 'Ponle nombre a este dispositivo';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Otras cuentas de $_temp0 también usan Ferret. Cada una tiene sus propios dispositivos.';
  }

  @override
  String get thisDeviceOnlyMe => 'Solo yo';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Solo yo uso $_temp0. Las vistas previas se vuelven a mostrar, salvo que las hayas desactivado para un dispositivo, y el nombre pierde la cuenta. Si Ferret detecta otra cuenta aquí, vuelve a contar como compartido.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Escuchando en el puerto $port: otra cuenta tiene $usual.';
  }

  @override
  String get privateCoverBody => 'Abre Ferret para verlo.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Oculto en $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Mostrar vistas previas en $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Las notificaciones, mensajes, llamadas y textos copiados de $device se muestran en esta pantalla. Desactivado, Ferret solo avisa de que llegó algo. Siempre se ocultan mientras la pantalla está bloqueada o hay otra cuenta delante.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Desactivado al principio aquí, porque otras cuentas de $_temp0 usan Ferret.';
  }

  @override
  String settingsAddress(String address) {
    return 'Dirección: $address';
  }

  @override
  String get settingsAddressHint =>
      'Si otro dispositivo no encuentra este: en él, abre Añadir dispositivo, después Otras formas, y escribe esta dirección.';

  @override
  String get deviceWhyLong => '¿Por qué no se conecta?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Activa el punto de acceso de este teléfono y conéctate a él desde el otro dispositivo.',
        'other': 'Prueba con el punto de acceso de tu teléfono.',
      },
    );
    return 'Esta red Wi-Fi parece mantener los dispositivos aislados entre sí. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Reparar conexión';

  @override
  String deviceWhatWorks(String device) {
    return 'Qué funciona con $device';
  }

  @override
  String get deviceDetails => 'Detalles';

  @override
  String deviceForget(String device) {
    return 'Olvidar $device';
  }

  @override
  String get deviceForgetShort => 'Olvidar';

  @override
  String deviceForgetConfirmTitle(String device) {
    return '¿Olvidar $device?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$device y $_temp0 se olvidan mutuamente. Puedes volver a vincularlos cuando quieras.';
  }

  @override
  String get doctorTryAgainPrimary => 'Reintentar';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Prueba esto:\n1. En $device, abre Ferret.\n2. Pon $device y $_temp0 en la misma red Wi-Fi.\n3. Las redes Wi-Fi de invitados y de oficina suelen mantener los dispositivos aislados. Prueba con tu red Wi-Fi de casa o con el punto de acceso de un teléfono.';
  }

  @override
  String get nearbyLooking => 'Buscando tu otro dispositivo…';

  @override
  String get nearbyNone => 'Aún no se ha encontrado ningún dispositivo.';

  @override
  String get nearbyLookAgain => 'Buscar de nuevo';

  @override
  String get nearbyPair => 'Vincular';

  @override
  String nearbyPairWith(String name) {
    return 'Vincular con $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Conectando con $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Comprueba que $device muestra este código.';
  }

  @override
  String get nearbyTheyMatch => 'Coinciden';

  @override
  String nearbyTapThere(String device) {
    return 'En $device, toca Vincular.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Esperando a $device…';
  }

  @override
  String get nearbyTryAgain => 'Reintentar';

  @override
  String nearbyNoAnswer(String device) {
    return '$device no respondió.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device dijo que ahora no.';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'No se pudo conectar con $device. ¿Están ambos en la misma red Wi-Fi?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret no puede buscar tus dispositivos';

  @override
  String get nearbyBlockedBody =>
      'Tu sistema necesita tu permiso. Permite Ferret en Privacidad y seguridad, Red local.';

  @override
  String get nearbyOpenSettings => 'Abrir Ajustes';

  @override
  String get pairCantSeeSteps =>
      '1. Abre Ferret en el otro dispositivo.\n2. Pon ambos en la misma red Wi-Fi.\n3. ¿Sigue sin aparecer? Comprobar mi red te dice por qué.';

  @override
  String promptAlsoOne(String first) {
    return 'También te conectarás con $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'También te conectarás con $first y $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más',
    );
    return 'También te conectarás con $first, $second y $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Quedan $seconds segundos',
      one: 'Queda 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device quiere vincularse';
  }

  @override
  String get promptNoticeBody => 'Abre Ferret para comparar el código.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker quiere añadir $device a tus dispositivos';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Recibe lo que $asker puede usar aquí. Ahora no lo mantiene fuera de $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Añadir';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Añadir $device a $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Ahora no';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Mantener $device fuera de $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$asker quiere quitar $device de $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Se quitó de todos tus dispositivos allí. Conservar lo deja vinculado aquí.';

  @override
  String get groupRemove => 'Quitar';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Quitar $device de $_temp0';
  }

  @override
  String get groupKeep => 'Conservar';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Mantener $device vinculado con $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Abre Ferret para responder.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios en tus dispositivos requieren tu atención',
      one: '1 cambio en tus dispositivos requiere tu atención',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Vinculado a través de $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device también está conectado a tus otros dispositivos.';
  }

  @override
  String get deviceForgetEverywhere => 'Quitar de todos mis dispositivos';

  @override
  String get deviceForgetEverywhereShort => 'Quitar de todos';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Olvidar solo en $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Olvidar solo aquí';

  @override
  String get settingsSharePairings =>
      'Vincular una vez para todos mis dispositivos';

  @override
  String get settingsSharePairingsBody =>
      'Un dispositivo que vincules aquí se une también a tus otros dispositivos. Cuando uno de ellos añade o quita un dispositivo, Ferret te pregunta antes.';

  @override
  String get settingsAlwaysVisible => 'Siempre visible';

  @override
  String get settingsAlwaysVisibleBody =>
      'Muestra este dispositivo en todas las redes Wi-Fi. Desactivado, solo se muestra donde conoció antes a tus dispositivos o mientras añades uno. En otros sitios solo escucha, y tus dispositivos aún lo encuentran.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Esta red Wi-Fi mantiene los dispositivos aislados, así que $_temp0 no puede llegar a $device. Las redes de cafeterías, hoteles e invitados suelen hacerlo. Pon ambos en tu red Wi-Fi de casa o en el punto de acceso de tu teléfono.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret no ha detectado ningún otro dispositivo en esta red. Si el otro dispositivo está en la misma red Wi-Fi, puede que esta red los mantenga aislados, como suelen hacer las de cafeterías, hoteles e invitados. Pon ambos en el punto de acceso de tu teléfono o en una red de casa.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Todo parece estar bien en $_temp0. En $device, abre Ferret.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Comprobando la red de $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Todo parece estar bien en $_temp0. Abre Ferret en tu otro dispositivo, en la misma red Wi-Fi.';
  }

  @override
  String get connectAction => 'Probar esta dirección';

  @override
  String get settingsGroupClipboard => 'Portapapeles';

  @override
  String get settingsGroupFiles => 'Archivos';

  @override
  String get settingsGroupContinue => 'Continuar y multimedia';

  @override
  String get settingsGroupFromPhone => 'Desde tu teléfono';

  @override
  String get settingsGroupToComputer => 'Hacia tu equipo';

  @override
  String get settingsGroupControl => 'Control';

  @override
  String get settingsGroupOtherApps => 'Otras apps';

  @override
  String get settingsOn => 'Activado';

  @override
  String get settingsOff => 'Desactivado';

  @override
  String settingsCountOn(int on, int total) {
    return '$on de $total activados';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names activado';
  }

  @override
  String get settingsNeedsAttention => 'Requiere atención';

  @override
  String get settingsAdvanced => 'Avanzado';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'El mismo que el del sistema';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Los menús, el icono de la barra de menús y las notificaciones cambian la próxima vez que se inicie Ferret.',
        'other': 'Los menús, el icono de la bandeja y las notificaciones cambian la próxima vez que se inicie Ferret.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Acerca de · Privacidad';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Software libre con licencia GPL-3.0. El protocolo también es abierto, con licencia MIT.';

  @override
  String get settingsSponsor => 'Patrocinar Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret es gratis. Si te ahorra tiempo, puedes patrocinar su desarrollo en GitHub.';

  @override
  String get settingsDeviceIdLabel => 'ID del dispositivo';

  @override
  String get settingsAddressLabel => 'Dirección';

  @override
  String get settingsCheckNetwork => 'Comprobar mi red';

  @override
  String get settingsNothingHere =>
      'Aún no hay nada que ajustar aquí. Vincula primero un dispositivo.';

  @override
  String get settingsShortcutTitle => 'Abrir Ferret desde cualquier sitio';

  @override
  String get settingsClipsShortcutTitle =>
      'Copiados recientes desde cualquier sitio';

  @override
  String get settingsClipsShortcutBody =>
      'Usa estas teclas en cualquier app para ver lo último que copiaste, en cualquier dispositivo.';

  @override
  String get settingsShortcutBody =>
      'Usa estas teclas en cualquier app para abrir o cerrar el menú de Ferret.';

  @override
  String get settingsShortcutOff => 'Desactivado';

  @override
  String get settingsShortcutChange => 'Cambiar';

  @override
  String get settingsShortcutTurnOff => 'Desactivar';

  @override
  String get settingsShortcutTurnOn => 'Activar';

  @override
  String get settingsShortcutRecording => 'Usa las teclas nuevas. Esc cancela.';

  @override
  String get settingsShortcutTaken =>
      'macOS no aceptó estas teclas. Prueba con otras.';

  @override
  String deviceMay(String device) {
    return '$device puede';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Qué puede hacer $device';
  }

  @override
  String get deviceMayChange => 'Cambiar';

  @override
  String get deviceHow => '¿Cómo?';

  @override
  String get deviceFix => 'Arreglar';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Vinculado el $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Aún no hay nada que mostrar. Mantén Ferret abierto en $device.';
  }

  @override
  String get addDontSee => '¿No lo ves?';

  @override
  String addShowsAs(String name) {
    return 'Aparece como $name';
  }

  @override
  String get qrScanEnough =>
      'Basta con escanear, con Ferret o con la cámara del teléfono. No hay código que comparar.';

  @override
  String get qrWaiting => 'Esperando a tu teléfono…';

  @override
  String get otherShowQr => 'Mostrar un código QR';

  @override
  String get otherLinkTitle => 'Con un enlace';

  @override
  String get otherLinkBody =>
      'Copia el enlace de este dispositivo y ábrelo en el otro, o pega aquí el enlace del otro.';

  @override
  String get otherAddressTitle => 'Con una dirección';

  @override
  String get otherAddressBody =>
      'Para redes que ocultan los dispositivos entre sí. La dirección está en los Ajustes de Ferret, en Avanzado, en el otro dispositivo.';

  @override
  String get otherPairLink => 'Vincular con enlace';

  @override
  String get otherPairAddress => 'Vincular con dirección';

  @override
  String get homeMore => 'Más';

  @override
  String get homeStatusPaused => 'En pausa';

  @override
  String deviceAttention(String feature) {
    return 'Conectado · $feature: requiere atención';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin conexión',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Mostrar';

  @override
  String get devicesPin => 'Fijar arriba';

  @override
  String get devicesUnpin => 'Dejar de fijar';

  @override
  String get devicePinned => 'Fijado';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count no vistos en 30 días',
      one: '1 no visto en 30 días',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Quitar…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '¿Quitar $names de $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'No se han visto en 30 días. Tus otros dispositivos los conservan y puedes volver a vincularlos cuando quieras.';

  @override
  String get devicesStaleRemove => 'Quitar';

  @override
  String get deviceRename => 'Renombrar…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Nombre en $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Solo $_temp0 usa este nombre. $device conserva el suyo.';
  }

  @override
  String get deviceRenameSave => 'Guardar';

  @override
  String get deviceRenameReset => 'Usar su propio nombre';

  @override
  String deviceSameName(String name) {
    return 'Otro de tus dispositivos también se llama $name. Ponle a este un nombre que reconozcas.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Se llama a sí mismo $name';
  }

  @override
  String get activityFilterAll => 'Todo';

  @override
  String get sidebarFind => 'Buscar un dispositivo';

  @override
  String sidebarNoMatch(String query) {
    return 'Ningún dispositivo llamado “$query”';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin conexión',
      one: '1 sin conexión',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Instala Ferret también en tu otro dispositivo y ábrelo. Aparecerá aquí cuando ambos estén en la misma red Wi-Fi.';

  @override
  String get emptyBodyIphone =>
      'Instala Ferret también en tu equipo y ábrelo. Aparecerá aquí cuando ambos estén en la misma red Wi-Fi.';

  @override
  String get emptyCantSee => '¿No lo ves?';

  @override
  String get emptyGetForComputer => 'Descargar Ferret para tu equipo';

  @override
  String get welcomeNearbyBody =>
      'Toca Vincular junto a tu otro dispositivo. Solo se hace una vez.';

  @override
  String get nearbyNotTheOne =>
      '¿No es el que buscas? Abre Ferret en tu otro dispositivo.';

  @override
  String get activityTitle => 'Actividad';

  @override
  String get activitySeeAll => 'Ver todo';

  @override
  String get activityDismiss => 'Descartar';

  @override
  String get activityQuickLook => 'Vista rápida';

  @override
  String get needsYouTitle => 'Requiere tu atención';

  @override
  String get activityEmpty => 'Aún no hay nada. Copia algo o envía un archivo.';

  @override
  String get activityNow => 'ahora';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Arrastra archivos a un dispositivo para enviarlos';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Mantén Ferret abierto para sincronizar. De lo contrario, $_temp0 lo pausa.';
  }

  @override
  String get footerNobody =>
      'Sin conexión por ahora. Abre Ferret en tu otro dispositivo, en la misma red Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'En pausa hasta las $time';
  }

  @override
  String get footerPaused => 'En pausa hasta que lo reanudes';

  @override
  String tipCopyHere(String device) {
    return 'Pruébalo: copia algo aquí y pégalo en $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Pruébalo: copia algo en $device y pégalo aquí.';
  }

  @override
  String get tipDone => 'Eso es todo.';

  @override
  String get tipDrag =>
      'Arrastra archivos al icono de Ferret en la barra de menús para enviarlos.';

  @override
  String get tipDismiss => 'Entendido';

  @override
  String get tipPaste =>
      '¿Cansado de la pregunta Permitir pegar? Ajustes → Ferret → Pegar desde otras apps → Permitir';

  @override
  String get tipPasteOpen => 'Abrir Ajustes';

  @override
  String get doctorFirewall =>
      'Puede que el Firewall de Windows esté bloqueando Ferret.\n1. Haz clic en Permitir en el firewall y después en Sí cuando Windows pregunte.\n2. Vuelve a intentarlo.\nO haz clic en Abrir el Firewall de Windows, después en Cambiar la configuración y marca Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Abrir el Firewall de Windows';

  @override
  String get sidebarHide => 'Ocultar barra lateral';

  @override
  String get sidebarShow => 'Mostrar barra lateral';

  @override
  String get activityPaneHide => 'Ocultar Actividad';

  @override
  String get activityPaneShow => 'Mostrar Actividad';

  @override
  String get sectionOverview => 'Resumen';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Archivo';

  @override
  String get menuView => 'Visualización';

  @override
  String get menuDevice => 'Dispositivo';

  @override
  String get menuWindow => 'Ventana';

  @override
  String get menuSendFiles => 'Enviar archivos…';

  @override
  String get menuSendClipboard => 'Enviar portapapeles';

  @override
  String get menuTakePhoto => 'Hacer foto';

  @override
  String menuTakePhotoWith(String device) {
    return 'Hacer foto con $device';
  }

  @override
  String get menuCloseWindow => 'Cerrar ventana';

  @override
  String get menuShowSidebar => 'Mostrar barra lateral';

  @override
  String get menuHideSidebar => 'Ocultar barra lateral';

  @override
  String get menuBack => 'Atrás';

  @override
  String get menuNextDevice => 'Dispositivo siguiente';

  @override
  String get menuPreviousDevice => 'Dispositivo anterior';

  @override
  String get menuFixConnection => 'Reparar conexión…';

  @override
  String get activityPaneNow => 'Ahora';

  @override
  String activityPaneRecent(String device) {
    return 'Reciente con $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Lo que envíes y recibas con $device aparecerá aquí.';
  }

  @override
  String get menuShowActivityPane => 'Mostrar panel de actividad';

  @override
  String get menuHideActivityPane => 'Ocultar panel de actividad';

  @override
  String get menuForgetDevice => 'Olvidar este dispositivo…';

  @override
  String get activityOpen => 'Abrir';

  @override
  String sectionOffline(String device, String time) {
    return '$device está sin conexión. Última actualización: $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device está sin conexión. Esto es lo que había la última vez.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall está activado y bloquea Ferret hasta que lo dejes pasar.\n1. Haz clic en Copiar el comando.\n2. Pégalo en una terminal e introduce tu contraseña.\n3. Vuelve a intentarlo.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Copiar el comando';

  @override
  String get doctorFirewallAllowed =>
      'El Firewall de Windows deja entrar a Ferret en redes privadas. ¿Sigue oculto? Comprueba que esta red esté configurada como Privada: Configuración → Red e Internet → tu red Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Permitir en el firewall';

  @override
  String get traySendClipboard => 'Enviar portapapeles a mis dispositivos';

  @override
  String get trayStillRunningTitle => 'Ferret sigue funcionando';

  @override
  String get trayStillRunningBody =>
      'Búscalo en la bandeja del sistema, junto al reloj. Sal desde su menú.';

  @override
  String get noticeChannelTransfers => 'Transferencias';

  @override
  String get noticeChannelIncoming => 'De tus dispositivos';

  @override
  String get noticeChannelSuggestions => 'Sugerencias para continuar';

  @override
  String get noticeChannelFind => 'Buscar';

  @override
  String get noticeChannelProblems => 'Problemas de conexión';

  @override
  String get settingsStartAtLoginDenied =>
      'Tu escritorio dijo que no. Permite que Ferret se ejecute en segundo plano en los ajustes del sistema y vuelve a activar esto.';

  @override
  String get settingsStartAtLogin => 'Iniciar Ferret al iniciar sesión';

  @override
  String get settingsStartAtLoginNoTray =>
      'Su ventana se abre al iniciar sesión, porque este escritorio no tiene bandeja del sistema. Tus dispositivos se conectan antes de que los necesites.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Se abre en la barra de menús, así que tus dispositivos se conectan antes de que los necesites.',
        'other': 'Se inicia en la bandeja del sistema, así que tus dispositivos se conectan antes de que los necesites.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Ayuda';

  @override
  String get menuKeyboardShortcuts => 'Atajos de teclado';

  @override
  String get menuCheckNetwork => 'Comprobar mi red…';

  @override
  String get menuSponsor => 'Patrocinar Ferret…';

  @override
  String get shortcutsTitle => 'Atajos de teclado';

  @override
  String get shortcutSections => 'Secciones del dispositivo seleccionado';

  @override
  String get shortcutSidebar => 'Mostrar u ocultar la lista de dispositivos';

  @override
  String get shortcutActivityPane => 'Mostrar u ocultar el panel de actividad';

  @override
  String get shortcutsInWindow => 'En la ventana';

  @override
  String get shortcutsAnyApp => 'Desde cualquier app';

  @override
  String get shortcutRecentClips => 'Copiados recientes';

  @override
  String accessTitle(String device) {
    return 'Qué puede usar $device';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$device solo llega a $_temp0 a través de lo que está activado aquí, directamente por tu red. Desactiva algo y se detiene al instante, en ambos dispositivos.';
  }

  @override
  String accessOffline(String device) {
    return '$device está sin conexión. Lo que cambies se aplicará antes de que pueda volver a usar nada.';
  }

  @override
  String get accessSummaryAll => 'Todo activado';

  @override
  String get accessSummaryNone => 'Todo desactivado';

  @override
  String accessSummarySome(int off, int total) {
    return '$off de $total desactivados';
  }

  @override
  String get accessTurnAllOff => 'Desactivar todo';

  @override
  String get accessTurnAllOn => 'Volver a activar todo';

  @override
  String accessForgetHint(String device) {
    return 'Desactivar todo mantiene $device vinculado. Para impedir que se conecte, olvídalo al final de su página.';
  }

  @override
  String get accessClipboard => 'Lo que copias, en ambos sentidos';

  @override
  String get accessDrop => 'Archivos y enlaces que envías, en ambos sentidos';

  @override
  String get accessNotifications =>
      'Las notificaciones de un teléfono, y las respuestas y acciones que le devuelves';

  @override
  String get accessMessages =>
      'Los mensajes SMS de un teléfono y los nombres de sus contactos, y los mensajes que envías desde un equipo';

  @override
  String get accessCalls =>
      'Quién llama, llamadas recientes, responder y hacer llamadas';

  @override
  String get accessHandoff =>
      'La página o lo que estabas haciendo, para continuarlo en el otro dispositivo';

  @override
  String get accessMedia =>
      'Lo que se está reproduciendo, y reproducir, pausar y saltar desde el otro dispositivo';

  @override
  String get accessMirroring =>
      'Ver la pantalla de un teléfono, cada vez solo después de que el teléfono diga que sí';

  @override
  String get accessRemoteInput =>
      'Mover el puntero y escribir, solo después de que lo permitas';

  @override
  String get accessFind => 'Hacer sonar un dispositivo para encontrarlo';

  @override
  String get accessActions =>
      'Suspender, reiniciar, apagar, volumen y tus propias acciones, cada una solo después de que lo permitas';

  @override
  String menubarTipControlled(String device, String here) {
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
  String menubarTipScreenSeen(String device) {
    return '$device puede ver esta pantalla';
  }

  @override
  String get deviceUpdateThere => 'Requiere una versión más reciente de Ferret';

  @override
  String get deviceUpdateHere => 'Actualiza Ferret aquí para conectar';

  @override
  String updateThereTitle(String name) {
    return 'Actualiza Ferret en $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$name tiene una versión anterior de Ferret ($version) con la que $_temp0 ya no puede comunicarse. Actualízala desde donde la instalaste y ábrela una vez. Volverán a conectarse solos.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Actualiza Ferret en $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '$name tiene una versión más reciente de Ferret con la que $_temp0 aún no puede comunicarse. Actualiza Ferret aquí y volverán a conectarse solos.';
  }

  @override
  String get updateGet => 'Obtener la actualización';

  @override
  String replaceTitle(String name) {
    return '¿Es este tu nuevo $name?';
  }

  @override
  String replaceBody(String old) {
    return '$old no se ha visto desde entonces. Si lo reemplazas, desaparece de todos tus dispositivos, y este conserva su nombre, su fijado y lo que puede usar.';
  }

  @override
  String get replaceAction => 'Reemplazar el anterior';

  @override
  String get replaceKeepBoth => 'Conservar ambos';

  @override
  String whatsNewLine(String version) {
    return 'Actualizado a Ferret $version';
  }

  @override
  String get whatsNewAction => 'Novedades';

  @override
  String get settingsTipsAgain => 'Mostrar consejos de nuevo';

  @override
  String get settingsTipsAgainDetail =>
      'Las pistas breves de la parte superior de Ferret, como la de copiar entre dispositivos.';

  @override
  String get settingsTipsAgainDone => 'Los consejos han vuelto, uno a uno.';

  @override
  String get settingsPrivacyPerDevice =>
      'Para elegir qué puede usar un dispositivo, ábrelo y mira en Qué puede usar.';

  @override
  String get deviceAway => 'Conectado · bloqueado';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '¿No hay una red Wi-Fi compartida? Activa el punto de acceso de $phone y conéctate a él desde $_temp0. Ferret funciona a través de él, y lo que pasa entre tus dispositivos no usa datos móviles.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'tu otro dispositivo',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '¿No hay una red Wi-Fi compartida? Activa el punto de acceso de tu teléfono y conéctate a él desde $_temp0. Ferret funciona a través de él, y lo que pasa entre tus dispositivos no usa datos móviles.';
  }

  @override
  String doctorHotspotHere(String device) {
    return '¿No hay una red Wi-Fi compartida? Activa el punto de acceso de este teléfono y conéctate a él desde $device. Ferret funciona a través de él, y lo que pasa entre tus dispositivos no usa datos móviles.';
  }

  @override
  String webcamRow(String device) {
    return 'Usar $device como cámara web';
  }

  @override
  String webcamTitle(String device) {
    return '$device como cámara web';
  }

  @override
  String get webcamIntro =>
      'Muchos teléfonos Android con Android 14 o posterior pueden ser una cámara web USB por sí solos. Sin app, sin controlador.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return '1. Conecta $device a $_temp0 con un cable USB.\n2. En $device, desliza hacia abajo desde la parte superior y toca la notificación de USB.\n3. Elige Cámara web.\n4. En tu app de vídeo, elige el teléfono como cámara.';
  }

  @override
  String webcamMissing(String device) {
    return '¿No aparece Cámara web en esa lista? $device aún no la tiene. Los teléfonos Pixel desde el Pixel 6 sí.';
  }

  @override
  String webcamOverWifi(String device) {
    return '¿Sin cable? Usar la cámara de $device la envía por Wi-Fi a una ventana de Ferret. Las apps de vídeo aún no pueden elegirla desde ahí.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Batería $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Batería $percent, cargando';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device está al $percent %';
  }

  @override
  String get lowBatteryBody =>
      'Conéctalo pronto al cargador para que siga conectado.';

  @override
  String get settingsLowBattery => 'Aviso de batería baja';

  @override
  String get settingsLowBatteryBody =>
      'Avisa una vez cuando uno de tus dispositivos baja al 15 %.';

  @override
  String get vpnRow => 'Conectar fuera de casa';

  @override
  String vpnTitle(String device) {
    return 'Llegar a $device fuera de casa';
  }

  @override
  String vpnIntro(String device) {
    return '¿No estás en la misma red Wi-Fi? Si $device y este dispositivo están en tu propia VPN, como Tailscale, ZeroTier o WireGuard, Ferret puede llegar a él por ahí. Sin cuenta de Ferret, sin servidor de Ferret: la VPN es tuya.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Llegar también a $device por tu VPN';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret prueba primero tu red local, siempre. Desactivado, nunca sale de ella.';

  @override
  String get vpnReachAt => 'Llegar en';

  @override
  String get vpnReachAtHint => '100.101.102.103 o pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Guardar dirección';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device compartió sus direcciones de VPN: $addresses. La dirección de arriba es opcional.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device aún no ha compartido sus direcciones de VPN. Lo hace la próxima vez que se conecte, si está en una VPN. O escribe su dirección arriba.';
  }

  @override
  String get vpnData =>
      'Fuera de la red Wi-Fi, lo que pasa por tu VPN usa datos móviles en cada extremo que los esté usando. Mostrar una pantalla es lo que más gasta. Con ambos con datos móviles, la VPN puede retransmitirlo: sigue cifrado, solo que más lento. De vuelta en la misma red Wi-Fi, Ferret cambia a ella solo.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Usado por tu VPN desde que se conectó: $megabytes MB';
  }

  @override
  String get vpnSlow => 'Los archivos grandes pueden tardar más que en casa.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este teléfono',
        'tablet': 'esta tableta',
        'other': 'este equipo',
      },
    );
    return 'Esto pide a $device sus direcciones de VPN. Las de $_temp0 solo van a los dispositivos que tienen este interruptor activado para él.';
  }

  @override
  String get deviceReachedOverVpn => 'Conectado por tu VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret también prueba con $device por tu VPN. Comprueba que la VPN esté activada en ambos dispositivos.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return '¿Fuera de casa? Si $device también está en tu VPN, Ferret puede llegar a él por ahí.';
  }

  @override
  String get doctorFixReachOverVpn => 'Llegar por tu VPN';

  @override
  String get iconDropChoose => 'Elige un dispositivo';

  @override
  String get iconDropShelf => 'Poner en la bandeja';

  @override
  String get iconDropKept => 'En la bandeja';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviando $count archivos a $name',
      one: 'Enviando a $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Deshacer';

  @override
  String get localNetworkTitle => 'Encuentra tus dispositivos';

  @override
  String get localNetworkBody =>
      'Ferret encuentra y se comunica con tus propios dispositivos en esta red Wi-Fi. Android pregunta antes de que cualquier app pueda hacerlo, así que Ferret necesita tu permiso. Nada sale de tu red.';

  @override
  String get localNetworkAllow => 'Permitir';

  @override
  String get localNetworkAllowTooltip =>
      'Dejar que Ferret llegue a tus dispositivos en esta red Wi-Fi';

  @override
  String get localNetworkBlocked =>
      'Android no volverá a preguntar. En Ajustes, abre Permisos, después Dispositivos cercanos y elige Permitir.';

  @override
  String get localNetworkOpenSettings => 'Abrir Ajustes';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Abrir la página de Ferret en los ajustes de Android';

  @override
  String get doctorLocalNetwork =>
      'Ferret aún no tiene permiso en esta red Wi-Fi, así que no puede encontrar ni llegar a tus dispositivos. Android pregunta antes de que cualquier app pueda hacerlo.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret no tiene permiso en esta red Wi-Fi y Android no volverá a preguntar. En Ajustes, abre Permisos, después Dispositivos cercanos y elige Permitir.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS está bloqueando Ferret en la red local, así que no puede encontrar ni llegar a tus dispositivos. Abre Ajustes del Sistema, después Privacidad y seguridad, después Red local, y activa Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Permitir en esta red Wi-Fi';

  @override
  String get localNetworkAskTitle =>
      'Encuentra tus dispositivos en esta red Wi-Fi';

  @override
  String get localNetworkAskBody =>
      'Ferret busca tus dispositivos en esta red Wi-Fi. iOS pregunta una sola vez.';

  @override
  String get localNetworkAskDetail =>
      'Nada sale de tu red, y Ferret solo busca mientras está abierto.';

  @override
  String get localNetworkAskContinue => 'Continuar';

  @override
  String get localNetworkAskNotNow => 'Ahora no';

  @override
  String get localNetworkDeniedTitle => 'Red local desactivada para Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Por eso Ferret no puede encontrar ni llegar a tus dispositivos. En Ajustes, abre Ferret y activa Red local.';

  @override
  String get doctorLocalNetworkIphone =>
      'Red local está desactivada para Ferret, así que no puede encontrar ni llegar a tus dispositivos. En Ajustes, abre Ferret y activa Red local.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Tu VPN ($name) lo canaliza todo, incluso lo que va a $device, que está aquí al lado, así que Ferret no puede llegar a él. En la app de la VPN, permite el acceso a la red local (a menudo se llama Permitir acceso a la LAN local). En un equipo de trabajo, pídeselo a tu equipo de TI.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows no añadió las reglas del firewall. Eso requiere un administrador. En un PC de trabajo, pide a tu equipo de TI que permita Ferret en redes privadas: TCP 47640 y 47642–47649, UDP 47641 y 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows considera esta red Pública, así que oculta este PC de tus otros dispositivos. Está bien en una cafetería. En casa o en el trabajo:\n1. Haz clic en Abrir configuración de red y después en Propiedades.\n2. Elige Red privada.\n3. Vuelve a intentarlo.';

  @override
  String get doctorFirewallBlocked =>
      'Una regla del Firewall de Windows bloquea Ferret. Windows añade una cuando alguien hace clic en Cancelar en su pregunta sobre el acceso a la red.\n1. Haz clic en Permitir en el firewall y después en Sí cuando Windows pregunte.\n2. Vuelve a intentarlo.';

  @override
  String get doctorFixOpenNetworkSettings => 'Abrir configuración de red';

  @override
  String get bootStarting => 'Iniciando Ferret…';

  @override
  String get bootFailedTitle => 'Ferret no pudo iniciarse';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'linux': 'este equipo',
        'other': 'este dispositivo',
      },
    );
    return 'Algo falló mientras se preparaba. Vuelve a intentarlo. Si sigue ocurriendo, reinicia $_temp0.';
  }

  @override
  String get bootRetry => 'Reintentar';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este teléfono',
        'tablet': 'Esta tableta',
        'other': 'Este equipo',
      },
    );
    return '$_temp0 es ahora un dispositivo nuevo';
  }

  @override
  String movedBody(String names) {
    return 'Ferret vino desde otro equipo. Para que tus dispositivos no confundan los dos, vuelve a vincularlos: $names.';
  }

  @override
  String get movedReplaceHint =>
      '¿Ya no tienes el anterior? Cada dispositivo te ofrecerá Reemplazar el anterior y conservará sus ajustes.';

  @override
  String get movedDismiss => 'Entendido';

  @override
  String get doctorWsl =>
      'Ferret se ejecuta dentro de WSL aquí. La red de WSL impide que tus dispositivos se encuentren entre sí, aunque todo lo demás parezca estar bien. Vincula desde tu otro dispositivo o activa la red en modo espejo en WSL.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Conectado · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este teléfono',
        'tablet': 'Esta tableta',
        'other': 'Este equipo',
      },
    );
    return '$_temp0 también se llama $name. Renómbralo para distinguirlos.';
  }

  @override
  String get activityClear => 'Vaciar';

  @override
  String get activityUndo => 'Deshacer';

  @override
  String get activityClearHint =>
      'Quita todo lo que ya terminó. Las llamadas y transferencias en curso se quedan.';

  @override
  String get settingsActivityShow => 'Mostrar Actividad';

  @override
  String get settingsActivityShowBody =>
      'Lo último que pasó con tus dispositivos, debajo de ellos. Desactivado, solo se ve lo que está en curso, como una transferencia.';

  @override
  String get lockTitle => 'Ferret está bloqueado';

  @override
  String get lockBody => 'Escribe tu PIN de Ferret.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Abre Ferret desde la barra de menús para desbloquear.',
        'other': 'Abre Ferret desde la bandeja del sistema para desbloquear.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'Borrar';

  @override
  String get lockUnlock => 'Desbloquear';

  @override
  String get lockUnlocking => 'Desbloqueando…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'PIN incorrecto. Te quedan $count intentos antes de tener que esperar.',
      one: 'PIN incorrecto. Te queda 1 intento antes de tener que esperar.',
      zero: 'PIN incorrecto.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Demasiados intentos. Vuelve a intentarlo en $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Demasiados intentos. Vuelve a intentarlo en $seconds segundos.',
      one: 'Demasiados intentos. Vuelve a intentarlo en 1 segundo.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Demasiados intentos. Vuelve a intentarlo en $minutes minutos.',
      one: 'Demasiados intentos. Vuelve a intentarlo en 1 minuto.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Bloquear ahora';

  @override
  String get menuUnlock => 'Desbloquear Ferret';

  @override
  String get lockedNoticeTitle => 'Algo nuevo';

  @override
  String get lockedNoticeBody => 'Desbloquea Ferret para verlo.';

  @override
  String get appLockSection => 'Privacidad';

  @override
  String get appLockTitle => 'Bloquear Ferret con un PIN';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'que tome tu teléfono',
        'iOS': 'que tome tu dispositivo',
        'other': 'que se siente en tu escritorio',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Solo se puede seguir enviando el portapapeles del propio teléfono.',
        'iOS': ' Solo se puede seguir enviando el portapapeles del propio dispositivo.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'del bloqueo de pantalla de tu teléfono',
        'iOS': 'de tu código',
        'macOS': 'de la contraseña de tu Mac',
        'windows': 'de tu inicio de sesión de Windows',
        'other': 'de la contraseña de tu equipo',
      },
    );
    return 'Ferret pide su propio PIN al iniciarse y cada vez que se bloquea, para que nadie $_temp0 pueda leer ni enviar nada.$_temp1 Es distinto $_temp2.';
  }

  @override
  String get appLockChange => 'Cambiar PIN';

  @override
  String get appLockPinSaved => 'PIN guardado';

  @override
  String get appLockPinChanged => 'PIN cambiado';

  @override
  String get appLockHidden => 'Bloquear si está oculto';

  @override
  String get appLockHiddenTooltip =>
      'Cuánto tiempo puede estar Ferret oculto antes de bloquearse';

  @override
  String get appLockNever => 'Nunca';

  @override
  String get appLockRightAway => 'Inmediatamente';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Elige un PIN';

  @override
  String get pinChooseBody => 'De 4 a 6 dígitos, solo para Ferret.';

  @override
  String get pinAgainTitle => 'Vuelve a escribir el PIN';

  @override
  String get pinMismatch => 'Los PIN no coinciden. Elige uno otra vez.';

  @override
  String get pinFormat => 'Usa de 4 a 6 dígitos.';

  @override
  String get pinCurrentTitle => 'Escribe tu PIN actual';

  @override
  String get pinNewTitle => 'Elige un PIN nuevo';

  @override
  String get pinOffTitle => 'Escribe tu PIN para desactivar el bloqueo';

  @override
  String get pinNext => 'Siguiente';

  @override
  String get pinSave => 'Guardar';

  @override
  String get pinSaveFailed => 'No se pudo guardar el PIN. Inténtalo de nuevo.';

  @override
  String get lockForgot => '¿Olvidaste el PIN?';

  @override
  String get lockBroken =>
      'No se puede leer el PIN de Ferret. Usa “¿Olvidaste el PIN?” para empezar de nuevo.';

  @override
  String get lockStoreUnavailable => 'Ferret no puede leer tu PIN ahora mismo.';

  @override
  String get lockTryAgain => 'Reintentar';

  @override
  String get lockStoreError =>
      'No se pudo comprobar el PIN. Inténtalo de nuevo.';

  @override
  String get forgotStartOverFailed =>
      'No se pudo empezar de nuevo. Inténtalo de nuevo.';

  @override
  String get forgotTitle => 'Olvidar todos los dispositivos y empezar de nuevo';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'este teléfono',
        'iOS': 'este dispositivo',
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿No tienes un teléfono o tablet cerca? Empieza de nuevo. Ferret desvincula todos los dispositivos y borra los mensajes, las notificaciones, el historial del portapapeles, la Actividad y la bandeja de $_temp0. Su nombre y sus ajustes se mantienen. Después, vuelve a vincular tus dispositivos.';
  }

  @override
  String get forgotAction => 'Empezar de nuevo';

  @override
  String get forgotStarting => 'Empezando de nuevo…';

  @override
  String get forgotConfirmTitle => '¿Olvidar todos los dispositivos?';

  @override
  String get forgotConfirmBody =>
      'Desvincula todos los dispositivos y borra aquí los mensajes, las notificaciones, el historial del portapapeles, la Actividad y la bandeja. No se puede deshacer.';

  @override
  String get forgotPageTitle => '¿Olvidaste tu PIN?';

  @override
  String get resetApproveBody =>
      'Apruébalo en tu teléfono o tablet y aquí se quitará el PIN. Tus dispositivos y todo lo que Ferret guardó se quedan como están.';

  @override
  String get forgotNoApprover =>
      'Abre Ferret en un teléfono o tablet vinculado para aprobarlo desde allí.';

  @override
  String resetApproveOn(String device) {
    return 'Aprobar en $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Revisa $device y toca Aprobar.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Caduca en $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device dijo que no.';
  }

  @override
  String resetExpired(String device) {
    return '$device no respondió a tiempo.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device no está conectado.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Vuelve a intentarlo en $time.';
  }

  @override
  String get resetChooseBody =>
      'Ferret está desbloqueado. Elige un PIN nuevo o cancela para dejar el bloqueo desactivado.';

  @override
  String get resetLockOff =>
      'El bloqueo está desactivado desde que se restableció tu PIN. Vuelve a activarlo en Ajustes.';

  @override
  String resetAskTitle(String device) {
    return '¿Restablecer el PIN de Ferret en $device?';
  }

  @override
  String get resetAskBody =>
      'Alguien de allí dice que olvidó el PIN de Ferret. Aprueba solo si eres tú.';

  @override
  String get resetApprove => 'Aprobar';

  @override
  String get resetDecline => 'Rechazar';

  @override
  String resetNoticeTitle(String device) {
    return '$device pide restablecer su PIN de Ferret';
  }

  @override
  String get resetNoticeBody => 'Abre Ferret para responder.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret desbloqueado en $device';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'el rostro o la huella digital',
      },
    );
    return 'Desbloquear con $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'Tu PIN también funciona siempre. Cuando Ferret se inicia, primero pide el PIN una vez.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'rostro o huella digital',
      },
    );
    return 'Usar $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'tu rostro o tu huella digital',
      },
    );
    return 'Escribe tu PIN una vez y podrás volver a usar $_temp0.';
  }

  @override
  String get biometricReason => 'Desbloquear Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Aprobar el desbloqueo de Ferret en $device';
  }

  @override
  String get resetPinTitle =>
      'Introduce el PIN de Ferret de este dispositivo para aprobar';

  @override
  String get resetCannotTitle => 'Primero configura un bloqueo';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Para aprobar, $_temp0 necesita un PIN de Ferret o su propio bloqueo de pantalla, para que solo tú puedas decir que sí.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$device pidió demasiadas veces restablecer su PIN de Ferret. Sus solicitudes esperarán un rato.';
  }

  @override
  String get appLockHelloPin => 'Tu PIN de Windows Hello también sirve.';
}
