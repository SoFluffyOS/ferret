// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class ActionsLocalizationsPt extends ActionsLocalizations {
  ActionsLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Ações do computador';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get allowOnce => 'Permitir uma vez';

  @override
  String get allowAlways => 'Sempre permitir';

  @override
  String get dontAllow => 'Não permitir';

  @override
  String get actionLock => 'Bloquear';

  @override
  String get actionSleep => 'Repouso';

  @override
  String get actionRestart => 'Reiniciar';

  @override
  String get actionShutDown => 'Desligar';

  @override
  String get actionMute => 'Silenciar ou reativar o som';

  @override
  String get actionVolumeUp => 'Aumentar volume';

  @override
  String get actionVolumeDown => 'Diminuir volume';

  @override
  String get actionVolume => 'Volume';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Permitir que $device coloque $_temp0 em repouso?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Permitir que $device reinicie $_temp0?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Permitir que $device desligue $_temp0?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Permitir que $device altere o volume $_temp0?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Permitir que $device execute “$name” $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Com Sempre permitir, da próxima vez $device faz isso sem perguntar. Você pode desfazer isso na página dele.';
  }

  @override
  String get consentCountsDown =>
      'Você tem 10 segundos para cancelar antes que aconteça.';

  @override
  String get consentCommandLabel => 'Ele executa exatamente isto:';

  @override
  String consentCommandNotice(String command) {
    return 'Executa: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Reiniciando $_temp0 em $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Desligando $_temp0 em $_temp1';
  }

  @override
  String countdownBody(String device) {
    return '$device pediu isso. Salve seu trabalho ou cancele.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device está reiniciando $_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device está desligando $_temp0';
  }

  @override
  String get countdownNoticeBody =>
      'Acontece em 10 segundos. Cancele para impedir.';

  @override
  String recordTitle(String action, String device) {
    return '$action, pedido por $device';
  }

  @override
  String get recordDone => 'Concluído';

  @override
  String get recordDenied => 'Você disse não.';

  @override
  String get recordNotAnswered => 'Ninguém respondeu aqui.';

  @override
  String get recordCancelled => 'Cancelado aqui.';

  @override
  String get recordFailed => 'Não funcionou.';

  @override
  String recordExitCode(int code) {
    return 'Terminou com o código $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Interrompido: demorou mais de $seconds segundos.';
  }

  @override
  String get recordNotStarted =>
      'Não foi possível iniciar. Verifique o comando em Configurações.';

  @override
  String get groupTitle => 'Energia e som';

  @override
  String groupHint(String device) {
    return 'Na primeira vez, $device pergunta na própria tela.';
  }

  @override
  String get groupYourActions => 'Suas ações';

  @override
  String get restartEllipsis => 'Reiniciar…';

  @override
  String get shutDownEllipsis => 'Desligar…';

  @override
  String confirmRestartTitle(String device) {
    return 'Reiniciar $device?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Primeiro ele faz uma contagem de 10 segundos, e qualquer pessoa em $device pode cancelar. O Ferret reconecta quando ele voltar.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'Desligar $device?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Primeiro ele faz uma contagem de 10 segundos, e qualquer pessoa em $device pode cancelar. Depois de desligado, o Ferret não consegue acessá-lo até alguém ligá-lo.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Perguntando a $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Se ele perguntar, responda em $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device faz uma contagem de 10 segundos primeiro.';
  }

  @override
  String outSleep(String device) {
    return '$device está entrando em repouso';
  }

  @override
  String outRestart(String device) {
    return '$device está reiniciando';
  }

  @override
  String outShutDown(String device) {
    return '$device está desligando';
  }

  @override
  String outCustom(String device, String name) {
    return '$device executou “$name”';
  }

  @override
  String outDenied(String device) {
    return '$device disse não';
  }

  @override
  String outNotAnswered(String device) {
    return 'Ninguém respondeu em $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'A pergunta fica na tela por um minuto. Tente novamente quando houver alguém por lá.';

  @override
  String outBusy(String device) {
    return '$device está ocupado com outro pedido';
  }

  @override
  String outTurnedOff(String device) {
    return 'As ações estão desativadas em $device';
  }

  @override
  String get outTurnedOffDetail => 'Ative lá: Configurações → Controle.';

  @override
  String outUnknown(String device) {
    return '$device não tem mais essa ação';
  }

  @override
  String outFailed(String device) {
    return 'Não funcionou em $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '“$name” terminou lá com o código $code.';
  }

  @override
  String outCancelled(String device) {
    return 'Cancelado em $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '“$name” demorou demais em $device';
  }

  @override
  String get outTimedOutDetail => 'Foi interrompido lá.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Permitir que seus dispositivos executem ações $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Repouso, reiniciar, desligar, volume e suas próprias ações. Cada dispositivo pergunta aqui na primeira vez.';

  @override
  String get settingsPerDevice =>
      'O que um dispositivo pode fazer sem perguntar fica na página dele.';

  @override
  String get yourActionsTitle => 'Suas ações';

  @override
  String get yourActionsEmpty =>
      'Um comando, script ou atalho seu, com um nome. Seus dispositivos só veem o nome.';

  @override
  String get addAction => 'Adicionar ação';

  @override
  String get editAction => 'Editar';

  @override
  String get editNewTitle => 'Nova ação';

  @override
  String get editTitle => 'Editar ação';

  @override
  String get editName => 'Nome';

  @override
  String get editNameHint => 'Boa noite';

  @override
  String get editCommand => 'Comando, script ou atalho';

  @override
  String editCommandHelp(int seconds) {
    return 'Ele é executado como você, sem shell: sem pipes, sem &&. Coloque isso em um script e informe o caminho dele. É interrompido após $seconds segundos.';
  }

  @override
  String get editCommandChanged =>
      'Um novo comando pergunta a todos os dispositivos de novo.';

  @override
  String get save => 'Salvar';

  @override
  String get remove => 'Remover';

  @override
  String get historyTitle => 'Ações executadas aqui';

  @override
  String get historyEmpty => 'Nada foi executado ainda.';

  @override
  String get clearHistory => 'Limpar histórico';

  @override
  String get summaryOff => 'Desativado';

  @override
  String get summaryOn => 'Pergunta antes';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suas',
      one: '1 sua',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Bloquear $_temp0 com um toque';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Colocar $_temp0 em repouso sem perguntar';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Reiniciar $_temp0 sem perguntar';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Desligar $_temp0 sem perguntar';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Alterar o volume $_temp0 sem perguntar';
  }

  @override
  String permissionCustom(String name) {
    return 'Executar “$name” sem perguntar';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ações',
      one: '1 ação',
    );
    return '$_temp0. $device pergunta na primeira vez.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'As ações estão desativadas em $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'Em $device, abra Configurações → Controle e ative Ações do computador.';
  }

  @override
  String get healthHostAsks => 'Pergunta a você aqui na primeira vez';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'As ações estão desativadas $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Ative Ações do computador em Configurações → Controle.';

  @override
  String get leaveTitle => 'Bloquear quando o celular se afastar';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Bloquear $_temp0 quando $device se afastar';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Quando $device sai do Wi-Fi e fica fora por $_temp0.';
  }

  @override
  String get leaveAfter => 'Bloquear após';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Ele espera até ninguém tocar no teclado ou no mouse por um minuto e então dá 10 segundos para você cancelar. Nunca desbloqueia. Pausar o Ferret no celular não conta como se afastar.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Pareie um celular Android para bloquear $_temp0 quando ele se afastar. No iPhone não dá: o iOS interrompe o Ferret em segundo plano, então ele pareceria ausente o tempo todo.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Bloqueando $_temp0 em $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device se afastou. Cancele se você ainda estiver aqui.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Bloqueando $_temp0: $device se afastou';
  }

  @override
  String get leaveNoticeBody => 'Cancele para manter desbloqueado.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Bloqueio $_temp0: $device se afastou';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Ausente por $_temp0, sem ninguém no teclado';
  }

  @override
  String leaveCancelled(String device) {
    return 'Continuou desbloqueado depois que $device se afastou';
  }

  @override
  String get leaveCancelledDetail => 'Você cancelou o bloqueio';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Não foi possível bloquear $_temp0 depois que $device se afastou';
  }

  @override
  String get leaveFailedDetail => 'O sistema recusou. Bloqueie manualmente.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Após $_temp0 longe, quando ninguém está no teclado';
  }
}
