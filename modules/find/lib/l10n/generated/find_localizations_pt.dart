// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class FindLocalizationsPt extends FindLocalizations {
  FindLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Localizar';

  @override
  String get ring => 'Tocar';

  @override
  String get foundIt => 'Encontrei';

  @override
  String get stop => 'Parar';

  @override
  String get ringAgain => 'Tocar de novo';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get done => 'Concluído';

  @override
  String get ringingTitle => 'O Ferret está tocando';

  @override
  String ringingBody(String name) {
    return '$name está procurando este dispositivo.';
  }

  @override
  String get ringingMuted =>
      'Este dispositivo está no silencioso, então só vibra.';

  @override
  String get ringingHere => 'Este dispositivo está tocando';

  @override
  String findDevice(String name) {
    return 'Localizar $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Pedindo a $name que toque…';
  }

  @override
  String outgoingRinging(String name) {
    return 'Tocando $name…';
  }

  @override
  String get outgoingRingingDetail =>
      'Toca por até 2 minutos, ou até alguém tocar em Encontrei.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name está no silencioso, então só vibra. Em $name: abra Ferret → Configurações → Controle e ative Tocar no silencioso.';
  }

  @override
  String outgoingFound(String name) {
    return '$name foi encontrado.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name parou de tocar sozinho.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Parou de tocar $name.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name foi parado por outro dispositivo.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name não conseguiu reproduzir um som.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'Em $name: verifique se o som funciona. Depois toque de novo.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name não respondeu.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Verifique se $name está ligado e na mesma rede Wi-Fi e toque de novo.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name ainda não consegue tocar.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Atualize o Ferret em $name e toque de novo.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Conexão com $name perdida.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name continua tocando por até 2 minutos, ou até alguém tocar em Encontrei lá.';
  }

  @override
  String get settingsRingOnSilent => 'Tocar no silencioso';

  @override
  String get settingsRingOnSilentAndroid =>
      'Toca em volume máximo, mesmo no silencioso ou no Não perturbe. Depois o volume volta ao que era.';

  @override
  String get settingsRingOnSilentMac =>
      'Aumenta o volume e reativa o som enquanto toca, depois volta ao que era.';

  @override
  String get settingsFlashTorch => 'Piscar a lanterna';

  @override
  String get settingsFlashTorchBody =>
      'Pisca a lanterna enquanto toca, para você achar no escuro.';

  @override
  String get settingsDndOn => 'Toca mesmo no Não perturbe.';

  @override
  String get settingsDndOff => 'O acesso ao Não perturbe está desativado';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'este tablet',
        'other': 'este celular',
      },
    );
    return 'Sem ele, $_temp0 toca no silencioso, mas fica quieto no Não perturbe. Toque em Permitir nas Configurações, encontre o Ferret na lista e ative.';
  }

  @override
  String get settingsDndStillOff =>
      'Continua desativado. Encontre o Ferret na lista, ative e volte.';

  @override
  String get settingsAllow => 'Permitir nas Configurações';

  @override
  String get settingsOpenFailed =>
      'Não foi possível abrir as Configurações. Abra as Configurações, depois Notificações, depois Acesso ao Não perturbe, e ative o Ferret.';

  @override
  String get settingsFullScreenOff =>
      'A tela de toque não pode aparecer sobre a tela de bloqueio';

  @override
  String get settingsFullScreenHowTo =>
      'Você ainda ouve o som e recebe uma notificação. Permita notificações em tela cheia para ver Encontrei na hora.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Este iPad',
        'other': 'Este iPhone',
      },
    );
    return '$_temp0 só toca, mesmo no silencioso, enquanto o Ferret está aberto. O iOS interrompe os apps logo depois que saem da tela.';
  }

  @override
  String get settingsLimitDesktop =>
      'Toca no volume atual. Mantenha o som ligado para ouvir.';

  @override
  String get settingsLimitNoPlayer =>
      'Nenhum player de som encontrado, então este computador não consegue tocar. Instale pw-play, paplay ou aplay.';

  @override
  String get settingsTestRing => 'Testar toque';

  @override
  String get settingsTestRingBody => 'Toca neste dispositivo por 5 segundos.';

  @override
  String get summaryOnSilent => 'Toca no silencioso';

  @override
  String get summaryQuietOnSilent => 'Quieto no silencioso';

  @override
  String get summaryQuietInDnd => 'Quieto no Não perturbe';

  @override
  String get summaryCurrentVolume => 'Toca no volume atual';

  @override
  String get summaryWhileOpen => 'Toca com o Ferret aberto';

  @override
  String get summaryCantRing => 'Ainda não toca';

  @override
  String healthChecking(String name) {
    return 'Verificando $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'Em $name: abra Ferret → Configurações → Controle e toque em Permitir nas Configurações, em Tocar no silencioso.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'Em $name: atualize o Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Toca, mesmo no silencioso';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Toca, quieto no silencioso';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Só toca com o Ferret aberto em $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'O Não perturbe deixa $name quieto';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name não respondeu ao último toque';
  }

  @override
  String healthNoSound(String name) {
    return '$name não conseguiu reproduzir um som da última vez';
  }

  @override
  String healthUnsupported(String name) {
    return 'Precisa de uma atualização do Ferret em $name';
  }

  @override
  String ringToFind(String name) {
    return 'Tocar $name para encontrá-lo';
  }
}
