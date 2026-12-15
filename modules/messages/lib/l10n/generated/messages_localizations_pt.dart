// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class MessagesLocalizationsPt extends MessagesLocalizations {
  MessagesLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Mensagens';

  @override
  String cardTitle(String phone) {
    return 'Mensagens · $phone';
  }

  @override
  String get back => 'Voltar';

  @override
  String get explainer => 'Leia e responda suas mensagens pelo computador.';

  @override
  String get explainerDetail =>
      'O Ferret lê as mensagens deste celular e as mostra só nos seus próprios computadores. Nada sai da sua rede. Os contatos dão nomes e fotos às conversas.';

  @override
  String get rcsNote =>
      'Conversas do Google Mensagens (RCS, aquelas com os pontinhos de digitação) não podem ser lidas por outros apps. Elas ainda chegam ao computador como notificações, e você pode responder por lá.';

  @override
  String get turnOn => 'Ativar';

  @override
  String get turnOff => 'Desativar';

  @override
  String get noTelephony =>
      'Este dispositivo não envia nem recebe mensagens, então não há nada para compartilhar.';

  @override
  String get accessOff => 'O acesso a SMS está desativado';

  @override
  String get accessStillOff =>
      'Continua desativado. Permita SMS para o Ferret ler suas mensagens.';

  @override
  String get accessHowTo =>
      'O Ferret precisa de SMS para ler e enviar mensagens, e de Contatos para mostrar nomes.';

  @override
  String get allowAccess => 'Permitir acesso';

  @override
  String get accessBlocked =>
      'O Android não pergunta de novo. Abra as configurações do Ferret, toque em Permissões e permita SMS e Contatos.';

  @override
  String get openAppSettings => 'Abrir configurações';

  @override
  String get openSettingsFailed =>
      'Não foi possível abrir as Configurações. Abra você mesmo Configurações do Android → Apps → Ferret → Permissões.';

  @override
  String get accessOn =>
      'Seus computadores podem ler e responder suas mensagens';

  @override
  String get contactsOff =>
      'Os contatos estão desativados, então as conversas mostram números em vez de nomes.';

  @override
  String get sendOff =>
      'O envio está desativado, então as respostas do computador não saem.';

  @override
  String get offerDescription => 'Leia e responda mensagens pelo computador.';

  @override
  String get phoneCardNeedsAccess =>
      'As mensagens estão ativadas, mas o Ferret ainda não lê as mensagens deste celular.';

  @override
  String get fix => 'Corrigir';

  @override
  String get setUp => 'Configurar';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens não lidas',
      one: '1 mensagem não lida',
      zero: 'Nenhuma mensagem não lida',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Abrir';

  @override
  String get conversationsEmpty => 'Nenhuma conversa ainda.';

  @override
  String statusOffline(String name) {
    return '$name está offline. Você pode ler as mensagens salvas e responder quando ele voltar.';
  }

  @override
  String statusChecking(String name) {
    return 'Conectando a $name…';
  }

  @override
  String statusOff(String name) {
    return 'As mensagens estão desativadas em $name. Em $name: Ferret → Fazer mais → Mensagens.';
  }

  @override
  String statusNoAccess(String name) {
    return 'O Ferret em $name ainda não lê mensagens. Em $name: abra o Ferret e permita SMS.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name não respondeu. Em $name: abra o Ferret e tente novamente.';
  }

  @override
  String get healthOk => 'Mensagens e respostas';

  @override
  String healthOff(String name) {
    return 'Desativado em $name';
  }

  @override
  String get healthNoAccess => 'O Android desativou o acesso do Ferret';

  @override
  String get healthChecking => 'Verificando…';

  @override
  String healthOffHelp(String name) {
    return 'Em $name: Ferret → Fazer mais → Mensagens.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'Em $name: abra o Ferret e permita SMS.';
  }

  @override
  String get healthOffThisPhone => 'Desativado neste celular';

  @override
  String get healthOffThisPhoneHelp =>
      'Neste celular: Configurações → Para o seu computador → Mensagens.';

  @override
  String get settingsNeedsAccess => 'Precisa de acesso';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Precisa de acesso em $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name não respondeu';
  }

  @override
  String get retry => 'Tentar novamente';

  @override
  String get syncing => 'Sincronizando conversas recentes…';

  @override
  String get loadingOlder => 'Carregando mensagens mais antigas…';

  @override
  String loadFailed(String name) {
    return 'Não foi possível carregar as mensagens de $name.';
  }

  @override
  String get pickConversation => 'Escolha uma conversa';

  @override
  String get composerHint => 'Mensagem de texto';

  @override
  String get send => 'Enviar';

  @override
  String composerOffline(String name) {
    return 'Responda quando $name voltar.';
  }

  @override
  String composerGroup(String name) {
    return 'Mensagens em grupo precisam de MMS, que só o app de mensagens de $name consegue enviar. Responda em $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'O envio está desativado em $name. Em $name: abra o Ferret e permita SMS para responder daqui.';
  }

  @override
  String get sending => 'Enviando…';

  @override
  String notSentBecause(String reason) {
    return 'Não enviada. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name não está conectado.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'O Ferret não tem permissão para enviar mensagens em $name. Em $name: abra o Ferret e permita SMS.';
  }

  @override
  String get outcomeNoRecipient =>
      'Esta conversa não tem ninguém para receber.';

  @override
  String outcomeGroup(String name) {
    return 'Mensagens em grupo só podem ser enviadas de $name.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name está sem sinal.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name não confirmou a tempo. Veja a conversa em $name antes de enviar de novo.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name não conseguiu enviar. Envie de novo, ou envie por $name.';
  }

  @override
  String get retrySend => 'Enviar de novo';

  @override
  String get discard => 'Descartar';

  @override
  String get kindFailed => 'Não entregue';

  @override
  String get kindQueued => 'Aguardando envio';

  @override
  String get kindOutbox => 'Enviando…';

  @override
  String get photo => 'Foto';

  @override
  String get video => 'Vídeo';

  @override
  String get audio => 'Áudio';

  @override
  String get contactCard => 'Contato';

  @override
  String get attachment => 'Anexo';

  @override
  String attachmentFrom(String name) {
    return '$name: Anexo';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get you => 'Você';

  @override
  String imageFailed(String name) {
    return 'Não foi possível carregar a imagem de $name.';
  }

  @override
  String get rcsComputerNote =>
      'Conversas RCS não aparecem aqui. Elas chegam com as notificações do celular, onde você pode responder.';

  @override
  String get replyAction => 'Responder';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Nova mensagem em $device';
  }

  @override
  String get markReadAction => 'Marcar como lida';

  @override
  String get replyFailedTitle => 'Resposta não enviada';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novas',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Mostrar novas mensagens como notificações';

  @override
  String get notifyDetail =>
      'Com Responder, a menos que a conversa já esteja aberta aqui.';

  @override
  String get forgetHistory => 'Esquecer mensagens salvas';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'O Ferret guarda as mensagens recentes $_temp0 para que apareçam com o celular offline.';
  }

  @override
  String get forgetConfirmTitle => 'Esquecer mensagens salvas?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Isso exclui as mensagens salvas $_temp0. Seu celular mantém todas elas.';
  }

  @override
  String get forgetConfirm => 'Esquecer';

  @override
  String get cancel => 'Cancelar';

  @override
  String get searchHint => 'Buscar nomes, números e mensagens';

  @override
  String get searchNoMatch => 'Nenhuma conversa encontrada.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Busca feita em $count conversas neste computador.',
      one: 'Busca feita em 1 conversa neste computador.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Buscar mais antigas';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get codeCopied => 'Copiado';
}
