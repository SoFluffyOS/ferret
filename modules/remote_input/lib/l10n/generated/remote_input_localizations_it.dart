// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class RemoteInputLocalizationsIt extends RemoteInputLocalizations {
  RemoteInputLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Controllo';

  @override
  String get useAsTouchpad => 'Controlla';

  @override
  String get back => 'Indietro';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Lasciare che $device controlli $_temp0?';
  }

  @override
  String consentBody(String device) {
    return '$device può muovere il puntatore, fare clic e scrivere qui finché non lo interrompi. Lo vedrai per tutto il tempo.';
  }

  @override
  String get allowOnce => 'Consenti una volta';

  @override
  String get allowAlways => 'Consenti sempre';

  @override
  String get dontAllow => 'Non consentire';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'Dalle $time. Può muovere il puntatore e scrivere.';
  }

  @override
  String get stop => 'Interrompi controllo';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device sta controllando $_temp0';
  }

  @override
  String get activityStop => 'Interrompi';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device ha controllato $_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Per $minutes min',
      one: 'Per 1 min',
      zero: 'Per meno di un minuto',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Tocca Interrompi controllo per riprendere $_temp0.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device non può ancora controllare $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Consenti Ferret nelle impostazioni di Accessibilità, poi riprova su $device.';
  }

  @override
  String get openSettings => 'Apri Impostazioni';

  @override
  String get dismiss => 'Ignora';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
      zero: 'meno di un minuto',
    );
    return '$device ha controllato $_temp0 per $_temp1 alle $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Consenti ai miei dispositivi di controllare $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Un telefono diventa il suo touchpad e la sua tastiera, oppure un altro computer presta i suoi. Ognuno te lo chiede prima.';

  @override
  String get statusReadyQuartz => 'Attivo. Usa l’accesso di Accessibilità.';

  @override
  String get statusReadySendInput =>
      'Attivo. Le app eseguite come amministratore non si possono controllare.';

  @override
  String get statusReadyUinput =>
      'Attivo. Usa un dispositivo di input virtuale.';

  @override
  String get statusReadyXdotool =>
      'Attivo. Usa xdotool, che funziona solo su X11.';

  @override
  String get statusReadyYdotool => 'Attivo. Usa ydotool.';

  @override
  String get statusNeedsPermission =>
      'L’accesso di Accessibilità è disattivato';

  @override
  String get statusNeedsPermissionBody =>
      'macOS chiede il permesso prima che un’app possa muovere il puntatore o scrivere. Attiva Ferret nell’elenco, poi torna qui. L’interruttore è disattivato? Su un Mac di lavoro decide il reparto IT.';

  @override
  String get allowAccess => 'Consenti accesso';

  @override
  String get statusNoLinuxBackend =>
      'Questo computer non può ancora essere controllato';

  @override
  String get statusNoLinuxBackendBody =>
      'A Ferret serve l’accesso in scrittura a /dev/uinput, oppure xdotool (X11) o ydotool (Wayland). Installane uno con il gestore pacchetti, poi controlla di nuovo.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool è installato, ma il suo servizio non è in esecuzione';

  @override
  String get statusYdotoolNotRunningBody =>
      'Avvia il servizio ydotoold, poi controlla di nuovo.';

  @override
  String get statusFailed => 'Non ancora controllato';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Ferret non sa ancora se può controllare $_temp0. Controlla di nuovo.';
  }

  @override
  String get checkAgain => 'Controlla di nuovo';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Per lasciare che un telefono o un computer controlli $_temp0 senza chiedere, aprilo dalla Home.';
  }

  @override
  String get settingsHostTitle => 'Puntatore e tastiera';

  @override
  String get settingsTouchpadTitle => 'Touchpad';

  @override
  String get summaryOn => 'Attivo';

  @override
  String get summaryOff => 'Disattivato';

  @override
  String get summaryNeedsAccess => 'Serve l’accesso';

  @override
  String get summaryUnavailable => 'Non ancora disponibile';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Controlla $_temp0 senza chiedere';
  }

  @override
  String get permissionAlwaysDetail =>
      'Lo vedi comunque per tutto il tempo, con Interrompi controllo.';

  @override
  String get permissionAlwaysOff =>
      'Il controllo è disattivato. Attivalo in Impostazioni → Controllo.';

  @override
  String get settingsHistoryTitle => 'Chi l’ha controllato';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Nessun dispositivo ha ancora controllato $_temp0.';
  }

  @override
  String get clearHistory => 'Cancella cronologia';

  @override
  String get settingsSpeed => 'Velocità del touchpad';

  @override
  String get settingsSpeedBody =>
      'Quanto si sposta il puntatore a parità di movimento del dito.';

  @override
  String get settingsNaturalScroll => 'Scorrimento naturale';

  @override
  String get settingsNaturalScrollBody =>
      'Sposta due dita verso l’alto per scorrere verso il basso, come sullo schermo del telefono.';

  @override
  String requesting(String device) {
    return 'Chiedo a $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'In attesa di $device';
  }

  @override
  String waitingBody(String device) {
    return 'Su $device: tocca Consenti una volta. Scegli Consenti sempre e non lo chiederà più.';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get touchpadHint =>
      'Un dito sposta il puntatore. Tocca per fare clic, tieni premuto per il clic destro. Due dita per scorrere. Tocca, poi fai scorrere per trascinare.';

  @override
  String get leftButton => 'Clic sinistro';

  @override
  String get rightButton => 'Clic destro';

  @override
  String get keyboardHint => 'Scrivi qui';

  @override
  String get showKeyboard => 'Tastiera';

  @override
  String get hideKeyboard => 'Nascondi tastiera';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Invio';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Sinistra';

  @override
  String get keyRight => 'Destra';

  @override
  String get keyUp => 'Su';

  @override
  String get keyDown => 'Giù';

  @override
  String get mediaPrevious => 'Precedente';

  @override
  String get mediaPlayPause => 'Riproduci o Pausa';

  @override
  String get mediaNext => 'Successivo';

  @override
  String get volumeDown => 'Abbassa volume';

  @override
  String get volumeMute => 'Silenzia';

  @override
  String get volumeUp => 'Alza volume';

  @override
  String get modShift => 'Maiusc';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Opzione';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Comando';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device ha detto di no.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Nessuno ha risposto su $device.';
  }

  @override
  String deniedBusy(String device) {
    return 'Un altro dispositivo sta controllando $device in questo momento.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device ha prima bisogno dell’accesso di Accessibilità. Su $device: apri Ferret e consentilo.',
        'linux':
            '$device ha prima bisogno dell’accesso in scrittura a /dev/uinput, oppure di xdotool o ydotool. Su $device: apri Ferret → Impostazioni → Controllo per vedere cosa serve.',
        'other':
            '$device ha prima bisogno del permesso di muovere il puntatore e scrivere. Su $device: apri Ferret → Impostazioni → Controllo e fai clic su Consenti accesso.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device non può ancora essere controllato. Serve l’accesso in scrittura a /dev/uinput, oppure xdotool o ydotool. Su $device: apri Ferret → Impostazioni → Controllo per vedere quale.',
        'other':
            '$device non può ancora essere controllato. Su $device: apri Ferret → Impostazioni → Controllo per vedere perché.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'Il controllo è disattivato su $device. Su $device: apri Ferret → Impostazioni → Controllo e attivalo.';
  }

  @override
  String deniedVersion(String device) {
    return '$device ha una versione di Ferret più vecchia. Aggiorna Ferret su $device, poi riprova.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Qualcuno l’ha interrotto su $device.';
  }

  @override
  String get stoppedIdle => 'Interrotto dopo molto tempo senza attività.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return '$device non consente più a $_temp0 di controllarlo.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device non riesce più a muovere il puntatore né a scrivere. Su $device: controlla l’accesso di Accessibilità.',
        'linux':
            '$device non riesce più a muovere il puntatore né a scrivere. Su $device: apri Ferret → Impostazioni → Controllo e controlla /dev/uinput, xdotool o ydotool.',
        'other':
            '$device non riesce più a muovere il puntatore né a scrivere. Su $device: apri Ferret → Impostazioni → Controllo per vedere perché.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Connessione persa con $device.';
  }

  @override
  String unreachable(String device) {
    return '$device non ha risposto. Su $device: apri Ferret.';
  }

  @override
  String get tryAgain => 'Riprova';

  @override
  String healthAsksFirst(String device) {
    return 'Chiede prima su $device';
  }

  @override
  String healthAlways(String device) {
    return 'Consentito su $device senza chiedere';
  }

  @override
  String healthControlling(String device) {
    return 'Sta controllando $device ora';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Su $device: apri Ferret → Impostazioni → Controllo e fai clic su Consenti accesso.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'Su $device: apri Ferret → Impostazioni → Controllo per vedere cosa serve.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Su $device: apri Ferret → Impostazioni → Controllo e attiva «Consenti ai miei dispositivi di controllare $_temp0».';
  }

  @override
  String healthVersion(String device) {
    return 'Serve un aggiornamento di Ferret su $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'Su $device: aggiorna Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device non ha risposto l’ultima volta';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'Su $device: apri Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Chiede prima di controllare $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Può controllare $_temp0 senza chiedere';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Sta controllando $_temp0 ora';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Disattivato su $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Apri Impostazioni → Controllo e attiva «Consenti ai miei dispositivi di controllare $_temp0».';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Serve l’accesso di Accessibilità su questo Mac',
        'windows': 'Serve un permesso su questo PC',
        'other': 'Serve un permesso su questo computer',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Apri Impostazioni → Controllo e fai clic su Consenti accesso.';

  @override
  String get healthHostUnavailable => 'Non può ancora essere controllato';

  @override
  String get healthHostUnavailableHelp =>
      'Apri Impostazioni → Controllo per vedere cosa serve.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Serve l’accesso di Accessibilità su $device',
        'linux': 'Servono uinput, xdotool o ydotool su $device',
        'other': 'Serve un permesso su $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device non può essere controllato';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Disattivato su $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Lasciare che $device blocchi $_temp0?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device chiede di bloccare lo schermo adesso. Scegli Consenti sempre e la prossima volta lo blocca subito.';
  }

  @override
  String lockDevice(String device) {
    return 'Blocca $device';
  }

  @override
  String get lockShort => 'Blocca';

  @override
  String lockAsking(String device) {
    return 'Blocco $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Se lo chiede, rispondi su $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device bloccato';
  }

  @override
  String lockDenied(String device) {
    return '$device ha detto di no al blocco';
  }

  @override
  String lockTimedOut(String device) {
    return '$device non ha risposto';
  }

  @override
  String get lockTimedOutDetail =>
      'Nessuno ha detto di sì in tempo, oppure non è più in linea.';

  @override
  String lockBusy(String device) {
    return '$device sta chiedendo di un altro dispositivo';
  }

  @override
  String lockTurnedOff(String device) {
    return 'Il controllo è disattivato su $device';
  }

  @override
  String get lockTurnedOffDetail => 'Attivalo lì in Impostazioni → Controllo.';

  @override
  String lockFailed(String device) {
    return '$device non è riuscito a bloccarsi';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Blocca $_temp0 senza chiedere';
  }

  @override
  String get permissionLockDetail =>
      'Blocca dal telefono, senza nessuna domanda qui.';

  @override
  String presentOn(String device) {
    return 'Presenta su $device';
  }

  @override
  String get presentShort => 'Presenta';

  @override
  String get presentTitle => 'Presentazione';

  @override
  String get presentNext => 'Avanti';

  @override
  String get presentPrevious => 'Indietro';

  @override
  String get presentBlackScreen => 'Schermo nero';

  @override
  String get presentShowSlides => 'Mostra diapositive';

  @override
  String get presentTimerHint => 'Il timer parte con la prima diapositiva';

  @override
  String get presentRestartTimer => 'Tocca l’ora per ricominciare';

  @override
  String get presentWorksWith =>
      'Funziona con PowerPoint, Keynote, Presentazioni Google e PDF a schermo intero, come un telecomando.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Lasciare che $device usi $_temp0 con la sua tastiera e il suo mouse?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Quando passi a $device, la sua tastiera e il suo mouse muovono il puntatore, fanno clic e scrivono qui finché non li interrompi. Lo vedrai per tutto il tempo.';
  }

  @override
  String get settingsScreenTitle => 'Una tastiera e un mouse';

  @override
  String get shortcutScreenNext => 'Tastiera e mouse sul computer successivo';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Tastiera e mouse di nuovo su $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Usa tastiera e mouse di $_temp0 sugli altri miei computer';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next li invia al computer connesso successivo, $home li riporta indietro. Ogni computer lo chiede la prima volta.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ diventa Ctrl su un PC o un computer Linux';

  @override
  String get settingsScreenSwapPc => 'Ctrl diventa ⌘ su un Mac';

  @override
  String get settingsScreenSwapBody =>
      'Copia e incolla funzionano allo stesso modo su entrambi. Hai già scambiato Ctrl e ⌘ nelle impostazioni di macOS? Disattiva questa opzione.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Attivo. $next va a $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Attivo. Nessun computer a cui passare: apri Ferret sull’altro computer.';

  @override
  String get settingsScreenAccess =>
      'Servono Monitoraggio input e Accessibilità';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Così Ferret può trattenere i tasti e il puntatore di $_temp0 mentre sono su un altro computer. Se resta così dopo aver consentito entrambi, esci da Ferret e riaprilo.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Un’altra app usa $next o $home, quindi non arrivano a Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next al computer successivo, $home per tornare qui';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$next su $_temp0 invia la sua tastiera e il suo mouse al computer connesso successivo, in ordine di nome. Premilo di nuovo finché non arrivi a $device. $home li riporta indietro. $device lo chiede la prima volta.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Apri Impostazioni → Controllo e attiva «Usa tastiera e mouse di $_temp0 sugli altri miei computer».';
  }

  @override
  String activityScreenAway(String device) {
    return 'Tastiera e mouse su $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home li riporta indietro';
  }

  @override
  String activityScreenAsking(String device) {
    return 'In attesa che $device consenta la tua tastiera e il tuo mouse';
  }

  @override
  String get screenBringBack => 'Riporta indietro';

  @override
  String get screenNoComputer => 'Nessun computer a cui passare';

  @override
  String get screenNoComputerBody =>
      'Prima connetti con Ferret un Mac, un PC o un computer Linux.';

  @override
  String get screenNeedsAccess => 'Ferret ha bisogno di due autorizzazioni';

  @override
  String get screenNeedsAccessBody =>
      'Consenti Monitoraggio input e Accessibilità in Impostazioni di Sistema → Privacy e sicurezza, poi premi di nuovo ⌃⌥→. L’interruttore è disattivato? Su un Mac di lavoro decide il reparto IT.';

  @override
  String get settingsScreenAccessLinux => 'Deve poter leggere tastiera e mouse';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret li legge da /dev/input, che richiede il gruppo input. Esegui sudo usermod -aG input \$USER in un terminale, poi esci e rientra.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret non riesce a leggere tastiera e mouse';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Esegui sudo usermod -aG input \$USER in un terminale, esci e rientra, poi premi di nuovo $next.';
  }

  @override
  String get screenSecureInput => 'C’è un campo password aperto';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Completalo o chiudilo, poi premi di nuovo ⌃⌥→. Finché è aperto, macOS nasconde a Ferret quello che scrivi, quindi i tuoi tasti restano su $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app sta trattenendo i tuoi tasti';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Esci da $app oppure chiudi il suo campo password, poi premi di nuovo ⌃⌥→. Ha attivato l’input sicuro di macOS, che nasconde a Ferret quello che scrivi.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Impossibile trattenere tastiera e mouse di $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'La tua tastiera e il tuo mouse sono di nuovo su $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device non ha accettato la tua tastiera e il tuo mouse';
  }

  @override
  String screenLost(String device) {
    return 'Connessione persa con $device';
  }

  @override
  String screenStopped(String device) {
    return '$device l’ha interrotto';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Funziona nei nostri test, ma non ancora su abbastanza dispositivi reali';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return 'Controlla $device con un touchpad e una tastiera';
  }
}
