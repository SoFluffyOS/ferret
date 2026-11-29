// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class CallsLocalizationsPt extends CallsLocalizations {
  CallsLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Ligações';

  @override
  String get back => 'Voltar';

  @override
  String get unknownCaller => 'Chamador desconhecido';

  @override
  String incomingOn(String device) {
    return 'Ligação recebida em $device';
  }

  @override
  String callingOn(String device) {
    return 'Ligando de $device';
  }

  @override
  String onCallOn(String device) {
    return 'Em ligação em $device';
  }

  @override
  String onHoldOn(String device) {
    return 'Em espera em $device';
  }

  @override
  String get answer => 'Atender';

  @override
  String get decline => 'Recusar';

  @override
  String get hangUp => 'Desligar';

  @override
  String activityRinging(String caller, String device) {
    return '$caller está ligando para $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'Em ligação com $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Ligando para $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'Em espera com $caller';
  }

  @override
  String get silence => 'Silenciar';

  @override
  String get silenced => 'Toque silenciado';

  @override
  String audioStays(String device) {
    return 'Por enquanto, o áudio continua em $device. Fale em $device ou no fone dele.';
  }

  @override
  String get outcomeNoCall => 'Essa ligação já terminou.';

  @override
  String outcomeDisabled(String device) {
    return 'As ligações estão desativadas em $device. Em $device: Ferret → Fazer mais → Ligações.';
  }

  @override
  String outcomePermission(String device) {
    return '$device ainda não permitiu isso. Em $device: Ferret → Configurações → Para o seu computador e permita em Ligações.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'A versão do Android de $device não consegue fazer isso.';
  }

  @override
  String get outcomeInvalidNumber => 'Isso não parece um número de telefone.';

  @override
  String outcomeFailed(String device) {
    return '$device não conseguiu fazer isso. Tente em $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device não respondeu. Verifique se está conectado.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Ligação recebida · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Ligação em $device';
  }

  @override
  String get noticeMissedTitle => 'Ligação perdida';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Ligar…';

  @override
  String dialerTitle(String device) {
    return 'Ligar de $device';
  }

  @override
  String get numberLabel => 'Número de telefone';

  @override
  String get numberHint => 'Digite o número para ligar';

  @override
  String get call => 'Ligar';

  @override
  String callStarted(String device) {
    return '$device está ligando. Por enquanto, o áudio continua em $device.';
  }

  @override
  String get dialSection => 'Nova ligação';

  @override
  String get recentCalls => 'Ligações recentes';

  @override
  String get recentEmpty => 'Nenhuma ligação recente.';

  @override
  String get recentLoading => 'Carregando ligações recentes…';

  @override
  String logUnreachable(String device) {
    return '$device não respondeu. Verifique se está conectado.';
  }

  @override
  String logPermission(String device) {
    return '$device não deixa o Ferret ler as ligações recentes. Em $device: Ferret → Configurações → Para o seu computador e permita Registros de chamadas em Ligações.';
  }

  @override
  String logDisabled(String device) {
    return 'As ligações estão desativadas em $device. Em $device: Ferret → Fazer mais → Ligações.';
  }

  @override
  String get retry => 'Tentar novamente';

  @override
  String get typeIncoming => 'Recebida';

  @override
  String get typeOutgoing => 'Feita';

  @override
  String get typeMissed => 'Perdida';

  @override
  String get typeRejected => 'Recusada';

  @override
  String get privateNumber => 'Número privado';

  @override
  String get explainer => 'Veja quem está ligando e atenda pelo computador.';

  @override
  String get explainerDetail =>
      'O Android vai pedir acesso a Telefone, Registros de chamadas e Contatos. As ligações só vão para os seus próprios dispositivos pareados. Por enquanto, o áudio continua neste celular.';

  @override
  String get turnOn => 'Ativar';

  @override
  String get turnOff => 'Desativar';

  @override
  String get setUp => 'Configurar';

  @override
  String get fix => 'Corrigir';

  @override
  String get phoneHomePaused =>
      'As ligações estão ativadas, mas o Ferret ainda não vê as ligações deste celular.';

  @override
  String get permissionOff => 'O Ferret ainda não vê as ligações';

  @override
  String get permissionStillOff =>
      'Continua desativado. O Android não pergunta de novo, então permita nas configurações do app.';

  @override
  String get permissionHowTo =>
      'Permita Telefone para o Ferret avisar seu computador quando entrar uma ligação.';

  @override
  String get permissionHowToSettings =>
      'Nas configurações do app, abra Permissões, depois Telefone e toque em Permitir. Faça o mesmo para Registros de chamadas e Contatos.';

  @override
  String get allow => 'Permitir acesso';

  @override
  String get allowRest => 'Permitir o restante';

  @override
  String get openSettings => 'Abrir configurações do app';

  @override
  String get openSettingsFailed =>
      'Não foi possível abrir as Configurações. Abra as Configurações do Android, depois Apps, Ferret e Permissões.';

  @override
  String get ready => 'Seus computadores veem as ligações deste celular';

  @override
  String get capNumbers => 'Quem está ligando e ligações recentes';

  @override
  String get capContacts => 'Nomes e fotos';

  @override
  String get capAnswer => 'Atender, recusar e desligar';

  @override
  String get capDial => 'Fazer ligações pelo computador';

  @override
  String get audioOnPhone =>
      'Por enquanto, o áudio da ligação continua neste celular.';

  @override
  String get showIncoming => 'Mostrar ligações recebidas';

  @override
  String get showIncomingDetail =>
      'Uma notificação com Atender e Recusar quando seu celular tocar.';

  @override
  String get settingsAudio =>
      'Por enquanto, o áudio da ligação continua no celular. O Ferret atende a ligação; você fala no celular ou no fone.';

  @override
  String healthNoAnswer(String device) {
    return '$device não respondeu';
  }

  @override
  String healthOff(String device) {
    return 'Desativado em $device';
  }

  @override
  String get healthNeedsPermission => 'O Android desativou o acesso do Ferret';

  @override
  String healthLimited(String device) {
    return 'Mostra ligações. Atenda em $device';
  }

  @override
  String get healthOk => 'Atender e recusar';

  @override
  String get healthChecking => 'Verificando…';

  @override
  String healthOffHelp(String device) {
    return 'Em $device: Ferret → Fazer mais → Ligações.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Em $device: abra o Ferret e toque em Corrigir.';
  }

  @override
  String get healthLocalOffHelp =>
      'Neste celular: Configurações → Para o seu computador → Ligações.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'Em $device: abra o Ferret. A próxima ligação aparece lá.';
  }

  @override
  String get settingsNeedsAccess => 'Precisa de acesso';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Precisa de acesso em $device';
  }

  @override
  String get healthLocalOff => 'Desativado neste celular';

  @override
  String get healthLocalNeedsPermission =>
      'O Android desativou o acesso do Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'A última ligação não chegou a $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device vê as ligações deste celular';
  }

  @override
  String get callBack => 'Retornar';
}
