// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class HandoffLocalizationsPt extends HandoffLocalizations {
  HandoffLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Continuar';

  @override
  String get cardTitle => 'Continuar';

  @override
  String continueFrom(String title, String device) {
    return 'Continuar “$title” de $device';
  }

  @override
  String get open => 'Abrir';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get openFailed =>
      'Este dispositivo não consegue abrir isso. Pode precisar de um app que não está instalado aqui.';

  @override
  String get openDeferred => 'Abra o Ferret para continuar.';

  @override
  String get actionSendLink => 'Enviar um link…';

  @override
  String get actionSendCurrentPage => 'Enviar página atual';

  @override
  String sendLinkTitle(String device) {
    return 'Enviar para $device';
  }

  @override
  String get sendLinkLabel => 'Link ou texto';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Enviar';

  @override
  String get sendEmpty => 'Nada para enviar. Cole um link ou algum texto.';

  @override
  String sendOpened(String device) {
    return 'Aberto em $device';
  }

  @override
  String sendSuggested(String device) {
    return 'Em $device: toque na notificação para abrir.';
  }

  @override
  String sendFailed(String device) {
    return '$device não conseguiu abrir. Pode precisar de um app que não está instalado lá.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Não foi possível alcançar $device. Verifique se está ligado e na mesma rede Wi-Fi.';
  }

  @override
  String get currentPageNone =>
      'Nenhuma página de navegador encontrada. Abra uma página no Safari ou em um navegador Chromium e tente novamente.';

  @override
  String get currentPageDenied =>
      'O macOS impediu o Ferret de ler seu navegador. Permita em Ajustes do Sistema, Privacidade e Segurança, Automação.';

  @override
  String get currentPageFailed =>
      'Não foi possível ler a página do navegador. Tente novamente ou envie o link com “Enviar um link…”.';

  @override
  String get settingsPassive => 'Sugerir o que estou fazendo';

  @override
  String get settingsPassiveBody =>
      'Seus outros dispositivos oferecem, discretamente, continuar a página em que você está. As sugestões somem após 5 minutos.';

  @override
  String get settingsOpenAutomatically => 'Abrir links enviados na hora';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Desativado, o que for enviado para cá espera em uma notificação até você abrir.';

  @override
  String get settingsBrowserTab => 'Ler a página atual do navegador';

  @override
  String get settingsBrowserTabBody =>
      'Adiciona “Enviar página atual” e sugere a página que você deixa. O macOS pergunta uma vez por navegador.';

  @override
  String get settingsAssistantTitle => 'Continuar de qualquer app';

  @override
  String get settingsAssistantBody =>
      'Defina o Ferret como seu assistente digital e, em qualquer tela, mantenha o botão Início pressionado (ou deslize para cima a partir de um canto inferior) para enviá-la a outro dispositivo. Ative “Usar texto da tela” na mesma página de configurações.';

  @override
  String get settingsAssistantOn => 'O Ferret é seu assistente';

  @override
  String get settingsAssistantOff => 'O Ferret ainda não é seu assistente';

  @override
  String get settingsAssistantOpen => 'Configurações do assistente';

  @override
  String get settingsShareHint =>
      'Você também pode compartilhar qualquer link com “Enviar com o Ferret” e escolher “Abrir em…”.';

  @override
  String get summaryPassive => 'Oferece a página em que você está';

  @override
  String get summarySendsOnly => 'Só o que você envia';

  @override
  String get summaryBrowserOff => 'Desativado';

  @override
  String get summaryNoBrowser => 'Nenhum navegador ainda';

  @override
  String healthUnsupported(String name) {
    return 'Precisa de uma atualização do Ferret em $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Links de $name abrem na hora';
  }

  @override
  String healthWaits(String name) {
    return 'Links de $name esperam em uma notificação';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name não recebeu o último link que você enviou';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'Em $name: abra o Ferret e envie o link novamente.';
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
    return 'Enviado para $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Não foi possível enviar para $device';
  }

  @override
  String get noticeNotSentBody =>
      'Verifique se está ligado e na mesma rede Wi-Fi e compartilhe novamente.';

  @override
  String get noticeNothingToSend =>
      'Não havia nada para continuar no que você compartilhou.';

  @override
  String get pickDeviceTitle => 'Continuar em';

  @override
  String get pickDeviceEmpty =>
      'Nenhum dispositivo conectado agora. Abra o Ferret no seu outro dispositivo, na mesma rede Wi-Fi.';

  @override
  String get back => 'Voltar';

  @override
  String browserPairTitle(String browser) {
    return 'Permitir que $browser use o Ferret?';
  }

  @override
  String browserPairBody(String code) {
    return 'Verifique se o seu navegador mostra $code. Assim ele poderá enviar abas para seus dispositivos e abrir as páginas que eles enviarem para cá.';
  }

  @override
  String get browserPairAllow => 'Permitir';

  @override
  String get browserPairDeny => 'Não permitir';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Código $code. Abra o Ferret para permitir.';
  }

  @override
  String get settingsBrowserBridge => 'Extensão de navegador';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Deixa a extensão do Ferret no Chrome, Edge, Brave ou Firefox enviar abas e abrir páginas dos seus dispositivos. Ela só escuta $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Para adicionar outro navegador, pareie pela página de configurações da extensão.';

  @override
  String get browserBridgeFailed =>
      'O Ferret não conseguiu iniciar a conexão com o navegador. Outra cópia do Ferret pode estar aberta: feche-a e tente novamente.';

  @override
  String get browserBridgeRetry => 'Tentar novamente';

  @override
  String get browserClientsEmpty =>
      'Nenhum navegador ainda. Instale a extensão, abra as configurações dela e escolha “Parear com o Ferret”.';

  @override
  String get browserClientConnected => 'Conectado';

  @override
  String get browserClientOffline => 'Sem conexão';

  @override
  String get browserClientRemove => 'Remover';

  @override
  String continueUntitledFrom(String device) {
    return 'Continuar de $device';
  }

  @override
  String get settingsHistory => 'Histórico';

  @override
  String get settingsHistoryBody =>
      'O que você continuou entre dispositivos, mantido neste dispositivo por no máximo 30 dias.';

  @override
  String get settingsHistoryClear => 'Limpar';

  @override
  String healthLastOpenFailed(String name) {
    return '$name não conseguiu abrir o último link que você enviou';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Ele espera em Atividade em $name, com Copiar e Abrir.';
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
    return 'Não foi possível abrir o que $device enviou';
  }

  @override
  String activitySent(String device) {
    return 'Enviado para $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device não conseguiu abrir';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Não foi possível abrir “$title”';
  }
}
