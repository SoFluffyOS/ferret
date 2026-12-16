// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class PowerLocalizationsPt extends PowerLocalizations {
  PowerLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Recursos extras';

  @override
  String get back => 'Voltar';

  @override
  String get settingsUnsupported =>
      'Recursos extras são habilidades a mais para celulares Android. Não há nada para configurar aqui.';

  @override
  String get settingsSummaryStandard =>
      'O Ferret funciona como um app normal. Com Shizuku ou root, ele também pode enviar sua área de transferência em segundo plano.';

  @override
  String get settingsSummaryShizuku =>
      'O Shizuku está ativado. O Ferret pode enviar sua área de transferência em segundo plano.';

  @override
  String get settingsSummaryRoot =>
      'O root está ativado. O Ferret pode enviar sua área de transferência em segundo plano, também após reiniciar.';

  @override
  String get settingsOpen => 'Abrir Recursos extras';

  @override
  String get settingsShortStandard => 'Desativado';

  @override
  String get settingsShortShizuku => 'Shizuku ativado';

  @override
  String get settingsShortRoot => 'Root ativado';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return 'O que $_temp0 deixa o Ferret fazer';
  }

  @override
  String get rungBasic => 'Básico';

  @override
  String get rungNotifications => '+ Notificações';

  @override
  String get rungMessagesAndCalls => '+ Mensagens e ligações';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Ativado';

  @override
  String get rungOff => 'Ainda não ativado';

  @override
  String get perkFiles => 'Enviar e receber arquivos';

  @override
  String get perkClipboardTap =>
      'Enviar sua área de transferência com um toque';

  @override
  String get perkHandoff => 'Continuar uma página em outro dispositivo';

  @override
  String get perkMedia => 'Controlar o que está tocando';

  @override
  String get perkFind => 'Tocar um dispositivo perdido';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Ver as notificações $_temp0 nos seus outros dispositivos';
  }

  @override
  String get perkReplies => 'Responder a elas e dispensá-las de lá';

  @override
  String get perkMessages =>
      'Ler e responder mensagens de texto pelo computador';

  @override
  String get perkCalls => 'Ver quem está ligando, e atender ou recusar';

  @override
  String get perkClipboardBackground =>
      'Enviar o que você copia sozinho, também em segundo plano';

  @override
  String get perkOneTapSetup =>
      'Ativar o acesso a notificações e a execução em segundo plano com um toque';

  @override
  String get perkSameAsShizuku => 'Tudo o que o Shizuku adiciona';

  @override
  String get perkSurvivesRestart =>
      'Continua funcionando depois que o celular reinicia';

  @override
  String get notificationsOpenSettings => 'Abrir acesso a notificações';

  @override
  String get notificationsOpenShort => 'Abrir configurações';

  @override
  String get notificationsTurnOnNow => 'Ativar agora';

  @override
  String get notificationsRestricted =>
      'Se o Android disser que a configuração é restrita, abra Informações do app, toque nos três pontos e escolha Permitir configurações restritas. Depois tente novamente.';

  @override
  String get appInfo => 'Informações do app';

  @override
  String get messagesHint =>
      'O Ferret pede isso quando você ativa Mensagens ou Ligações. Disse não sem querer? Mude em Informações do app.';

  @override
  String get shizukuTitle => 'Configurar o Shizuku';

  @override
  String get shizukuIntro =>
      'O Shizuku é um app gratuito e de código aberto. Ele deixa o Ferret fazer algumas coisas que o Android reserva para o sistema, sem precisar de root no celular.';

  @override
  String get stepInstallTitle => '1. Instale o Shizuku';

  @override
  String get stepInstallBody => 'Baixe pelo site dele. Também está no F-Droid.';

  @override
  String get stepInstallButton => 'Baixar o Shizuku';

  @override
  String get stepStartTitle => '2. Inicie o Shizuku';

  @override
  String get stepStartBody =>
      'Abra o Shizuku, siga os passos de início e volte aqui. O Ferret verifica de novo quando você voltar.';

  @override
  String get stepStartButton => 'Abrir o Shizuku';

  @override
  String get stepAllowTitle => '3. Permita o Ferret';

  @override
  String get stepAllowBody =>
      'O Shizuku pergunta se o Ferret pode usá-lo. Escolha Permitir o tempo todo.';

  @override
  String get stepAllowButton => 'Permitir o Ferret';

  @override
  String get shizukuOn => 'O Shizuku está ativado.';

  @override
  String get shizukuOnBody =>
      'Depois: ative Enviar automaticamente em segundo plano em Configurações → Área de transferência. O Shizuku para quando o celular reinicia; inicie-o de novo pelo app dele.';

  @override
  String get stopUsingShizuku => 'Parar de usar o Shizuku';

  @override
  String get noticeShizukuRefused =>
      'O Shizuku recusou. Abra o Shizuku, permita o Ferret na lista de apps dele e tente novamente.';

  @override
  String get noticeShizukuNotOpened =>
      'Não foi possível abrir o Shizuku. Verifique se está instalado.';

  @override
  String get noticeLinkFailed =>
      'Não foi possível abrir o navegador. Procure o Shizuku no F-Droid ou no GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'O Android não aceitou a mudança. Tente novamente ou ative nas Configurações $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'O acesso root foi negado. Permita o Ferret no seu gerenciador de root e tente novamente.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Não foi possível abrir as Configurações $_temp0. Abra Configurações, depois Apps e Ferret.';
  }

  @override
  String get batteryTitle => 'Manter o Ferret em segundo plano';

  @override
  String get batteryBody =>
      'Impede o Android de colocar o Ferret para dormir, para seus dispositivos continuarem conectados.';

  @override
  String get batteryOn => 'O Ferret pode funcionar em segundo plano.';

  @override
  String get turnOn => 'Ativar';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Este tablet',
        'other': 'Este celular',
      },
    );
    return '$_temp0 não tem root, e não precisa: o Shizuku adiciona os mesmos recursos.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'Root encontrado $_temp0.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'Root encontrado $_temp0 ($manager).';
  }

  @override
  String get rootWarning =>
      'O root dá a um app controle total do seu celular. Ative só se você mesmo fez o root. O Ferret usa o root para o que está listado acima e nada mais, e só enquanto estiver ativado.';

  @override
  String get useRoot => 'Usar root';

  @override
  String get rootPromptHint =>
      'Seu gerenciador de root vai pedir para você confirmar.';

  @override
  String get rootOn => 'O root está ativado.';

  @override
  String get stopUsingRoot => 'Parar de usar root';

  @override
  String get cardStartShizuku =>
      'Inicie o Shizuku e o Ferret envia o que você copia sozinho.';

  @override
  String get cardAllowShizuku =>
      'Permita o Shizuku e o Ferret envia o que você copia sozinho.';

  @override
  String get cardShizukuStopped =>
      'O Shizuku parou, então a área de transferência em segundo plano está pausada. Ele para sempre que o celular reinicia. Inicie-o de novo.';

  @override
  String get cardShizukuRevoked =>
      'O Shizuku não permite mais o Ferret, então a área de transferência em segundo plano está pausada.';

  @override
  String get cardUseRoot =>
      'Use o root e o Ferret envia o que você copia sozinho.';

  @override
  String get cardRootLost =>
      'O acesso root foi retirado, então a área de transferência em segundo plano está pausada.';

  @override
  String get cardSetUp => 'Abrir Recursos extras';

  @override
  String get cardAskAgain => 'Pedir de novo';
}
