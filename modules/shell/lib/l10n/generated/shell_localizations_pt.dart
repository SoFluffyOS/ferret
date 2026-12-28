// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class ShellLocalizationsPt extends ShellLocalizations {
  ShellLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Seus dispositivos';

  @override
  String get homeNearby => 'Por perto';

  @override
  String get homePairDevice => 'Adicionar dispositivo';

  @override
  String get deviceConnected => 'Conectado';

  @override
  String get deviceOffline => 'Sem conexão';

  @override
  String get deviceReconnecting => 'Reconectando…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Conectado · conexão fraca';

  @override
  String get deviceNeedsAttention => 'Conectado, precisa de atenção';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Desativado';

  @override
  String get spokenWarning => 'Precisa de atenção';

  @override
  String get spokenProblem => 'Problema';

  @override
  String get spokenChecking => 'Verificando';

  @override
  String get deviceConnectsWhenOpen =>
      'Conecta quando o Ferret está aberto nele';

  @override
  String get pairTitle => 'Adicionar dispositivo';

  @override
  String get pairShowCode => 'Parear com um QR code';

  @override
  String get pairShowCodeShort => 'Usar QR code';

  @override
  String get pairEnterCode => 'Outras formas';

  @override
  String get pairIphoneBody =>
      'Seu computador aparece em Por perto enquanto o Ferret está aberto nos dois. Não está lá? No computador, abra o Ferret, clique em + e depois em Parear com um QR code. Leia o código aqui ou com o app Câmera.';

  @override
  String get pairShowCodeBody =>
      'No celular, abra o Ferret e toque em + e depois em Parear com um QR code.';

  @override
  String get pairCopyLink => 'Copiar link';

  @override
  String get pairLinkCopied => 'Copiado';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Expira em $_temp0';
  }

  @override
  String get pairNewCode => 'Novo código';

  @override
  String get pairLinkLabel => 'Colar um link';

  @override
  String get pairLinkHint => 'Cole um link ferret://pair';

  @override
  String get pairLinkInvalid => 'Esse não é um link de pareamento do Ferret.';

  @override
  String get pairAddressLabel => 'Endereço do outro dispositivo';

  @override
  String get pairAddressHint => 'ex.: 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Veja se o outro dispositivo mostra este código e toque em Parear lá.';

  @override
  String get pairWaiting => 'Aguardando o outro dispositivo…';

  @override
  String pairSuccess(String device) {
    return 'Pareado com $device';
  }

  @override
  String get pairFailedUnreachable =>
      'Não foi possível alcançar esse dispositivo. Conecte os dois à mesma rede Wi-Fi e tente novamente.';

  @override
  String get pairFailedUnreachableIphone =>
      'Não foi possível alcançar esse computador. Veja se os dois estão na mesma rede Wi-Fi e se o Ferret pode usar a rede local em Ajustes.';

  @override
  String get pairFailedRejected => 'O outro dispositivo disse agora não.';

  @override
  String get pairFailedExpired =>
      'Esse código expirou. Clique em Novo código no computador e leia de novo.';

  @override
  String get pairFailedBadProof =>
      'Os códigos não coincidiram, então nada foi pareado. Tente de novo, perto do outro dispositivo.';

  @override
  String get pairFailedWrongDevice =>
      'Outro dispositivo respondeu. O pareamento foi interrompido para sua segurança.';

  @override
  String get pairFailedTimedOut => 'O outro dispositivo não respondeu.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name tem uma versão mais nova do Ferret. Atualize o Ferret aqui e leia o código de novo.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name precisa de uma versão mais nova do Ferret. Atualize lá e mostre o código de novo.';
  }

  @override
  String get pairFailedProtocol =>
      'O pareamento foi interrompido antes de terminar. Tente novamente.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Código: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Parear com $device?';
  }

  @override
  String promptBody(String device) {
    return 'Só pareie se $device mostrar o mesmo código.';
  }

  @override
  String get promptAccept => 'Parear';

  @override
  String get promptReject => 'Agora não';

  @override
  String deviceIdLine(String id) {
    return 'ID do dispositivo $id';
  }

  @override
  String get deviceActions => 'Ações';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsThisDevice => 'Este dispositivo';

  @override
  String get settingsPrivacy => 'Privacidade';

  @override
  String get settingsPrivacyBody =>
      'O que você compartilha vai só para os dispositivos que você pareou, direto pela sua rede e com criptografia de ponta a ponta. Sem conta, sem nuvem, sem telemetria.';

  @override
  String get settingsQuit => 'Encerrar o Ferret';

  @override
  String get settingsClose => 'Fechar o Ferret';

  @override
  String get settingsCloseTip =>
      'Fecha esta tela. O Ferret continua em segundo plano, e seus dispositivos continuam conectados.';

  @override
  String get back => 'Voltar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get menuOpen => 'Abrir o Ferret';

  @override
  String get menuOpenWindow => 'Abrir janela do Ferret';

  @override
  String get homeOpenWindow => 'Abrir janela do Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Sempre mostrar no Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Desativado, o Ferret fica no Dock só enquanto a janela está aberta.';

  @override
  String get menuPair => 'Adicionar dispositivo…';

  @override
  String get menuSettings => 'Configurações…';

  @override
  String get menuQuit => 'Encerrar o Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Conectado a $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos conectados',
      one: '1 dispositivo conectado',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Nenhum dispositivo conectado';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Enviando para $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Recebendo de $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Enviando';

  @override
  String get menubarTipReceiving => 'Ferret · Recebendo';

  @override
  String get menubarTipDone => 'Ferret · Concluído';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device quer parear';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device quer enviar algo para você';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos estão esperando por você',
      one: '1 pedido está esperando por você',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Pausado';

  @override
  String get welcomeTitle => 'Seus dispositivos, trabalhando juntos';

  @override
  String get welcomePrivacy => 'Sem conta. Sem nuvem. Fica na sua rede.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Visto agora mesmo';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Visto por último há $_temp0';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '1 hora',
    );
    return 'Visto por último há $_temp0';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias',
      one: '1 dia',
    );
    return 'Visto por último há $_temp0';
  }

  @override
  String get resume => 'Retomar';

  @override
  String get pause => 'Pausar';

  @override
  String get pauseOneHour => 'Pausar a sincronização por 1 hora';

  @override
  String get pauseUntilTomorrow => 'Pausar a sincronização até amanhã';

  @override
  String get pauseUntilResume => 'Pausar a sincronização até eu retomar';

  @override
  String get doctorTitle => 'Corrigir conexão';

  @override
  String doctorIntro(String device) {
    return 'Verificando por que $device não está conectado.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac está no Wi-Fi ou em um cabo',
        'windows': 'Este PC está no Wi-Fi ou em um cabo',
        'phone': 'Este celular está no Wi-Fi',
        'tablet': 'Este tablet está no Wi-Fi',
        'other': 'Este computador está no Wi-Fi ou em um cabo',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este celular',
        'tablet': 'Este tablet',
        'other': 'Este computador',
      },
    );
    return '$_temp0 não está em uma rede. Conecte-se ao Wi-Fi ou à Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este celular',
        'tablet': 'Este tablet',
        'other': 'Este computador',
      },
    );
    return '$_temp0 está usando dados móveis, e o Ferret precisa de Wi-Fi para encontrar seus dispositivos. Entre na mesma rede Wi-Fi que eles.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este celular',
        'tablet': 'Este tablet',
        'other': 'Este computador',
      },
    );
    return '$_temp0 está usando dados móveis, e o Ferret precisa de Wi-Fi para encontrar $device. Entre na mesma rede Wi-Fi ou acesse $device pela sua própria VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este celular',
        'tablet': 'Este tablet',
        'other': 'Este computador',
      },
    );
    return '$_temp0 está usando dados móveis. O Ferret vai tentar $device pela sua VPN.';
  }

  @override
  String doctorVpn(String name) {
    return 'Uma VPN está ativada ($name). Ela pode esconder dispositivos da sua rede Wi-Fi. Permita o acesso à rede local no app da VPN ou desative-a. Em um computador de trabalho, fale com o pessoal de TI.';
  }

  @override
  String doctorPort(String port) {
    return 'O Ferret está usando a porta $port porque a porta de costume estava ocupada. Tudo bem.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$device e $_temp0 estavam na mesma rede Wi-Fi da última vez';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$device foi visto por último em outra rede ($address). Coloque $device e $_temp0 na mesma rede Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Chamando $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device respondeu';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device não está respondendo.';
  }

  @override
  String get doctorAcceptedRunning => 'Conectando…';

  @override
  String get doctorAcceptedOk => 'Conectado. Está tudo certo.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$device respondeu, mas não reconhece mais $_temp0. Ele pode ter sido redefinido ou reinstalado. Pareie os dois de novo.';
  }

  @override
  String get doctorFixTryAgain => 'Tentar novamente';

  @override
  String get doctorFixConnectByAddress => 'Conectar pelo endereço';

  @override
  String get doctorFixPairAgain => 'Parear de novo';

  @override
  String get doctorFixCopy => 'Copiar detalhes para quem for ajudar';

  @override
  String get connectTitle => 'Conectar pelo endereço';

  @override
  String get connectBody =>
      'No outro dispositivo, abra o Ferret, depois Configurações e Avançado. Digite o endereço que aparece lá.';

  @override
  String get stayTitle => 'Manter conectado';

  @override
  String get stayBody =>
      'O Android encerra apps em segundo plano para economizar bateria. Estes passos mantêm o Ferret conectado. Ele usa cerca de 1% de bateria por dia.';

  @override
  String get stayNotifications =>
      'Permita a notificação do Ferret para o Android deixá-lo em execução.';

  @override
  String get stayNotificationsFix => 'Permitir';

  @override
  String get stayBattery =>
      'O Android pode encerrar o Ferret em segundo plano. Deixe-o continuar em execução.';

  @override
  String get stayBatteryFix => 'Corrigir';

  @override
  String get stayRestricted =>
      'O uso de bateria do Ferret está como Restrito, então o Android encerra o Ferret toda vez que você sai do app.';

  @override
  String get stayRestrictedSteps =>
      'Abra Uso de bateria do app e escolha Sem restrições.';

  @override
  String get stayRestrictedFix => 'Corrigir';

  @override
  String get stayStepsXiaomi =>
      'Configurações → Apps → Gerenciar apps → Ferret: ative Início automático e defina Economia de bateria como Sem restrições.';

  @override
  String get stayStepsSamsung =>
      'Configurações → Bateria → Limites de uso em segundo plano → Apps que nunca entram em suspensão: adicione o Ferret.';

  @override
  String get stayStepsOneplus =>
      'Configurações → Apps → Ferret → Uso de bateria: ative Permitir atividade em segundo plano. Depois, fixe o Ferret na tela de apps recentes.';

  @override
  String get stayStepsHuawei =>
      'Configurações → Bateria → Início de apps → Ferret: desative Gerenciar automaticamente e deixe as três opções ativadas.';

  @override
  String get stayStepsOppo =>
      'Configurações → Apps → Ferret → Uso de bateria: ative Permitir atividade em segundo plano e Permitir início automático.';

  @override
  String get stayStepsVivo =>
      'Configurações → Bateria → Gerenciamento de consumo em segundo plano → Ferret: permita. Ative também o Início automático do Ferret.';

  @override
  String stayMaker(String maker) {
    return 'Seu celular $maker também tem uma economia de bateria própria. Permita o Ferret lá.';
  }

  @override
  String get stayMakerFix => 'Abrir configurações';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: 'uma vez',
    );
    return 'O Android encerrou o Ferret $_temp0 hoje.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Abrir o Ferret quando $device reiniciar? Se não, ele só reconecta quando você o abre.';
  }

  @override
  String get stayBootYes => 'Sim';

  @override
  String get stayBootNotNow => 'Agora não';

  @override
  String get settingsBackground => 'Segundo plano';

  @override
  String get settingsKeepRunning => 'Continuar em segundo plano';

  @override
  String get settingsKeepRunningBody =>
      'Fica conectado com o Ferret fechado. Mostra uma notificação discreta.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet',
        'other': 'celular',
      },
    );
    return 'Abrir quando o $_temp0 ligar';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar $count arquivos para…',
      one: 'Enviar um arquivo para…',
      zero: 'Enviar arquivos para…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Solte para enviar';

  @override
  String get dropTilePick => 'Enviar para cá';

  @override
  String get dropTileOffline => 'Offline';

  @override
  String get dropAllDevices => 'Todos os meus dispositivos';

  @override
  String get dropNobody => 'Nenhum dispositivo para receber';

  @override
  String get dropNobodyDetail =>
      'Abra o Ferret no seu outro dispositivo primeiro.';

  @override
  String dropSendingTo(String name) {
    return 'Enviando para $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Enviado para $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Não foi possível enviar para $name';
  }

  @override
  String get dropFailedDetail =>
      'Os arquivos não foram enviados. Tente novamente em instantes.';

  @override
  String get dropAllDevicesName => 'todos os meus dispositivos';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pastas',
      one: '1 pasta',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files e $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '1 arquivo',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Enviar texto para…';

  @override
  String get dropTitleLink => 'Abrir link em…';

  @override
  String get dropKindText => 'Texto, para a área de transferência';

  @override
  String get dropKindLink => 'Link, abre lá';

  @override
  String get dropTryAgain => 'Tentar novamente';

  @override
  String get dropResume => 'Retomar';

  @override
  String get dropClose => 'Fechar';

  @override
  String get dropCancel => 'Cancelar';

  @override
  String get dropHide => 'Ocultar';

  @override
  String dropSendTo(String name) {
    return 'Enviar para $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos',
    );
    return 'Enviar para todos os $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Solte para enviar para $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name está offline';
  }

  @override
  String get scanTitle => 'Leia o código';

  @override
  String get scanBody =>
      'No computador, abra o Ferret e escolha Parear com um QR code. Depois aponte a câmera para ele.';

  @override
  String get scanButton => 'Ler o código no computador';

  @override
  String get scanButtonShort => 'Ler o código';

  @override
  String get scanNotFerret =>
      'Esse não é um código do Ferret. No computador, abra o Ferret, clique em + e depois em Parear com um QR code.';

  @override
  String get scanCameraOff =>
      'O Ferret não pode usar a câmera. Permita em Ajustes e volte aqui.';

  @override
  String get offersTitle => 'Fazer mais';

  @override
  String get offersSubtitle => 'Extras que você pode ativar. Todos opcionais.';

  @override
  String get offersNotNow => 'Agora não';

  @override
  String get offersNotNowTooltip =>
      'Agora não. Fazer mais continua em Configurações.';

  @override
  String get offersAllOn =>
      'Tudo aqui está ativado. Novos extras aparecem aqui.';

  @override
  String get onboardNameLabel => 'Nome do dispositivo';

  @override
  String get settingsRename => 'Renomear';

  @override
  String get settingsRenameTitle => 'Dar um nome a este dispositivo';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Outras contas $_temp0 também usam o Ferret. Cada uma tem os próprios dispositivos.';
  }

  @override
  String get thisDeviceOnlyMe => 'Só eu';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Só eu uso $_temp0. As prévias voltam a aparecer, a menos que você as tenha desativado para um dispositivo, e o nome deixa de incluir a conta. Se o Ferret detectar outra conta aqui, ele volta a contar como compartilhado.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Escutando na porta $port: outra conta está com $usual.';
  }

  @override
  String get privateCoverBody => 'Abra o Ferret para ver.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Oculto $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Mostrar prévias $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Notificações, mensagens, quem está ligando e textos copiados de $device aparecem nesta tela. Desativado, o Ferret só avisa que algo chegou. Elas ficam sempre ocultas com a tela bloqueada ou com outra conta em uso.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Desativado no início aqui, porque outras contas $_temp0 usam o Ferret.';
  }

  @override
  String settingsAddress(String address) {
    return 'Endereço: $address';
  }

  @override
  String get settingsAddressHint =>
      'Se outro dispositivo não encontrar este: nele, abra Adicionar dispositivo, depois Outras formas, e digite este endereço.';

  @override
  String get deviceWhyLong => 'Por que não está conectando?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Ative o ponto de acesso deste celular e entre nele pelo outro dispositivo.',
        'other': 'Tente o ponto de acesso do seu celular.',
      },
    );
    return 'Esta rede Wi-Fi parece isolar os dispositivos uns dos outros. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Corrigir conexão';

  @override
  String deviceWhatWorks(String device) {
    return 'O que funciona com $device';
  }

  @override
  String get deviceDetails => 'Detalhes';

  @override
  String deviceForget(String device) {
    return 'Esquecer $device';
  }

  @override
  String get deviceForgetShort => 'Esquecer';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Esquecer $device?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$device e $_temp0 vão esquecer um ao outro. Você pode parear os dois de novo quando quiser.';
  }

  @override
  String get doctorTryAgainPrimary => 'Tentar novamente';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return 'Tente isto:\n1. Em $device, abra o Ferret.\n2. Coloque $device e $_temp0 na mesma rede Wi-Fi.\n3. O Wi-Fi de visitantes e de escritórios costuma isolar os dispositivos. Tente o Wi-Fi de casa ou o ponto de acesso do celular.';
  }

  @override
  String get nearbyLooking => 'Procurando seu outro dispositivo…';

  @override
  String get nearbyNone => 'Nenhum dispositivo encontrado ainda.';

  @override
  String get nearbyLookAgain => 'Procurar de novo';

  @override
  String get nearbyPair => 'Parear';

  @override
  String nearbyPairWith(String name) {
    return 'Parear com $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Conectando a $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Veja se $device mostra este código.';
  }

  @override
  String get nearbyTheyMatch => 'São iguais';

  @override
  String nearbyTapThere(String device) {
    return 'Em $device, toque em Parear.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Aguardando $device…';
  }

  @override
  String get nearbyTryAgain => 'Tentar novamente';

  @override
  String nearbyNoAnswer(String device) {
    return '$device não respondeu.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device disse agora não.';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Não foi possível alcançar $device. Os dois estão na mesma rede Wi-Fi?';
  }

  @override
  String get nearbyBlockedTitle =>
      'O Ferret não pode procurar seus dispositivos';

  @override
  String get nearbyBlockedBody =>
      'O sistema precisa da sua permissão. Permita o Ferret em Privacidade e Segurança, Rede Local.';

  @override
  String get nearbyOpenSettings => 'Abrir Ajustes';

  @override
  String get pairCantSeeSteps =>
      '1. Abra o Ferret no outro dispositivo.\n2. Conecte os dois à mesma rede Wi-Fi.\n3. Ainda nada? Verificar minha rede mostra o motivo.';

  @override
  String promptAlsoOne(String first) {
    return 'Você também será conectado a $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Você também será conectado a $first e $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count',
      one: 'mais 1',
    );
    return 'Você também será conectado a $first, $second e $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Faltam $seconds segundos',
      one: 'Falta 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device quer parear';
  }

  @override
  String get promptNoticeBody => 'Abra o Ferret para comparar o código.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker quer adicionar $device aos seus dispositivos';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'phone': 'deste celular',
        'tablet': 'deste tablet',
        'other': 'deste computador',
      },
    );
    return 'Ele recebe o que $asker pode usar aqui. Agora não mantém o dispositivo fora $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Adicionar';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return 'Adicionar $device a $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Agora não';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'phone': 'deste celular',
        'tablet': 'deste tablet',
        'other': 'deste computador',
      },
    );
    return 'Manter $device fora $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'phone': 'deste celular',
        'tablet': 'deste tablet',
        'other': 'deste computador',
      },
    );
    return '$asker quer remover $device $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Ele foi removido de todos os seus dispositivos lá. Manter deixa o dispositivo pareado aqui.';

  @override
  String get groupRemove => 'Remover';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'phone': 'deste celular',
        'tablet': 'deste tablet',
        'other': 'deste computador',
      },
    );
    return 'Remover $device $_temp0';
  }

  @override
  String get groupKeep => 'Manter';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return 'Manter $device pareado com $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Abra o Ferret para responder.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mudanças nos seus dispositivos precisam de você',
      one: '1 mudança nos seus dispositivos precisa de você',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Pareado por meio de $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device também está conectado aos seus outros dispositivos.';
  }

  @override
  String get deviceForgetEverywhere => 'Remover de todos os meus dispositivos';

  @override
  String get deviceForgetEverywhereShort => 'Remover de todos';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'phone': 'neste celular',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Esquecer só $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Esquecer só aqui';

  @override
  String get settingsSharePairings =>
      'Parear uma vez para todos os meus dispositivos';

  @override
  String get settingsSharePairingsBody =>
      'Um dispositivo que você parear aqui também entra nos seus outros dispositivos. Quando um deles adicionar ou remover um dispositivo, o Ferret daqui pergunta antes.';

  @override
  String get settingsAlwaysVisible => 'Sempre visível';

  @override
  String get settingsAlwaysVisibleBody =>
      'Mostra este dispositivo em todas as redes Wi-Fi. Desativado, ele só aparece onde já encontrou seus dispositivos antes ou enquanto você adiciona um. Nas outras redes, ele só escuta, e seus dispositivos ainda o encontram.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return 'Esta rede Wi-Fi isola os dispositivos uns dos outros, então $_temp0 não consegue alcançar $device. Wi-Fi de cafés, hotéis e visitantes costuma fazer isso. Conecte os dois ao Wi-Fi de casa ou ao ponto de acesso do celular.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'O Ferret não ouviu nenhum outro dispositivo nesta rede. Se o outro dispositivo está no mesmo Wi-Fi, esta rede pode isolar os dispositivos, como o Wi-Fi de cafés, hotéis e visitantes costuma fazer. Conecte os dois ao ponto de acesso do celular ou a uma rede doméstica.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'phone': 'neste celular',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Tudo parece certo $_temp0. Em $device, abra o Ferret.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'phone': 'neste celular',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Verificando a rede $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'phone': 'neste celular',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Tudo parece certo $_temp0. Abra o Ferret no seu outro dispositivo, na mesma rede Wi-Fi.';
  }

  @override
  String get connectAction => 'Tentar este endereço';

  @override
  String get settingsGroupClipboard => 'Área de transferência';

  @override
  String get settingsGroupFiles => 'Arquivos';

  @override
  String get settingsGroupContinue => 'Continuidade e mídia';

  @override
  String get settingsGroupFromPhone => 'Do seu celular';

  @override
  String get settingsGroupToComputer => 'Para o seu computador';

  @override
  String get settingsGroupControl => 'Controle';

  @override
  String get settingsGroupOtherApps => 'Outros apps';

  @override
  String get settingsOn => 'Ativado';

  @override
  String get settingsOff => 'Desativado';

  @override
  String settingsCountOn(int on, int total) {
    return '$on de $total ativados';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names: ativado';
  }

  @override
  String get settingsNeedsAttention => 'Precisa de atenção';

  @override
  String get settingsAdvanced => 'Avançado';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Igual ao do sistema';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Os menus, o ícone da barra de menus e as notificações mudam na próxima vez que o Ferret abrir.',
        'other': 'Os menus, o ícone da bandeja e as notificações mudam na próxima vez que o Ferret abrir.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Sobre · Privacidade';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Software livre sob GPL-3.0. O protocolo também é aberto, sob MIT.';

  @override
  String get settingsSponsor => 'Apoiar o Ferret';

  @override
  String get settingsSponsorDetail =>
      'O Ferret é gratuito. Se ele economiza seu tempo, você pode apoiar o trabalho no GitHub.';

  @override
  String get settingsDeviceIdLabel => 'ID do dispositivo';

  @override
  String get settingsAddressLabel => 'Endereço';

  @override
  String get settingsCheckNetwork => 'Verificar minha rede';

  @override
  String get settingsNothingHere =>
      'Nada para configurar aqui ainda. Pareie um dispositivo primeiro.';

  @override
  String get settingsShortcutTitle => 'Abrir o Ferret de qualquer lugar';

  @override
  String get settingsClipsShortcutTitle =>
      'Copiados recentemente de qualquer lugar';

  @override
  String get settingsClipsShortcutBody =>
      'Pressione estas teclas em qualquer app para ver as últimas coisas que você copiou, em qualquer dispositivo.';

  @override
  String get settingsShortcutBody =>
      'Pressione estas teclas em qualquer app para abrir ou fechar o menu do Ferret.';

  @override
  String get settingsShortcutOff => 'Desativado';

  @override
  String get settingsShortcutChange => 'Alterar';

  @override
  String get settingsShortcutTurnOff => 'Desativar';

  @override
  String get settingsShortcutTurnOn => 'Ativar';

  @override
  String get settingsShortcutRecording =>
      'Pressione as novas teclas. Esc cancela.';

  @override
  String get settingsShortcutTaken =>
      'O macOS não aceitou estas teclas. Tente outras.';

  @override
  String deviceMay(String device) {
    return '$device pode';
  }

  @override
  String deviceMayFolded(String device) {
    return 'O que $device pode fazer';
  }

  @override
  String get deviceMayChange => 'Alterar';

  @override
  String get deviceHow => 'Como?';

  @override
  String get deviceFix => 'Corrigir';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Pareado em $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Nada para mostrar ainda. Mantenha o Ferret aberto em $device.';
  }

  @override
  String get addDontSee => 'Não aparece?';

  @override
  String addShowsAs(String name) {
    return 'Aparece como $name';
  }

  @override
  String get qrScanEnough =>
      'Basta ler o código, com o Ferret ou com a câmera do celular. Não precisa comparar nada.';

  @override
  String get qrWaiting => 'Aguardando seu celular…';

  @override
  String get otherShowQr => 'Mostrar um QR code';

  @override
  String get otherLinkTitle => 'Com um link';

  @override
  String get otherLinkBody =>
      'Copie o link deste dispositivo e abra no outro, ou cole aqui o link do outro.';

  @override
  String get otherAddressTitle => 'Com um endereço';

  @override
  String get otherAddressBody =>
      'Para redes que escondem os dispositivos uns dos outros. O endereço fica nas Configurações do Ferret, em Avançado, no outro dispositivo.';

  @override
  String get otherPairLink => 'Parear com link';

  @override
  String get otherPairAddress => 'Parear com endereço';

  @override
  String get homeMore => 'Mais';

  @override
  String get homeStatusPaused => 'Pausado';

  @override
  String deviceAttention(String feature) {
    return 'Conectado · $feature: precisa de atenção';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Mostrar';

  @override
  String get devicesPin => 'Fixar no topo';

  @override
  String get devicesUnpin => 'Desafixar';

  @override
  String get devicePinned => 'Fixado';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count não vistos há 30 dias',
      one: '1 não visto há 30 dias',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Remover…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'phone': 'deste celular',
        'tablet': 'deste tablet',
        'other': 'deste computador',
      },
    );
    return 'Remover $names $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Não vistos há 30 dias. Seus outros dispositivos continuam com eles, e você pode parear de novo quando quiser.';

  @override
  String get devicesStaleRemove => 'Remover';

  @override
  String get deviceRename => 'Renomear…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'phone': 'neste celular',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Nome $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return 'Só $_temp0 usa este nome. $device continua com o próprio.';
  }

  @override
  String get deviceRenameSave => 'Salvar';

  @override
  String get deviceRenameReset => 'Usar o nome original';

  @override
  String deviceSameName(String name) {
    return 'Outro dos seus dispositivos também se chama $name. Dê a este um nome que você reconheça.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Chama a si mesmo de $name';
  }

  @override
  String get activityFilterAll => 'Tudo';

  @override
  String get sidebarFind => 'Buscar dispositivo';

  @override
  String sidebarNoMatch(String query) {
    return 'Nenhum dispositivo chamado “$query”';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
      one: '1 offline',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Instale o Ferret também no seu outro dispositivo e abra. Ele aparece aqui quando os dois estão na mesma rede Wi-Fi.';

  @override
  String get emptyBodyIphone =>
      'Instale o Ferret também no seu computador e abra. Ele aparece aqui quando os dois estão na mesma rede Wi-Fi.';

  @override
  String get emptyCantSee => 'Não aparece?';

  @override
  String get emptyGetForComputer => 'Baixar o Ferret para o computador';

  @override
  String get welcomeNearbyBody =>
      'Toque em Parear ao lado do seu outro dispositivo. Você só faz isso uma vez.';

  @override
  String get nearbyNotTheOne =>
      'Não é o que você quer? Abra o Ferret no seu outro dispositivo.';

  @override
  String get activityTitle => 'Atividade';

  @override
  String get activitySeeAll => 'Ver tudo';

  @override
  String get activityDismiss => 'Dispensar';

  @override
  String get activityQuickLook => 'Visualização Rápida';

  @override
  String get needsYouTitle => 'Precisa de você';

  @override
  String get activityEmpty => 'Nada ainda. Copie algo ou envie um arquivo.';

  @override
  String get activityNow => 'agora';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Arraste arquivos para um dispositivo para enviar';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Mantenha o Ferret aberto para sincronizar. Senão, o $_temp0 o pausa.';
  }

  @override
  String get footerNobody =>
      'Sem conexão no momento. Abra o Ferret no seu outro dispositivo, na mesma rede Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'Pausado até $time';
  }

  @override
  String get footerPaused => 'Pausado até você retomar';

  @override
  String tipCopyHere(String device) {
    return 'Experimente: copie algo aqui e cole em $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Experimente: copie algo em $device e cole aqui.';
  }

  @override
  String get tipDone => 'Pronto.';

  @override
  String get tipDrag =>
      'Arraste arquivos para o ícone do Ferret na barra de menus para enviar.';

  @override
  String get tipDismiss => 'Entendi';

  @override
  String get tipPaste =>
      'Cansado da pergunta Permitir Colar? Ajustes → Ferret → Colar de Outros Apps → Permitir';

  @override
  String get tipPasteOpen => 'Abrir Ajustes';

  @override
  String get doctorFirewall =>
      'O Firewall do Windows pode estar bloqueando o Ferret.\n1. Clique em Permitir pelo firewall e depois em Sim quando o Windows perguntar.\n2. Tente novamente.\nOu clique em Abrir o Firewall do Windows, depois em Alterar configurações, e marque o Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Abrir o Firewall do Windows';

  @override
  String get sidebarHide => 'Ocultar barra lateral';

  @override
  String get sidebarShow => 'Mostrar barra lateral';

  @override
  String get activityPaneHide => 'Ocultar Atividade';

  @override
  String get activityPaneShow => 'Mostrar Atividade';

  @override
  String get sectionOverview => 'Visão geral';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Arquivo';

  @override
  String get menuView => 'Visualizar';

  @override
  String get menuDevice => 'Dispositivo';

  @override
  String get menuWindow => 'Janela';

  @override
  String get menuSendFiles => 'Enviar arquivos…';

  @override
  String get menuSendClipboard => 'Enviar área de transferência';

  @override
  String get menuTakePhoto => 'Tirar foto';

  @override
  String menuTakePhotoWith(String device) {
    return 'Tirar foto com $device';
  }

  @override
  String get menuCloseWindow => 'Fechar janela';

  @override
  String get menuShowSidebar => 'Mostrar barra lateral';

  @override
  String get menuHideSidebar => 'Ocultar barra lateral';

  @override
  String get menuBack => 'Voltar';

  @override
  String get menuNextDevice => 'Próximo dispositivo';

  @override
  String get menuPreviousDevice => 'Dispositivo anterior';

  @override
  String get menuFixConnection => 'Corrigir conexão…';

  @override
  String get activityPaneNow => 'Agora';

  @override
  String activityPaneRecent(String device) {
    return 'Recentes com $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'O que você enviar e receber com $device aparece aqui.';
  }

  @override
  String get menuShowActivityPane => 'Mostrar painel de atividade';

  @override
  String get menuHideActivityPane => 'Ocultar painel de atividade';

  @override
  String get menuForgetDevice => 'Esquecer este dispositivo…';

  @override
  String get activityOpen => 'Abrir';

  @override
  String sectionOffline(String device, String time) {
    return '$device está offline. Última atualização: $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device está offline. Isto é o que havia da última vez.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return 'O $firewall está ativado e bloqueia o Ferret até você liberá-lo.\n1. Clique em Copiar o comando.\n2. Cole em um terminal e digite sua senha.\n3. Tente novamente.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Copiar o comando';

  @override
  String get doctorFirewallAllowed =>
      'O Firewall do Windows deixa o Ferret entrar em redes privadas. Ainda oculto? Confira se esta rede está definida como Privada: Configurações → Rede e Internet → seu Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Permitir pelo firewall';

  @override
  String get traySendClipboard =>
      'Enviar área de transferência para meus dispositivos';

  @override
  String get trayStillRunningTitle => 'O Ferret ainda está em execução';

  @override
  String get trayStillRunningBody =>
      'Encontre-o na bandeja do sistema, perto do relógio. Encerre pelo menu dele.';

  @override
  String get noticeChannelTransfers => 'Envios';

  @override
  String get noticeChannelIncoming => 'Dos seus dispositivos';

  @override
  String get noticeChannelSuggestions => 'Sugestões de continuidade';

  @override
  String get noticeChannelFind => 'Localizar';

  @override
  String get noticeChannelProblems => 'Problemas de conexão';

  @override
  String get settingsStartAtLoginDenied =>
      'Sua área de trabalho disse não. Deixe o Ferret rodar em segundo plano nas configurações do sistema e ative isto de novo.';

  @override
  String get settingsStartAtLogin => 'Abrir o Ferret quando eu entrar';

  @override
  String get settingsStartAtLoginNoTray =>
      'A janela dele abre quando você entra, já que esta área de trabalho não tem bandeja. Seus dispositivos conectam antes de você precisar.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Ele abre na barra de menus, então seus dispositivos conectam antes de você precisar.',
        'other': 'Ele abre na bandeja do sistema, então seus dispositivos conectam antes de você precisar.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Ajuda';

  @override
  String get menuKeyboardShortcuts => 'Atalhos de teclado';

  @override
  String get menuCheckNetwork => 'Verificar minha rede…';

  @override
  String get menuSponsor => 'Apoiar o Ferret…';

  @override
  String get shortcutsTitle => 'Atalhos de teclado';

  @override
  String get shortcutSections => 'Seções do dispositivo selecionado';

  @override
  String get shortcutSidebar => 'Mostrar ou ocultar a lista de dispositivos';

  @override
  String get shortcutActivityPane => 'Mostrar ou ocultar o painel de atividade';

  @override
  String get shortcutsInWindow => 'Na janela';

  @override
  String get shortcutsAnyApp => 'De qualquer app';

  @override
  String get shortcutRecentClips => 'Copiados recentemente';

  @override
  String accessTitle(String device) {
    return 'O que $device pode usar';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$device só alcança $_temp0 pelo que estiver ativado aqui, direto pela sua rede. Desative uma opção e ela para na hora, nos dois dispositivos.';
  }

  @override
  String accessOffline(String device) {
    return '$device está offline. O que você alterar vale antes de ele poder usar qualquer coisa de novo.';
  }

  @override
  String get accessSummaryAll => 'Tudo ativado';

  @override
  String get accessSummaryNone => 'Tudo desativado';

  @override
  String accessSummarySome(int off, int total) {
    return '$off de $total desativados';
  }

  @override
  String get accessTurnAllOff => 'Desativar tudo';

  @override
  String get accessTurnAllOn => 'Ativar tudo de novo';

  @override
  String accessForgetHint(String device) {
    return 'Desativar tudo mantém $device pareado. Para impedir qualquer conexão, esqueça o dispositivo no fim da página dele.';
  }

  @override
  String get accessClipboard => 'O que você copia, nos dois sentidos';

  @override
  String get accessDrop => 'Arquivos e links que você envia, nos dois sentidos';

  @override
  String get accessNotifications =>
      'As notificações de um celular, e as respostas e ações que você envia de volta';

  @override
  String get accessMessages =>
      'As mensagens de texto de um celular, os nomes dos contatos e as mensagens que você envia de um computador';

  @override
  String get accessCalls =>
      'Quem está ligando, ligações recentes, atender e fazer ligações';

  @override
  String get accessHandoff =>
      'A página ou o que você estava fazendo, para continuar no outro dispositivo';

  @override
  String get accessMedia =>
      'O que está tocando, e reproduzir, pausar e pular a partir do outro dispositivo';

  @override
  String get accessMirroring =>
      'Mostrar a tela de um celular, sempre só depois que o celular disser sim';

  @override
  String get accessRemoteInput =>
      'Mover o ponteiro e digitar, só depois que você permitir';

  @override
  String get accessFind => 'Tocar um dispositivo para encontrá-lo';

  @override
  String get accessActions =>
      'Suspender, reiniciar, desligar, volume e suas próprias ações, cada uma só depois que você permitir';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device está controlando $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device pode ver esta tela';
  }

  @override
  String get deviceUpdateThere => 'Precisa de uma versão mais nova do Ferret';

  @override
  String get deviceUpdateHere => 'Atualize o Ferret aqui para conectar';

  @override
  String updateThereTitle(String name) {
    return 'Atualizar o Ferret em $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$name tem uma versão antiga do Ferret ($version) com a qual $_temp0 não consegue mais se comunicar. Atualize de onde você instalou e abra uma vez. Eles se conectam de novo sozinhos.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'phone': 'neste celular',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Atualizar o Ferret $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$name tem uma versão mais nova do Ferret com a qual $_temp0 ainda não consegue se comunicar. Atualize o Ferret aqui, e eles se conectam de novo sozinhos.';
  }

  @override
  String get updateGet => 'Baixar a atualização';

  @override
  String replaceTitle(String name) {
    return 'Este é o seu novo $name?';
  }

  @override
  String replaceBody(String old) {
    return '$old não foi visto desde então. Se você substituir, ele sai de todos os seus dispositivos, e este mantém o nome, a fixação e o que ele pode usar.';
  }

  @override
  String get replaceAction => 'Substituir o antigo';

  @override
  String get replaceKeepBoth => 'Manter os dois';

  @override
  String whatsNewLine(String version) {
    return 'Atualizado para o Ferret $version';
  }

  @override
  String get whatsNewAction => 'Novidades';

  @override
  String get settingsTipsAgain => 'Mostrar dicas de novo';

  @override
  String get settingsTipsAgainDetail =>
      'As dicas curtas no topo do Ferret, como copiar de um dispositivo para outro.';

  @override
  String get settingsTipsAgainDone => 'As dicas voltaram, uma de cada vez.';

  @override
  String get settingsPrivacyPerDevice =>
      'Para escolher o que cada dispositivo pode usar, abra o dispositivo e veja em O que ele pode usar.';

  @override
  String get deviceAway => 'Conectado · bloqueado';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return 'Sem Wi-Fi em comum? Ative o ponto de acesso de $phone e entre nele por $_temp0. O Ferret funciona assim, e o que passa entre seus dispositivos não gasta dados móveis.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'seu outro dispositivo',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return 'Sem Wi-Fi em comum? Ative o ponto de acesso do seu celular e entre nele por $_temp0. O Ferret funciona assim, e o que passa entre seus dispositivos não gasta dados móveis.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Sem Wi-Fi em comum? Ative o ponto de acesso deste celular e entre nele por $device. O Ferret funciona assim, e o que passa entre seus dispositivos não gasta dados móveis.';
  }

  @override
  String webcamRow(String device) {
    return 'Usar $device como webcam';
  }

  @override
  String webcamTitle(String device) {
    return '$device como webcam';
  }

  @override
  String get webcamIntro =>
      'Muitos celulares Android com Android 14 ou mais recente podem ser uma webcam USB sozinhos. Sem app, sem driver.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'phone': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '1. Conecte $device a $_temp0 com um cabo USB.\n2. Em $device, deslize de cima para baixo e toque na notificação de USB.\n3. Escolha Webcam.\n4. No seu app de vídeo, escolha o celular como câmera.';
  }

  @override
  String webcamMissing(String device) {
    return 'Não há Webcam na lista? $device ainda não tem esse recurso. Os celulares Pixel a partir do Pixel 6 têm.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Sem cabo? Usar a câmera de $device envia a imagem pelo Wi-Fi para uma janela do Ferret. Os apps de vídeo ainda não conseguem escolhê-la de lá.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Bateria $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Bateria $percent, carregando';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device está com $percent%';
  }

  @override
  String get lowBatteryBody =>
      'Conecte ao carregador logo para mantê-lo conectado.';

  @override
  String get settingsLowBattery => 'Aviso de bateria fraca';

  @override
  String get settingsLowBatteryBody =>
      'Avisa uma vez quando um dos seus dispositivos chega a 15%.';

  @override
  String get vpnRow => 'Acessar fora de casa';

  @override
  String vpnTitle(String device) {
    return 'Acessar $device fora de casa';
  }

  @override
  String vpnIntro(String device) {
    return 'Fora da mesma rede Wi-Fi? Se $device e este dispositivo estão na sua própria VPN, como Tailscale, ZeroTier ou WireGuard, o Ferret consegue alcançá-lo por ela. Sem conta do Ferret, sem servidor do Ferret: a VPN é sua.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Acessar $device também pela sua VPN';
  }

  @override
  String get vpnSwitchHint =>
      'O Ferret tenta sua rede local primeiro, sempre. Desativado, ele nunca sai dela.';

  @override
  String get vpnReachAt => 'Acessar em';

  @override
  String get vpnReachAtHint => '100.101.102.103 ou pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Salvar endereço';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device compartilhou os endereços de VPN: $addresses. O endereço acima é opcional.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device ainda não compartilhou os endereços de VPN. Ele compartilha na próxima conexão, se estiver em uma VPN. Ou digite o endereço dele acima.';
  }

  @override
  String get vpnData =>
      'Fora do Wi-Fi, o que passa pela VPN usa dados móveis em cada ponta que estiver neles. Mostrar a tela usa mais. Com os dois em dados móveis, a VPN pode retransmitir: continua criptografado, só fica mais lento. De volta à mesma rede Wi-Fi, o Ferret muda para ela sozinho.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Usado pela VPN desde que conectou: $megabytes MB';
  }

  @override
  String get vpnSlow => 'Arquivos grandes podem demorar mais do que em casa.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deste Mac',
        'windows': 'deste PC',
        'phone': 'deste celular',
        'tablet': 'deste tablet',
        'other': 'deste computador',
      },
    );
    return 'Isto pede a $device os endereços de VPN dele. Os endereços $_temp0 só vão para dispositivos que têm esta opção ativada para ele.';
  }

  @override
  String get deviceReachedOverVpn => 'Acessado pela sua VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'O Ferret também tenta $device pela sua VPN. Confira se a VPN está ativada nos dois dispositivos.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Fora de casa? Se $device também está na sua VPN, o Ferret consegue alcançá-lo por ela.';
  }

  @override
  String get doctorFixReachOverVpn => 'Acessar pela VPN';

  @override
  String get iconDropChoose => 'Escolha um dispositivo';

  @override
  String get iconDropShelf => 'Pôr na área temporária';

  @override
  String get iconDropKept => 'Na área temporária';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviando $count arquivos para $name',
      one: 'Enviando para $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Desfazer';

  @override
  String get localNetworkTitle => 'Encontrar seus dispositivos';

  @override
  String get localNetworkBody =>
      'O Ferret encontra e fala com seus próprios dispositivos nesta rede Wi-Fi. O Android pergunta antes de qualquer app poder, então o Ferret precisa da sua permissão. Nada sai da sua rede.';

  @override
  String get localNetworkAllow => 'Permitir';

  @override
  String get localNetworkAllowTooltip =>
      'Deixar o Ferret acessar seus dispositivos nesta rede Wi-Fi';

  @override
  String get localNetworkBlocked =>
      'O Android não vai perguntar de novo. Em Configurações, abra Permissões, depois Dispositivos por perto, e escolha Permitir.';

  @override
  String get localNetworkOpenSettings => 'Abrir configurações';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Abrir a página do Ferret nas Configurações do Android';

  @override
  String get doctorLocalNetwork =>
      'O Ferret ainda não tem permissão nesta rede Wi-Fi, então não consegue encontrar nem acessar seus dispositivos. O Android pergunta antes de qualquer app poder.';

  @override
  String get doctorLocalNetworkBlocked =>
      'O Ferret não tem permissão nesta rede Wi-Fi, e o Android não vai perguntar de novo. Em Configurações, abra Permissões, depois Dispositivos por perto, e escolha Permitir.';

  @override
  String get doctorLocalNetworkMac =>
      'O macOS está bloqueando o Ferret na rede local, então ele não consegue encontrar nem acessar seus dispositivos. Abra Ajustes do Sistema, depois Privacidade e Segurança, depois Rede Local, e ative o Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Permitir nesta rede Wi-Fi';

  @override
  String get localNetworkAskTitle =>
      'Encontrar seus dispositivos nesta rede Wi-Fi';

  @override
  String get localNetworkAskBody =>
      'O Ferret procura seus dispositivos nesta rede Wi-Fi. O iOS pergunta uma vez.';

  @override
  String get localNetworkAskDetail =>
      'Nada sai da sua rede, e o Ferret só procura enquanto está aberto.';

  @override
  String get localNetworkAskContinue => 'Continuar';

  @override
  String get localNetworkAskNotNow => 'Agora não';

  @override
  String get localNetworkDeniedTitle =>
      'Rede Local está desativada para o Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Por isso o Ferret não consegue encontrar nem acessar seus dispositivos. Em Ajustes, abra Ferret e ative Rede Local.';

  @override
  String get doctorLocalNetworkIphone =>
      'Rede Local está desativada para o Ferret, então ele não consegue encontrar nem acessar seus dispositivos. Em Ajustes, abra Ferret e ative Rede Local.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Sua VPN ($name) leva tudo, até o que é para $device aqui perto, então o Ferret não consegue alcançá-lo. No app da VPN, permita o acesso à rede local (muitas vezes chamado de Permitir acesso à LAN local). Em um computador de trabalho, peça isso ao pessoal de TI.';
  }

  @override
  String get doctorFirewallRefused =>
      'O Windows não adicionou as regras de firewall. Isso exige um administrador. Em um PC de trabalho, peça ao pessoal de TI para permitir o Ferret em redes privadas: TCP 47640 e 47642–47649, UDP 47641 e 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'O Windows chama esta rede de Pública, então ela esconde este PC dos seus outros dispositivos. Bom para um café. Em casa ou no trabalho:\n1. Clique em Abrir configurações de rede e depois em Propriedades.\n2. Escolha Rede privada.\n3. Tente novamente.';

  @override
  String get doctorFirewallBlocked =>
      'Uma regra do Firewall do Windows bloqueia o Ferret. O Windows cria uma quando alguém clica em Cancelar na pergunta sobre acesso à rede.\n1. Clique em Permitir pelo firewall e depois em Sim quando o Windows perguntar.\n2. Tente novamente.';

  @override
  String get doctorFixOpenNetworkSettings => 'Abrir configurações de rede';

  @override
  String get bootStarting => 'Abrindo o Ferret…';

  @override
  String get bootFailedTitle => 'Não foi possível abrir o Ferret';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'linux': 'este computador',
        'other': 'este dispositivo',
      },
    );
    return 'Algo deu errado enquanto ele se preparava. Tente novamente. Se continuar, reinicie $_temp0.';
  }

  @override
  String get bootRetry => 'Tentar novamente';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este celular',
        'tablet': 'Este tablet',
        'other': 'Este computador',
      },
    );
    return '$_temp0 agora é um dispositivo novo';
  }

  @override
  String movedBody(String names) {
    return 'O Ferret veio de outro computador. Para seus dispositivos não confundirem os dois, pareie de novo: $names.';
  }

  @override
  String get movedReplaceHint =>
      'O antigo não existe mais? Cada dispositivo então oferece Substituir o antigo e mantém as configurações.';

  @override
  String get movedDismiss => 'Entendi';

  @override
  String get doctorWsl =>
      'O Ferret está rodando dentro do WSL aqui. A rede do WSL impede seus dispositivos de se encontrarem, mesmo quando todo o resto parece certo. Pareie pelo outro dispositivo ou ative a rede espelhada no WSL.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Conectado · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Este Mac',
        'windows': 'Este PC',
        'phone': 'Este celular',
        'tablet': 'Este tablet',
        'other': 'Este computador',
      },
    );
    return '$_temp0 também se chama $name. Renomeie para distinguir.';
  }

  @override
  String get activityClear => 'Limpar';

  @override
  String get activityUndo => 'Desfazer';

  @override
  String get activityClearHint =>
      'Remove tudo o que já terminou. Chamadas e transferências em andamento ficam.';

  @override
  String get settingsActivityShow => 'Mostrar Atividade';

  @override
  String get settingsActivityShowBody =>
      'O que aconteceu há pouco com seus dispositivos, abaixo deles. Desativado, só aparece o que está em andamento, como uma transferência.';

  @override
  String get lockTitle => 'O Ferret está bloqueado';

  @override
  String get lockBody => 'Digite seu PIN do Ferret.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Abra o Ferret pela barra de menus para desbloquear.',
        'other': 'Abra o Ferret pela bandeja do sistema para desbloquear.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'Apagar';

  @override
  String get lockUnlock => 'Desbloquear';

  @override
  String get lockUnlocking => 'Desbloqueando…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'PIN incorreto. Restam $count tentativas antes de ter que esperar.',
      one: 'PIN incorreto. Resta 1 tentativa antes de ter que esperar.',
      zero: 'PIN incorreto.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Muitas tentativas. Tente novamente em $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Muitas tentativas. Tente novamente em $seconds segundos.',
      one: 'Muitas tentativas. Tente novamente em 1 segundo.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Muitas tentativas. Tente novamente em $minutes minutos.',
      one: 'Muitas tentativas. Tente novamente em 1 minuto.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Bloquear agora';

  @override
  String get menuUnlock => 'Desbloquear o Ferret';

  @override
  String get lockedNoticeTitle => 'Algo novo';

  @override
  String get lockedNoticeBody => 'Desbloqueie o Ferret para ver.';

  @override
  String get appLockSection => 'Privacidade';

  @override
  String get appLockTitle => 'Bloquear o Ferret com um PIN';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'que pegue seu celular',
        'iOS': 'que pegue seu dispositivo',
        'other': 'que se sente à sua mesa',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android':
            ' Só dá para enviar a área de transferência do próprio celular.',
        'iOS': ' Só dá para enviar a área de transferência do próprio dispositivo.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'do bloqueio de tela do celular',
        'iOS': 'do seu código',
        'macOS': 'da senha do seu Mac',
        'windows': 'do seu login do Windows',
        'other': 'da senha do seu computador',
      },
    );
    return 'O Ferret pede seu próprio PIN ao abrir e sempre que bloqueia, para que ninguém $_temp0 consiga ler ou enviar nada.$_temp1 Ele é diferente $_temp2.';
  }

  @override
  String get appLockChange => 'Alterar PIN';

  @override
  String get appLockPinSaved => 'PIN salvo';

  @override
  String get appLockPinChanged => 'PIN alterado';

  @override
  String get appLockHidden => 'Bloquear se oculto';

  @override
  String get appLockHiddenTooltip =>
      'Por quanto tempo o Ferret pode ficar oculto antes de bloquear';

  @override
  String get appLockNever => 'Nunca';

  @override
  String get appLockRightAway => 'Imediatamente';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Escolha um PIN';

  @override
  String get pinChooseBody => 'De 4 a 6 dígitos, só para o Ferret.';

  @override
  String get pinAgainTitle => 'Digite o PIN de novo';

  @override
  String get pinMismatch => 'Os PINs não coincidiram. Escolha um de novo.';

  @override
  String get pinFormat => 'Use de 4 a 6 dígitos.';

  @override
  String get pinCurrentTitle => 'Digite seu PIN atual';

  @override
  String get pinNewTitle => 'Escolha um novo PIN';

  @override
  String get pinOffTitle => 'Digite seu PIN para desativar o bloqueio';

  @override
  String get pinNext => 'Próximo';

  @override
  String get pinSave => 'Salvar';

  @override
  String get pinSaveFailed => 'Não foi possível salvar o PIN. Tente novamente.';

  @override
  String get lockForgot => 'Esqueceu o PIN?';

  @override
  String get lockBroken =>
      'Não é possível ler o PIN do Ferret. Use “Esqueceu o PIN?” para começar do zero.';

  @override
  String get lockStoreUnavailable => 'O Ferret não consegue ler seu PIN agora.';

  @override
  String get lockTryAgain => 'Tentar novamente';

  @override
  String get lockStoreError =>
      'Não foi possível verificar o PIN. Tente novamente.';

  @override
  String get forgotStartOverFailed =>
      'Não foi possível começar do zero. Tente novamente.';

  @override
  String get forgotTitle => 'Esquecer todos os dispositivos e começar do zero';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'deste celular',
        'iOS': 'deste dispositivo',
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Sem celular ou tablet por perto? Comece do zero. O Ferret esquece todos os dispositivos e apaga as mensagens, as notificações, o histórico da área de transferência, a Atividade e a área temporária $_temp0. O nome e as configurações continuam. Depois, pareie seus dispositivos de novo.';
  }

  @override
  String get forgotAction => 'Começar do zero';

  @override
  String get forgotStarting => 'Começando do zero…';

  @override
  String get forgotConfirmTitle => 'Esquecer todos os dispositivos?';

  @override
  String get forgotConfirmBody =>
      'Esquece todos os dispositivos e apaga aqui as mensagens, as notificações, o histórico da área de transferência, a Atividade e a área temporária. Não é possível desfazer.';

  @override
  String get forgotPageTitle => 'Esqueceu seu PIN?';

  @override
  String get resetApproveBody =>
      'Aprove no seu celular ou tablet e o PIN será removido aqui. Seus dispositivos e tudo o que o Ferret guardou continuam como estão.';

  @override
  String get forgotNoApprover =>
      'Abra o Ferret em um celular ou tablet pareado para aprovar por lá.';

  @override
  String resetApproveOn(String device) {
    return 'Aprovar em $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Confira $device e toque em Aprovar.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Expira em $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device recusou.';
  }

  @override
  String resetExpired(String device) {
    return '$device não respondeu a tempo.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device não está conectado.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Tente novamente em $time.';
  }

  @override
  String get resetChooseBody =>
      'O Ferret está desbloqueado. Escolha um novo PIN ou cancele para deixar o bloqueio desativado.';

  @override
  String get resetLockOff =>
      'O bloqueio está desativado desde que seu PIN foi redefinido. Ative-o de novo em Configurações.';

  @override
  String resetAskTitle(String device) {
    return 'Redefinir o PIN do Ferret em $device?';
  }

  @override
  String get resetAskBody =>
      'Alguém lá diz que esqueceu o PIN do Ferret. Aprove só se for você.';

  @override
  String get resetApprove => 'Aprovar';

  @override
  String get resetDecline => 'Recusar';

  @override
  String resetNoticeTitle(String device) {
    return '$device pede para redefinir o PIN do Ferret';
  }

  @override
  String get resetNoticeBody => 'Abra o Ferret para responder.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret desbloqueado em $device';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'rosto ou impressão digital',
      },
    );
    return 'Desbloquear com $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'Seu PIN também sempre funciona. Quando o Ferret é aberto, ele pede o PIN uma vez antes.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'rosto ou impressão digital',
      },
    );
    return 'Usar $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'seu rosto ou sua impressão digital',
      },
    );
    return 'Digite seu PIN uma vez e você poderá usar de novo $_temp0.';
  }

  @override
  String get biometricReason => 'Desbloquear o Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Aprovar o desbloqueio do Ferret em $device';
  }

  @override
  String get resetPinTitle =>
      'Digite o PIN do Ferret deste dispositivo para aprovar';

  @override
  String get resetCannotTitle => 'Configure um bloqueio primeiro';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return 'Para aprovar, $_temp0 precisa de um PIN do Ferret ou do próprio bloqueio de tela, para que só você possa dizer sim.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$device pediu muitas vezes para redefinir o PIN do Ferret. Os pedidos ficam em espera por um tempo.';
  }

  @override
  String get appLockHelloPin => 'O PIN do Windows Hello também funciona.';
}
