// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class MirroringLocalizationsPt extends MirroringLocalizations {
  MirroringLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Tela';

  @override
  String get showScreen => 'Mostrar tela';

  @override
  String windowTitle(String device) {
    return '$device — Tela';
  }

  @override
  String inWindowTitle(String device) {
    return 'A tela de $device tem a própria janela';
  }

  @override
  String get bringToFront => 'Trazer para a frente';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Ver a tela de $device $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device pergunta toda vez, a menos que esteja em um cabo que você permitiu.';
  }

  @override
  String get stop => 'Parar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get back => 'Voltar';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get fullScreen => 'Tela cheia';

  @override
  String get exitFullScreen => 'Sair da tela cheia';

  @override
  String requestingTitle(String device) {
    return 'Perguntando a $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Responda em $device';
  }

  @override
  String waitingBody(String device) {
    return 'Em $device, escolha compartilhar a tela inteira e toque em Iniciar.';
  }

  @override
  String startingTitle(String device) {
    return '$device disse sim';
  }

  @override
  String get startingBody => 'Aguardando a primeira imagem…';

  @override
  String screenOffTitle(String device) {
    return 'A tela de $device está apagada';
  }

  @override
  String screenOffBody(String device) {
    return 'Ative $device para ver de novo.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device disse não';
  }

  @override
  String endDeniedBody(String device) {
    return 'Alguém tocou em Cancelar em $device.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Ninguém respondeu em $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'A pergunta fica em $device por um minuto. Ative $device e pergunte de novo.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device já está compartilhando a tela';
  }

  @override
  String get endBusyBody =>
      'Um celular compartilha a tela com um dispositivo por vez. Pare o outro primeiro.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device não pode compartilhar a tela';
  }

  @override
  String get endUnsupportedBody =>
      'Para mostrar uma tela, é preciso um celular Android com o Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'O compartilhamento de tela está desativado em $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Em $device: abra o Ferret → Configurações → Para o seu computador e ative Deixar meus computadores pedirem para ver esta tela. Depois abra $_temp0 lá e veja se ele pode pedir.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device não conseguiu mostrar a pergunta';
  }

  @override
  String endCannotAskBody(String device) {
    return 'Em $device: abra o Ferret ou permita as notificações dele. Depois pergunte de novo.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device precisa de uma versão mais nova do Ferret';
  }

  @override
  String endVersionBody(String device) {
    return 'Atualize o Ferret em $device e tente novamente.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device não consegue enviar uma imagem que $_temp0 possa mostrar';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Atualize o Ferret em $device e $_temp0 e tente novamente.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device não está conectado';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Em $device: abra o Ferret. Está na mesma rede Wi-Fi que $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device não respondeu';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'Em $device: abra o Ferret. Depois tente novamente.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Interrompido em $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Alguém tocou em Parar em $device.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device parou de compartilhar';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'O Android para de compartilhar quando $device é bloqueado ou quando alguém interrompe pela barra de status. Desbloqueie $device e mostre de novo.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'A conexão com $device foi perdida';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Veja se $device está ligado e na mesma rede Wi-Fi que $_temp0.';
  }

  @override
  String get endFailedTitle => 'A imagem parou';

  @override
  String endFailedBody(String device) {
    return '$device não conseguiu capturar a tela.';
  }

  @override
  String get endDecoderFailedTitle =>
      'Este computador não conseguiu mostrar a imagem';

  @override
  String endDecoderFailedBody(String device) {
    return 'O vídeo de $device não rodou aqui.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Este computador ainda não consegue reproduzir o vídeo';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Para mostrar $device aqui, instale $package e tente de novo.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Para mostrar $device aqui, o Windows precisa do Media Feature Pack. Windows 11: Configurações → Sistema → Recursos opcionais → Exibir recursos. Windows 10: Configurações → Aplicativos → Aplicativos e recursos → Recursos opcionais → Adicionar um recurso. Instale, reinicie o PC e tente de novo.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perdidos',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Mostrando a tela de $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Compartilhando a tela com $device';
  }

  @override
  String sharingBody(String time) {
    return 'Tudo nesta tela está visível lá. Desde $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device quer ver esta tela';
  }

  @override
  String get askingBody =>
      'Responda ao aviso do Android. Se não aparecer, toque na notificação do Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return '$device viu a tela $_temp0 por $duration às $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Você viu a tela de $device por $duration às $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => 'Toque para responder';

  @override
  String get noticeAskChannel => 'Pedidos de compartilhamento de tela';

  @override
  String get noticeSharingBody => 'Tudo nesta tela está visível lá';

  @override
  String get noticeSharingChannel => 'Compartilhamento de tela';

  @override
  String get settingsAllow =>
      'Deixar meus computadores pedirem para ver esta tela';

  @override
  String get settingsAllowBody =>
      'O Android pergunta toda vez. Nada é compartilhado antes de você dizer sim.';

  @override
  String sharingTitleSound(String device) {
    return 'Compartilhando tela e som com $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Tudo nesta tela está visível lá, com som. Desde $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Tudo nesta tela está visível lá, com som';

  @override
  String get settingsSendSound => 'Enviar o som também';

  @override
  String get settingsSendSoundBody =>
      'Os computadores que mostram esta tela também ouvem o que ela toca: música, vídeos, jogos. Só enquanto a tela é compartilhada, e nunca o microfone. Alguns apps bloqueiam isso e ficam em silêncio.';

  @override
  String get settingsSendSoundPermission =>
      'O Android chama esta permissão de “gravar áudio” e a coloca em Microfone. O Ferret só captura o que o celular reproduz.';

  @override
  String get settingsSendSoundDenied =>
      'O Android não permitiu. Para mudar isso, abra o Ferret nas configurações de apps do Android e vá em Permissões → Microfone.';

  @override
  String get settingsSendSoundUnsupported =>
      'Enviar o som exige Android 10 ou mais recente.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Este tablet',
        'other': 'Este celular',
      },
    );
    return '$_temp0 não pode capturar a própria tela';
  }

  @override
  String get settingsHistoryTitle => 'Histórico';

  @override
  String get settingsHistoryEmptyShared => 'Ninguém viu esta tela ainda.';

  @override
  String get clearHistory => 'Limpar histórico';

  @override
  String get settingsPerDevice =>
      'Para impedir que um computador peça, abra-o na tela inicial.';

  @override
  String get summaryOff => 'Desativado';

  @override
  String get summaryAsks => 'Pergunta toda vez';

  @override
  String get summaryCantCapture => 'Não pode capturar';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Pedir para ver a tela $_temp0';
  }

  @override
  String get permissionAskOff =>
      'A tela está desativada para todos os computadores. Ative em Configurações → Para o seu computador.';

  @override
  String healthAsks(String device) {
    return 'Pergunta em $device toda vez';
  }

  @override
  String get healthTryAgainHelp => 'Escolha Mostrar tela para tentar de novo.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'Desativado $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Abra Configurações → Para o seu computador e ative Deixar meus computadores pedirem para ver esta tela.';

  @override
  String healthShareBlocked(String device) {
    return 'Desativado para $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Ative Pedir para ver a tela $_temp0 para $device, mais abaixo nesta página.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Vê a tela $_temp0 agora';
  }

  @override
  String get healthShareAsks => 'Pergunta toda vez';

  @override
  String get healthViewing => 'Mostrando a tela dele aqui';

  @override
  String healthTurnedOff(String device) {
    return 'Desativado em $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device não pode compartilhar a tela';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device não conseguiu mostrar a pergunta';
  }

  @override
  String healthFailed(String device) {
    return '$device não conseguiu capturar a tela';
  }

  @override
  String get healthDecoderFailed =>
      'Este computador não conseguiu mostrar a imagem';

  @override
  String get healthDecoderMissing =>
      'Este computador precisa primeiro de um decodificador de vídeo';

  @override
  String get targetCable => 'Cabo';

  @override
  String get targetWireless => 'Depuração por Wi-Fi';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Instale as ferramentas de plataforma do Android (elas incluem o adb) $_temp0. Esta página avança sozinha.';
  }

  @override
  String get setupDownloadToolTitle =>
      'Baixar a ferramenta auxiliar do Android';

  @override
  String get setupDownloadToolBody =>
      'O Ferret baixa as ferramentas de plataforma do Android do Google, cerca de 16 MB, uma vez.';

  @override
  String get download => 'Baixar';

  @override
  String get downloading => 'Baixando…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'O download não terminou. Verifique a conexão com a internet $_temp0 e tente novamente.';
  }

  @override
  String get setupStartToolTitle => 'Iniciar a ferramenta auxiliar do Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'O Ferret não tem permissão para iniciar o adb $_temp0. Abra o Android Studio ou execute adb start-server no Terminal. Esta página avança sozinha.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'O Ferret precisa da sua permissão $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return 'Permita o Ferret em Rede Local nos ajustes de privacidade $_temp0.';
  }

  @override
  String get buttonBack => 'Voltar';

  @override
  String get buttonHome => 'Início';

  @override
  String get buttonRecents => 'Recentes';

  @override
  String get receiverAirplayTitle => 'Mostrar aqui as telas de iPhone e iPad';

  @override
  String get receiverAirplayBody =>
      'Este computador aparece em Espelhamento de Tela na Central de Controle do iPhone. Você é perguntado antes de qualquer coisa aparecer.';

  @override
  String get receiverOtherTitle =>
      'Deixar outros dispositivos enviarem a tela para cá';

  @override
  String get receiverOtherBody =>
      'Você é perguntado antes de qualquer coisa aparecer.';

  @override
  String allowTitle(String device) {
    return '$device quer mostrar a tela aqui';
  }

  @override
  String get allow => 'Mostrar';

  @override
  String get dontAllow => 'Não permitir';

  @override
  String get close => 'Fechar';

  @override
  String get showAgain => 'Mostrar de novo';

  @override
  String get askAgain => 'Perguntar de novo';

  @override
  String askAgainIn(String time) {
    return 'Você pode perguntar de novo em $time.';
  }

  @override
  String get how => 'Como';

  @override
  String get why => 'Por quê?';

  @override
  String get wake => 'Reativar';

  @override
  String get notMine => 'Não é meu';

  @override
  String get showIt => 'Mostrar';

  @override
  String startingCableTitle(String device) {
    return 'Mostrando $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'Nada em $device? Abra a notificação do Ferret.';
  }

  @override
  String get waitingWhy =>
      'O Android pergunta toda vez. O Ferret não pode pular isso, e não pularia.';

  @override
  String timeLeft(String time) {
    return 'Faltam $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Reconectando a $device…';
  }

  @override
  String lostTitle(String device) {
    return '$device foi perdido';
  }

  @override
  String lostBody(String device) {
    return 'Isso continua quando $device voltar.';
  }

  @override
  String lostCableBody(String device) {
    return 'Conecte $device de novo. A imagem volta sozinha.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Isso começa sozinho quando $device conectar.';
  }

  @override
  String get orDivider => 'ou';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Conecte $device a $_temp0';
  }

  @override
  String get plugInBody => 'Você também pode clicar e digitar nele.';

  @override
  String get buttonRotate => 'Girar';

  @override
  String get buttonKeyboard => 'Teclado';

  @override
  String get buttonScreenshot => 'Captura de tela';

  @override
  String screenshotSaved(String folder) {
    return 'Salvo em $folder';
  }

  @override
  String get screenshotFailed => 'Não foi possível salvar a captura de tela.';

  @override
  String get showInFinder => 'Mostrar no Finder';

  @override
  String get showInFolder => 'Mostrar na pasta';

  @override
  String get buttonNotifications => 'Painel de notificações';

  @override
  String get buttonVolumeUp => 'Aumentar volume';

  @override
  String get buttonVolumeDown => 'Diminuir volume';

  @override
  String get buttonPower => 'Liga/Desliga';

  @override
  String get more => 'Mais';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'clique com o botão direito';

  @override
  String get keyMiddleClick => 'clique com o botão do meio';

  @override
  String get viewOnly => 'Só visualização';

  @override
  String viewOnlyBody(String device) {
    return '$device compartilha a imagem, não os controles. Para clicar e digitar, conecte o cabo.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'Um iPhone ou iPad compartilha a imagem, não os controles.';

  @override
  String get controlWithCable => 'Controlar pelo cabo';

  @override
  String get viewOnlyToast => 'Só visualização.';

  @override
  String get keepToolbar => 'Manter a barra de ferramentas visível';

  @override
  String get phoneScreenOff => 'Tela do celular desligada';

  @override
  String get soundTitle => 'Som';

  @override
  String get soundDetailHere => 'Aqui';

  @override
  String get soundDetailThere => 'No celular';

  @override
  String get soundDetailNone => 'Nenhum';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Neste Mac',
        'windows': 'Neste PC',
        'other': 'Neste computador',
      },
    );
    return '$_temp0';
  }

  @override
  String soundThere(String device) {
    return 'Em $device';
  }

  @override
  String get soundVolume => 'Volume';

  @override
  String soundMovesNote(String device) {
    return '$device fica em silêncio enquanto o som toca aqui.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device também continua tocando: abaixe o volume dele para ouvir só aqui. Apps que bloqueiam a captura, como alguns apps de vídeo, ficam em silêncio.';
  }

  @override
  String soundNextTime(String device) {
    return '$device precisa dizer sim de novo, então o som começa na próxima vez.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device não está enviando o som. No celular, abra o Ferret, depois Configurações → Tela, e ative Enviar o som também.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device não pode enviar o som. Isso exige Android 11 ou mais recente e a tela desbloqueada quando a imagem começa.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device não pode enviar o som. Isso exige Android 10 ou mais recente e o Ferret mais recente nele.';
  }

  @override
  String soundFailed(String device) {
    return '$device não conseguiu capturar o som. Pare e mostre a tela de novo.';
  }

  @override
  String get soundNoOutput =>
      'Este computador não conseguiu tocar o som. Verifique a saída de som dele.';

  @override
  String get soundAirplay =>
      'O som pelo AirPlay ainda não está disponível aqui. Ele continua no iPhone.';

  @override
  String get soundWaiting => 'Aguardando o som…';

  @override
  String get qualityGood => 'Boa';

  @override
  String get qualitySlow => 'Lenta';

  @override
  String get qualityPoor => 'Ruim';

  @override
  String get pictureTitle => 'Imagem';

  @override
  String pictureTooltip(String quality) {
    return 'Imagem: $quality';
  }

  @override
  String get presetAuto => 'Automática';

  @override
  String get presetAutoBody => 'O Ferret se adapta';

  @override
  String get presetSharp => 'Nítida';

  @override
  String get presetSharpBody => 'Tamanho total';

  @override
  String get presetFast => 'Rápida';

  @override
  String get presetFastBody => 'Menor e fluida';

  @override
  String get presetRestarts => 'Mudar isso reinicia a imagem.';

  @override
  String presetNextTime(String device) {
    return '$device precisa dizer sim de novo para uma mudança, então ela vale na próxima vez.';
  }

  @override
  String get presetAirplay => 'O iPhone escolhe a qualidade.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'Imagem básica $_temp0 por enquanto (cerca de 10 por segundo).';
  }

  @override
  String get details => 'Detalhes';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Cabo';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Mostrando pelo cabo.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Pelo cabo, $device não pergunta toda vez. Faça isso só com o seu próprio celular.';
  }

  @override
  String noticeSlow(String device) {
    return 'Conexão lenta com $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Conexão lenta com $device. Chegue mais perto do Wi-Fi ou conecte o cabo.';
  }

  @override
  String get useFast => 'Usar Rápida';

  @override
  String get textFieldHint => 'Digite ou cole e pressione Enter';

  @override
  String get send => 'Enviar';

  @override
  String replaceTitle(String current, String next) {
    return 'Parar de mostrar $current e mostrar $next?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Mostrar $device';
  }

  @override
  String leaveTitle(String device) {
    return 'Parar de mostrar $device?';
  }

  @override
  String get leaveBody =>
      'Sair desta página interrompe o compartilhamento nos dois dispositivos.';

  @override
  String get keepShowing => 'Continuar mostrando';

  @override
  String setupTitle(String device) {
    return 'Mostrar $device com um cabo';
  }

  @override
  String get setupSubtitle => 'Não precisa de app no celular.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Conecte o celular a $_temp0';
  }

  @override
  String get stepDebugging => 'Ative a depuração USB';

  @override
  String get stepDebuggingOn => 'No celular:';

  @override
  String get stepDebugging1 => 'Configurações → Sobre o telefone';

  @override
  String get stepDebugging2 => 'Toque 7 vezes em Número da versão';

  @override
  String get stepDebugging3 =>
      'Configurações → Sistema → Opções do desenvolvedor → Depuração USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, outras';

  @override
  String get brandsBody =>
      'Samsung: o Número da versão fica em Sobre o telefone → Informações do software.\nXiaomi: toque na versão do sistema em vez de Número da versão e ative também a depuração USB (configurações de segurança), ou os cliques não vão funcionar.\nQualquer outro celular: procure Número da versão nas Configurações.';

  @override
  String get stepAllow => 'Toque em Permitir no celular';

  @override
  String stepAllowNamed(String device) {
    return 'Em $device: toque em Permitir. Marque Sempre permitir neste computador.';
  }

  @override
  String get setupWaiting => 'Aguardando o celular…';

  @override
  String get setupCables => 'Muitos cabos só carregam. Tente outro.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Depois de permitido, $_temp0 pode ver e controlar o celular sem perguntar. Faça isso só com o seu próprio celular.';
  }

  @override
  String get setupUnsupported =>
      'Este computador não pode mostrar um celular por cabo.';

  @override
  String airplayOn(String device) {
    return 'Em $device:';
  }

  @override
  String get airplayStep1 =>
      'Abra a Central de Controle (deslize para baixo a partir do canto superior direito)';

  @override
  String get airplayStep2 => 'Toque em Espelhamento de Tela';

  @override
  String airplayStep3(String computer) {
    return 'Escolha “$computer”';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Escutando… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Só visualização. Sem som. Beta: uma atualização do iOS pode quebrar isso.';

  @override
  String get airplayMacTitle => 'Os Macs já fazem isso';

  @override
  String airplayMacBody(String device) {
    return 'Em $device, escolha este Mac em Espelhamento de Tela ou use o Espelhamento do iPhone.';
  }

  @override
  String get useFerretAnyway => 'Usar o Ferret mesmo assim';

  @override
  String airplayConnecting(String device) {
    return '$device está conectando';
  }

  @override
  String get airplayConnectingBody =>
      'O nome é como o dispositivo chama a si mesmo. Diga sim só se for seu.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Ninguém escolheu $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'O Ferret escutou por dois minutos e parou.';

  @override
  String get listenAgain => 'Escutar de novo';

  @override
  String viewingDetail(String time, String way) {
    return 'Desde $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Perguntando a $device…';
  }

  @override
  String get lookForCableTitle => 'Procurar celulares com cabo';

  @override
  String get lookForCableBody =>
      'Mostra qualquer celular Android conectado com a depuração USB ativada.';

  @override
  String get summaryCable => 'Procura um cabo';

  @override
  String sharingReconnecting(String device) {
    return '$device caiu. Aguardando um instante para ele voltar.';
  }

  @override
  String get endStoppedHereTitle => 'Interrompido';

  @override
  String endStoppedHereBody(String device) {
    return '$device não compartilha mais a tela.';
  }

  @override
  String get allowNoticeBody => 'Diga sim só se for seu.';

  @override
  String get controlAsk => 'Controlar';

  @override
  String get controlAsking => 'Perguntando…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Em $device, toque em Uma vez ou Sempre para deixar $_temp0 clicar e digitar lá.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Agora você pode clicar e digitar em $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device disse não ao controle. Você ainda pode assistir.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Ninguém respondeu em $device. Clique em Controlar para perguntar de novo.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device interrompeu o controle. Você ainda pode assistir.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Para clicar e digitar pelo Wi-Fi, ative o controle do Ferret em $device: abra o Ferret lá e vá em Configurações → Para o seu computador.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Deixar $computer controlar $phone enquanto mostra a tela?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Deixar $computer controlar $phone?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Enquanto mostra esta tela, $computer pode tocar, deslizar e digitar aqui, até você interromper.';
  }

  @override
  String get controlAlways => 'Sempre';

  @override
  String get controlOnce => 'Uma vez';

  @override
  String get controlNo => 'Não';

  @override
  String controlledTitle(String computer) {
    return 'Sendo controlado por $computer';
  }

  @override
  String get controlledBody =>
      'Ele pode tocar e digitar aqui enquanto mostra esta tela.';

  @override
  String get controlStop => 'Parar controle';

  @override
  String get controlStopSharing => 'Parar de compartilhar';

  @override
  String get noticeControlChannel => 'Controle por um computador';

  @override
  String get settingsControlTitle => 'Controle por um computador';

  @override
  String get settingsControlPowerUps =>
      'Um computador que mostra esta tela pode tocar e digitar aqui, pelos Recursos extras. Ele pergunta antes.';

  @override
  String get settingsControlService =>
      'O controle do Ferret está ativado. Um computador que mostra esta tela pode tocar e digitar aqui depois de perguntar a você.';

  @override
  String get settingsControlOff =>
      'Para deixar um computador que mostra esta tela tocar e digitar aqui, ative o controle do Ferret nas configurações de Acessibilidade do Android.';

  @override
  String get settingsControlTurnOn => 'Ativar o controle do Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Ativar controle…';

  @override
  String get settingsControlOpen => 'Configurações de Acessibilidade';

  @override
  String get settingsControlOpenShort => 'Abrir configurações';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count computadores controlam',
      one: '1 computador controla',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return '$_temp0 $_temp1 sem perguntar.';
  }

  @override
  String get settingsControlAskAgain => 'Perguntar toda vez';

  @override
  String get controlDisclosureTitle => 'Ativar o controle do Ferret?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'O controle do Ferret é um serviço de acessibilidade do Android. Com ele, um computador que você pareou pode tocar, deslizar, pressionar Voltar e Início e digitar $_temp0.\n\nEle só age enquanto você mostra esta tela para esse computador e disse sim ao controle. Uma notificação avisa o tempo todo, com o botão Parar.\n\nPara digitar, ele lê o campo de texto em que você digita. Não lê mais nada, não guarda nada e não envia nada para lugar nenhum.';
  }

  @override
  String get controlDisclosureSteps =>
      'Em seguida, em Acessibilidade, toque em Controle do Ferret e ative.';

  @override
  String get controlDisclosureOpen => 'Abrir configurações';

  @override
  String get notNow => 'Agora não';

  @override
  String useCamera(String device) {
    return 'Usar a câmera de $device';
  }

  @override
  String get useCameraShort => 'Usar câmera';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Câmera';
  }

  @override
  String get cameraSavePicture => 'Salvar uma imagem';

  @override
  String get cameraSwitch => 'Trocar de câmera';

  @override
  String get cameraUseAgain => 'Usar de novo';

  @override
  String get cameraPictureNote =>
      '720p a 30 quadros por segundo, como uma webcam.';

  @override
  String cameraWaitingBody(String device) {
    return 'Em $device, toque em Uma vez ou Sempre para ligar a câmera.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Nada em $device? Abra o Ferret lá.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Alguém tocou em Não em $device.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device está ocupado';
  }

  @override
  String get cameraBusyBody =>
      'A tela ou a câmera dele já está ligada para um dispositivo. Pare esse primeiro.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device não pode compartilhar a câmera';
  }

  @override
  String get cameraUnsupportedBody =>
      'Para usar a câmera de um celular, é preciso um celular Android com o Ferret mais recente.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'A câmera está desativada em $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Em $device: abra o Ferret → Configurações → Para o seu computador e ative Deixar meus computadores pedirem para usar esta câmera. Depois abra $_temp0 lá e veja se ele pode pedir.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device não conseguiu ligar a câmera';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'Em $device: abra o Ferret e permita a câmera. Depois pergunte de novo.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'A câmera de $device está desligada.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device desligou a câmera';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'O Android fechou a câmera ou outro app a pegou. Use de novo quando $device estiver pronto.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device não conseguiu iniciar a câmera.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Usando a câmera de $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Você usou a câmera de $device por $duration às $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return '$device usou a câmera $_temp0 por $duration às $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Parar de usar a câmera de $device?';
  }

  @override
  String get cameraLeaveBody => 'Sair desta página desliga a câmera.';

  @override
  String get cameraKeep => 'Manter ligada';

  @override
  String cameraAskTitle(String computer) {
    return '$computer quer usar sua câmera';
  }

  @override
  String get cameraAskBody =>
      'Ele vai ver pela câmera e ouvir pelo microfone, até você interromper.';

  @override
  String cameraOnTitle(String computer) {
    return 'Câmera ligada para $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return 'Ele vê e ouve por $_temp0. Desde $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Ele vê pela câmera $_temp0. O microfone está desligado. Desde $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return 'Ele vê e ouve por $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Ele vê pela câmera $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Câmera para um computador';

  @override
  String get settingsCameraTitle => 'Câmera para um computador';

  @override
  String get settingsCameraAllow =>
      'Deixar meus computadores pedirem para usar esta câmera';

  @override
  String get settingsCameraAllowBody =>
      'Você responde Uma vez, Sempre ou Não. Uma notificação com Parar fica na tela enquanto a câmera está ligada.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count computadores usam esta câmera sem perguntar.',
      one: '1 computador usa esta câmera sem perguntar.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Pedir para usar a câmera $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'A câmera está desativada para todos os computadores. Ative em Configurações → Para o seu computador.';

  @override
  String get cameraTitle => 'Câmera';

  @override
  String displayUse(String device) {
    return 'Usar $device como monitor';
  }

  @override
  String displayStopUsing(String device) {
    return 'Parar de usar $device como monitor';
  }

  @override
  String get displayUseShort => 'Usar como monitor';

  @override
  String get displayStopShort => 'Parar monitor';

  @override
  String displayAskingTitle(String device) {
    return 'Pedindo a $device para ser um monitor…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Alguém em $device precisa dizer sim lá.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Criando um monitor para $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deste Mac',
        'windows': 'deste PC',
        'other': 'deste computador',
      },
    );
    return '$device é um monitor $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Desde $time · Organize em Ajustes do Sistema → Telas';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device disse não a ser um monitor',
        'timedOut': 'Ninguém respondeu em $device',
        'busy': '$device já é o monitor de outro computador',
        'unsupported':
            '$device ainda não pode ser um monitor. Atualize o Ferret lá.',
        'notConnected': '$device não está conectado',
        'noAnswer': '$device não respondeu',
        'cannotExtend': 'Este Mac não pode criar um monitor extra. É preciso o macOS 12.3 ou mais recente.',
        'needsScreenRecording':
            'Permita o Ferret em Gravação de Tela para usar $device como monitor',
        'stoppedHere': 'Você parou de usar $device como monitor',
        'stoppedThere': '$device deixou de ser um monitor',
        'lostConnection': '$device foi perdido, então o monitor sumiu',
        'systemEnded': 'O macOS encerrou o monitor em $device',
        'other': 'O monitor em $device parou de funcionar',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Ajustes do Sistema → Privacidade e Segurança → Gravação de Tela. Ative o Ferret, depois feche e abra de novo. Opção esmaecida? Em um Mac de trabalho, quem decide é o pessoal de TI.';

  @override
  String get displayOpenSettings => 'Abrir Ajustes';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'android': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    return '$device quer usar $_temp0 como monitor';
  }

  @override
  String get displayAllowBody =>
      'Seu mouse e seu teclado vão funcionar na área de trabalho dele. Permita só se for seu.';

  @override
  String get displayAllow => 'Permitir';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Este Mac',
        'windows': 'Este PC',
        'android': 'Este celular',
        'tablet': 'Este tablet',
        'other': 'Este computador',
      },
    );
    return '$_temp0 é o monitor de $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Desde $time · Esc sai da tela cheia';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Monitor';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Conectando a $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device está criando um monitor do tamanho desta tela.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Monitor de $device';
  }

  @override
  String get displayEscHint => 'Esc sai da tela cheia';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'android': 'este celular',
        'tablet': 'este tablet',
        'other': 'este computador',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device parou de usar $_temp0 como monitor',
        'stoppedHere': 'Você deixou de ser o monitor de $device',
        'lostConnection': '$device foi perdido',
        'noAnswer': '$device não enviou o monitor',
        'denied': '$device retirou a oferta',
        'other': 'O monitor de $device parou de funcionar',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device ainda não aceita seus cliques: permita o Ferret em Acessibilidade lá.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Seus dedos vão funcionar como o mouse dele. Permita só se for seu.';

  @override
  String displayShowingSince(String time) {
    return 'Desde $time';
  }

  @override
  String get displayTouchHint =>
      'Toque para clicar · Segure para clicar com o botão direito · Dois dedos rolam';

  @override
  String displayHandleLabel(String device) {
    return 'Mostrar a barra do monitor de $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'Deixar de ser o monitor de $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'As janelas dele nesta tela voltam para $device.';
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
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Este tablet',
        'other': 'Este celular',
      },
    );
    return '$_temp0 é o monitor de $device';
  }

  @override
  String get displayingBody =>
      'Toque para ver de novo. Ele para sozinho após 10 minutos em segundo plano.';

  @override
  String get desktop => 'Desktop';

  @override
  String get openAppShort => 'Abrir app';

  @override
  String openAppOn(String device) {
    return 'Abrir um app de $device em uma janela';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Desktop';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key sai da tela cheia';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Pesquisar apps de $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Abertas em $device';
  }

  @override
  String get appKeepOnTop => 'Manter no topo';

  @override
  String appMoveToPhone(String device) {
    return 'Mover para $device';
  }

  @override
  String get appOpenOwnWindow => 'Abrir na sua própria janela';

  @override
  String get appMoveToDesktop => 'Mover para o Desktop';

  @override
  String get desktopFavourites => 'Favoritas';

  @override
  String get desktopRecent => 'Recentes';

  @override
  String get desktopAllApps => 'Todas as apps';

  @override
  String desktopNoResults(String query) {
    return 'Nenhuma app corresponde a “$query”';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Configurações';

  @override
  String get desktopSettingsApp => 'Configurações do Desktop';

  @override
  String get desktopWallpaperTracks => 'Trilha';

  @override
  String get desktopWallpaperPaws => 'Patinhas';

  @override
  String get desktopWallpaperRelay => 'Revezamento';

  @override
  String get desktopWallpaperOled => 'Preto (OLED)';

  @override
  String get desktopPhoneApps => 'Apps do celular';

  @override
  String get desktopAppSize => 'Tamanho dos apps';

  @override
  String get desktopAppSizeKeywords => 'escala zoom maior menor texto';

  @override
  String get desktopAppSizeNote =>
      'Os apps que você abrir daqui em diante terão o novo tamanho.';

  @override
  String get desktopPictures => 'Imagens';

  @override
  String get desktopAddFavourite => 'Adicionar às favoritas';

  @override
  String get desktopRemoveFavourite => 'Remover das favoritas';

  @override
  String desktopLoading(String device) {
    return 'A ver as apps de $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Conecte $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'O Desktop abre os apps do telefone pelo adb: um cabo USB com depuração USB, ou depuração sem fio na mesma rede Wi-Fi.';

  @override
  String get desktopNeedsAndroidTitle =>
      'O Desktop precisa do Android 10 ou mais recente';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device tem Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Nenhuma app encontrada';

  @override
  String desktopNoAppsBody(String device) {
    return 'Desbloqueie $device e tente de novo.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device não consegue enviar mais apps ao mesmo tempo';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Feche uma das janelas para abrir $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app voltou para $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'O Ferret não conseguiu trazê-lo para a frente. Abra-o nos apps recentes do telefone.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Os apps de $device estão no Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Clique em um para abri-lo em uma janela, ou pressione $keys para pesquisar todos.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Clique em um para abri-lo em uma janela, ou pesquise todos com a lupa.';

  @override
  String appOpening(String app) {
    return 'A abrir $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'A trazer $app de $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app ficou em $device';
  }

  @override
  String get appStayedBody =>
      'Alguns apps só abrem na tela do próprio telefone. Em tela dividida? Saia dela e tente de novo.';

  @override
  String appLockedTitle(String device) {
    return 'Desbloqueie $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app abre aqui assim que ele for desbloqueado.';
  }

  @override
  String get endPhoneLockedBody => 'Desbloqueie e tente de novo.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device não conseguiu enviar $app';
  }

  @override
  String get appFailedBody => 'Tente de novo, ou reinicie o telemóvel.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device já não está ligado';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Conecte de novo e abra $app outra vez.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Não foi possível ver as apps de $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Solte para enviar para $device';
  }

  @override
  String get dropHoverAdb =>
      'Apps (.apk) são instalados. Outros arquivos vão para Downloads.';

  @override
  String get dropHoverFerret =>
      'Os arquivos vão para onde o Ferret salva o que recebe. Para instalar apps, conecte um cabo ou ative a Depuração por Wi-Fi.';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Copiando $file para $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiando $count arquivos para $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Enviando $file para $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviando $count arquivos para $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Copiando $app para $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Instalando $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Instalando $app, $index de $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Instalando $app… Confira $device, ele pode estar perguntando algo.';
  }

  @override
  String appInstalled(String app) {
    return '$app instalado.';
  }

  @override
  String appUpdated(String app) {
    return '$app atualizado.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps instalados.',
      one: '1 app instalado.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed apps instalados',
      one: '1 app instalado',
    );
    return '$_temp0, $failed não.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device tem uma versão mais nova de $app. Os dados dela podem não funcionar com esta mais antiga.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device mantém a versão mais recente de $app. O Android só permite voltar a uma versão anterior em builds de teste.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app em $device vem de outra pessoa. Desinstale lá primeiro para instalar este. Isso apaga os dados do app, então faça um backup antes.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Sem espaço suficiente em $device para $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app não foi feito para $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app precisa de um Android mais novo.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device bloqueia instalações vindas de um computador.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Não foi possível instalar $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'O Android disse: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file está em Downloads em $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos estão em Downloads em $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'O Ferret ainda não instala arquivos .$extension. Ele está em Downloads em $device.';
  }

  @override
  String get foldersNotYet => 'Ainda não dá para enviar pastas.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Não foi possível enviar $file para $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível enviar $count arquivos para $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file está em $device. Para instalar daqui, conecte um cabo ou ative a Depuração por Wi-Fi.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file enviado para $device.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos enviados para $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Tentar mesmo assim';

  @override
  String get openApp => 'Abrir';

  @override
  String get showDetails => 'Detalhes';

  @override
  String get showFailed => 'Mostrar';

  @override
  String get sendFile => 'Enviar arquivo…';

  @override
  String closeAppTitle(String app) {
    return 'Fechar $app?';
  }

  @override
  String closeAppBody(String device) {
    return 'Também fecha no $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Fechar $app';
  }

  @override
  String get dontAskAgain => 'Não perguntar de novo';

  @override
  String get forceStop => 'Forçar parada';

  @override
  String forceStopTitle(String app) {
    return 'Forçar a parada de $app?';
  }

  @override
  String forceStopBody(String device) {
    return 'Tudo o que ele faz no $device para, até em segundo plano. O que não foi salvo pode se perder.';
  }

  @override
  String get desktopAskBeforeClosing => 'Perguntar antes de fechar um app';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'fechar sair parar confirmar janela';

  @override
  String get desktopOpenInWindow => 'Abrir em uma janela';
}
