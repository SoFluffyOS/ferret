// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class CameraLocalizationsEs extends CameraLocalizations {
  CameraLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Cámara';

  @override
  String get takePhoto => 'Hacer una foto';

  @override
  String get scanDocument => 'Escanear un documento';

  @override
  String askPhotoTitle(String device) {
    return '$device quiere una foto';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device quiere un documento escaneado';
  }

  @override
  String get askBody => 'No se hace nada hasta que pulses el disparador.';

  @override
  String get askCapturing => 'La cámara está abierta.';

  @override
  String get askTakePhoto => 'Hacer foto';

  @override
  String get askScan => 'Escanear';

  @override
  String get askNotNow => 'Ahora no';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Toca para responder en $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'Esperando una foto de $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Esperando un escaneo de $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Hazla en $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Recibiendo la imagen de $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Foto de $device';
  }

  @override
  String activityScan(String device) {
    return 'Escaneo de $device';
  }

  @override
  String get activityOnClipboard => 'En tu portapapeles';

  @override
  String get activityInFolder => 'En tu carpeta de recepción';

  @override
  String get copy => 'Copiar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String endDeclined(String device) {
    return '$device dijo que ahora no';
  }

  @override
  String endCancelled(String device) {
    return 'No se hizo ninguna foto en $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device no puede hacer eso';
  }

  @override
  String get endUnsupportedDetail =>
      'No tiene una cámara que Ferret pueda abrir, o no tiene escáner de documentos.';

  @override
  String endNoPermission(String device) {
    return 'Sin acceso a la cámara en $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Permite la cámara para Ferret en los ajustes del teléfono.';

  @override
  String endBusy(String device) {
    return 'La cámara de $device ya está abierta';
  }

  @override
  String endOffline(String device) {
    return '$device no está conectado';
  }

  @override
  String endFailed(String device) {
    return 'La imagen de $device no llegó';
  }

  @override
  String endExpired(String device) {
    return 'Nadie hizo la foto en $device';
  }
}
