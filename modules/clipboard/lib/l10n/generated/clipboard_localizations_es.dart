// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ClipboardLocalizationsEs extends ClipboardLocalizations {
  ClipboardLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Portapapeles';

  @override
  String sentTo(String devices) {
    return 'Enviado a $devices';
  }

  @override
  String get sentNowhere => 'Copiado aquí, sin dispositivos conectados';

  @override
  String get sentWaiting => 'Esperando a que se conecte un dispositivo';

  @override
  String sentWhenBack(String devices) {
    return 'Enviado a $devices al reconectarse';
  }

  @override
  String get skippedSensitive => 'No sincronizado: marcado como privado';

  @override
  String get skippedImagesOff =>
      'No sincronizado: las imágenes están desactivadas';

  @override
  String get skippedTooLarge => 'No sincronizado: demasiado grande';

  @override
  String writeFailed(String device) {
    return 'De $device, aún no está en este portapapeles. Toca Copiar.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Copiado en $device';
  }

  @override
  String get activityNotSent => 'Portapapeles no enviado';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => 'Imagen';

  @override
  String get privateCleared => 'Elemento privado, borrado de la memoria';

  @override
  String get privateHidden => 'Elemento privado';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get sendClipboard => 'Enviar portapapeles';

  @override
  String get offerBackgroundSend =>
      'Envía lo que copias por sí solo, incluso en segundo plano.';

  @override
  String get offerTurnOn => 'Activar';

  @override
  String get offerTile =>
      'Envía tu portapapeles con un toque desde el recuadro de Ferret en Ajustes rápidos.';

  @override
  String get offerAddTile => 'Añadir recuadro';

  @override
  String get resultSent => 'Enviado.';

  @override
  String get resultNothingToSend =>
      'El portapapeles está vacío o contiene algo que no es texto ni una imagen.';

  @override
  String get resultDuplicate => 'Ya se envió.';

  @override
  String get resultSensitive =>
      'No enviado: la app desde la que copiaste lo marcó como privado. Activa Incluir contraseñas en Ajustes → Portapapeles para enviarlos.';

  @override
  String get resultImagesOff =>
      'No enviado: las imágenes están desactivadas. Activa Imágenes en Ajustes → Portapapeles para enviarlas.';

  @override
  String get resultTooLarge => 'No enviado: supera el límite de tamaño.';

  @override
  String get resultNoDevices =>
      'No hay ningún dispositivo conectado. Abre Ferret en tu otro dispositivo, con el mismo Wi-Fi.';

  @override
  String get resultFailed =>
      'No se pudo conectar con tus dispositivos. Comprueba que estén en el mismo Wi-Fi y vuelve a intentarlo.';

  @override
  String get summarySyncs => 'Se sincroniza solo';

  @override
  String get summarySends => 'Se envía solo';

  @override
  String get summaryByHand => 'Envío manual';

  @override
  String get healthSyncs => 'Se sincroniza solo';

  @override
  String get healthByHand => 'Envío manual';

  @override
  String healthOnlyHereSends(String name) {
    return 'Aquí se envía solo. $name envía a mano.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name envía solo. Desde aquí, envía a mano.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Necesita actualizar Ferret en $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Se detuvo el envío en segundo plano: Shizuku o root ya no están activados. Vuelve a configurarlo en Ajustes → Control → Potenciadores.';

  @override
  String get settingsAutoSend => 'Enviar automáticamente';

  @override
  String get settingsAutoSendBody =>
      'Envía lo que copias aquí a tus dispositivos conectados.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Esta tableta',
        'other': 'Este teléfono',
      },
    );
    return '$_temp0 solo lo permite con lo que copies dentro de Ferret. Usa Enviar portapapeles para lo demás.';
  }

  @override
  String get settingsBackgroundSend =>
      'Enviar automáticamente en segundo plano';

  @override
  String get settingsBackgroundSendBody =>
      'Envía el texto que copies en cualquier app, también con Ferret cerrado. Usa tu potenciador (Shizuku o root). Las imágenes siguen necesitando Enviar portapapeles.';

  @override
  String get settingsWhyManual => '¿Por qué Enviar portapapeles?';

  @override
  String get settingsWhyManualAndroid =>
      'Android no deja que las apps lean tu portapapeles en segundo plano. Copia y toca Enviar portapapeles en Ferret, en su notificación o en el recuadro de Ajustes rápidos.';

  @override
  String get settingsWhyManualIos =>
      'El iPhone solo deja que las apps lean tu portapapeles cuando tú lo pides. Copia y toca Enviar portapapeles.';

  @override
  String get settingsBackgroundSendLocked =>
      'Necesita Shizuku o root. Configura uno en Ajustes → Control → Potenciadores.';

  @override
  String get settingsAutoReceive => 'Recibir automáticamente';

  @override
  String get settingsAutoReceiveBody =>
      'Pone lo que envían tus dispositivos directamente en este portapapeles. Si lo desactivas, toca Copiar junto a lo que llegó.';

  @override
  String get settingsImages => 'Imágenes';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Sincroniza las imágenes copiadas de hasta $megabytes MB.';
  }

  @override
  String get settingsSensitive => 'Incluir contraseñas';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Desactivado por defecto: las contraseñas copiadas se omiten. Si lo activas, se sincronizan y se borran a los $_temp0.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos en el historial, solo en la memoria.',
      one: '1 elemento en el historial, solo en la memoria.',
      zero: 'El historial está vacío. Se guarda en la memoria, nunca en el disco.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Borrar historial';

  @override
  String get settingsWhyManualWayland =>
      'En Wayland, solo la ventana que está delante se entera de una copia nueva. GNOME no tiene forma de evitarlo, así que Ferret envía lo que copiaste cuando su ventana vuelve a estar delante, o cuando eliges Enviar portapapeles en un dispositivo o en la bandeja. En KDE Plasma y Sway, instala wl-clipboard (2.3 o posterior en Plasma 6.5 y posteriores) y Ferret lo vigila por sí solo.';

  @override
  String get settingsAutoSendBodyWayland =>
      'En este escritorio, las copias se envían mientras la ventana de Ferret está delante. Usa Enviar portapapeles para lo demás.';

  @override
  String get recentClips => 'Copiados recientes';

  @override
  String get recentClipsMenu => 'Copiados recientes…';

  @override
  String get recentClipsEmpty =>
      'Aún no has copiado nada. Lo que copies aquí o en tus dispositivos aparece aquí.';

  @override
  String get recentClipsNote =>
      'Los últimos 20, guardados en la memoria hasta que Ferret se cierre. Los elementos privados nunca aparecen aquí.';

  @override
  String recentClipsKeys(String keys) {
    return 'Ábrelo desde cualquier app con $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'De $device';
  }

  @override
  String get recentCopiedHere => 'Copiado aquí';

  @override
  String get recentHidden =>
      'Las vistas previas de este dispositivo están ocultas aquí. Copiar sigue funcionando.';

  @override
  String get recentClipsDrag =>
      'Arrastra uno a cualquier app para soltarlo allí.';
}
