// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class HandoffLocalizationsEs extends HandoffLocalizations {
  HandoffLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Continuar';

  @override
  String get cardTitle => 'Continuar';

  @override
  String continueFrom(String title, String device) {
    return 'Continuar “$title” desde $device';
  }

  @override
  String get open => 'Abrir';

  @override
  String get dismiss => 'Descartar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get openFailed =>
      'Este dispositivo no puede abrirlo. Puede que necesite una app que no está instalada aquí.';

  @override
  String get openDeferred => 'Abre Ferret para continuar.';

  @override
  String get actionSendLink => 'Enviar un enlace…';

  @override
  String get actionSendCurrentPage => 'Enviar página actual';

  @override
  String sendLinkTitle(String device) {
    return 'Enviar a $device';
  }

  @override
  String get sendLinkLabel => 'Enlace o texto';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Enviar';

  @override
  String get sendEmpty => 'Nada que enviar. Pega un enlace o algo de texto.';

  @override
  String sendOpened(String device) {
    return 'Abierto en $device';
  }

  @override
  String sendSuggested(String device) {
    return 'En $device: toca la notificación para abrirlo.';
  }

  @override
  String sendFailed(String device) {
    return '$device no pudo abrirlo. Puede que necesite una app que no está instalada allí.';
  }

  @override
  String sendUnreachable(String device) {
    return 'No se pudo conectar con $device. Comprueba que esté encendido y en el mismo Wi-Fi.';
  }

  @override
  String get currentPageNone =>
      'No se encontró ninguna página del navegador. Abre una página en Safari o en un navegador Chromium y vuelve a intentarlo.';

  @override
  String get currentPageDenied =>
      'macOS impidió que Ferret leyera tu navegador. Permítelo en Ajustes del Sistema, Privacidad y seguridad, Automatización.';

  @override
  String get currentPageFailed =>
      'No se pudo leer la página del navegador. Inténtalo de nuevo o envía el enlace con “Enviar un enlace…”.';

  @override
  String get settingsPassive => 'Sugerir lo que estoy haciendo';

  @override
  String get settingsPassiveBody =>
      'Tus otros dispositivos te ofrecen en silencio continuar la página en la que estás. Las sugerencias desaparecen a los 5 minutos.';

  @override
  String get settingsOpenAutomatically => 'Abrir enlaces enviados al instante';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Si lo desactivas, lo que se envíe aquí espera en una notificación hasta que lo abras.';

  @override
  String get settingsBrowserTab => 'Leer la página actual del navegador';

  @override
  String get settingsBrowserTabBody =>
      'Añade “Enviar página actual” y sugiere la página que dejas. macOS lo pregunta una vez por navegador.';

  @override
  String get settingsAssistantTitle => 'Continuar desde cualquier app';

  @override
  String get settingsAssistantBody =>
      'Haz de Ferret tu asistente digital y mantén pulsado Inicio (o desliza hacia arriba desde una esquina inferior) en cualquier pantalla para enviarla a otro dispositivo. Activa “Usar texto de la pantalla” en la misma página de ajustes.';

  @override
  String get settingsAssistantOn => 'Ferret es tu asistente';

  @override
  String get settingsAssistantOff => 'Ferret aún no es tu asistente';

  @override
  String get settingsAssistantOpen => 'Ajustes del asistente';

  @override
  String get settingsShareHint =>
      'También puedes compartir cualquier enlace con “Enviar con Ferret” y elegir “Abrir en…”.';

  @override
  String get summaryPassive => 'Ofrece la página en la que estás';

  @override
  String get summarySendsOnly => 'Solo lo que envías';

  @override
  String get summaryBrowserOff => 'Desactivado';

  @override
  String get summaryNoBrowser => 'Aún no hay navegador';

  @override
  String healthUnsupported(String name) {
    return 'Necesita actualizar Ferret en $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Los enlaces de $name se abren al instante';
  }

  @override
  String healthWaits(String name) {
    return 'Los enlaces de $name esperan en una notificación';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name no recibió el último enlace que enviaste';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'En $name: abre Ferret y vuelve a enviar el enlace.';
  }

  @override
  String noticeTitle(String title) {
    return 'Continuar “$title”';
  }

  @override
  String noticeFrom(String device) {
    return 'De $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Texto copiado de $device';
  }

  @override
  String noticeSent(String device) {
    return 'Enviado a $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'No se pudo enviar a $device';
  }

  @override
  String get noticeNotSentBody =>
      'Comprueba que esté encendido y en el mismo Wi-Fi, y vuelve a compartirlo.';

  @override
  String get noticeNothingToSend =>
      'No había nada que continuar en lo que compartiste.';

  @override
  String get pickDeviceTitle => 'Continuar en';

  @override
  String get pickDeviceEmpty =>
      'Ahora mismo no hay ningún dispositivo conectado. Abre Ferret en tu otro dispositivo, con el mismo Wi-Fi.';

  @override
  String get back => 'Atrás';

  @override
  String browserPairTitle(String browser) {
    return '¿Permitir que $browser use Ferret?';
  }

  @override
  String browserPairBody(String code) {
    return 'Comprueba que tu navegador muestra $code. Así podrá enviar pestañas a tus dispositivos y abrir aquí las páginas que ellos envíen.';
  }

  @override
  String get browserPairAllow => 'Permitir';

  @override
  String get browserPairDeny => 'No permitir';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Código $code. Abre Ferret para permitirlo.';
  }

  @override
  String get settingsBrowserBridge => 'Extensión del navegador';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Permite que la extensión de Ferret en Chrome, Edge, Brave o Firefox envíe pestañas y abra páginas de tus dispositivos. Solo escucha en $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Para añadir otro navegador, vincúlalo desde la página de ajustes de la extensión.';

  @override
  String get browserBridgeFailed =>
      'Ferret no pudo iniciar la conexión con el navegador. Puede que haya otra copia de Ferret abierta: ciérrala y vuelve a intentarlo.';

  @override
  String get browserBridgeRetry => 'Reintentar';

  @override
  String get browserClientsEmpty =>
      'Aún no hay navegador. Instala la extensión, abre sus ajustes y elige “Vincular con Ferret”.';

  @override
  String get browserClientConnected => 'Conectado';

  @override
  String get browserClientOffline => 'Sin conexión';

  @override
  String get browserClientRemove => 'Quitar';

  @override
  String continueUntitledFrom(String device) {
    return 'Continuar desde $device';
  }

  @override
  String get settingsHistory => 'Historial';

  @override
  String get settingsHistoryBody =>
      'Lo que continuaste entre dispositivos, guardado en este dispositivo durante 30 días como máximo.';

  @override
  String get settingsHistoryClear => 'Borrar';

  @override
  String healthLastOpenFailed(String name) {
    return '$name no pudo abrir el último enlace que enviaste';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Espera en Actividad en $name, con Copiar y Abrir.';
  }

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String activityReceived(String device) {
    return 'De $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'No se pudo abrir lo que envió $device';
  }

  @override
  String activitySent(String device) {
    return 'Enviado a $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device no pudo abrirlo';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'No se pudo abrir “$title”';
  }
}
