// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class PhotosLocalizationsPt extends PhotosLocalizations {
  PhotosLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Fotos';

  @override
  String get back => 'Voltar';

  @override
  String get autoScreenshots => 'Novas capturas de tela chegam sozinhas';

  @override
  String autoScreenshotsBody(String device) {
    return 'Cada captura de tela que você faz em $device chega aqui enquanto o Ferret está aberto nos dois.';
  }

  @override
  String get recent => 'Recentes';

  @override
  String get select => 'Selecionar';

  @override
  String get cancel => 'Cancelar';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salvar $count fotos',
      one: 'Salvar 1 foto',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Salvar';

  @override
  String get saving => 'Salvando…';

  @override
  String get openSaved => 'Abrir';

  @override
  String get revealSaved => 'Mostrar na pasta';

  @override
  String get revealSavedFinder => 'Mostrar no Finder';

  @override
  String get saved => 'Salvo na sua pasta de recebidos.';

  @override
  String get saveFailed => 'Não foi possível salvar. Tente novamente.';

  @override
  String limited(String device) {
    return '$device compartilha só as fotos que você escolheu.';
  }

  @override
  String get allowMore => 'Permitir mais fotos';

  @override
  String loading(String device) {
    return 'Carregando fotos de $device…';
  }

  @override
  String offline(String device) {
    return '$device está offline. As fotos dele aparecem aqui quando voltar.';
  }

  @override
  String unsupported(String device) {
    return '$device precisa de um Ferret mais recente para compartilhar fotos.';
  }

  @override
  String failed(String device) {
    return '$device não respondeu.';
  }

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String notAllowedTitle(String device) {
    return '$device ainda não compartilha as fotos aqui';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return 'Suas fotos ficam no celular até você permitir. Em $device, abra $_temp0 no Ferret e ative a opção de fotos em O que ele pode usar.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'O Ferret em $device ainda não vê as fotos';
  }

  @override
  String noPermissionBody(String device) {
    return 'O celular não deu ao Ferret acesso às fotos. Permita em $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Pedir em $device';
  }

  @override
  String get askShort => 'Pedir acesso';

  @override
  String askedOnDevice(String device) {
    return 'Há um aviso esperando em $device.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Abra o Ferret em $device para ver as fotos';
  }

  @override
  String unavailableBody(String device) {
    return '$device só compartilha fotos enquanto o Ferret está aberto nele.';
  }

  @override
  String empty(String device) {
    return 'Ainda não há fotos em $device.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'neste Mac',
        'windows': 'neste PC',
        'other': 'neste computador',
      },
    );
    return 'As fotos de $device estão ocultas $_temp0 agora.';
  }

  @override
  String kindPhoto(String date) {
    return 'Foto, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Captura de tela, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Vídeo, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salvando $count fotos de $device',
      one: 'Salvando uma foto de $device',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos de $device salvas',
      one: 'Uma foto de $device salva',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Captura de tela de $device';
  }

  @override
  String activityFailed(String device) {
    return 'Não foi possível salvar as fotos de $device';
  }

  @override
  String get activityInFolder => 'Na sua pasta de recebidos';

  @override
  String failOffline(String device) {
    return '$device ficou offline.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'este Mac',
        'windows': 'este PC',
        'other': 'este computador',
      },
    );
    return '$device não compartilha fotos com $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'O Ferret em $device não consegue ler as fotos.';
  }

  @override
  String failMissing(String device) {
    return 'Essas fotos não estão mais em $device.';
  }

  @override
  String get failOther => 'O envio foi interrompido. Tente novamente.';

  @override
  String permissionLabel(String device) {
    return 'Deixar $device ver suas fotos';
  }

  @override
  String permissionDetail(String device) {
    return 'Fotos e capturas de tela recentes, enquanto o Ferret está aberto. $device pode ver e salvar, nunca excluir.';
  }

  @override
  String get permissionDetailLimited =>
      'O Ferret vê só as fotos que você escolheu. Mude em Ajustes, Fotos.';

  @override
  String get permissionDetailDenied =>
      'O acesso a fotos está desativado para o Ferret. Ative em Ajustes, Fotos.';

  @override
  String noticeAskTitle(String device) {
    return '$device quer ver suas fotos';
  }

  @override
  String get noticeAskBody => 'Toque para escolher o que ele pode ver.';

  @override
  String get settingsFull => 'O Ferret pode ver todas as suas fotos.';

  @override
  String get settingsLimited => 'O Ferret vê só as fotos que você escolheu.';

  @override
  String get settingsDenied =>
      'O acesso a fotos está desativado para o Ferret.';

  @override
  String get settingsNotAsked =>
      'O Ferret pede acesso a fotos quando você compartilha fotos com um computador.';

  @override
  String get settingsUnavailable => 'Não é possível ler as fotos agora.';

  @override
  String get allowPhotos => 'Permitir fotos';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get settingsPerDevice =>
      'Escolha quais computadores veem suas fotos na página de cada computador, em O que ele pode usar. Nada é excluído daqui.';

  @override
  String settingsSharing(String devices) {
    return 'Compartilhado com: $devices';
  }

  @override
  String get settingsSharingNone => 'Não compartilhado com nenhum computador.';

  @override
  String get dragHint => 'Arraste uma foto para qualquer app para soltá-la lá.';
}
