// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class ScriptingLocalizationsPt extends ScriptingLocalizations {
  ScriptingLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Scripts';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Aviso de um script em $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Deixar scripts em $device mostrarem avisos aqui';
  }

  @override
  String get permissionDetail =>
      'Para ferret-cli notify. Desativado até você ativar.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Scripts $_temp0 podem acompanhar o que o Ferret faz com ferret-cli watch e reagir com hooks: um executável com o nome de um evento, como device.connected, na pasta abaixo.';
  }

  @override
  String get hooksFolder => 'Pasta de hooks';

  @override
  String get hooksNone => 'Nenhum hook ainda.';

  @override
  String hooksActive(String events) {
    return 'Hooks em execução: $events';
  }

  @override
  String get hooksPrivacy =>
      'Os hooks nunca recebem texto copiado nem texto de notificações, e não recebem nomes enquanto as prévias daquele dispositivo estão desativadas.';

  @override
  String get copyPath => 'Copiar caminho';

  @override
  String get checkAgain => 'Verificar de novo';

  @override
  String failureTitle(String source) {
    return '$source não conseguiu fazer isso';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'O Ferret não conseguiu alcançar $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device não está conectado agora.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Nenhum dispositivo pareado se chama $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Vários dispositivos combinam com $device. Use mais do nome dele.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device ainda não aceita avisos de scripts aqui.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device não tem uma ação com esse nome.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'Nada está tocando em $device.';
  }

  @override
  String failureLockOff(String device) {
    return '$device não deixa este celular bloqueá-lo.';
  }

  @override
  String get failurePaused => 'O Ferret está pausado.';

  @override
  String failureBusy(String device) {
    return '$device está ocupado. Tente novamente em instantes.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device não consegue fazer isso.';
  }

  @override
  String get failureOther =>
      'Não funcionou. Verifique as configurações da ação.';
}
