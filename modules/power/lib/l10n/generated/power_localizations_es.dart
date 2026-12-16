// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class PowerLocalizationsEs extends PowerLocalizations {
  PowerLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Potenciadores';

  @override
  String get back => 'Atrás';

  @override
  String get settingsUnsupported =>
      'Los potenciadores son funciones extra para teléfonos Android. Aquí no hay nada que configurar.';

  @override
  String get settingsSummaryStandard =>
      'Ferret funciona como una app normal. Con Shizuku o root también puede enviar tu portapapeles en segundo plano.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku está activado. Ferret puede enviar tu portapapeles en segundo plano.';

  @override
  String get settingsSummaryRoot =>
      'Root está activado. Ferret puede enviar tu portapapeles en segundo plano, también tras reiniciar.';

  @override
  String get settingsOpen => 'Abrir Potenciadores';

  @override
  String get settingsShortStandard => 'Desactivado';

  @override
  String get settingsShortShizuku => 'Shizuku activado';

  @override
  String get settingsShortRoot => 'Root activado';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Lo que $_temp0 permite hacer a Ferret';
  }

  @override
  String get rungBasic => 'Básico';

  @override
  String get rungNotifications => '+ Notificaciones';

  @override
  String get rungMessagesAndCalls => '+ Mensajes y llamadas';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Activado';

  @override
  String get rungOff => 'Aún no activado';

  @override
  String get perkFiles => 'Enviar y recibir archivos';

  @override
  String get perkClipboardTap => 'Enviar tu portapapeles con un toque';

  @override
  String get perkHandoff => 'Continuar una página en otro dispositivo';

  @override
  String get perkMedia => 'Controlar lo que se reproduce';

  @override
  String get perkFind => 'Hacer sonar un dispositivo perdido';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Ver las notificaciones de $_temp0 en tus otros dispositivos';
  }

  @override
  String get perkReplies => 'Responderlas y descartarlas desde allí';

  @override
  String get perkMessages => 'Leer y responder SMS desde tu equipo';

  @override
  String get perkCalls => 'Ver quién llama y responder o rechazar';

  @override
  String get perkClipboardBackground =>
      'Enviar lo que copias por sí solo, también en segundo plano';

  @override
  String get perkOneTapSetup =>
      'Activar el acceso a notificaciones y la ejecución en segundo plano con un toque';

  @override
  String get perkSameAsShizuku => 'Todo lo que añade Shizuku';

  @override
  String get perkSurvivesRestart =>
      'Sigue funcionando tras reiniciar el teléfono';

  @override
  String get notificationsOpenSettings => 'Abrir acceso a notificaciones';

  @override
  String get notificationsOpenShort => 'Abrir ajustes';

  @override
  String get notificationsTurnOnNow => 'Activar ahora';

  @override
  String get notificationsRestricted =>
      'Si Android dice que el ajuste está restringido, abre Información de la app, toca los tres puntos y elige Permitir ajustes restringidos. Luego vuelve a intentarlo.';

  @override
  String get appInfo => 'Información de la app';

  @override
  String get messagesHint =>
      'Ferret los pide cuando activas Mensajes o Llamadas. ¿Dijiste que no por error? Cámbialo en Información de la app.';

  @override
  String get shizukuTitle => 'Configurar Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku es una app gratuita y de código abierto. Permite a Ferret hacer algunas cosas que Android reserva al sistema, sin tener que rootear tu teléfono.';

  @override
  String get stepInstallTitle => '1. Instala Shizuku';

  @override
  String get stepInstallBody =>
      'Descárgalo de su sitio web. También está en F-Droid.';

  @override
  String get stepInstallButton => 'Obtener Shizuku';

  @override
  String get stepStartTitle => '2. Inicia Shizuku';

  @override
  String get stepStartBody =>
      'Abre Shizuku, sigue sus pasos para iniciarlo y vuelve aquí. Ferret lo comprueba de nuevo cuando regreses.';

  @override
  String get stepStartButton => 'Abrir Shizuku';

  @override
  String get stepAllowTitle => '3. Permite Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku pregunta si Ferret puede usarlo. Elige Permitir siempre.';

  @override
  String get stepAllowButton => 'Permitir Ferret';

  @override
  String get shizukuOn => 'Shizuku está activado.';

  @override
  String get shizukuOnBody =>
      'Siguiente: activa Enviar automáticamente en segundo plano en Ajustes → Portapapeles. Shizuku se detiene al reiniciar el teléfono; vuelve a iniciarlo desde su app.';

  @override
  String get stopUsingShizuku => 'Dejar de usar Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku dijo que no. Abre Shizuku, permite Ferret en su lista de apps y vuelve a intentarlo.';

  @override
  String get noticeShizukuNotOpened =>
      'No se pudo abrir Shizuku. Comprueba que esté instalado.';

  @override
  String get noticeLinkFailed =>
      'No se pudo abrir el navegador. Busca Shizuku en F-Droid o GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Android no aceptó el cambio. Inténtalo de nuevo o actívalo en los ajustes de $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'Se denegó el acceso root. Permite Ferret en tu gestor de root y vuelve a intentarlo.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'No se pudieron abrir los ajustes de $_temp0. Abre Ajustes, luego Aplicaciones y Ferret.';
  }

  @override
  String get batteryTitle => 'Mantener Ferret en segundo plano';

  @override
  String get batteryBody =>
      'Evita que Android ponga Ferret en reposo, para que tus dispositivos sigan conectados.';

  @override
  String get batteryOn => 'Ferret puede ejecutarse en segundo plano.';

  @override
  String get turnOn => 'Activar';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Esta tableta',
        'other': 'Este teléfono',
      },
    );
    return '$_temp0 no tiene root, y no hace falta: Shizuku añade las mismas funciones.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Se encontró root en $_temp0.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Se encontró root en $_temp0 ($manager).';
  }

  @override
  String get rootWarning =>
      'Root da a una app control total de tu teléfono. Actívalo solo si has hecho root tú mismo. Ferret usa root para lo indicado arriba y nada más, y solo mientras esté activado.';

  @override
  String get useRoot => 'Usar root';

  @override
  String get rootPromptHint => 'Tu gestor de root te pedirá confirmación.';

  @override
  String get rootOn => 'Root está activado.';

  @override
  String get stopUsingRoot => 'Dejar de usar root';

  @override
  String get cardStartShizuku =>
      'Inicia Shizuku y Ferret enviará por sí solo lo que copies.';

  @override
  String get cardAllowShizuku =>
      'Permite Shizuku y Ferret enviará por sí solo lo que copies.';

  @override
  String get cardShizukuStopped =>
      'Shizuku se detuvo, así que el portapapeles en segundo plano está en pausa. Se detiene cada vez que se reinicia el teléfono. Vuelve a iniciarlo.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku ya no permite Ferret, así que el portapapeles en segundo plano está en pausa.';

  @override
  String get cardUseRoot =>
      'Usa root y Ferret enviará por sí solo lo que copies.';

  @override
  String get cardRootLost =>
      'Se retiró el acceso root, así que el portapapeles en segundo plano está en pausa.';

  @override
  String get cardSetUp => 'Abrir Potenciadores';

  @override
  String get cardAskAgain => 'Preguntar de nuevo';
}
