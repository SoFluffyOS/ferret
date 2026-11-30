// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class UpdatesLocalizationsEs extends UpdatesLocalizations {
  UpdatesLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Actualizaciones';

  @override
  String get checkSwitch => 'Buscar actualizaciones';

  @override
  String get checkSwitchBody =>
      'Una vez al día, Ferret pregunta a GitHub cuál es su versión más reciente. No envía nada sobre ti ni sobre tus dispositivos.';

  @override
  String get betaSwitch => 'Incluir versiones beta';

  @override
  String get betaSwitchBody =>
      'Prueba lo próximo antes que nadie. Las versiones beta pueden tener errores.';

  @override
  String get checkNow => 'Buscar ahora';

  @override
  String get checkNowTooltip =>
      'Preguntar ahora a GitHub por la versión más reciente de Ferret';

  @override
  String get checking => 'Buscando…';

  @override
  String upToDate(String version) {
    return 'Ferret $version es la versión más reciente.';
  }

  @override
  String get checkFailed =>
      'No se pudo conectar con GitHub. Inténtalo más tarde. En una red de trabajo, un proxy o un firewall puede bloquearlo.';

  @override
  String statusOff(String version) {
    return 'Ferret no busca actualizaciones. Tienes la $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version está listo';
  }

  @override
  String readyOut(String version) {
    return 'Ya está disponible Ferret $version';
  }

  @override
  String youHave(String version) {
    return 'Tienes la $version';
  }

  @override
  String get packageManager =>
      'Actualízalo con tu gestor de paquetes o tu centro de software.';

  @override
  String get manualInstall => 'Descárgalo del sitio web para instalarlo.';

  @override
  String get install => 'Instalar';

  @override
  String installTooltip(String version) {
    return 'Descargar, comprobar e instalar Ferret $version, y luego reiniciar';
  }

  @override
  String get whatsNew => 'Novedades';

  @override
  String whatsNewTitle(String version) {
    return 'Novedades de Ferret $version';
  }

  @override
  String get noNotes => 'Esta versión no incluye notas.';

  @override
  String get later => 'Más tarde';

  @override
  String get close => 'Cerrar';

  @override
  String get downloadPage => 'Página de descarga';

  @override
  String get downloadPageTooltip =>
      'Abrir la página de descarga de Ferret en tu navegador';

  @override
  String downloading(int percent) {
    return 'Descargando… $percent%';
  }

  @override
  String get downloadingNoSize => 'Descargando…';

  @override
  String get verifying => 'Comprobando la descarga…';

  @override
  String get installing => 'Instalando…';

  @override
  String get restarting => 'Ferret se reiniciará en un momento.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get notInstalled => 'Actualización no instalada';

  @override
  String get downloadFailed =>
      'La descarga no terminó. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get noFile => 'Esta versión aún no tiene archivo para este sistema.';

  @override
  String get checksumMissing =>
      'Esta versión no indica una suma de comprobación para el archivo, así que Ferret no puede verificarlo. No se instaló nada.';

  @override
  String get checksumMismatch =>
      'La descarga no coincide con la suma de comprobación de GitHub, así que puede estar dañada o modificada. No se instaló nada.';

  @override
  String get notSigned =>
      'La descarga no está firmada correctamente. No se instaló nada.';

  @override
  String get wrongPublisher =>
      'La descarga no está firmada por el desarrollador de Ferret. No se instaló nada.';

  @override
  String get notNotarized =>
      'Apple no ha comprobado esta descarga (no está notarizada). No se instaló nada.';

  @override
  String get unsignedHere =>
      'Esta copia de Ferret no está firmada, así que no puede saber quién hizo la actualización. Instálala desde la página de descarga.';

  @override
  String get installFailed =>
      'Ferret no pudo instalar la actualización. Instálala desde la página de descarga.';

  @override
  String get permissionTitle => 'Permitir que Ferret instale su actualización';

  @override
  String get permissionBody =>
      'Android lo pregunta una vez. Ferret solo instala sus propias actualizaciones, comprobadas antes.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get openSettingsTooltip =>
      'Abrir el interruptor Instalar apps desconocidas de Android para Ferret';

  @override
  String get confirmOnPhone =>
      'Confirma la actualización en el aviso de Android.';

  @override
  String get showPrompt => 'Mostrar aviso';

  @override
  String get showPromptTooltip =>
      'Mostrar de nuevo el aviso de instalación de Android';

  @override
  String get dragTitle => 'Arrastra Ferret a Aplicaciones';

  @override
  String get dragBody =>
      'Ferret no puede reemplazarse en esa carpeta sin un administrador, así que la actualización ya comprobada está abierta en el Finder.';

  @override
  String get openPlayStore => 'Abrir Play Store';

  @override
  String get openPlayStoreTooltip => 'Actualizar Ferret en Play Store';

  @override
  String get playStoreInstall =>
      'Actualízalo desde Google Play. Puede tardar un día en aparecer allí.';
}
