// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class ShellLocalizationsIt extends ShellLocalizations {
  ShellLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'I tuoi dispositivi';

  @override
  String get homeNearby => 'Nelle vicinanze';

  @override
  String get homePairDevice => 'Aggiungi un dispositivo';

  @override
  String get deviceConnected => 'Connesso';

  @override
  String get deviceOffline => 'Non connesso';

  @override
  String get deviceReconnecting => 'Riconnessione in corso…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Connesso · connessione debole';

  @override
  String get deviceNeedsAttention => 'Connesso, richiede attenzione';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Disattivato';

  @override
  String get spokenWarning => 'Richiede attenzione';

  @override
  String get spokenProblem => 'Problema';

  @override
  String get spokenChecking => 'Controllo in corso';

  @override
  String get deviceConnectsWhenOpen => 'Si connette quando Ferret è aperto lì';

  @override
  String get pairTitle => 'Aggiungi un dispositivo';

  @override
  String get pairShowCode => 'Accoppia con un codice QR';

  @override
  String get pairShowCodeShort => 'Usa un codice QR';

  @override
  String get pairEnterCode => 'Altri modi';

  @override
  String get pairIphoneBody =>
      'Il tuo computer compare in «Nelle vicinanze» finché Ferret è aperto su entrambi. Non lo vedi? Sul computer apri Ferret, fai clic su + e poi su «Accoppia con un codice QR». Inquadralo da qui o con l’app Fotocamera.';

  @override
  String get pairShowCodeBody =>
      'Sul telefono apri Ferret e tocca +, poi «Accoppia con un codice QR».';

  @override
  String get pairCopyLink => 'Copia link';

  @override
  String get pairLinkCopied => 'Copiato';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Scade tra $_temp0';
  }

  @override
  String get pairNewCode => 'Nuovo codice';

  @override
  String get pairLinkLabel => 'Incolla un link';

  @override
  String get pairLinkHint => 'Incolla un link ferret://pair';

  @override
  String get pairLinkInvalid =>
      'Questo non è un link di accoppiamento di Ferret.';

  @override
  String get pairAddressLabel => 'Indirizzo dell’altro dispositivo';

  @override
  String get pairAddressHint => 'es. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Controlla che l’altro dispositivo mostri questo codice, poi tocca Accoppia lì.';

  @override
  String get pairWaiting => 'In attesa dell’altro dispositivo…';

  @override
  String pairSuccess(String device) {
    return 'Accoppiato con $device';
  }

  @override
  String get pairFailedUnreachable =>
      'Impossibile raggiungere quel dispositivo. Collega entrambi alla stessa rete Wi-Fi e riprova.';

  @override
  String get pairFailedUnreachableIphone =>
      'Impossibile raggiungere quel computer. Controlla che entrambi siano sulla stessa rete Wi-Fi e che Ferret possa usare la rete locale in Impostazioni.';

  @override
  String get pairFailedRejected => 'L’altro dispositivo ha detto «Non ora».';

  @override
  String get pairFailedExpired =>
      'Il codice è scaduto. Fai clic su «Nuovo codice» sul computer, poi inquadra di nuovo.';

  @override
  String get pairFailedBadProof =>
      'I codici non corrispondevano, quindi non è stato accoppiato nulla. Riprova, restando vicino all’altro dispositivo.';

  @override
  String get pairFailedWrongDevice =>
      'Ha risposto un dispositivo diverso. L’accoppiamento è stato interrotto per la tua sicurezza.';

  @override
  String get pairFailedTimedOut => 'L’altro dispositivo non ha risposto.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name ha una versione di Ferret più recente. Aggiorna Ferret qui, poi inquadra di nuovo.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name ha bisogno di una versione più recente di Ferret. Aggiornala lì, poi mostra di nuovo il codice.';
  }

  @override
  String get pairFailedProtocol =>
      'L’accoppiamento si è interrotto prima della fine. Riprova.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Codice: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Accoppiare con $device?';
  }

  @override
  String promptBody(String device) {
    return 'Accoppia solo se $device mostra lo stesso codice.';
  }

  @override
  String get promptAccept => 'Accoppia';

  @override
  String get promptReject => 'Non ora';

  @override
  String deviceIdLine(String id) {
    return 'ID dispositivo $id';
  }

  @override
  String get deviceActions => 'Azioni';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsThisDevice => 'Questo dispositivo';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsPrivacyBody =>
      'Ciò che condividi va solo ai dispositivi che hai accoppiato, direttamente sulla tua rete, con crittografia end-to-end. Niente account, niente cloud, niente telemetria.';

  @override
  String get settingsQuit => 'Esci da Ferret';

  @override
  String get settingsClose => 'Chiudi Ferret';

  @override
  String get settingsCloseTip =>
      'Chiude questa schermata. Ferret resta attivo in background, così i tuoi dispositivi restano connessi.';

  @override
  String get back => 'Indietro';

  @override
  String get cancel => 'Annulla';

  @override
  String get menuOpen => 'Apri Ferret';

  @override
  String get menuOpenWindow => 'Apri la finestra di Ferret';

  @override
  String get homeOpenWindow => 'Apri la finestra di Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Mostra sempre nel Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Se disattivato, Ferret è nel Dock solo quando la sua finestra è aperta.';

  @override
  String get menuPair => 'Aggiungi un dispositivo…';

  @override
  String get menuSettings => 'Impostazioni…';

  @override
  String get menuQuit => 'Esci da Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Connesso a $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivi connessi',
      one: '1 dispositivo connesso',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Nessun dispositivo connesso';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Invio a $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Ricezione da $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Invio';

  @override
  String get menubarTipReceiving => 'Ferret · Ricezione';

  @override
  String get menubarTipDone => 'Ferret · Fatto';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device vuole accoppiarsi';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device vuole inviarti qualcosa';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count richieste ti aspettano',
      one: '1 richiesta ti aspetta',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · In pausa';

  @override
  String get welcomeTitle => 'I tuoi dispositivi, insieme';

  @override
  String get welcomePrivacy =>
      'Nessun account. Nessun cloud. Resta sulla tua rete.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Visto l’ultima volta adesso';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Visto l’ultima volta $_temp0 fa';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '1 ora',
    );
    return 'Visto l’ultima volta $_temp0 fa';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return 'Visto l’ultima volta $_temp0 fa';
  }

  @override
  String get resume => 'Riprendi';

  @override
  String get pause => 'Pausa';

  @override
  String get pauseOneHour => 'Sospendi la sincronizzazione per 1 ora';

  @override
  String get pauseUntilTomorrow => 'Sospendi la sincronizzazione fino a domani';

  @override
  String get pauseUntilResume =>
      'Sospendi la sincronizzazione finché non riprendo';

  @override
  String get doctorTitle => 'Ripara la connessione';

  @override
  String doctorIntro(String device) {
    return 'Controllo perché la connessione con $device non funziona.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Questo Mac è connesso al Wi-Fi o a un cavo',
        'windows': 'Questo PC è connesso al Wi-Fi o a un cavo',
        'phone': 'Questo telefono è connesso al Wi-Fi',
        'tablet': 'Questo tablet è connesso al Wi-Fi',
        'other': 'Questo computer è connesso al Wi-Fi o a un cavo',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Questo Mac',
        'windows': 'Questo PC',
        'phone': 'Questo telefono',
        'tablet': 'Questo tablet',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 non è connesso a una rete. Collegati al Wi-Fi o a Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Questo Mac',
        'windows': 'Questo PC',
        'phone': 'Questo telefono',
        'tablet': 'Questo tablet',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 usa i dati mobili e Ferret ha bisogno del Wi-Fi per trovare i tuoi dispositivi. Collegati alla stessa rete Wi-Fi.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Questo Mac',
        'windows': 'Questo PC',
        'phone': 'Questo telefono',
        'tablet': 'Questo tablet',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 usa i dati mobili e Ferret ha bisogno del Wi-Fi per trovare $device. Collegati alla stessa rete Wi-Fi oppure raggiungi $device tramite la tua VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Questo Mac',
        'windows': 'Questo PC',
        'phone': 'Questo telefono',
        'tablet': 'Questo tablet',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 usa i dati mobili. Ferret proverà a raggiungere $device tramite la tua VPN.';
  }

  @override
  String doctorVpn(String name) {
    return 'Una VPN è attiva ($name). Può nascondere i dispositivi sul tuo Wi-Fi. Consenti l’accesso alla rete locale nell’app della VPN oppure disattivala. Su un computer di lavoro, chiedi al reparto IT.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret usa la porta $port perché quella abituale era occupata. Va bene così.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'L’ultima volta $device e $_temp0 erano sulla stessa rete Wi-Fi';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'L’ultima volta $device era su un’altra rete ($address). Collega $device e $_temp0 alla stessa rete Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Busso a $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device ha risposto';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device non risponde.';
  }

  @override
  String get doctorAcceptedRunning => 'Connessione in corso…';

  @override
  String get doctorAcceptedOk => 'Connesso. Tutto a posto.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$device ha risposto ma non riconosce più $_temp0. Forse il dispositivo è stato reimpostato o reinstallato. Accoppiali di nuovo.';
  }

  @override
  String get doctorFixTryAgain => 'Riprova';

  @override
  String get doctorFixConnectByAddress => 'Connetti tramite indirizzo';

  @override
  String get doctorFixPairAgain => 'Accoppia di nuovo';

  @override
  String get doctorFixCopy => 'Copia i dettagli per chi ti aiuta';

  @override
  String get connectTitle => 'Connetti tramite indirizzo';

  @override
  String get connectBody =>
      'Sull’altro dispositivo apri Ferret, poi Impostazioni e Avanzate. Digita l’indirizzo che mostra.';

  @override
  String get stayTitle => 'Resta connesso';

  @override
  String get stayBody =>
      'Android ferma le app in background per risparmiare batteria. Questi passaggi mantengono Ferret connesso. Consuma circa l’1% di batteria al giorno.';

  @override
  String get stayNotifications =>
      'Consenti la notifica di Ferret, così Android lo lascia in esecuzione.';

  @override
  String get stayNotificationsFix => 'Consenti';

  @override
  String get stayBattery =>
      'Android potrebbe fermare Ferret in background. Lascialo in esecuzione.';

  @override
  String get stayBatteryFix => 'Risolvi';

  @override
  String get stayRestricted =>
      'L’uso della batteria per Ferret è impostato su Limitato, quindi Android ferma Ferret ogni volta che esci dall’app.';

  @override
  String get stayRestrictedSteps =>
      'Apri Uso della batteria dell’app e scegli Senza limitazioni.';

  @override
  String get stayRestrictedFix => 'Risolvi';

  @override
  String get stayStepsXiaomi =>
      'Impostazioni → App → Gestisci app → Ferret: attiva Avvio automatico e imposta Risparmio batteria su Nessuna limitazione.';

  @override
  String get stayStepsSamsung =>
      'Impostazioni → Batteria → Limiti di utilizzo in background → App mai in sospensione: aggiungi Ferret.';

  @override
  String get stayStepsOneplus =>
      'Impostazioni → App → Ferret → Uso della batteria: attiva Consenti attività in background. Poi blocca Ferret nella vista delle app recenti.';

  @override
  String get stayStepsHuawei =>
      'Impostazioni → Batteria → Avvio app → Ferret: disattiva Gestisci automaticamente e lascia attivi tutti e tre gli interruttori.';

  @override
  String get stayStepsOppo =>
      'Impostazioni → App → Ferret → Uso della batteria: attiva Consenti attività in background e Consenti avvio automatico.';

  @override
  String get stayStepsVivo =>
      'Impostazioni → Batteria → Gestione consumo in background → Ferret: consentilo. Attiva anche Avvio automatico per Ferret.';

  @override
  String stayMaker(String maker) {
    return 'Anche il tuo telefono $maker ha un proprio risparmio batteria. Consenti Ferret anche lì.';
  }

  @override
  String get stayMakerFix => 'Apri impostazioni';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: 'una volta',
    );
    return 'Oggi Android ha fermato Ferret $_temp0.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Avviare Ferret quando $device si riavvia? Altrimenti si riconnette solo quando lo apri.';
  }

  @override
  String get stayBootYes => 'Sì';

  @override
  String get stayBootNotNow => 'Non ora';

  @override
  String get settingsBackground => 'In background';

  @override
  String get settingsKeepRunning => 'Resta attivo in background';

  @override
  String get settingsKeepRunningBody =>
      'Resta connesso anche quando Ferret è chiuso. Mostra una notifica discreta.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet',
        'other': 'telefono',
      },
    );
    return 'Avvia all’accensione del $_temp0';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invia $count file a…',
      one: 'Invia un file a…',
      zero: 'Invia file a…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Rilascia per inviare';

  @override
  String get dropTilePick => 'Invia qui';

  @override
  String get dropTileOffline => 'Non in linea';

  @override
  String get dropAllDevices => 'Tutti i miei dispositivi';

  @override
  String get dropNobody => 'Nessun dispositivo a cui inviare';

  @override
  String get dropNobodyDetail => 'Prima apri Ferret sull’altro dispositivo.';

  @override
  String dropSendingTo(String name) {
    return 'Invio a $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Inviato a $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Impossibile inviare a $name';
  }

  @override
  String get dropFailedDetail =>
      'I file non sono stati inviati. Riprova tra un attimo.';

  @override
  String get dropAllDevicesName => 'tutti i miei dispositivi';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartelle',
      one: '1 cartella',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files e $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Invia testo a…';

  @override
  String get dropTitleLink => 'Apri il link su…';

  @override
  String get dropKindText => 'Testo, negli appunti del dispositivo';

  @override
  String get dropKindLink => 'Link, si apre lì';

  @override
  String get dropTryAgain => 'Riprova';

  @override
  String get dropResume => 'Riprendi';

  @override
  String get dropClose => 'Chiudi';

  @override
  String get dropCancel => 'Annulla';

  @override
  String get dropHide => 'Nascondi';

  @override
  String dropSendTo(String name) {
    return 'Invia a $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivi',
    );
    return 'Invia a tutti i $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Rilascia per inviare a $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name non è in linea';
  }

  @override
  String get scanTitle => 'Inquadra il codice';

  @override
  String get scanBody =>
      'Sul computer apri Ferret e scegli «Accoppia con un codice QR». Poi inquadralo con la fotocamera.';

  @override
  String get scanButton => 'Inquadra il codice sul computer';

  @override
  String get scanButtonShort => 'Inquadra il codice';

  @override
  String get scanNotFerret =>
      'Questo non è un codice di Ferret. Sul computer apri Ferret, fai clic su + e poi su «Accoppia con un codice QR».';

  @override
  String get scanCameraOff =>
      'Ferret non può usare la fotocamera. Consentilo in Impostazioni, poi torna qui.';

  @override
  String get offersTitle => 'Fai di più';

  @override
  String get offersSubtitle => 'Extra che puoi attivare. Tutti facoltativi.';

  @override
  String get offersNotNow => 'Non ora';

  @override
  String get offersNotNowTooltip =>
      'Non ora. «Fai di più» resta in Impostazioni.';

  @override
  String get offersAllOn =>
      'Qui è tutto attivo. I nuovi extra compariranno qui.';

  @override
  String get onboardNameLabel => 'Nome del dispositivo';

  @override
  String get settingsRename => 'Rinomina';

  @override
  String get settingsRenameTitle => 'Dai un nome a questo dispositivo';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Anche altri account su $_temp0 usano Ferret. Ognuno ha i propri dispositivi.';
  }

  @override
  String get thisDeviceOnlyMe => 'Solo io';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Questo Mac',
        'windows': 'Questo PC',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 lo uso solo io. Le anteprime tornano visibili, a meno che tu non le abbia disattivate per un dispositivo, e il nome non include più l’account. Se Ferret rileva un altro account qui, torna a contare come condiviso.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'In ascolto sulla porta $port: un altro account ha già $usual.';
  }

  @override
  String get privateCoverBody => 'Apri Ferret per vederlo.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Nascosto su $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Mostra anteprime su $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Notifiche, messaggi, chiamanti e testo copiato da $device compaiono su questo schermo. Se disattivato, Ferret dice solo che è arrivato qualcosa. Restano sempre nascosti quando lo schermo è bloccato o è in primo piano un altro account.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Inizialmente disattivato qui, perché altri account su $_temp0 usano Ferret.';
  }

  @override
  String settingsAddress(String address) {
    return 'Indirizzo: $address';
  }

  @override
  String get settingsAddressHint =>
      'Se un altro dispositivo non riesce a trovare questo: sull’altro apri «Aggiungi un dispositivo», poi «Altri modi», e digita questo indirizzo.';

  @override
  String get deviceWhyLong => 'Perché non si connette?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Attiva l’hotspot di questo telefono e collegati dall’altro dispositivo.',
        'other': 'Prova con l’hotspot del tuo telefono.',
      },
    );
    return 'Questa rete Wi-Fi sembra tenere separati i dispositivi. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Ripara la connessione';

  @override
  String deviceWhatWorks(String device) {
    return 'Cosa funziona con $device';
  }

  @override
  String get deviceDetails => 'Dettagli';

  @override
  String deviceForget(String device) {
    return 'Dissocia $device';
  }

  @override
  String get deviceForgetShort => 'Dissocia';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Dissociare $device?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$device e $_temp0 si dimenticano a vicenda. Puoi accoppiarli di nuovo quando vuoi.';
  }

  @override
  String get doctorTryAgainPrimary => 'Riprova';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Prova così:\n1. Su $device, apri Ferret.\n2. Collega $device e $_temp0 alla stessa rete Wi-Fi.\n3. Le reti Wi-Fi per ospiti e degli uffici spesso tengono separati i dispositivi. Prova con il Wi-Fi di casa o con l’hotspot del telefono.';
  }

  @override
  String get nearbyLooking => 'Cerco l’altro dispositivo…';

  @override
  String get nearbyNone => 'Ancora nessun dispositivo trovato.';

  @override
  String get nearbyLookAgain => 'Cerca di nuovo';

  @override
  String get nearbyPair => 'Accoppia';

  @override
  String nearbyPairWith(String name) {
    return 'Accoppia con $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Connessione a $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Controlla che $device mostri questo codice.';
  }

  @override
  String get nearbyTheyMatch => 'Corrispondono';

  @override
  String nearbyTapThere(String device) {
    return 'Su $device, tocca Accoppia.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'In attesa di $device…';
  }

  @override
  String get nearbyTryAgain => 'Riprova';

  @override
  String nearbyNoAnswer(String device) {
    return '$device non ha risposto.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device ha detto «Non ora».';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Impossibile raggiungere $device. Sono entrambi sulla stessa rete Wi-Fi?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret non può cercare i tuoi dispositivi';

  @override
  String get nearbyBlockedBody =>
      'Serve il tuo consenso. Consenti Ferret in Privacy e sicurezza, Rete locale.';

  @override
  String get nearbyOpenSettings => 'Apri Impostazioni';

  @override
  String get pairCantSeeSteps =>
      '1. Apri Ferret sull’altro dispositivo.\n2. Collega entrambi alla stessa rete Wi-Fi.\n3. Ancora niente? «Controlla la mia rete» ti dice perché.';

  @override
  String promptAlsoOne(String first) {
    return 'Ti collegherai anche a $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Ti collegherai anche a $first e $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'altri $count',
    );
    return 'Ti collegherai anche a $first, $second e $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondi rimasti',
      one: '1 secondo rimasto',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device vuole accoppiarsi';
  }

  @override
  String get promptNoticeBody => 'Apri Ferret per confrontare il codice.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker vuole aggiungere $device ai tuoi dispositivi';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Avrà ciò che $asker può usare qui. «Non ora» lo tiene fuori da $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Aggiungi';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Aggiungi $device a $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Non ora';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Tieni $device fuori da $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$asker vuole rimuovere $device da $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Lì la rimozione vale per tutti i tuoi dispositivi. «Mantieni» lo lascia accoppiato qui.';

  @override
  String get groupRemove => 'Rimuovi';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Rimuovi $device da $_temp0';
  }

  @override
  String get groupKeep => 'Mantieni';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Mantieni l’accoppiamento di $device con $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Apri Ferret per rispondere.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count modifiche ai tuoi dispositivi richiedono la tua attenzione',
      one: '1 modifica ai tuoi dispositivi richiede la tua attenzione',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Accoppiato tramite $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return 'C’è una connessione tra $device e gli altri tuoi dispositivi.';
  }

  @override
  String get deviceForgetEverywhere => 'Rimuovi da tutti i miei dispositivi';

  @override
  String get deviceForgetEverywhereShort => 'Rimuovi ovunque';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Dissocia solo su $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Solo qui';

  @override
  String get settingsSharePairings =>
      'Accoppia una volta per tutti i miei dispositivi';

  @override
  String get settingsSharePairingsBody =>
      'Un dispositivo che accoppi qui si unisce anche agli altri tuoi dispositivi. Quando uno di loro aggiunge o rimuove un dispositivo, Ferret qui ti chiede prima.';

  @override
  String get settingsAlwaysVisible => 'Sempre visibile';

  @override
  String get settingsAlwaysVisibleBody =>
      'Mostra questo dispositivo su ogni rete Wi-Fi. Se disattivato, si mostra solo dove ha già incontrato i tuoi dispositivi, o mentre ne aggiungi uno. Altrove resta in ascolto e i tuoi dispositivi lo trovano comunque.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Questa rete Wi-Fi tiene separati i dispositivi, quindi $_temp0 non può raggiungere $device. Spesso succede con il Wi-Fi di bar, hotel e ospiti. Collega entrambi al Wi-Fi di casa o all’hotspot del telefono.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret non ha sentito nessun altro dispositivo su questa rete. Se l’altro dispositivo è sulla stessa rete Wi-Fi, forse questa rete tiene separati i dispositivi, come spesso fanno il Wi-Fi di bar, hotel e ospiti. Collega entrambi all’hotspot del telefono o a una rete domestica.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Su $_temp0 sembra tutto a posto. Su $device, apri Ferret.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Controllo la rete su $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Su $_temp0 sembra tutto a posto. Apri Ferret sull’altro dispositivo, sulla stessa rete Wi-Fi.';
  }

  @override
  String get connectAction => 'Prova questo indirizzo';

  @override
  String get settingsGroupClipboard => 'Appunti';

  @override
  String get settingsGroupFiles => 'File';

  @override
  String get settingsGroupContinue => 'Continuità e multimedia';

  @override
  String get settingsGroupFromPhone => 'Dal tuo telefono';

  @override
  String get settingsGroupToComputer => 'Per il tuo computer';

  @override
  String get settingsGroupControl => 'Controllo';

  @override
  String get settingsGroupOtherApps => 'Altre app';

  @override
  String get settingsOn => 'Attivo';

  @override
  String get settingsOff => 'Disattivato';

  @override
  String settingsCountOn(int on, int total) {
    return '$on su $total attivi';
  }

  @override
  String settingsNamedOn(String names) {
    return 'Attivi: $names';
  }

  @override
  String get settingsNeedsAttention => 'Richiede attenzione';

  @override
  String get settingsAdvanced => 'Avanzate';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Come il sistema';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'I menu, l’icona della barra dei menu e le notifiche cambiano al prossimo avvio di Ferret.',
        'other': 'I menu, l’icona nell’area di notifica e le notifiche cambiano al prossimo avvio di Ferret.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Informazioni · Privacy';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Software libero con licenza GPL-3.0. Anche il protocollo è aperto, con licenza MIT.';

  @override
  String get settingsSponsor => 'Sostieni Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret è gratuito. Se ti fa risparmiare tempo, puoi sostenere il suo sviluppo su GitHub.';

  @override
  String get settingsDeviceIdLabel => 'ID dispositivo';

  @override
  String get settingsAddressLabel => 'Indirizzo';

  @override
  String get settingsCheckNetwork => 'Controlla la mia rete';

  @override
  String get settingsNothingHere =>
      'Ancora niente da impostare qui. Accoppia prima un dispositivo.';

  @override
  String get settingsShortcutTitle => 'Apri Ferret da qualsiasi punto';

  @override
  String get settingsClipsShortcutTitle =>
      'Copiati di recente da qualsiasi punto';

  @override
  String get settingsClipsShortcutBody =>
      'Premi questi tasti in qualsiasi app per vedere le ultime cose che hai copiato, su qualsiasi dispositivo.';

  @override
  String get settingsShortcutBody =>
      'Premi questi tasti in qualsiasi app per aprire o chiudere il menu di Ferret.';

  @override
  String get settingsShortcutOff => 'Disattivato';

  @override
  String get settingsShortcutChange => 'Modifica';

  @override
  String get settingsShortcutTurnOff => 'Disattiva';

  @override
  String get settingsShortcutTurnOn => 'Attiva';

  @override
  String get settingsShortcutRecording => 'Premi i nuovi tasti. Esc annulla.';

  @override
  String get settingsShortcutTaken =>
      'macOS non ha accettato questi tasti. Provane altri.';

  @override
  String deviceMay(String device) {
    return '$device può';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Cosa può fare $device';
  }

  @override
  String get deviceMayChange => 'Modifica';

  @override
  String get deviceHow => 'Come?';

  @override
  String get deviceFix => 'Risolvi';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Accoppiato il $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Ancora niente da mostrare. Tieni Ferret aperto su $device.';
  }

  @override
  String get addDontSee => 'Non lo vedi?';

  @override
  String addShowsAs(String name) {
    return 'Appare come $name';
  }

  @override
  String get qrScanEnough =>
      'Basta inquadrare, con Ferret o con la fotocamera del telefono. Nessun codice da confrontare.';

  @override
  String get qrWaiting => 'In attesa del telefono…';

  @override
  String get otherShowQr => 'Mostra un codice QR';

  @override
  String get otherLinkTitle => 'Con un link';

  @override
  String get otherLinkBody =>
      'Copia il link di questo dispositivo e aprilo sull’altro, oppure incolla qui il link dell’altro.';

  @override
  String get otherAddressTitle => 'Con un indirizzo';

  @override
  String get otherAddressBody =>
      'Per le reti che tengono separati i dispositivi. L’indirizzo è nelle Impostazioni di Ferret, in Avanzate, sull’altro dispositivo.';

  @override
  String get otherPairLink => 'Accoppia con link';

  @override
  String get otherPairAddress => 'Accoppia con indirizzo';

  @override
  String get homeMore => 'Altro';

  @override
  String get homeStatusPaused => 'In pausa';

  @override
  String deviceAttention(String feature) {
    return 'Connesso · $feature: richiede attenzione';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non in linea',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Mostra';

  @override
  String get devicesPin => 'Fissa in alto';

  @override
  String get devicesUnpin => 'Non fissare più';

  @override
  String get devicePinned => 'Fissato';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non visti da 30 giorni',
      one: '1 non visto da 30 giorni',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Rimuovi…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Rimuovere $names da $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Non visti da 30 giorni. Gli altri tuoi dispositivi li mantengono e puoi accoppiarli di nuovo quando vuoi.';

  @override
  String get devicesStaleRemove => 'Rimuovi';

  @override
  String get deviceRename => 'Rinomina…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Nome su $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Solo $_temp0 usa questo nome. $device mantiene il proprio.';
  }

  @override
  String get deviceRenameSave => 'Salva';

  @override
  String get deviceRenameReset => 'Usa il suo nome';

  @override
  String deviceSameName(String name) {
    return 'Un altro dei tuoi dispositivi si chiama $name. Dai a questo un nome che riconosci.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Si chiama $name';
  }

  @override
  String get activityFilterAll => 'Tutti';

  @override
  String get sidebarFind => 'Cerca un dispositivo';

  @override
  String sidebarNoMatch(String query) {
    return 'Nessun dispositivo chiamato «$query»';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non in linea',
      one: '1 non in linea',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Installa Ferret anche sull’altro dispositivo e aprilo. Compare qui quando entrambi sono sulla stessa rete Wi-Fi.';

  @override
  String get emptyBodyIphone =>
      'Installa Ferret anche sul computer e aprilo. Compare qui quando entrambi sono sulla stessa rete Wi-Fi.';

  @override
  String get emptyCantSee => 'Non lo vedi?';

  @override
  String get emptyGetForComputer => 'Scarica Ferret per il computer';

  @override
  String get welcomeNearbyBody =>
      'Tocca Accoppia accanto all’altro dispositivo. Lo fai una volta sola.';

  @override
  String get nearbyNotTheOne =>
      'Non è quello giusto? Apri Ferret sull’altro dispositivo.';

  @override
  String get activityTitle => 'Attività';

  @override
  String get activitySeeAll => 'Mostra tutto';

  @override
  String get activityDismiss => 'Ignora';

  @override
  String get activityQuickLook => 'Anteprima rapida';

  @override
  String get needsYouTitle => 'Richiede la tua attenzione';

  @override
  String get activityEmpty => 'Ancora niente. Copia qualcosa o invia un file.';

  @override
  String get activityNow => 'ora';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count g',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Trascina i file su un dispositivo per inviarli';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Tieni Ferret aperto per sincronizzare. Altrimenti $_temp0 lo mette in pausa.';
  }

  @override
  String get footerNobody =>
      'Al momento non connesso. Apri Ferret sull’altro dispositivo, sulla stessa rete Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'In pausa fino alle $time';
  }

  @override
  String get footerPaused => 'In pausa finché non riprendi';

  @override
  String tipCopyHere(String device) {
    return 'Provalo: copia qualcosa qui, poi incolla su $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Provalo: copia qualcosa su $device, poi incolla qui.';
  }

  @override
  String get tipDone => 'Ecco fatto.';

  @override
  String get tipDrag =>
      'Trascina i file sull’icona di Ferret nella barra dei menu per inviarli.';

  @override
  String get tipDismiss => 'Capito';

  @override
  String get tipPaste =>
      'Ti dà fastidio la richiesta «Consenti incolla»? Impostazioni → Ferret → Incolla da altre app → Consenti';

  @override
  String get tipPasteOpen => 'Apri Impostazioni';

  @override
  String get doctorFirewall =>
      'Il Firewall di Windows potrebbe bloccare Ferret.\n1. Fai clic su «Consenti nel firewall», poi su Sì quando Windows lo chiede.\n2. Riprova.\nOppure fai clic su «Apri Firewall di Windows», poi su Modifica impostazioni e seleziona Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Apri Firewall di Windows';

  @override
  String get sidebarHide => 'Nascondi barra laterale';

  @override
  String get sidebarShow => 'Mostra barra laterale';

  @override
  String get activityPaneHide => 'Nascondi Attività';

  @override
  String get activityPaneShow => 'Mostra Attività';

  @override
  String get sectionOverview => 'Panoramica';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'File';

  @override
  String get menuView => 'Vista';

  @override
  String get menuDevice => 'Dispositivo';

  @override
  String get menuWindow => 'Finestra';

  @override
  String get menuSendFiles => 'Invia file…';

  @override
  String get menuSendClipboard => 'Invia appunti';

  @override
  String get menuTakePhoto => 'Scatta una foto';

  @override
  String menuTakePhotoWith(String device) {
    return 'Scatta una foto con $device';
  }

  @override
  String get menuCloseWindow => 'Chiudi finestra';

  @override
  String get menuShowSidebar => 'Mostra barra laterale';

  @override
  String get menuHideSidebar => 'Nascondi barra laterale';

  @override
  String get menuBack => 'Indietro';

  @override
  String get menuNextDevice => 'Dispositivo successivo';

  @override
  String get menuPreviousDevice => 'Dispositivo precedente';

  @override
  String get menuFixConnection => 'Ripara la connessione…';

  @override
  String get activityPaneNow => 'Adesso';

  @override
  String activityPaneRecent(String device) {
    return 'Recenti con $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Ciò che invii e ricevi con $device compare qui.';
  }

  @override
  String get menuShowActivityPane => 'Mostra pannello Attività';

  @override
  String get menuHideActivityPane => 'Nascondi pannello Attività';

  @override
  String get menuForgetDevice => 'Dissocia questo dispositivo…';

  @override
  String get activityOpen => 'Apri';

  @override
  String sectionOffline(String device, String time) {
    return '$device non è in linea. Ultimo aggiornamento: $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device non è in linea. Questo è ciò che c’era l’ultima volta.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall è attivo e blocca Ferret finché non lo consenti.\n1. Fai clic su «Copia il comando».\n2. Incollalo in un terminale e inserisci la password.\n3. Riprova.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Copia il comando';

  @override
  String get doctorFirewallAllowed =>
      'Il Firewall di Windows lascia entrare Ferret sulle reti private. Ancora nascosto? Controlla che questa rete sia impostata su Privata: Impostazioni → Rete e Internet → il tuo Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Consenti nel firewall';

  @override
  String get traySendClipboard => 'Invia appunti ai miei dispositivi';

  @override
  String get trayStillRunningTitle => 'Ferret è ancora in esecuzione';

  @override
  String get trayStillRunningBody =>
      'Lo trovi nell’area di notifica, accanto all’orologio. Esci dal suo menu.';

  @override
  String get noticeChannelTransfers => 'Trasferimenti';

  @override
  String get noticeChannelIncoming => 'Dai tuoi dispositivi';

  @override
  String get noticeChannelSuggestions => 'Suggerimenti di continuità';

  @override
  String get noticeChannelFind => 'Trova';

  @override
  String get noticeChannelProblems => 'Problemi di connessione';

  @override
  String get settingsStartAtLoginDenied =>
      'Il tuo desktop ha detto di no. Consenti a Ferret di restare in esecuzione in background nelle impostazioni di sistema, poi riattiva questa opzione.';

  @override
  String get settingsStartAtLogin => 'Avvia Ferret quando accedo';

  @override
  String get settingsStartAtLoginNoTray =>
      'La finestra si apre quando accedi, perché questo desktop non ha un’area di notifica. I tuoi dispositivi si connettono prima che ti servano.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Si apre nella barra dei menu, così i tuoi dispositivi si connettono prima che ti servano.',
        'other': 'Si avvia nell’area di notifica, così i tuoi dispositivi si connettono prima che ti servano.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Aiuto';

  @override
  String get menuKeyboardShortcuts => 'Scorciatoie da tastiera';

  @override
  String get menuCheckNetwork => 'Controlla la mia rete…';

  @override
  String get menuSponsor => 'Sostieni Ferret…';

  @override
  String get shortcutsTitle => 'Scorciatoie da tastiera';

  @override
  String get shortcutSections => 'Sezioni del dispositivo selezionato';

  @override
  String get shortcutSidebar => 'Mostra o nascondi l’elenco dei dispositivi';

  @override
  String get shortcutActivityPane => 'Mostra o nascondi il pannello Attività';

  @override
  String get shortcutsInWindow => 'Nella finestra';

  @override
  String get shortcutsAnyApp => 'Da qualsiasi app';

  @override
  String get shortcutRecentClips => 'Copiati di recente';

  @override
  String accessTitle(String device) {
    return 'Cosa può usare $device';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$device raggiunge $_temp0 solo tramite ciò che è attivo qui, direttamente sulla tua rete. Disattiva una funzione e si ferma subito, su entrambi i dispositivi.';
  }

  @override
  String accessOffline(String device) {
    return '$device non è in linea. Le modifiche valgono prima che possa usare di nuovo qualcosa.';
  }

  @override
  String get accessSummaryAll => 'Tutto attivo';

  @override
  String get accessSummaryNone => 'Tutto disattivato';

  @override
  String accessSummarySome(int off, int total) {
    return '$off su $total disattivati';
  }

  @override
  String get accessTurnAllOff => 'Disattiva tutto';

  @override
  String get accessTurnAllOn => 'Riattiva tutto';

  @override
  String accessForgetHint(String device) {
    return 'Disattivando tutto, $device resta accoppiato. Per impedirgli del tutto di connettersi, dissocialo in fondo alla sua pagina.';
  }

  @override
  String get accessClipboard => 'Ciò che copi, in entrambe le direzioni';

  @override
  String get accessDrop => 'File e link che invii, in entrambe le direzioni';

  @override
  String get accessNotifications =>
      'Le notifiche di un telefono, e le risposte e azioni che rimandi';

  @override
  String get accessMessages =>
      'I messaggi di un telefono e i nomi dei contatti, e i messaggi che invii da un computer';

  @override
  String get accessCalls =>
      'Chi sta chiamando, chiamate recenti, rispondere e fare chiamate';

  @override
  String get accessHandoff =>
      'La pagina o il contenuto che stavi usando, per continuare sull’altro dispositivo';

  @override
  String get accessMedia =>
      'Cosa è in riproduzione, e riproduci, pausa e salta dall’altro dispositivo';

  @override
  String get accessMirroring =>
      'Mostrare lo schermo di un telefono, ogni volta solo dopo che il telefono dice sì';

  @override
  String get accessRemoteInput =>
      'Muovere il puntatore e digitare, solo dopo il tuo consenso';

  @override
  String get accessFind => 'Far squillare un dispositivo per trovarlo';

  @override
  String get accessActions =>
      'Sospensione, riavvio, spegnimento, volume e le tue azioni, ognuna solo dopo il tuo consenso';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device sta controllando $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device può vedere questo schermo';
  }

  @override
  String get deviceUpdateThere => 'Richiede una versione più recente di Ferret';

  @override
  String get deviceUpdateHere => 'Aggiorna Ferret qui per connetterti';

  @override
  String updateThereTitle(String name) {
    return 'Aggiorna Ferret su $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$name ha una versione di Ferret più vecchia ($version) con cui $_temp0 non riesce più a comunicare. Aggiornala da dove l’hai installata, poi aprila una volta. Si ricollegano da soli.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Aggiorna Ferret su $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$name ha una versione di Ferret più recente con cui $_temp0 non riesce ancora a comunicare. Aggiorna Ferret qui e si ricollegano da soli.';
  }

  @override
  String get updateGet => 'Scarica l’aggiornamento';

  @override
  String replaceTitle(String name) {
    return 'È il tuo nuovo $name?';
  }

  @override
  String replaceBody(String old) {
    return '$old non si fa vedere da allora. Sostituisci il vecchio dispositivo e sparisce da tutti i tuoi dispositivi, mentre questo mantiene nome, posizione fissata e ciò che può usare.';
  }

  @override
  String get replaceAction => 'Sostituisci il vecchio';

  @override
  String get replaceKeepBoth => 'Tieni entrambi';

  @override
  String whatsNewLine(String version) {
    return 'Aggiornato a Ferret $version';
  }

  @override
  String get whatsNewAction => 'Novità';

  @override
  String get settingsTipsAgain => 'Mostra di nuovo i suggerimenti';

  @override
  String get settingsTipsAgainDetail =>
      'I brevi suggerimenti in cima a Ferret, come quello per copiare tra dispositivi.';

  @override
  String get settingsTipsAgainDone =>
      'I suggerimenti sono tornati, uno alla volta.';

  @override
  String get settingsPrivacyPerDevice =>
      'Per scegliere cosa può usare un dispositivo, aprilo e guarda sotto «Cosa può usare».';

  @override
  String get deviceAway => 'Connesso · bloccato';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Nessun Wi-Fi in comune? Attiva l’hotspot di $phone e collega $_temp0 a quella rete. Ferret funziona anche così, e ciò che passa tra i tuoi dispositivi non usa dati mobili.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'l’altro dispositivo',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Nessun Wi-Fi in comune? Attiva l’hotspot del tuo telefono e collega $_temp0 a quella rete. Ferret funziona anche così, e ciò che passa tra i tuoi dispositivi non usa dati mobili.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Nessun Wi-Fi in comune? Attiva l’hotspot di questo telefono e collega $device a quella rete. Ferret funziona anche così, e ciò che passa tra i tuoi dispositivi non usa dati mobili.';
  }

  @override
  String webcamRow(String device) {
    return 'Usa $device come webcam';
  }

  @override
  String webcamTitle(String device) {
    return '$device come webcam';
  }

  @override
  String get webcamIntro =>
      'Molti telefoni Android con Android 14 o successivo possono diventare una webcam USB da soli. Nessuna app, nessun driver.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '1. Collega $device a $_temp0 con un cavo USB.\n2. Su $device, scorri verso il basso dall’alto e tocca la notifica USB.\n3. Scegli Webcam.\n4. Nella tua app video, scegli il telefono come fotocamera.';
  }

  @override
  String webcamMissing(String device) {
    return 'Non vedi Webcam nell’elenco? $device non ce l’ha ancora. I telefoni Pixel dal Pixel 6 in poi sì.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Niente cavo? «Usa la fotocamera di $device» la invia via Wi-Fi in una finestra di Ferret. Le app video non possono ancora sceglierla da lì.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Batteria $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Batteria $percent, in carica';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device è al $percent%';
  }

  @override
  String get lowBatteryBody =>
      'Collegalo presto alla corrente per tenerlo connesso.';

  @override
  String get settingsLowBattery => 'Avviso batteria scarica';

  @override
  String get settingsLowBatteryBody =>
      'Avvisa una volta quando uno dei tuoi dispositivi scende al 15%.';

  @override
  String get vpnRow => 'Raggiungi anche fuori casa';

  @override
  String vpnTitle(String device) {
    return 'Raggiungi $device anche fuori casa';
  }

  @override
  String vpnIntro(String device) {
    return 'Non sei sulla stessa rete Wi-Fi? Se $device e questo dispositivo sono entrambi sulla tua VPN, come Tailscale, ZeroTier o WireGuard, Ferret può raggiungerlo lì. Nessun account Ferret, nessun server Ferret: la VPN è tua.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Raggiungi $device anche tramite la tua VPN';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret prova sempre prima la tua rete locale. Se disattivato, non ne esce mai.';

  @override
  String get vpnReachAt => 'Raggiungi a';

  @override
  String get vpnReachAtHint => '100.101.102.103 o pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Salva indirizzo';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device ha condiviso i suoi indirizzi VPN: $addresses. L’indirizzo qui sopra è facoltativo.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device non ha ancora condiviso i suoi indirizzi VPN. Lo fa alla prossima connessione, se è su una VPN. Oppure digita qui sopra il suo indirizzo.';
  }

  @override
  String get vpnData =>
      'Fuori dal Wi-Fi, ciò che passa dalla tua VPN usa dati mobili su ogni dispositivo che ne fa uso. Mostrare uno schermo ne usa di più. Se entrambi sono sui dati mobili, la VPN può inoltrare il traffico: resta cifrato, solo più lento. Tornati sulla stessa rete Wi-Fi, Ferret passa lì da solo.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Usati tramite la tua VPN dalla connessione: $megabytes MB';
  }

  @override
  String get vpnSlow =>
      'I file grandi possono richiedere più tempo che a casa.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Quelli di questo Mac',
        'windows': 'Quelli di questo PC',
        'phone': 'Quelli di questo telefono',
        'tablet': 'Quelli di questo tablet',
        'other': 'Quelli di questo computer',
      },
    );
    return 'Questo chiede a $device i suoi indirizzi VPN. $_temp0 vanno solo ai dispositivi che hanno questo interruttore attivo.';
  }

  @override
  String get deviceReachedOverVpn => 'Raggiunto tramite la tua VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret prova a raggiungere $device anche tramite la tua VPN. Controlla che la VPN sia attiva su entrambi i dispositivi.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Fuori casa? Se anche $device è sulla tua VPN, Ferret può raggiungerlo lì.';
  }

  @override
  String get doctorFixReachOverVpn => 'Raggiungi tramite la tua VPN';

  @override
  String get iconDropChoose => 'Scegli un dispositivo';

  @override
  String get iconDropShelf => 'Metti nell’area temporanea';

  @override
  String get iconDropKept => 'Nell’area temporanea';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invio di $count file a $name',
      one: 'Invio a $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Annulla';

  @override
  String get localNetworkTitle => 'Trova i tuoi dispositivi';

  @override
  String get localNetworkBody =>
      'Ferret trova e comunica con i tuoi dispositivi su questa rete Wi-Fi. Android chiede il permesso prima di qualsiasi app, quindi serve il tuo consenso. Niente esce dalla tua rete.';

  @override
  String get localNetworkAllow => 'Consenti';

  @override
  String get localNetworkAllowTooltip =>
      'Lascia che Ferret raggiunga i tuoi dispositivi su questa rete Wi-Fi';

  @override
  String get localNetworkBlocked =>
      'Android non lo chiederà più. In Impostazioni apri Autorizzazioni, poi Dispositivi nelle vicinanze, e scegli Consenti.';

  @override
  String get localNetworkOpenSettings => 'Apri Impostazioni';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Apri la pagina di Ferret nelle Impostazioni di Android';

  @override
  String get doctorLocalNetwork =>
      'Ferret non è ancora autorizzato su questa rete Wi-Fi, quindi non può trovare né raggiungere i tuoi dispositivi. Android chiede il permesso prima di qualsiasi app.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret non è autorizzato su questa rete Wi-Fi e Android non lo chiederà più. In Impostazioni apri Autorizzazioni, poi Dispositivi nelle vicinanze, e scegli Consenti.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS sta bloccando Ferret sulla rete locale, quindi non può trovare né raggiungere i tuoi dispositivi. Apri Impostazioni di Sistema, poi Privacy e sicurezza, poi Rete locale, e attiva Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Consenti su questo Wi-Fi';

  @override
  String get localNetworkAskTitle => 'Trova i tuoi dispositivi su questo Wi-Fi';

  @override
  String get localNetworkAskBody =>
      'Ferret cerca i tuoi dispositivi su questa rete Wi-Fi. iOS lo chiede una volta sola.';

  @override
  String get localNetworkAskDetail =>
      'Niente esce dalla tua rete e Ferret cerca solo mentre è aperto.';

  @override
  String get localNetworkAskContinue => 'Continua';

  @override
  String get localNetworkAskNotNow => 'Non ora';

  @override
  String get localNetworkDeniedTitle =>
      '«Rete locale» è disattivata per Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Quindi Ferret non può trovare né raggiungere i tuoi dispositivi. In Impostazioni apri Ferret e attiva Rete locale.';

  @override
  String get doctorLocalNetworkIphone =>
      '«Rete locale» è disattivata per Ferret, quindi non può trovare né raggiungere i tuoi dispositivi. In Impostazioni apri Ferret e attiva Rete locale.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'La tua VPN ($name) fa passare tutto, anche ciò che è destinato a $device qui vicino, quindi Ferret non riesce a raggiungerlo. Nell’app della VPN consenti l’accesso alla rete locale (spesso chiamato «Consenti accesso alla LAN locale»). Su un computer di lavoro, chiedilo al reparto IT.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows non ha aggiunto le regole del firewall. Serve un amministratore. Su un PC di lavoro, chiedi al reparto IT di consentire Ferret sulle reti private: TCP 47640 e 47642–47649, UDP 47641 e 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows considera questa rete Pubblica, quindi nasconde questo PC ai tuoi altri dispositivi. Va bene al bar. A casa o al lavoro:\n1. Fai clic su «Apri impostazioni di rete», poi su Proprietà.\n2. Scegli Rete privata.\n3. Riprova.';

  @override
  String get doctorFirewallBlocked =>
      'Una regola del Firewall di Windows blocca Ferret. Windows ne aggiunge una quando qualcuno fa clic su Annulla alla sua richiesta di accesso alla rete.\n1. Fai clic su «Consenti nel firewall», poi su Sì quando Windows lo chiede.\n2. Riprova.';

  @override
  String get doctorFixOpenNetworkSettings => 'Apri impostazioni di rete';

  @override
  String get bootStarting => 'Avvio di Ferret…';

  @override
  String get bootFailedTitle => 'Impossibile avviare Ferret';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'linux': 'questo computer',
        'other': 'questo dispositivo',
      },
    );
    return 'Qualcosa è andato storto durante la preparazione. Riprova. Se succede ancora, riavvia $_temp0.';
  }

  @override
  String get bootRetry => 'Riprova';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Questo Mac',
        'windows': 'Questo PC',
        'phone': 'Questo telefono',
        'tablet': 'Questo tablet',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 ora è un nuovo dispositivo';
  }

  @override
  String movedBody(String names) {
    return 'Ferret è arrivato da un altro computer. Per non far confondere i due ai tuoi dispositivi, accoppiali di nuovo: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Quello vecchio non c’è più? Allora ogni dispositivo offre «Sostituisci il vecchio» e mantiene le sue impostazioni.';

  @override
  String get movedDismiss => 'Capito';

  @override
  String get doctorWsl =>
      'Qui Ferret è in esecuzione dentro WSL. La rete di WSL impedisce ai tuoi dispositivi di trovarsi, anche quando tutto il resto sembra a posto. Esegui l’accoppiamento dall’altro dispositivo, oppure attiva la rete in modalità mirrored in WSL.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Connesso · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'phone': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Anche $_temp0 si chiama $name. Rinominalo per distinguerli.';
  }

  @override
  String get activityClear => 'Svuota';

  @override
  String get activityUndo => 'Annulla';

  @override
  String get activityClearHint =>
      'Toglie tutto ciò che è finito. Chiamate e trasferimenti in corso restano.';

  @override
  String get settingsActivityShow => 'Mostra Attività';

  @override
  String get settingsActivityShowBody =>
      'Le ultime cose successe con i tuoi dispositivi, sotto di loro. Se disattivato, si vede solo ciò che è in corso, come un trasferimento.';

  @override
  String get lockTitle => 'Ferret è bloccato';

  @override
  String get lockBody => 'Inserisci il PIN di Ferret.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Apri Ferret dalla barra dei menu per sbloccare.',
        'other': 'Apri Ferret dall’area di notifica per sbloccare.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'Elimina';

  @override
  String get lockUnlock => 'Sblocca';

  @override
  String get lockUnlocking => 'Sblocco in corso…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN errato. Ancora $count tentativi prima di dover aspettare.',
      one: 'PIN errato. Ancora 1 tentativo prima di dover aspettare.',
      zero: 'PIN errato.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Troppi tentativi. Riprova tra $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Troppi tentativi. Riprova tra $seconds secondi.',
      one: 'Troppi tentativi. Riprova tra 1 secondo.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Troppi tentativi. Riprova tra $minutes minuti.',
      one: 'Troppi tentativi. Riprova tra 1 minuto.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Blocca ora';

  @override
  String get menuUnlock => 'Sblocca Ferret';

  @override
  String get lockedNoticeTitle => 'Qualcosa di nuovo';

  @override
  String get lockedNoticeBody => 'Sblocca Ferret per vederlo.';

  @override
  String get appLockSection => 'Privacy';

  @override
  String get appLockTitle => 'Blocca Ferret con un PIN';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'prende il tuo telefono',
        'iOS': 'prende il tuo dispositivo',
        'other': 'si siede alla tua scrivania',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android':
            ' Si possono ancora inviare solo gli appunti del telefono stesso.',
        'iOS': ' Si possono ancora inviare solo gli appunti del dispositivo stesso.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'dal blocco schermo del telefono',
        'iOS': 'dal tuo codice',
        'macOS': 'dalla password del Mac',
        'windows': 'dall’accesso a Windows',
        'other': 'dalla password del computer',
      },
    );
    return 'Ferret chiede il suo PIN quando si avvia e ogni volta che si blocca, così chi $_temp0 non può leggere né inviare nulla.$_temp1 È separato $_temp2.';
  }

  @override
  String get appLockChange => 'Cambia PIN';

  @override
  String get appLockPinSaved => 'PIN salvato';

  @override
  String get appLockPinChanged => 'PIN modificato';

  @override
  String get appLockHidden => 'Blocca se nascosto';

  @override
  String get appLockHiddenTooltip =>
      'Per quanto tempo Ferret può restare nascosto prima di bloccarsi';

  @override
  String get appLockNever => 'Mai';

  @override
  String get appLockRightAway => 'Immediatamente';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Scegli un PIN';

  @override
  String get pinChooseBody => 'Da 4 a 6 cifre, solo per Ferret.';

  @override
  String get pinAgainTitle => 'Inserisci di nuovo il PIN';

  @override
  String get pinMismatch => 'I PIN non corrispondono. Scegline uno di nuovo.';

  @override
  String get pinFormat => 'Usa da 4 a 6 cifre.';

  @override
  String get pinCurrentTitle => 'Inserisci il PIN attuale';

  @override
  String get pinNewTitle => 'Scegli un nuovo PIN';

  @override
  String get pinOffTitle => 'Inserisci il PIN per disattivare il blocco';

  @override
  String get pinNext => 'Avanti';

  @override
  String get pinSave => 'Salva';

  @override
  String get pinSaveFailed => 'Impossibile salvare il PIN. Riprova.';

  @override
  String get lockForgot => 'PIN dimenticato?';

  @override
  String get lockBroken =>
      'Impossibile leggere il PIN di Ferret. Usa «PIN dimenticato?» per ricominciare da capo.';

  @override
  String get lockStoreUnavailable =>
      'Ferret non riesce a leggere il tuo PIN in questo momento.';

  @override
  String get lockTryAgain => 'Riprova';

  @override
  String get lockStoreError => 'Impossibile verificare il PIN. Riprova.';

  @override
  String get forgotStartOverFailed => 'Impossibile ricominciare. Riprova.';

  @override
  String get forgotTitle => 'Dissocia tutti i dispositivi e ricomincia da capo';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'su questo telefono',
        'iOS': 'su questo dispositivo',
        'macOS': 'su questo Mac',
        'windows': 'su questo PC',
        'other': 'su questo computer',
      },
    );
    return 'Nessun telefono o tablet a portata di mano? Ricomincia da capo. Ferret dissocia tutti i dispositivi e cancella messaggi, notifiche, cronologia degli appunti, Attività e area temporanea $_temp0. Nome e impostazioni restano. Poi accoppia di nuovo i tuoi dispositivi.';
  }

  @override
  String get forgotAction => 'Ricomincia';

  @override
  String get forgotStarting => 'Si ricomincia…';

  @override
  String get forgotConfirmTitle => 'Dissociare tutti i dispositivi?';

  @override
  String get forgotConfirmBody =>
      'Dissocia tutti i dispositivi e cancella qui messaggi, notifiche, cronologia degli appunti, Attività e area temporanea. Non si può annullare.';

  @override
  String get forgotPageTitle => 'Hai dimenticato il PIN?';

  @override
  String get resetApproveBody =>
      'Approva sul tuo telefono o tablet e il PIN qui verrà rimosso. I tuoi dispositivi e tutto ciò che Ferret ha conservato restano.';

  @override
  String get forgotNoApprover =>
      'Apri Ferret su un telefono o tablet accoppiato per approvare da lì.';

  @override
  String resetApproveOn(String device) {
    return 'Approva su $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Controlla $device e tocca Approva.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Scade tra $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device ha detto di no.';
  }

  @override
  String resetExpired(String device) {
    return '$device non ha risposto in tempo.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device non è connesso.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Riprova tra $time.';
  }

  @override
  String get resetChooseBody =>
      'Ferret è sbloccato. Scegli un nuovo PIN o annulla per lasciare il blocco disattivato.';

  @override
  String get resetLockOff =>
      'Il blocco è disattivato da quando il PIN è stato reimpostato. Riattivalo in Impostazioni.';

  @override
  String resetAskTitle(String device) {
    return 'Reimpostare il PIN di Ferret su $device?';
  }

  @override
  String get resetAskBody =>
      'Qualcuno lì dice di aver dimenticato il PIN di Ferret. Approva solo se sei tu.';

  @override
  String get resetApprove => 'Approva';

  @override
  String get resetDecline => 'Rifiuta';

  @override
  String resetNoticeTitle(String device) {
    return '$device chiede di reimpostare il PIN di Ferret';
  }

  @override
  String get resetNoticeBody => 'Apri Ferret per rispondere.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret sbloccato su $device';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'il volto o l’impronta digitale',
      },
    );
    return 'Sblocca con $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'Anche il PIN funziona sempre. All’avvio, Ferret chiede prima il PIN una volta.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'il volto o l’impronta digitale',
      },
    );
    return 'Usa $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'il volto o l’impronta digitale',
      },
    );
    return 'Inserisci il PIN una volta e potrai usare di nuovo $_temp0.';
  }

  @override
  String get biometricReason => 'Sblocca Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Approva lo sblocco di Ferret su $device';
  }

  @override
  String get resetPinTitle =>
      'Inserisci il PIN di Ferret di questo dispositivo per approvare';

  @override
  String get resetCannotTitle => 'Imposta prima un blocco';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Per approvare, $_temp0 deve avere un PIN di Ferret o un proprio blocco schermo, così solo tu puoi dire di sì.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$device ha chiesto troppe volte di reimpostare il PIN di Ferret. Le sue richieste restano in attesa per un po’.';
  }

  @override
  String get appLockHelloPin => 'Funziona anche il PIN di Windows Hello.';
}
