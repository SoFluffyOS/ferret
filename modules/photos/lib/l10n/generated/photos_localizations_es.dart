// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class PhotosLocalizationsEs extends PhotosLocalizations {
  PhotosLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Fotos';

  @override
  String get back => 'Atrás';

  @override
  String get autoScreenshots => 'Las capturas nuevas llegan solas';

  @override
  String autoScreenshotsBody(String device) {
    return 'Cada captura de pantalla que hagas en $device aparece aquí mientras Ferret esté abierto en ambos.';
  }

  @override
  String get recent => 'Recientes';

  @override
  String get select => 'Seleccionar';

  @override
  String get cancel => 'Cancelar';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count fotos',
      one: 'Guardar 1 foto',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Guardar';

  @override
  String get saving => 'Guardando…';

  @override
  String get openSaved => 'Abrir';

  @override
  String get revealSaved => 'Mostrar en carpeta';

  @override
  String get revealSavedFinder => 'Mostrar en el Finder';

  @override
  String get saved => 'Guardado en tu carpeta de recepción.';

  @override
  String get saveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String limited(String device) {
    return '$device solo comparte las fotos que elegiste.';
  }

  @override
  String get allowMore => 'Permitir más fotos';

  @override
  String loading(String device) {
    return 'Cargando fotos de $device…';
  }

  @override
  String offline(String device) {
    return '$device no tiene conexión. Sus fotos aparecerán aquí cuando vuelva.';
  }

  @override
  String unsupported(String device) {
    return '$device necesita una versión más reciente de Ferret para compartir fotos.';
  }

  @override
  String failed(String device) {
    return '$device no respondió.';
  }

  @override
  String get tryAgain => 'Reintentar';

  @override
  String notAllowedTitle(String device) {
    return '$device aún no comparte sus fotos aquí';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Tus fotos se quedan en el teléfono hasta que lo permitas. En $device, abre $_temp0 en Ferret y activa el interruptor de fotos en Qué puede usar.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret en $device aún no puede ver fotos';
  }

  @override
  String noPermissionBody(String device) {
    return 'El teléfono no ha dado a Ferret acceso a las fotos. Permítelo en $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Preguntar en $device';
  }

  @override
  String get askShort => 'Pedir acceso';

  @override
  String askedOnDevice(String device) {
    return 'Hay un aviso esperando en $device.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Abre Ferret en $device para ver fotos';
  }

  @override
  String unavailableBody(String device) {
    return '$device comparte fotos solo mientras Ferret está abierto en él.';
  }

  @override
  String empty(String device) {
    return 'Aún no hay fotos en $device.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return 'Las fotos de $device están ocultas ahora mismo en $_temp0.';
  }

  @override
  String kindPhoto(String date) {
    return 'Foto, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Captura de pantalla, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Vídeo, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardando $count fotos de $device',
      one: 'Guardando una foto de $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se guardaron $count fotos de $device',
      one: 'Se guardó una foto de $device',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Captura de pantalla de $device';
  }

  @override
  String activityFailed(String device) {
    return 'No se pudieron guardar las fotos de $device';
  }

  @override
  String get activityInFolder => 'En tu carpeta de recepción';

  @override
  String failOffline(String device) {
    return '$device se quedó sin conexión.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este equipo',
      },
    );
    return '$device no comparte fotos con $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret en $device no puede leer las fotos.';
  }

  @override
  String failMissing(String device) {
    return 'Esas fotos ya no están en $device.';
  }

  @override
  String get failOther => 'La transferencia se detuvo. Inténtalo de nuevo.';

  @override
  String permissionLabel(String device) {
    return 'Permitir que $device vea tus fotos';
  }

  @override
  String permissionDetail(String device) {
    return 'Fotos y capturas recientes, mientras Ferret esté abierto. $device puede ver y guardar, nunca eliminar.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret solo ve las fotos que elegiste. Cámbialo en Ajustes, Fotos.';

  @override
  String get permissionDetailDenied =>
      'El acceso a las fotos está desactivado para Ferret. Actívalo en Ajustes, Fotos.';

  @override
  String noticeAskTitle(String device) {
    return '$device quiere ver tus fotos';
  }

  @override
  String get noticeAskBody => 'Toca para elegir lo que puede ver.';

  @override
  String get settingsFull => 'Ferret puede ver todas tus fotos.';

  @override
  String get settingsLimited => 'Ferret solo ve las fotos que elegiste.';

  @override
  String get settingsDenied =>
      'El acceso a las fotos está desactivado para Ferret.';

  @override
  String get settingsNotAsked =>
      'Ferret pide acceso a las fotos cuando compartes fotos con un equipo.';

  @override
  String get settingsUnavailable => 'No se pueden leer las fotos ahora mismo.';

  @override
  String get allowPhotos => 'Permitir fotos';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get settingsPerDevice =>
      'Elige qué equipos ven tus fotos en la página de cada equipo, en Qué puede usar. Nunca se elimina nada desde aquí.';

  @override
  String settingsSharing(String devices) {
    return 'Compartido con: $devices';
  }

  @override
  String get settingsSharingNone => 'No se comparte con ningún equipo.';

  @override
  String get dragHint =>
      'Arrastra una foto a cualquier app para soltarla allí.';
}
