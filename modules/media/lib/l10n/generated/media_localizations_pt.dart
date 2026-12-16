// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class MediaLocalizationsPt extends MediaLocalizations {
  MediaLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Mídia';

  @override
  String nowPlayingOn(String device) {
    return 'Tocando em $device';
  }

  @override
  String pausedOn(String device) {
    return 'Pausado em $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app em $device';
  }

  @override
  String get settingsPauseOnCall => 'Pausar durante ligações';

  @override
  String get settingsPauseOnCallBody =>
      'Pausa o que toca neste dispositivo enquanto uma ligação toca ou está em andamento, e retoma depois.';

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String get next => 'Próxima';

  @override
  String get previous => 'Anterior';

  @override
  String get continueHere => 'Continuar aqui';

  @override
  String get continueOpening => 'Abrindo…';

  @override
  String get continueFromStart => 'Abre desde o início';

  @override
  String continueNoLink(String app) {
    return 'Não dá para abrir isso aqui. $app não compartilhou um link.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Nenhum app aqui conseguiu abrir. Continua tocando em $device.';
  }

  @override
  String playerGone(String device) {
    return 'Esse player foi fechado em $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device não respondeu. Em $device: abra o Ferret e tente novamente.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device parou de compartilhar a mídia. Em $device: Configurações → Continuidade e mídia → Compartilhar minha mídia.';
  }

  @override
  String get commandUnsupported => 'Este player não consegue fazer isso.';

  @override
  String commandFailed(String device) {
    return 'O player em $device não respondeu. Tente novamente.';
  }

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get settingsShare => 'Compartilhar minha mídia';

  @override
  String get settingsShareBody =>
      'Seus outros dispositivos veem o que toca aqui e podem controlar.';

  @override
  String get settingsShowRemote => 'Mostrar mídia de outros dispositivos';

  @override
  String get settingsShowRemoteBody =>
      'O que toca nos seus outros dispositivos, com controles e Continuar aqui.';

  @override
  String get summaryShowsAndShares => 'Mostra e compartilha o que toca';

  @override
  String get summaryShows => 'Mostra o que seus dispositivos tocam';

  @override
  String get summaryShares => 'Compartilha o que toca aqui';

  @override
  String get summaryOff => 'Desativado';

  @override
  String healthUnsupported(String name) {
    return 'Precisa de uma atualização do Ferret em $name';
  }

  @override
  String get healthShowsTheirs => 'Compartilha o que está tocando.';

  @override
  String get healthNothingPlaying => 'Nada tocando agora';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'neste Mac',
        'android': 'neste celular',
        'ios': 'neste iPhone',
        'windows': 'neste PC',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return '$name vê o que toca $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'neste Mac',
        'android': 'neste celular',
        'ios': 'neste iPhone',
        'windows': 'neste PC',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Compartilha o que está tocando. $name vê o que toca $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'neste Mac',
        'android': 'neste celular',
        'ios': 'neste iPhone',
        'windows': 'neste PC',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'O Ferret não vê o que toca $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'neste Mac',
        'android': 'neste celular',
        'ios': 'neste iPhone',
        'windows': 'neste PC',
        'tablet': 'neste tablet',
        'other': 'neste computador',
      },
    );
    return 'Desativado $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'deste Mac',
        'android': 'deste celular',
        'ios': 'deste iPhone',
        'windows': 'deste PC',
        'tablet': 'deste tablet',
        'other': 'deste computador',
      },
    );
    return 'Não compartilhado a partir de $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Configurações → Continuidade e mídia → Mostrar mídia de outros dispositivos';

  @override
  String get healthShareHelp =>
      'Configurações → Continuidade e mídia → Compartilhar minha mídia';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'neste tablet',
        'other': 'neste celular',
      },
    );
    return 'O Ferret precisa de Acesso a notificações para ver o que toca $_temp0. Ele só lê os controles de mídia aqui.';
  }

  @override
  String get accessMacos =>
      'O macOS pergunta uma vez se o Ferret pode controlar o Música e o Spotify.';

  @override
  String get accessDenied =>
      'O Ferret ainda não pode controlar o Música nem o Spotify. Permita em Ajustes do Sistema, Privacidade e Segurança, Automação.';

  @override
  String get accessAllow => 'Permitir acesso';

  @override
  String get accessOpenSettings => 'Abrir ajustes';

  @override
  String get accessCheckAgain => 'Verificar de novo';

  @override
  String get limitMacos =>
      'No Mac, o Ferret vê o Música e o Spotify. O macOS não deixa apps verem outros players.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'O iPad',
        'other': 'O iPhone',
      },
    );
    return '$_temp0 não deixa apps verem o que outros apps tocam. Você ainda pode ver e controlar a mídia dos seus outros dispositivos.';
  }

  @override
  String get limitWindows =>
      'O Ferret vê players que aparecem nos controles de mídia do Windows. O volume fica neste PC.';

  @override
  String get limitLinux =>
      'O Ferret vê players com suporte a MPRIS, que a maioria dos players do Linux tem.';

  @override
  String get back => 'Voltar';

  @override
  String get nowPlayingShort => 'Tocando';

  @override
  String controlMediaOn(String device) {
    return 'Controlar o que toca em $device';
  }
}
