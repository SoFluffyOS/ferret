// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class UpdatesLocalizationsPt extends UpdatesLocalizations {
  UpdatesLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Atualizações';

  @override
  String get checkSwitch => 'Buscar atualizações';

  @override
  String get checkSwitchBody =>
      'Uma vez por dia, o Ferret pergunta ao GitHub qual é a versão mais recente. Ele não envia nada sobre você nem sobre seus dispositivos.';

  @override
  String get betaSwitch => 'Incluir versões beta';

  @override
  String get betaSwitchBody =>
      'Experimente o que vem por aí antes de todo mundo. As versões beta podem ter arestas.';

  @override
  String get checkNow => 'Buscar agora';

  @override
  String get checkNowTooltip =>
      'Perguntar ao GitHub a versão mais recente do Ferret agora';

  @override
  String get checking => 'Buscando…';

  @override
  String upToDate(String version) {
    return 'O Ferret $version é a versão mais recente.';
  }

  @override
  String get checkFailed =>
      'Não foi possível alcançar o GitHub. Tente novamente mais tarde. Em uma rede de trabalho, um proxy ou firewall pode estar bloqueando.';

  @override
  String statusOff(String version) {
    return 'O Ferret não busca atualizações. Você tem a versão $version.';
  }

  @override
  String ready(String version) {
    return 'O Ferret $version está pronto';
  }

  @override
  String readyOut(String version) {
    return 'O Ferret $version foi lançado';
  }

  @override
  String youHave(String version) {
    return 'Você tem a versão $version';
  }

  @override
  String get packageManager =>
      'Atualize pelo gerenciador de pacotes ou pela central de programas.';

  @override
  String get manualInstall => 'Baixe pelo site para instalar.';

  @override
  String get install => 'Instalar';

  @override
  String installTooltip(String version) {
    return 'Baixar, verificar e instalar o Ferret $version, e depois reiniciar';
  }

  @override
  String get whatsNew => 'Novidades';

  @override
  String whatsNewTitle(String version) {
    return 'Novidades do Ferret $version';
  }

  @override
  String get noNotes => 'Esta versão veio sem notas.';

  @override
  String get later => 'Depois';

  @override
  String get close => 'Fechar';

  @override
  String get downloadPage => 'Página de download';

  @override
  String get downloadPageTooltip =>
      'Abrir a página de download do Ferret no navegador';

  @override
  String downloading(int percent) {
    return 'Baixando… $percent%';
  }

  @override
  String get downloadingNoSize => 'Baixando…';

  @override
  String get verifying => 'Verificando o download…';

  @override
  String get installing => 'Instalando…';

  @override
  String get restarting => 'O Ferret reinicia em instantes.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get notInstalled => 'Atualização não instalada';

  @override
  String get downloadFailed =>
      'O download não terminou. Verifique sua conexão e tente novamente.';

  @override
  String get noFile => 'Esta versão ainda não tem arquivo para este sistema.';

  @override
  String get checksumMissing =>
      'Esta versão não lista uma soma de verificação para o arquivo, então o Ferret não consegue verificá-lo. Nada foi instalado.';

  @override
  String get checksumMismatch =>
      'O download não corresponde à soma de verificação no GitHub, então pode estar danificado ou alterado. Nada foi instalado.';

  @override
  String get notSigned =>
      'O download não está assinado corretamente. Nada foi instalado.';

  @override
  String get wrongPublisher =>
      'O download não está assinado pelo desenvolvedor do Ferret. Nada foi instalado.';

  @override
  String get notNotarized =>
      'A Apple não verificou este download (ele não foi notarizado). Nada foi instalado.';

  @override
  String get unsignedHere =>
      'Esta cópia do Ferret não está assinada, então não consegue saber quem fez a atualização. Instale pela página de download.';

  @override
  String get installFailed =>
      'O Ferret não conseguiu instalar a atualização. Instale pela página de download.';

  @override
  String get permissionTitle =>
      'Permitir que o Ferret instale a própria atualização';

  @override
  String get permissionBody =>
      'O Android pergunta uma vez. O Ferret só instala as próprias atualizações, verificadas antes.';

  @override
  String get openSettings => 'Abrir configurações';

  @override
  String get openSettingsTooltip =>
      'Abrir a opção Instalar apps desconhecidos do Android para o Ferret';

  @override
  String get confirmOnPhone => 'Confirme a atualização na janela do Android.';

  @override
  String get showPrompt => 'Mostrar janela';

  @override
  String get showPromptTooltip =>
      'Mostrar a janela de instalação do Android de novo';

  @override
  String get dragTitle => 'Arraste o Ferret para Aplicativos';

  @override
  String get dragBody =>
      'O Ferret não consegue se substituir nessa pasta sem um administrador, então a atualização verificada está aberta no Finder.';

  @override
  String get openPlayStore => 'Abrir Play Store';

  @override
  String get openPlayStoreTooltip => 'Atualizar o Ferret na Play Store';

  @override
  String get playStoreInstall =>
      'Atualize pelo Google Play. Pode levar um dia para aparecer lá.';
}
