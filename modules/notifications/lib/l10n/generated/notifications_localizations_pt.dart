// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class NotificationsLocalizationsPt extends NotificationsLocalizations {
  NotificationsLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Notificações';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Mostra no computador as notificações $_temp0. Todos os apps entram, e você pode silenciar os que não quiser.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deste tablet',
        'other': 'deste celular',
      },
    );
    return 'Veja no computador as notificações $_temp0.';
  }

  @override
  String get explainerDetail =>
      'Só notificações novas. Elas vão direto para o seu computador, nunca pela internet.';

  @override
  String get turnOn => 'Ativar';

  @override
  String get turnOff => 'Desativar';

  @override
  String get accessOn => 'O acesso a notificações está ativado';

  @override
  String get accessOff => 'O acesso a notificações está desativado';

  @override
  String get accessStillOff =>
      'Continua desativado. Ative o Ferret na tela Acesso a notificações e volte.';

  @override
  String get accessHowTo => 'Na próxima tela, ative o Ferret e volte aqui.';

  @override
  String get openAccessSettings => 'Abrir acesso a notificações';

  @override
  String get openAccessShort => 'Abrir configurações';

  @override
  String get openSettingsFailed =>
      'Não foi possível abrir as Configurações. Abra você mesmo Configurações → Notificações → Acesso a notificações.';

  @override
  String get restrictedTitle => 'O Android bloqueou esta configuração';

  @override
  String get restrictedBody =>
      'O Android a bloqueia para apps instalados fora de uma loja de apps. Permita uma vez:';

  @override
  String get restrictedStepOne => 'Abra Informações do app.';

  @override
  String get restrictedStepTwo =>
      'Toque em ⋮ no canto superior e depois em Permitir configurações restritas.';

  @override
  String get restrictedStepThree =>
      'Volte e abra o acesso a notificações de novo.';

  @override
  String get openAppInfo => 'Abrir Informações do app';

  @override
  String get skipWhileUsing => 'Pausar enquanto uso o celular';

  @override
  String get skipWhileUsingDetail =>
      'Com a tela ligada e desbloqueada, você já as vê por lá.';

  @override
  String get chooseApps => 'Escolher apps';

  @override
  String get appsAll => 'Todos os apps';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todos os apps, exceto $count',
      one: 'Todos os apps, exceto 1',
      zero: 'Todos os apps',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
      zero: 'Nenhum app escolhido',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Todos os apps';

  @override
  String get filterAllDetail =>
      'As notificações de todos os apps chegam ao seu computador.';

  @override
  String get filterAllExcept => 'Todos, exceto…';

  @override
  String get filterAllExceptDetail => 'Silencie alguns apps barulhentos.';

  @override
  String get filterOnly => 'Só estes apps…';

  @override
  String get filterOnlyDetail => 'Escolha os poucos apps que você quer.';

  @override
  String get filterBuiltIn =>
      'As notificações do próprio Ferret, os controles de música e as silenciosas ou contínuas sempre ficam no celular.';

  @override
  String get appPickerMuteHint =>
      'Desative os apps que você não quer no computador.';

  @override
  String get appPickerOnlyHint => 'Ative os apps que você quer no computador.';

  @override
  String get appPickerApps => 'Apps, os mais recentes primeiro';

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String get selectNone => 'Limpar seleção';

  @override
  String get appPickerTitle => 'Escolher apps';

  @override
  String get appPickerSearch => 'Buscar apps';

  @override
  String get appPickerLoading => 'Buscando os apps…';

  @override
  String get appPickerEmpty => 'Nenhum app encontrado.';

  @override
  String appPickerFailed(String device) {
    return 'Não foi possível obter os apps de $device. Verifique se está conectado.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Não foi possível salvar essa mudança em $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get back => 'Voltar';

  @override
  String get noPhone =>
      'Conecte seu celular Android para ver as notificações dele aqui.';

  @override
  String phoneMirroring(String apps) {
    return 'Ativado · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Desativado em $device';
  }

  @override
  String get phoneAccessOff => 'O Android desativou o acesso do Ferret';

  @override
  String get phoneChecking => 'Verificando…';

  @override
  String phoneUnreachable(String device) {
    return '$device não respondeu';
  }

  @override
  String get homeEmpty =>
      'Nenhuma notificação ainda. As novas do seu celular aparecem aqui.';

  @override
  String homeEmptyFrom(String device) {
    return 'Nenhuma notificação ainda. As novas de $device aparecem aqui.';
  }

  @override
  String get clearAll => 'Limpar tudo';

  @override
  String get reply => 'Responder';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get offline => 'offline';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notificações enquanto você esteve fora',
      one: '1 notificação enquanto você esteve fora',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notificações enquanto você esteve fora',
      one: '1 notificação enquanto você esteve fora',
    );
    return '$_temp0, de $apps';
  }

  @override
  String get replyFailedTitle => 'Resposta não enviada';

  @override
  String replyFailedBody(String device) {
    return '$device está offline ou a notificação não existe mais. Responda em $device.';
  }

  @override
  String get setUp => 'Configurar';

  @override
  String get fix => 'Corrigir';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'O acesso a notificações está desativado $_temp0, então seu computador não recebe notificações.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Ative Notificações em $device para ver as notificações dele aqui.';
  }

  @override
  String homeOffline(String device) {
    return '$device está offline. As notificações aparecem aqui quando ele voltar.';
  }

  @override
  String homeAccessOff(String device) {
    return 'O Android desativou o acesso do Ferret em $device. Em $device: abra o Ferret e toque em Corrigir.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device não respondeu. Em $device: abra o Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Ativar Notificações em $device';
  }

  @override
  String howBody(String device) {
    return 'Em $device: Ferret → Fazer mais → Notificações. O Ferret pede acesso a notificações e, depois, as notificações de todos os apps aparecem aqui.';
  }

  @override
  String get how => 'Como?';

  @override
  String get ok => 'Entendi';

  @override
  String get settingsNeedsAccess => 'Precisa de acesso';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Precisa de acesso em $device';
  }

  @override
  String get settingsPerPhone =>
      'Todos os apps entram, a menos que você mude isso. Para silenciar apps ou parar de mostrar um celular aqui, abra o celular pelo Início.';

  @override
  String get permissionShow => 'Mostrar as notificações dele aqui';

  @override
  String get permissionHold => 'Segurá-las enquanto está em uso';

  @override
  String get actionChooseApps => 'Escolher apps das notificações';

  @override
  String get actionChooseAppsShort => 'Escolher apps';

  @override
  String get healthHiddenHere => 'Desativado aqui';

  @override
  String get healthHiddenHelp =>
      'Ative “Mostrar as notificações dele aqui” abaixo.';

  @override
  String healthAccessHelp(String device) {
    return 'Em $device: abra o Ferret e toque em Corrigir.';
  }

  @override
  String healthOffThisPhone(String here) {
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
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Neste tablet',
        'other': 'Neste celular',
      },
    );
    return '$_temp0: Configurações → Para o seu computador → Notificações.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notificações de $device',
      one: '1 notificação de $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Nova notificação de $device';
  }

  @override
  String get hideCodes => 'Ocultar códigos de uso único';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'Códigos de login, de banco e de entrega ficam $_temp0. Os computadores mostram o app e “Código oculto”.';
  }

  @override
  String get codeHidden => 'Código oculto. Abra no celular.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Mais de $apps e de mais $others apps.',
      one: 'Mais de $apps e de mais 1 app.',
      zero: 'Mais de $apps.',
    );
    return '$_temp0 Mantido em silêncio no Ferret.';
  }

  @override
  String get replyHint => 'Sua resposta';

  @override
  String get replySent => 'Enviado';
}
