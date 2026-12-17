// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class RemoteInputLocalizationsPt extends RemoteInputLocalizations {
  RemoteInputLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Controle';

  @override
  String get useAsTouchpad => 'Controlar';

  @override
  String get back => 'Voltar';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Deixar $device controlar $_temp0?';
  }

  @override
  String consentBody(String device) {
    return '$device pode mover o ponteiro, clicar e digitar aqui até você interromper. Você vai ver isso o tempo todo.';
  }

  @override
  String get allowOnce => 'Permitir uma vez';

  @override
  String get allowAlways => 'Sempre permitir';

  @override
  String get dontAllow => 'Não permitir';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'Desde $time. Ele pode mover o ponteiro e digitar.';
  }

  @override
  String get stop => 'Parar controle';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device está controlando $_temp0';
  }

  @override
  String get activityStop => 'Parar';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device controlou $_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Por $minutes min',
      one: 'Por 1 min',
      zero: 'Por menos de um minuto',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Toque em Parar controle para retomar $_temp0.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device ainda não pode controlar $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Permita o Ferret nas configurações de Acessibilidade e tente de novo em $device.';
  }

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get dismiss => 'Dispensar';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
      zero: 'menos de um minuto',
    );
    return '$device controlou $_temp0 por $_temp1 às $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Deixar meus dispositivos controlarem $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Um celular vira o touchpad e o teclado dele, ou outro computador empresta os seus. Cada um pergunta antes.';

  @override
  String get statusReadyQuartz => 'Ativado. Usa o acesso de Acessibilidade.';

  @override
  String get statusReadySendInput =>
      'Ativado. Apps executados como administrador não podem ser controlados.';

  @override
  String get statusReadyUinput =>
      'Ativado. Usa um dispositivo de entrada virtual.';

  @override
  String get statusReadyXdotool =>
      'Ativado. Usa o xdotool, que funciona só no X11.';

  @override
  String get statusReadyYdotool => 'Ativado. Usa o ydotool.';

  @override
  String get statusNeedsPermission =>
      'O acesso de Acessibilidade está desativado';

  @override
  String get statusNeedsPermissionBody =>
      'O macOS pergunta antes de qualquer app poder mover o ponteiro ou digitar. Ative o Ferret na lista e volte aqui. Opção esmaecida? Em um Mac de trabalho, quem decide é o pessoal de TI.';

  @override
  String get allowAccess => 'Permitir acesso';

  @override
  String get statusNoLinuxBackend =>
      'Este computador ainda não pode ser controlado';

  @override
  String get statusNoLinuxBackendBody =>
      'O Ferret precisa de acesso de gravação a /dev/uinput, ou do xdotool (X11) ou do ydotool (Wayland). Instale um deles pelo gerenciador de pacotes e verifique de novo.';

  @override
  String get statusYdotoolNotRunning =>
      'O ydotool está instalado, mas o serviço dele não está em execução';

  @override
  String get statusYdotoolNotRunningBody =>
      'Inicie o serviço ydotoold e verifique de novo.';

  @override
  String get statusFailed => 'Ainda não verificado';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'O Ferret ainda não sabe se pode controlar $_temp0. Verifique de novo.';
  }

  @override
  String get checkAgain => 'Verificar de novo';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Para deixar um celular ou computador controlar $_temp0 sem perguntar, abra-o na tela inicial.';
  }

  @override
  String get settingsHostTitle => 'Ponteiro e teclado';

  @override
  String get settingsTouchpadTitle => 'Touchpad';

  @override
  String get summaryOn => 'Ativado';

  @override
  String get summaryOff => 'Desativado';

  @override
  String get summaryNeedsAccess => 'Precisa de acesso';

  @override
  String get summaryUnavailable => 'Ainda não disponível';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Controlar $_temp0 sem perguntar';
  }

  @override
  String get permissionAlwaysDetail =>
      'Você continua vendo isso o tempo todo, com Parar controle.';

  @override
  String get permissionAlwaysOff =>
      'O controle está desativado. Ative em Configurações → Controle.';

  @override
  String get settingsHistoryTitle => 'Quem controlou';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Nenhum dispositivo controlou $_temp0 ainda.';
  }

  @override
  String get clearHistory => 'Limpar histórico';

  @override
  String get settingsSpeed => 'Velocidade do touchpad';

  @override
  String get settingsSpeedBody =>
      'Quanto o ponteiro se move para o mesmo movimento do dedo.';

  @override
  String get settingsNaturalScroll => 'Rolagem natural';

  @override
  String get settingsNaturalScrollBody =>
      'Mova dois dedos para cima para rolar para baixo, como na tela do seu celular.';

  @override
  String requesting(String device) {
    return 'Perguntando a $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Aguardando $device';
  }

  @override
  String waitingBody(String device) {
    return 'Em $device: clique em Permitir uma vez. Escolha Sempre permitir e ele não pergunta de novo.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get touchpadHint =>
      'Um dedo move. Toque para clicar, segure para clicar com o botão direito. Dois dedos rolam. Toque e deslize para arrastar.';

  @override
  String get leftButton => 'Clique esquerdo';

  @override
  String get rightButton => 'Clique direito';

  @override
  String get keyboardHint => 'Digite aqui';

  @override
  String get showKeyboard => 'Teclado';

  @override
  String get hideKeyboard => 'Ocultar teclado';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Esquerda';

  @override
  String get keyRight => 'Direita';

  @override
  String get keyUp => 'Para cima';

  @override
  String get keyDown => 'Para baixo';

  @override
  String get mediaPrevious => 'Anterior';

  @override
  String get mediaPlayPause => 'Reproduzir ou pausar';

  @override
  String get mediaNext => 'Próxima';

  @override
  String get volumeDown => 'Diminuir volume';

  @override
  String get volumeMute => 'Silenciar';

  @override
  String get volumeUp => 'Aumentar volume';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device disse não.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Ninguém respondeu em $device.';
  }

  @override
  String deniedBusy(String device) {
    return 'Outro dispositivo está controlando $device agora.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device precisa primeiro do acesso de Acessibilidade. Em $device: abra o Ferret e permita.',
        'linux':
            '$device precisa primeiro de acesso de gravação a /dev/uinput, ou do xdotool ou do ydotool. Em $device: abra o Ferret → Configurações → Controle para ver o que falta.',
        'other':
            '$device precisa primeiro de permissão para mover o ponteiro e digitar. Em $device: abra o Ferret → Configurações → Controle e clique em Permitir acesso.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device ainda não pode ser controlado. Ele precisa de acesso de gravação a /dev/uinput, ou do xdotool ou do ydotool. Em $device: abra o Ferret → Configurações → Controle para ver qual.',
        'other':
            '$device ainda não pode ser controlado. Em $device: abra o Ferret → Configurações → Controle para ver o motivo.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'O controle está desativado em $device. Em $device: abra o Ferret → Configurações → Controle e ative.';
  }

  @override
  String deniedVersion(String device) {
    return '$device tem uma versão mais antiga do Ferret. Atualize o Ferret em $device e tente novamente.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Alguém interrompeu em $device.';
  }

  @override
  String get stoppedIdle => 'Interrompido depois de muito tempo sem uso.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return '$device não deixa mais $_temp0 controlá-lo.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device não consegue mais mover o ponteiro nem digitar. Em $device: verifique o acesso de Acessibilidade.',
        'linux':
            '$device não consegue mais mover o ponteiro nem digitar. Em $device: abra o Ferret → Configurações → Controle e verifique /dev/uinput, xdotool ou ydotool.',
        'other':
            '$device não consegue mais mover o ponteiro nem digitar. Em $device: abra o Ferret → Configurações → Controle para ver o motivo.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'A conexão com $device foi perdida.';
  }

  @override
  String unreachable(String device) {
    return '$device não respondeu. Em $device: abra o Ferret.';
  }

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String healthAsksFirst(String device) {
    return 'Pergunta em $device antes';
  }

  @override
  String healthAlways(String device) {
    return 'Permitido em $device sem perguntar';
  }

  @override
  String healthControlling(String device) {
    return 'Controlando $device agora';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Em $device: abra o Ferret → Configurações → Controle e clique em Permitir acesso.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'Em $device: abra o Ferret → Configurações → Controle para ver o que falta.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Em $device: abra o Ferret → Configurações → Controle e ative Deixar meus dispositivos controlarem $_temp0.';
  }

  @override
  String healthVersion(String device) {
    return 'Precisa atualizar o Ferret em $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'Em $device: atualize o Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device não respondeu da última vez';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'Em $device: abra o Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Pergunta antes de controlar $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Pode controlar $_temp0 sem perguntar';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Controlando $_temp0 agora';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Desativado $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Abra Configurações → Controle e ative Deixar meus dispositivos controlarem $_temp0.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Precisa do acesso de Acessibilidade neste Mac',
        'windows': 'Precisa de permissão neste PC',
        'other': 'Precisa de permissão neste computador',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Abra Configurações → Controle e clique em Permitir acesso.';

  @override
  String get healthHostUnavailable => 'Ainda não pode ser controlado';

  @override
  String get healthHostUnavailableHelp =>
      'Abra Configurações → Controle para ver o que falta.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Precisa do acesso de Acessibilidade em $device',
        'linux': 'Precisa de uinput, xdotool ou ydotool em $device',
        'other': 'Precisa de permissão em $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device não pode ser controlado';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Desativado em $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Deixar $device bloquear $_temp0?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device pede para bloquear a tela agora. Escolha Sempre permitir e, da próxima vez, ela bloqueia na hora.';
  }

  @override
  String lockDevice(String device) {
    return 'Bloquear $device';
  }

  @override
  String get lockShort => 'Bloquear';

  @override
  String lockAsking(String device) {
    return 'Bloqueando $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Se ele perguntar, responda em $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device bloqueado';
  }

  @override
  String lockDenied(String device) {
    return '$device disse não ao bloqueio';
  }

  @override
  String lockTimedOut(String device) {
    return '$device não respondeu';
  }

  @override
  String get lockTimedOutDetail =>
      'Ninguém disse sim a tempo, ou ele ficou offline.';

  @override
  String lockBusy(String device) {
    return '$device está perguntando sobre outro dispositivo';
  }

  @override
  String lockTurnedOff(String device) {
    return 'O controle está desativado em $device';
  }

  @override
  String get lockTurnedOffDetail => 'Ative lá em Configurações → Controle.';

  @override
  String lockFailed(String device) {
    return '$device não conseguiu bloquear';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Bloquear $_temp0 sem perguntar';
  }

  @override
  String get permissionLockDetail =>
      'Bloqueie pelo celular, sem perguntar aqui.';

  @override
  String presentOn(String device) {
    return 'Apresentar em $device';
  }

  @override
  String get presentShort => 'Apresentar';

  @override
  String get presentTitle => 'Apresentação';

  @override
  String get presentNext => 'Próximo';

  @override
  String get presentPrevious => 'Anterior';

  @override
  String get presentBlackScreen => 'Tela preta';

  @override
  String get presentShowSlides => 'Mostrar slides';

  @override
  String get presentTimerHint => 'O cronômetro começa no primeiro slide';

  @override
  String get presentRestartTimer => 'Toque no tempo para recomeçar';

  @override
  String get presentWorksWith =>
      'Funciona com PowerPoint, Keynote, Google Apresentações e PDFs em tela cheia, como um passador de slides.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Deixar $device usar $_temp0 com o teclado e o mouse dele?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Quando você muda para $device, o teclado e o mouse dele movem o ponteiro, clicam e digitam aqui até você interromper. Você vai ver isso o tempo todo.';
  }

  @override
  String get settingsScreenTitle => 'Um teclado e um mouse';

  @override
  String get shortcutScreenNext => 'Teclado e mouse para o próximo computador';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Teclado e mouse de volta para $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Usar o teclado e o mouse $_temp0 nos meus outros computadores';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next envia os dois para o próximo computador conectado, $home traz de volta. Cada computador pergunta na primeira vez.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ vira Ctrl em um PC ou computador Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl vira ⌘ em um Mac';

  @override
  String get settingsScreenSwapBody =>
      'Copiar e colar funcionam do mesmo jeito nos dois. Já trocou Ctrl e ⌘ nos ajustes do macOS? Desative isto.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Ativado. $next vai para $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Ativado. Nenhum computador para trocar ainda: abra o Ferret no seu outro computador.';

  @override
  String get settingsScreenAccess =>
      'Precisa de Monitoramento de Entrada e Acessibilidade';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Para o Ferret poder segurar as teclas e o ponteiro $_temp0 enquanto estão em outro computador. Se isso continuar depois de você permitir os dois, feche e abra o Ferret de novo.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Outro app usa $next ou $home, então eles não chegam ao Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next para o próximo computador, $home para voltar aqui';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return '$next $_temp0 envia o teclado e o mouse dele para o próximo computador conectado, em ordem de nome. Pressione de novo até chegar a $device. $home traz de volta. $device pergunta na primeira vez.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Abra Configurações → Controle e ative Usar o teclado e o mouse $_temp0 nos meus outros computadores.';
  }

  @override
  String activityScreenAway(String device) {
    return 'Teclado e mouse em $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home traz de volta';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Aguardando $device permitir seu teclado e mouse';
  }

  @override
  String get screenBringBack => 'Trazer de volta';

  @override
  String get screenNoComputer => 'Nenhum computador para trocar';

  @override
  String get screenNoComputerBody =>
      'Conecte antes um Mac, PC ou computador Linux com o Ferret.';

  @override
  String get screenNeedsAccess => 'O Ferret precisa de duas permissões';

  @override
  String get screenNeedsAccessBody =>
      'Permita Monitoramento de Entrada e Acessibilidade em Ajustes do Sistema → Privacidade e Segurança e pressione ⌃⌥→ de novo. Opção esmaecida? Em um Mac de trabalho, quem decide é o pessoal de TI.';

  @override
  String get settingsScreenAccessLinux => 'Precisa ler o teclado e o mouse';

  @override
  String get settingsScreenAccessLinuxBody =>
      'O Ferret os lê de /dev/input, o que exige o grupo input. Execute sudo usermod -aG input \$USER em um terminal, depois saia e entre de novo.';

  @override
  String get screenNeedsAccessLinux =>
      'O Ferret não consegue ler o teclado e o mouse';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Execute sudo usermod -aG input \$USER em um terminal, saia e entre de novo e pressione $next outra vez.';
  }

  @override
  String get screenSecureInput => 'Um campo de senha está aberto';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Termine ou feche e pressione ⌃⌥→ de novo. Enquanto ele está aberto, o macOS esconde o que você digita do Ferret, então suas teclas ficam $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app está segurando suas teclas';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Feche o $app ou o campo de senha dele e pressione ⌃⌥→ de novo. Ele ativou a entrada segura do macOS, que esconde o que você digita do Ferret.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Não foi possível segurar o teclado e o mouse $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Seu teclado e seu mouse voltaram para $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device não aceitou seu teclado e mouse';
  }

  @override
  String screenLost(String device) {
    return '$device foi perdido';
  }

  @override
  String screenStopped(String device) {
    return '$device interrompeu';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Funciona nos nossos testes, mas ainda não em dispositivos reais o bastante';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return 'Controlar $device com touchpad e teclado';
  }
}
