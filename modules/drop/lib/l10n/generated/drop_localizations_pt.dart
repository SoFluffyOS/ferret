// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class DropLocalizationsPt extends DropLocalizations {
  DropLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Arquivos';

  @override
  String get cardEmpty =>
      'Solte arquivos aqui para enviá-los aos seus dispositivos.';

  @override
  String get cardEmptyPhone =>
      'Envie fotos e arquivos para seus outros dispositivos.';

  @override
  String get otherApps => 'Deixar outros celulares enviarem arquivos para você';

  @override
  String get sendFiles => 'Enviar arquivos';

  @override
  String activityFrom(String what, String device) {
    return '$what de $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what para $device';
  }

  @override
  String get activityText => 'Texto';

  @override
  String activitySavedTo(String folder) {
    return 'Salvo em $folder';
  }

  @override
  String get activitySaved => 'Salvo';

  @override
  String get activitySent => 'Enviado';

  @override
  String activityProgress(String done, String total) {
    return '$done de $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done de $total · faltam $eta';
  }

  @override
  String get activityWaiting => 'Aguardando resposta…';

  @override
  String activityOffer(String device) {
    return '$device quer enviar';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Mostrar no Finder';

  @override
  String get guestTitle => 'Receber um arquivo pelo Quick Share ou LocalSend';

  @override
  String get guestTitleLocalSend => 'Receber um arquivo pelo LocalSend';

  @override
  String get guestBody =>
      'Alguém que não está pareado pode enviar um arquivo para cá pelo Quick Share, LocalSend ou Ferret. Não vê mais nada aqui. Fecha depois de 10 minutos ou assim que o arquivo chegar.';

  @override
  String get guestBodyLocalSend =>
      'Alguém que não está pareado pode enviar um arquivo para cá pelo LocalSend ou Ferret. Não vê mais nada aqui. Fecha depois de 10 minutos ou assim que o arquivo chegar.';

  @override
  String get guestBodyFerret =>
      'Alguém que não está pareado pode enviar um arquivo para cá pelo Ferret. Não vê mais nada aqui. Fecha depois de 10 minutos ou assim que o arquivo chegar.';

  @override
  String get guestBodyQuickShare =>
      'Alguém que não está pareado pode enviar um arquivo para cá pelo Quick Share ou Ferret. Não vê mais nada aqui. Fecha depois de 10 minutos ou assim que o arquivo chegar.';

  @override
  String get guestTitleQuickShare => 'Receber um arquivo pelo Quick Share';

  @override
  String get guestTitleFerret => 'Receber um arquivo pelo Ferret';

  @override
  String get guestAction => 'Permitir uma vez';

  @override
  String get guestWaiting =>
      'Aberto para um arquivo de um convidado. No dispositivo dele, a pessoa escolhe o nome abaixo, e você diz sim primeiro. Fecha quando o arquivo chegar.';

  @override
  String get guestUnseen =>
      'Não aparece para a pessoa? Redes Wi-Fi de hotel e de visitantes costumam separar os dispositivos. Tente o ponto de acesso de um celular.';

  @override
  String get clearFinished => 'Limpar concluídos';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Texto';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Aguardando $device aceitar…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device quer enviar isto';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'Para $device · $done de $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'De $device · $done de $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/s · faltam $eta';
  }

  @override
  String get statusVerifying => 'Verificando o arquivo…';

  @override
  String statusSent(String device) {
    return 'Enviado para $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Salvo ✓ · de $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'De $device';
  }

  @override
  String get statusCancelled => 'Cancelado';

  @override
  String get statusDeclined => 'Recusado';

  @override
  String failureDeclined(String device) {
    return '$device recusou.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device não respondeu a tempo.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device ficou offline. Continua quando $device voltar.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device ficou offline. Continua quando $device voltar.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'Pausado em $done de $total. Continua quando $device voltar.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Aguardando $device. Continua assim que $device voltar.';
  }

  @override
  String noticePaused(String device) {
    return 'Pausado com $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device não está conectado. Em $device: abra o Ferret e tente novamente aqui.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device precisa de um Ferret mais recente para receber arquivos.';
  }

  @override
  String get failureStorage =>
      'Não foi possível salvar o arquivo. Verifique o espaço livre e a pasta de recebidos.';

  @override
  String failureStorageSending(String device) {
    return '$device não conseguiu salvar o arquivo. Pode estar sem espaço.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Espaço insuficiente para $name: precisa de $needed, há $free livres';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device está sem espaço: precisa de $needed, há $free livres';
  }

  @override
  String get actionStorageSettings => 'Abrir Configurações';

  @override
  String get failureChecksum => 'O arquivo chegou danificado.';

  @override
  String get failureSourceChanged =>
      'O arquivo mudou ou foi movido durante o envio.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device cancelou.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device perdeu o rastro deste envio. Envie novamente.';
  }

  @override
  String failureProtocol(String device) {
    return 'Algo deu errado com $device.';
  }

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionReveal => 'Mostrar na pasta';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get actionResume => 'Retomar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionAccept => 'Aceitar';

  @override
  String get actionDecline => 'Recusar';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionDismiss => 'Dispensar';

  @override
  String noticeSending(String device) {
    return 'Enviando para $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Recebendo de $device';
  }

  @override
  String noticeSent(String device) {
    return 'Enviado para $device';
  }

  @override
  String noticeText(String device) {
    return 'Texto de $device';
  }

  @override
  String noticeFailed(String device) {
    return 'O envio com $device foi interrompido';
  }

  @override
  String noticeOffer(String device) {
    return '$device quer enviar algo para você';
  }

  @override
  String get noticeNoDevice => 'Nenhum dispositivo para enviar';

  @override
  String get noticeNoDeviceBody =>
      'Abra o Ferret em um dos seus dispositivos e tente novamente.';

  @override
  String get noticeNothing => 'Nada para enviar';

  @override
  String get noticeNothingBody =>
      'Ainda não dá para enviar pastas. Escolha os arquivos dentro dela.';

  @override
  String get pickerTitle => 'Enviar para qual dispositivo?';

  @override
  String get settingsReceiveFolder => 'Pasta de recebidos';

  @override
  String get settingsChange => 'Alterar…';

  @override
  String get settingsUseDefault => 'Usar padrão';

  @override
  String get settingsFolderName => 'Nome da pasta em Downloads';

  @override
  String get settingsSave => 'Salvar';

  @override
  String get settingsAutoAccept => 'Aceitar dos meus dispositivos';

  @override
  String get settingsAutoAcceptBody =>
      'Arquivos dos seus dispositivos pareados vão direto para a pasta de recebidos. Desative para aprovar cada um.';

  @override
  String failurePinRequired(String device) {
    return '$device pede um PIN. Peça ao dono dele e digite aqui.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'PINs errados demais para $device. Aguarde um instante e tente novamente.';
  }

  @override
  String failureBusy(String device) {
    return '$device está ocupado com outro envio. Tente novamente quando terminar.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Não foi possível alcançar $device. Em $device: deixe o LocalSend aberto, na mesma rede Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device não é o dispositivo que disse ser. Nada foi enviado.';
  }

  @override
  String get actionEnterPin => 'Digitar PIN';

  @override
  String pinTitle(String device) {
    return 'PIN de $device';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'Enviar';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Impressão digital $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count',
    );
    return '$names e $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '1 arquivo',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device não está pareado com o Ferret. Aceite só se você estiver esperando.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Procurando dispositivos com LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'Nenhum dispositivo com LocalSend encontrado. No outro dispositivo: abra o LocalSend, na mesma rede Wi-Fi.';

  @override
  String get pickerNoDevices => 'Nenhum dos seus dispositivos está conectado.';

  @override
  String get pickerSearchAgain => 'Procurar novamente';

  @override
  String get pickerLinkTitle => 'Enviar o link para qual dispositivo?';

  @override
  String get pickerOpenTitle => 'Ou abrir lá';

  @override
  String pickerOpenOn(String device) {
    return 'Abrir em $device';
  }

  @override
  String noticeGone(String device) {
    return 'Não foi possível encontrar $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'Em $device: abra o LocalSend e envie novamente.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Deixe dispositivos com o app LocalSend enviarem para cá.';

  @override
  String get receiveStarting => 'Ativando…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Visível como $alias · faltam $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Visível como $alias · sempre ativo';
  }

  @override
  String get receiveCannotListen =>
      'Não foi possível iniciar. Um firewall ou outro app pode estar bloqueando.';

  @override
  String get receiveNoIdentity =>
      'Não foi possível preparar este dispositivo para o LocalSend.';

  @override
  String get receiveTurnOn => 'Permitir por 10 min';

  @override
  String get receiveTryAgain => 'Tentar novamente';

  @override
  String get receiveStop => 'Parar';

  @override
  String get settingsLocalSend => 'Funcionar com o LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Envie arquivos para dispositivos com o app LocalSend e receba deles quando você ativar. Cada arquivo do LocalSend pede permissão antes.';

  @override
  String get settingsReceiveAlways => 'Sempre receber do LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Mantém este dispositivo visível para dispositivos LocalSend na sua rede, também após reiniciar. Desativado, fica visível por 10 minutos quando você pedir.';

  @override
  String failureConnectionLost(String device) {
    return 'A conexão com $device caiu. Em $device: envie novamente.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Algo deu errado com $device. Em $device: envie novamente.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. Ele deve ser igual ao de $device.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Código $code. Ele precisa ser igual ao de $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Código $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Confira se $device mostra o código $code.';
  }

  @override
  String get pickerGuest => 'Ferret, não pareado';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Deixe celulares Android sem o Ferret enviarem para cá.';

  @override
  String get quickShareFinishing =>
      'Não está mais visível. Concluindo um envio…';

  @override
  String get quickShareCannotAdvertise =>
      'Não foi possível ficar visível. Um firewall ou VPN pode estar bloqueando.';

  @override
  String get quickShareTurnOn => 'Mostrar por 10 min';

  @override
  String get settingsQuickShare => 'Funcionar com o Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Celulares Android podem enviar arquivos para este dispositivo com o Quick Share enquanto você o deixa visível. Cada arquivo pede permissão antes.';

  @override
  String get healthOk => 'Nada enviado ainda';

  @override
  String healthArrive(String folder) {
    return 'Chegam em $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name recebeu a última coisa que você enviou';
  }

  @override
  String healthLastReceived(String name) {
    return 'A última coisa que $name enviou chegou';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name recusou a última coisa que você enviou';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Você recusou a última coisa que $name enviou';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name cancelou o último envio';
  }

  @override
  String get healthCancelledHere => 'Você cancelou o último envio';

  @override
  String healthNoAnswerThere(String name) {
    return '$name não respondeu na última vez que você enviou';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'A última coisa que $name enviou não foi aceita a tempo';
  }

  @override
  String get healthSendAgain => 'Envie os arquivos novamente daqui.';

  @override
  String healthSendAgainThere(String name) {
    return 'Em $name: envie os arquivos novamente.';
  }

  @override
  String summaryFolder(String folder) {
    return 'Para $folder';
  }

  @override
  String get summaryOff => 'Desativado';

  @override
  String get summaryAlwaysReceives => 'Sempre recebe';

  @override
  String get summaryReceivingNow => 'Recebendo agora';

  @override
  String get summaryReceivesOnAsk => 'Recebe quando você permite';

  @override
  String get summaryCannotReceive => 'Não pode receber agora';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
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
  String filesDropHere(String device) {
    return 'Solte arquivos aqui para enviá-los para $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Escolha fotos e arquivos para enviar para $device.';
  }

  @override
  String get filesChoose => 'Escolher arquivos…';

  @override
  String filesOffline(String device) {
    return '$device não está conectado. Envie arquivos quando ele estiver.';
  }

  @override
  String get filesRecent => 'Enviados e recebidos';

  @override
  String filesNone(String device) {
    return 'Os arquivos que você envia para $device e os que ele envia para você aparecem aqui.';
  }

  @override
  String get back => 'Voltar';

  @override
  String progressWeak(String progress) {
    return 'Conexão fraca · $progress';
  }

  @override
  String get actionTryAll => 'Tentar todos novamente';

  @override
  String failureFoldersUnsupported(String device) {
    return 'O Ferret de $device é antigo demais para pastas. Atualize-o ou envie os arquivos.';
  }

  @override
  String get actionSendLoose => 'Enviar os arquivos';

  @override
  String get filesChooseFolder => 'Escolher uma pasta…';

  @override
  String get sendFolder => 'Enviar uma pasta';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total arquivos',
      one: '1 arquivo',
    );
    return '$done de $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count links ou arquivos especiais ficaram de fora',
      one: '1 link ou arquivo especial ficou de fora',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'Arquivos › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste iPad',
        'other': 'neste iPhone',
      },
    );
    return 'Mantenha o Ferret aberto $_temp0 enquanto eles enviam.';
  }

  @override
  String get heldTitle =>
      'Enviar o que chegou enquanto o Ferret estava bloqueado?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count itens foram compartilhados com o Ferret enquanto ele estava bloqueado.',
      one: '1 item foi compartilhado com o Ferret enquanto ele estava bloqueado.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Enviar';

  @override
  String get heldDiscard => 'Descartar';
}
