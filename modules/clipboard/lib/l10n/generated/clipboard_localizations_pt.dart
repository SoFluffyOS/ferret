// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class ClipboardLocalizationsPt extends ClipboardLocalizations {
  ClipboardLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Área de transferência';

  @override
  String sentTo(String devices) {
    return 'Enviado para $devices';
  }

  @override
  String get sentNowhere => 'Copiado aqui, nenhum dispositivo conectado';

  @override
  String get sentWaiting => 'Aguardando a conexão de um dispositivo';

  @override
  String sentWhenBack(String devices) {
    return 'Enviado para $devices quando voltou';
  }

  @override
  String get skippedSensitive => 'Não sincronizado: marcado como privado';

  @override
  String get skippedImagesOff => 'Não sincronizado: imagens desativadas';

  @override
  String get skippedTooLarge => 'Não sincronizado: grande demais';

  @override
  String writeFailed(String device) {
    return 'Vindo de $device, ainda não está nesta área de transferência. Toque em Copiar.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Copiado em $device';
  }

  @override
  String get activityNotSent => 'Área de transferência não enviada';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => 'Imagem';

  @override
  String get privateCleared => 'Item privado, apagado da memória';

  @override
  String get privateHidden => 'Item privado';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get sendClipboard => 'Enviar área de transferência';

  @override
  String get offerBackgroundSend =>
      'Envie o que você copia automaticamente, até em segundo plano.';

  @override
  String get offerTurnOn => 'Ativar';

  @override
  String get offerTile =>
      'Envie sua área de transferência com um toque no bloco do Ferret nas Configurações rápidas.';

  @override
  String get offerAddTile => 'Adicionar bloco';

  @override
  String get resultSent => 'Enviado.';

  @override
  String get resultNothingToSend =>
      'A área de transferência está vazia ou tem algo que não é texto nem imagem.';

  @override
  String get resultDuplicate => 'Já enviado.';

  @override
  String get resultSensitive =>
      'Não enviado: o app de onde você copiou marcou como privado. Ative Incluir senhas em Configurações → Área de transferência para enviar esses itens.';

  @override
  String get resultImagesOff =>
      'Não enviado: as imagens estão desativadas. Ative Imagens em Configurações → Área de transferência para enviá-las.';

  @override
  String get resultTooLarge => 'Não enviado: é maior que o limite de tamanho.';

  @override
  String get resultNoDevices =>
      'Nenhum dispositivo conectado. Abra o Ferret no seu outro dispositivo, na mesma rede Wi-Fi.';

  @override
  String get resultFailed =>
      'Não foi possível alcançar seus dispositivos. Verifique se estão na mesma rede Wi-Fi e tente novamente.';

  @override
  String get summarySyncs => 'Sincroniza sozinha';

  @override
  String get summarySends => 'Envia sozinha';

  @override
  String get summaryByHand => 'Envio manual';

  @override
  String get healthSyncs => 'Sincroniza sozinha';

  @override
  String get healthByHand => 'Envio manual';

  @override
  String healthOnlyHereSends(String name) {
    return 'Envia sozinha. $name envia manualmente.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name envia sozinho. Envie manualmente a partir daqui.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Precisa de uma atualização do Ferret em $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'O envio em segundo plano parou: Shizuku ou root não está mais ativo. Configure de novo em Configurações → Controle → Recursos extras.';

  @override
  String get settingsAutoSend => 'Enviar automaticamente';

  @override
  String get settingsAutoSendBody =>
      'Envie o que você copia aqui para seus dispositivos conectados.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Este tablet',
        'other': 'Este celular',
      },
    );
    return '$_temp0 só permite isso para o que é copiado dentro do Ferret. Use Enviar área de transferência para o resto.';
  }

  @override
  String get settingsBackgroundSend =>
      'Enviar automaticamente em segundo plano';

  @override
  String get settingsBackgroundSendBody =>
      'Envie o texto que você copia em qualquer app, também com o Ferret fechado. Usa seu recurso extra (Shizuku ou root). Imagens ainda precisam de Enviar área de transferência.';

  @override
  String get settingsWhyManual => 'Por que Enviar área de transferência?';

  @override
  String get settingsWhyManualAndroid =>
      'O Android não deixa os apps lerem sua área de transferência em segundo plano. Copie e toque em Enviar área de transferência no Ferret, na notificação ou no bloco das Configurações rápidas.';

  @override
  String get settingsWhyManualIos =>
      'O iPhone só deixa os apps lerem sua área de transferência quando você pede. Copie e toque em Enviar área de transferência.';

  @override
  String get settingsBackgroundSendLocked =>
      'Precisa de Shizuku ou root. Configure um em Configurações → Controle → Recursos extras.';

  @override
  String get settingsAutoReceive => 'Receber automaticamente';

  @override
  String get settingsAutoReceiveBody =>
      'Coloque o que seus dispositivos enviam direto nesta área de transferência. Desativado, toque em Copiar ao lado do que chegou.';

  @override
  String get settingsImages => 'Imagens';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Sincroniza imagens copiadas de até $megabytes MB.';
  }

  @override
  String get settingsSensitive => 'Incluir senhas';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Desativado por padrão: senhas copiadas são ignoradas. Ativado, elas são sincronizadas e apagadas após $_temp0.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens no histórico, só na memória.',
      one: '1 item no histórico, só na memória.',
      zero: 'O histórico está vazio. Ele fica na memória, nunca no disco.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Limpar histórico';

  @override
  String get settingsWhyManualWayland =>
      'No Wayland, só a janela da frente fica sabendo de uma nova cópia. O GNOME não tem como contornar isso, então o Ferret envia o que você copiou quando a janela dele voltar para a frente, ou quando você escolher Enviar área de transferência em um dispositivo ou na bandeja do sistema. No KDE Plasma e no Sway, instale o wl-clipboard (2.3 ou mais recente no Plasma 6.5 e posterior) e o Ferret observa sozinho.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Neste desktop, as cópias saem enquanto a janela do Ferret está na frente. Use Enviar área de transferência para o resto.';

  @override
  String get recentClips => 'Copiados recentemente';

  @override
  String get recentClipsMenu => 'Copiados recentemente…';

  @override
  String get recentClipsEmpty =>
      'Nada copiado ainda. O que você copia aqui ou nos seus dispositivos aparece aqui.';

  @override
  String get recentClipsNote =>
      'Os últimos 20, na memória até o Ferret fechar. Itens privados nunca aparecem aqui.';

  @override
  String recentClipsKeys(String keys) {
    return 'Abra isto de qualquer app com $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'De $device';
  }

  @override
  String get recentCopiedHere => 'Copiado aqui';

  @override
  String get recentHidden =>
      'As prévias deste dispositivo ficam ocultas aqui. Copiar continua funcionando.';

  @override
  String get recentClipsDrag =>
      'Arraste um item para qualquer app para soltá-lo lá.';
}
