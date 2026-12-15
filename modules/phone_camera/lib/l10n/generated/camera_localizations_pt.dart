// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class CameraLocalizationsPt extends CameraLocalizations {
  CameraLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Câmera';

  @override
  String get takePhoto => 'Tirar uma foto';

  @override
  String get scanDocument => 'Digitalizar um documento';

  @override
  String askPhotoTitle(String device) {
    return '$device quer uma foto';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device quer a digitalização de um documento';
  }

  @override
  String get askBody => 'Nada é capturado até você pressionar o obturador.';

  @override
  String get askCapturing => 'A câmera está aberta.';

  @override
  String get askTakePhoto => 'Tirar foto';

  @override
  String get askScan => 'Digitalizar';

  @override
  String get askNotNow => 'Agora não';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'Toque para responder $_temp0.';
  }

  @override
  String activityWaiting(String device) {
    return 'Aguardando uma foto de $device';
  }

  @override
  String activityWaitingScan(String device) {
    return 'Aguardando uma digitalização de $device';
  }

  @override
  String activityWaitingDetail(String device) {
    return 'Tire em $device.';
  }

  @override
  String activityReceiving(String device) {
    return 'Recebendo a imagem de $device';
  }

  @override
  String activityPhoto(String device) {
    return 'Foto de $device';
  }

  @override
  String activityScan(String device) {
    return 'Digitalização de $device';
  }

  @override
  String get activityOnClipboard => 'Na sua área de transferência';

  @override
  String get activityInFolder => 'Na sua pasta de recebidos';

  @override
  String get copy => 'Copiar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String endDeclined(String device) {
    return '$device disse agora não';
  }

  @override
  String endCancelled(String device) {
    return 'Nenhuma foto tirada em $device';
  }

  @override
  String endUnsupported(String device) {
    return '$device não consegue fazer isso';
  }

  @override
  String get endUnsupportedDetail =>
      'Não tem câmera que o Ferret possa abrir, ou não tem digitalizador de documentos.';

  @override
  String endNoPermission(String device) {
    return 'Sem acesso à câmera em $device';
  }

  @override
  String get endNoPermissionDetail =>
      'Permita a câmera para o Ferret nos ajustes do celular.';

  @override
  String endBusy(String device) {
    return 'A câmera de $device já está aberta';
  }

  @override
  String endOffline(String device) {
    return '$device não está conectado';
  }

  @override
  String endFailed(String device) {
    return 'A imagem de $device não chegou';
  }

  @override
  String endExpired(String device) {
    return 'Ninguém tirou a foto em $device';
  }
}
