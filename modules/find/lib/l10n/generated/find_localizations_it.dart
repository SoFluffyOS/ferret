// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class FindLocalizationsIt extends FindLocalizations {
  FindLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Trova';

  @override
  String get ring => 'Fai squillare';

  @override
  String get foundIt => 'Trovato';

  @override
  String get stop => 'Interrompi';

  @override
  String get ringAgain => 'Fai squillare di nuovo';

  @override
  String get dismiss => 'Chiudi';

  @override
  String get done => 'Fine';

  @override
  String get ringingTitle => 'Ferret sta squillando';

  @override
  String ringingBody(String name) {
    return '$name sta cercando questo dispositivo.';
  }

  @override
  String get ringingMuted =>
      'Questo dispositivo è in silenzioso, quindi vibra soltanto.';

  @override
  String get ringingHere => 'Questo dispositivo sta squillando';

  @override
  String findDevice(String name) {
    return 'Trova $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Richiesta a $name di squillare…';
  }

  @override
  String outgoingRinging(String name) {
    return '$name sta squillando…';
  }

  @override
  String get outgoingRingingDetail =>
      'Squilla per un massimo di 2 minuti, o finché qualcuno non tocca Trovato.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name è in silenzioso, quindi vibra soltanto. Su $name: apri Ferret → Impostazioni → Controllo e attiva Squilla anche in silenzioso.';
  }

  @override
  String outgoingFound(String name) {
    return '$name è stato trovato.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name ha smesso di squillare da solo.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Squillo di $name interrotto.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name è stato fermato da un altro dispositivo.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name non è riuscito a riprodurre un suono.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'Su $name: controlla che l’audio funzioni. Poi riprova a farlo squillare.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name non ha risposto.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Controlla che $name sia acceso e sulla stessa rete Wi-Fi, poi riprova a farlo squillare.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name non può ancora squillare.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Aggiorna Ferret su $name, poi riprova a farlo squillare.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Connessione con $name persa.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name continua a squillare per un massimo di 2 minuti, o finché qualcuno non tocca Trovato lì.';
  }

  @override
  String get settingsRingOnSilent => 'Squilla anche in silenzioso';

  @override
  String get settingsRingOnSilentAndroid =>
      'Squilla a volume massimo, anche in silenzioso o con Non disturbare. Poi il volume torna come prima.';

  @override
  String get settingsRingOnSilentMac =>
      'Alza il volume e riattiva l’audio mentre squilla, poi rimette tutto com’era.';

  @override
  String get settingsFlashTorch => 'Fai lampeggiare la torcia';

  @override
  String get settingsFlashTorchBody =>
      'Fa lampeggiare la torcia mentre squilla, così lo noti anche al buio.';

  @override
  String get settingsDndOn => 'Squilla anche con Non disturbare.';

  @override
  String get settingsDndOff => 'L’accesso a Non disturbare è disattivato';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Senza, $_temp0 squilla in silenzioso ma resta muto con Non disturbare. Tocca Consenti in Impostazioni, trova Ferret nell’elenco e attivalo.';
  }

  @override
  String get settingsDndStillOff =>
      'Ancora disattivato. Trova Ferret nell’elenco, attivalo, poi torna qui.';

  @override
  String get settingsAllow => 'Consenti in Impostazioni';

  @override
  String get settingsOpenFailed =>
      'Impossibile aprire le Impostazioni. Apri Impostazioni, poi Notifiche, poi Accesso a Non disturbare, e attiva Ferret.';

  @override
  String get settingsFullScreenOff =>
      'La schermata di squillo non può comparire sopra la schermata di blocco';

  @override
  String get settingsFullScreenHowTo =>
      'Lo senti comunque e ricevi una notifica. Consenti le notifiche a schermo intero per vedere subito Trovato.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Questo iPad',
        'other': 'Questo iPhone',
      },
    );
    return '$_temp0 squilla, anche in silenzioso, solo mentre Ferret è aperto. iOS ferma le app poco dopo che escono dallo schermo.';
  }

  @override
  String get settingsLimitDesktop =>
      'Squilla al volume attuale. Tieni l’audio attivo per sentirlo.';

  @override
  String get settingsLimitNoPlayer =>
      'Nessun lettore audio trovato, quindi questo computer non può squillare. Installa pw-play, paplay o aplay.';

  @override
  String get settingsTestRing => 'Prova lo squillo';

  @override
  String get settingsTestRingBody =>
      'Fa squillare questo dispositivo per 5 secondi.';

  @override
  String get summaryOnSilent => 'Squilla in silenzioso';

  @override
  String get summaryQuietOnSilent => 'Muto in silenzioso';

  @override
  String get summaryQuietInDnd => 'Muto con Non disturbare';

  @override
  String get summaryCurrentVolume => 'Squilla al volume attuale';

  @override
  String get summaryWhileOpen => 'Squilla mentre Ferret è aperto';

  @override
  String get summaryCantRing => 'Non può ancora squillare';

  @override
  String healthChecking(String name) {
    return 'Controllo di $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'Su $name: apri Ferret → Impostazioni → Controllo e tocca Consenti in Impostazioni sotto Squilla anche in silenzioso.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'Su $name: aggiorna Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Squilla, anche in silenzioso';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Squilla, muto in silenzioso';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Squilla solo mentre Ferret è aperto su $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Non disturbare tiene $name muto';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name non ha risposto all’ultimo squillo';
  }

  @override
  String healthNoSound(String name) {
    return '$name non è riuscito a riprodurre un suono l’ultima volta';
  }

  @override
  String healthUnsupported(String name) {
    return 'Serve un aggiornamento di Ferret su $name';
  }

  @override
  String ringToFind(String name) {
    return 'Fai squillare $name per trovarlo';
  }
}
