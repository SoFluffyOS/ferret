// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ActionsLocalizationsEs extends ActionsLocalizations {
  ActionsLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Acciones del equipo';

  @override
  String get dismiss => 'Descartar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get allowOnce => 'Permitir una vez';

  @override
  String get allowAlways => 'Permitir siempre';

  @override
  String get dontAllow => 'No permitir';

  @override
  String get actionLock => 'Bloquear';

  @override
  String get actionSleep => 'Suspender';

  @override
  String get actionRestart => 'Reiniciar';

  @override
  String get actionShutDown => 'Apagar';

  @override
  String get actionMute => 'Silenciar o activar sonido';

  @override
  String get actionVolumeUp => 'Subir volumen';

  @override
  String get actionVolumeDown => 'Bajar volumen';

  @override
  String get actionVolume => 'Volumen';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device suspenda $_temp0?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device reinicie $_temp0?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device apague $_temp0?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device cambie el volumen de $_temp0?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '¿Permitir que $device ejecute “$name” en $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Si eliges Permitir siempre, $device lo hará la próxima vez sin preguntar. Puedes deshacerlo en su página.';
  }

  @override
  String get consentCountsDown =>
      'Tienes 10 segundos para cancelar antes de que ocurra.';

  @override
  String get consentCommandLabel => 'Ejecuta exactamente esto:';

  @override
  String consentCommandNotice(String command) {
    return 'Ejecuta: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Reiniciando $_temp0 en $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Apagando $_temp0 en $_temp1';
  }

  @override
  String countdownBody(String device) {
    return 'Lo ha pedido $device. Guarda tu trabajo o cancela.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device está reiniciando $_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device está apagando $_temp0';
  }

  @override
  String get countdownNoticeBody =>
      'Ocurrirá en 10 segundos. Cancela para evitarlo.';

  @override
  String recordTitle(String action, String device) {
    return '$action, pedido por $device';
  }

  @override
  String get recordDone => 'Listo';

  @override
  String get recordDenied => 'Dijiste que no.';

  @override
  String get recordNotAnswered => 'Nadie respondió aquí.';

  @override
  String get recordCancelled => 'Cancelado aquí.';

  @override
  String get recordFailed => 'No ha funcionado.';

  @override
  String recordExitCode(int code) {
    return 'Terminó con el código $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Detenido: tardó más de $seconds segundos.';
  }

  @override
  String get recordNotStarted =>
      'No se pudo iniciar. Revisa el comando en Ajustes.';

  @override
  String get groupTitle => 'Energía y sonido';

  @override
  String groupHint(String device) {
    return 'La primera vez, $device pregunta en su propia pantalla.';
  }

  @override
  String get groupYourActions => 'Tus acciones';

  @override
  String get restartEllipsis => 'Reiniciar…';

  @override
  String get shutDownEllipsis => 'Apagar…';

  @override
  String confirmRestartTitle(String device) {
    return '¿Reiniciar $device?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Primero hay una cuenta atrás de 10 segundos, y cualquiera que esté en $device puede cancelar. Ferret se vuelve a conectar cuando arranque de nuevo.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '¿Apagar $device?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Primero hay una cuenta atrás de 10 segundos, y cualquiera que esté en $device puede cancelar. Una vez apagado, Ferret no podrá conectar hasta que alguien lo encienda.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Preguntando a $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Si pregunta, responde en $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device hace primero una cuenta atrás de 10 segundos.';
  }

  @override
  String outSleep(String device) {
    return '$device se está suspendiendo';
  }

  @override
  String outRestart(String device) {
    return '$device se está reiniciando';
  }

  @override
  String outShutDown(String device) {
    return '$device se está apagando';
  }

  @override
  String outCustom(String device, String name) {
    return '$device ejecutó “$name”';
  }

  @override
  String outDenied(String device) {
    return '$device dijo que no';
  }

  @override
  String outNotAnswered(String device) {
    return 'Nadie respondió en $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'La pregunta se queda en su pantalla durante un minuto. Inténtalo de nuevo cuando haya alguien.';

  @override
  String outBusy(String device) {
    return '$device está ocupado con otra solicitud';
  }

  @override
  String outTurnedOff(String device) {
    return 'Las acciones están desactivadas en $device';
  }

  @override
  String get outTurnedOffDetail => 'Actívalas allí: Ajustes → Control.';

  @override
  String outUnknown(String device) {
    return '$device ya no tiene esa acción';
  }

  @override
  String outFailed(String device) {
    return 'No ha funcionado en $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '“$name” terminó allí con el código $code.';
  }

  @override
  String outCancelled(String device) {
    return 'Cancelado en $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '“$name” tardó demasiado en $device';
  }

  @override
  String get outTimedOutDetail => 'Se detuvo allí.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Permite que tus dispositivos ejecuten acciones en $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Suspender, reiniciar, apagar, volumen y tus propias acciones. Cada dispositivo pregunta aquí la primera vez.';

  @override
  String get settingsPerDevice =>
      'Lo que un dispositivo puede hacer sin preguntar está en su página.';

  @override
  String get yourActionsTitle => 'Tus acciones';

  @override
  String get yourActionsEmpty =>
      'Un comando, un script o un atajo tuyo, con un nombre. Tus dispositivos solo ven el nombre.';

  @override
  String get addAction => 'Añadir acción';

  @override
  String get editAction => 'Editar';

  @override
  String get editNewTitle => 'Acción nueva';

  @override
  String get editTitle => 'Editar acción';

  @override
  String get editName => 'Nombre';

  @override
  String get editNameHint => 'Buenas noches';

  @override
  String get editCommand => 'Comando, script o atajo';

  @override
  String editCommandHelp(int seconds) {
    return 'Se ejecuta como tú, sin shell: sin tuberías ni &&. Ponlos en un script e indica su ruta. Se detiene a los $seconds segundos.';
  }

  @override
  String get editCommandChanged =>
      'Un comando nuevo vuelve a preguntar a todos los dispositivos.';

  @override
  String get save => 'Guardar';

  @override
  String get remove => 'Quitar';

  @override
  String get historyTitle => 'Acciones ejecutadas aquí';

  @override
  String get historyEmpty => 'Aún no se ha ejecutado nada.';

  @override
  String get clearHistory => 'Borrar historial';

  @override
  String get summaryOff => 'Desactivado';

  @override
  String get summaryOn => 'Pregunta primero';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count propias',
      one: '1 propia',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Bloquear $_temp0 con un toque';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Suspender $_temp0 sin preguntar';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Reiniciar $_temp0 sin preguntar';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Apagar $_temp0 sin preguntar';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Cambiar el volumen de $_temp0 sin preguntar';
  }

  @override
  String permissionCustom(String name) {
    return 'Ejecutar “$name” sin preguntar';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acciones',
      one: '1 acción',
    );
    return '$_temp0. $device pregunta la primera vez.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Las acciones están desactivadas en $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'En $device, abre Ajustes → Control y activa Acciones del equipo.';
  }

  @override
  String get healthHostAsks => 'Te pregunta aquí la primera vez';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Las acciones están desactivadas en $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Activa Acciones del equipo en Ajustes → Control.';

  @override
  String get leaveTitle => 'Bloquear cuando te alejes con el teléfono';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Bloquear $_temp0 cuando se aleje $device';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Cuando $device se desconecte del Wi-Fi y siga fuera durante $_temp0.';
  }

  @override
  String get leaveAfter => 'Bloquear tras';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Espera hasta que nadie haya tocado el teclado ni el ratón durante un minuto y te da 10 segundos para cancelar. Nunca desbloquea. Pausar Ferret en el teléfono no cuenta como alejarse.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Vincula un teléfono Android para bloquear $_temp0 cuando se aleje. Con iPhone no es posible: iOS detiene Ferret en segundo plano y parecería estar siempre ausente.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Bloqueando $_temp0 en $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device se ha alejado. Cancela si sigues aquí.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Bloqueando $_temp0: $device se ha alejado';
  }

  @override
  String get leaveNoticeBody => 'Cancela para mantenerlo desbloqueado.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Bloqueado $_temp0: $device se alejó';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Ausente $_temp0, sin nadie en el teclado';
  }

  @override
  String leaveCancelled(String device) {
    return 'Se mantuvo desbloqueado tras alejarse $device';
  }

  @override
  String get leaveCancelledDetail => 'Cancelaste el bloqueo';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'No se pudo bloquear $_temp0 tras alejarse $device';
  }

  @override
  String get leaveFailedDetail => 'El sistema dijo que no. Bloquéalo a mano.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Tras $_temp0 fuera, cuando nadie está en el teclado';
  }
}
