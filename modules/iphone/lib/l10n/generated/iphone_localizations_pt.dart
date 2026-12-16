// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class IphoneLocalizationsPt extends IphoneLocalizations {
  IphoneLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Tocando em $device';
  }

  @override
  String pausedOn(String device) {
    return 'Pausado em $device';
  }

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String get next => 'Próxima';

  @override
  String get previous => 'Anterior';

  @override
  String get volumeUp => 'Aumentar volume';

  @override
  String get volumeDown => 'Diminuir volume';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return '$device não respondeu. Deixe-o perto $_temp0 e tente novamente.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth desativado';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Ative o Bluetooth $_temp0 para receber aqui as notificações e a mídia do seu iPhone.';
  }

  @override
  String get problemUnauthorizedTitle => 'O Ferret não pode usar o Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Permita o Bluetooth para o Ferret nos ajustes de privacidade $_temp0 e tente novamente.';
  }

  @override
  String get problemNoDeviceTitle => 'Escolha seu iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Pareie-o com $_temp0 e escolha-o no Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device não está compartilhando com $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Em $device: Ajustes → Bluetooth, toque em ⓘ ao lado $_temp0 e ative Compartilhar Notificações do Sistema. Não aparece lá? Pareie de novo.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Ajustes do Bluetooth';

  @override
  String get openFailed =>
      'Não foi possível abrir os ajustes do Bluetooth. Abra-os pelas configurações do sistema.';

  @override
  String get setUp => 'Configurar';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get settingsEnable => 'Conectar um iPhone';

  @override
  String get settingsEnableBody =>
      'Mostra as notificações dele e o que ele reproduz, por Bluetooth. Nada para instalar no iPhone.';

  @override
  String get worksTitle => 'O que funciona com um iPhone';

  @override
  String get worksBody =>
      'Notificações assim que chegam, com Limpar, Atender e Recusar. Reproduzir, pausar, pular e volume para o que o iPhone estiver tocando.';

  @override
  String get limitsTitle => 'Ainda não';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Ler e enviar mensagens de texto (SMS e iMessage) e atender ligações $_temp0. A Apple mantém arquivos, área de transferência e Handoff só entre os próprios dispositivos.';
  }

  @override
  String get macNoteTitle => 'Beta no Mac';

  @override
  String get macNote =>
      'Só funciona enquanto o próprio macOS está conectado ao iPhone por Bluetooth, e o macOS pode ficar com as notificações do iPhone para ele.';

  @override
  String get statusUnsupported =>
      'Este computador não tem Bluetooth LE, que a conexão com o iPhone exige.';

  @override
  String get statusNotConfigured =>
      'Esta versão do Ferret não tem permissão para usar o Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Conectando a $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Conectado a $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device está fora de alcance. O Ferret reconecta quando ele voltar.';
  }

  @override
  String statusFailed(String device) {
    return 'Não foi possível falar com $device. Tentando de novo em instantes.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Indisponível $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device está fora de alcance';
  }

  @override
  String summaryNotShared(String device) {
    return '$device não está compartilhando';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return '$device não está compartilhando as notificações. Em $device: Ajustes → Bluetooth, toque em ⓘ ao lado $_temp0 e ative Compartilhar Notificações do Sistema.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device não está compartilhando o que reproduz com $_temp0.';
  }

  @override
  String get setupTitle => 'Parear seu iPhone';

  @override
  String get setupStepUnlock =>
      'No iPhone: desbloqueie e abra Ajustes → Bluetooth. Deixe essa tela aberta.';

  @override
  String get setupStepPairWindows =>
      'Neste PC, abra as configurações do Bluetooth, escolha Adicionar dispositivo → Bluetooth e selecione o iPhone. Confirme o código nos dois.';

  @override
  String get setupStepPairMac =>
      'Deixe o iPhone com a conta ativa e perto deste Mac, com o Bluetooth ativado, para o macOS se conectar a ele.';

  @override
  String get setupStepPairLinux =>
      'Este computador agora aparece no iPhone em Outros Dispositivos. Toque nele lá e confirme o código nos dois.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Quando o iPhone perguntar, permita que ele mostre notificações $_temp0.';
  }

  @override
  String get setupStepChoose => 'Escolha o iPhone abaixo.';

  @override
  String get devicesTitle => 'Dispositivos pareados';

  @override
  String get devicesEmpty => 'Nenhum iPhone pareado encontrado ainda.';

  @override
  String get devicesRefresh => 'Procurar de novo';

  @override
  String get deviceUse => 'Usar';

  @override
  String get deviceConnected => 'Conectado';

  @override
  String get deviceUnnamed => 'Dispositivo sem nome';

  @override
  String get forget => 'Usar outro iPhone';

  @override
  String get settingsNotifications => 'Mostrar notificações';

  @override
  String get settingsNotificationsBody =>
      'Só as novas. O que já estava no iPhone continua lá.';

  @override
  String get settingsMedia => 'Controles de mídia';

  @override
  String get settingsMediaBody =>
      'Um cartão com o que o iPhone reproduz e os controles dele.';

  @override
  String get settingsHidePreviews => 'Ocultar o texto das notificações';

  @override
  String get settingsHidePreviewsBody =>
      'Mostra só de qual app é, para quando outras pessoas podem ver sua tela.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Nova notificação';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Limpar';

  @override
  String get actionAnswer => 'Atender';

  @override
  String get actionDecline => 'Recusar';

  @override
  String get actionCallBack => 'Retornar';

  @override
  String get actionAccept => 'Aceitar';

  @override
  String actionFailedTitle(String device) {
    return '$device não respondeu';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Isso não chegou a $device. Deixe-o perto $_temp0 e tente novamente.';
  }
}
