// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class MirroringLocalizationsIt extends MirroringLocalizations {
  MirroringLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Schermo';

  @override
  String get showScreen => 'Mostra schermo';

  @override
  String windowTitle(String device) {
    return '$device — Schermo';
  }

  @override
  String inWindowTitle(String device) {
    return 'Lo schermo di $device ha una finestra tutta sua';
  }

  @override
  String get bringToFront => 'Porta in primo piano';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Vedi lo schermo di $device su $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device te lo chiede ogni volta, tranne se è collegato con un cavo che hai autorizzato.';
  }

  @override
  String get stop => 'Interrompi';

  @override
  String get cancel => 'Annulla';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get back => 'Indietro';

  @override
  String get dismiss => 'Ignora';

  @override
  String get fullScreen => 'Schermo intero';

  @override
  String get exitFullScreen => 'Esci da schermo intero';

  @override
  String requestingTitle(String device) {
    return 'Chiedo a $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Rispondi su $device';
  }

  @override
  String waitingBody(String device) {
    return 'Su $device, scegli di condividere l’intero schermo, poi tocca Avvia.';
  }

  @override
  String startingTitle(String device) {
    return '$device ha detto di sì';
  }

  @override
  String get startingBody => 'In attesa della prima immagine…';

  @override
  String screenOffTitle(String device) {
    return 'Lo schermo di $device è spento';
  }

  @override
  String screenOffBody(String device) {
    return 'Riattiva $device per vederlo di nuovo.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device ha detto di no';
  }

  @override
  String endDeniedBody(String device) {
    return 'Qualcuno ha toccato Annulla su $device.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Nessuno ha risposto su $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'La domanda resta su $device per un minuto. Riattiva $device, poi chiedi di nuovo.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device sta già condividendo il suo schermo';
  }

  @override
  String get endBusyBody =>
      'Un telefono condivide lo schermo con un solo dispositivo alla volta. Interrompi prima l’altro.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device non può condividere il suo schermo';
  }

  @override
  String get endUnsupportedBody =>
      'Per mostrare uno schermo serve un telefono Android con Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'La condivisione dello schermo è disattivata su $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Su $device: apri Ferret → Impostazioni → Per il tuo computer e attiva «Consenti ai miei computer di chiedere di vedere questo schermo». Poi apri lì $_temp0 e controlla che possa chiedere.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device non è riuscito a mostrare la domanda';
  }

  @override
  String endCannotAskBody(String device) {
    return 'Su $device: apri Ferret oppure consenti le sue notifiche. Poi chiedi di nuovo.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device ha bisogno di una versione più recente di Ferret';
  }

  @override
  String endVersionBody(String device) {
    return 'Aggiorna Ferret su $device, poi riprova.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device non può inviare un’immagine che $_temp0 sappia mostrare';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Aggiorna Ferret su $device e su $_temp0, poi riprova.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device non è connesso';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Su $device: apri Ferret. Siete sulla stessa rete Wi-Fi di $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device non ha risposto';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'Su $device: apri Ferret. Poi riprova.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Interrotto su $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Qualcuno ha toccato Interrompi su $device.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device ha smesso di condividere';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android interrompe la condivisione quando $device si blocca o quando qualcuno la ferma dalla barra di stato. Sblocca $device, poi mostralo di nuovo.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Connessione persa con $device';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Controlla che $device sia acceso e sulla stessa rete Wi-Fi di $_temp0.';
  }

  @override
  String get endFailedTitle => 'L’immagine si è interrotta';

  @override
  String endFailedBody(String device) {
    return '$device non è riuscito ad acquisire il suo schermo.';
  }

  @override
  String get endDecoderFailedTitle =>
      'Questo computer non è riuscito a mostrare l’immagine';

  @override
  String endDecoderFailedBody(String device) {
    return 'Il video da $device non è partito qui.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Questo computer non può ancora riprodurre il video';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Per mostrare $device qui, installa $package, poi riprova.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Per mostrare $device qui, Windows ha bisogno del Media Feature Pack. Windows 11: Impostazioni → Sistema → Funzionalità facoltative → Visualizza funzionalità. Windows 10: Impostazioni → App → App e funzionalità → Funzionalità facoltative → Aggiungi una funzionalità. Installalo, riavvia il PC, poi riprova.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persi',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Stai vedendo lo schermo di $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Condivisione dello schermo con $device';
  }

  @override
  String sharingBody(String time) {
    return 'Tutto ciò che c’è su questo schermo è visibile lì. Dalle $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device vuole vedere questo schermo';
  }

  @override
  String get askingBody =>
      'Rispondi alla richiesta di Android. Se non la vedi, tocca la notifica di Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return '$device ha visto lo schermo di $_temp0 per $duration alle $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Hai visto lo schermo di $device per $duration alle $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => 'Tocca per rispondere';

  @override
  String get noticeAskChannel => 'Richieste di condivisione dello schermo';

  @override
  String get noticeSharingBody =>
      'Tutto ciò che c’è su questo schermo è visibile lì';

  @override
  String get noticeSharingChannel => 'Condivisione dello schermo';

  @override
  String get settingsAllow =>
      'Consenti ai miei computer di chiedere di vedere questo schermo';

  @override
  String get settingsAllowBody =>
      'Android te lo chiede ogni volta. Non viene condiviso nulla prima del tuo sì.';

  @override
  String sharingTitleSound(String device) {
    return 'Condivisione di schermo e audio con $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Tutto ciò che c’è su questo schermo è visibile lì, con l’audio. Dalle $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Tutto ciò che c’è su questo schermo è visibile lì, con l’audio';

  @override
  String get settingsSendSound => 'Invia anche l’audio';

  @override
  String get settingsSendSoundBody =>
      'I computer che mostrano questo schermo sentono anche ciò che riproduce: musica, video, giochi. Solo mentre lo schermo è condiviso, e mai il microfono. Alcune app lo bloccano e restano mute.';

  @override
  String get settingsSendSoundPermission =>
      'Android chiama questa autorizzazione «registra audio» e la mette sotto Microfono. Ferret acquisisce solo ciò che riproduce il telefono.';

  @override
  String get settingsSendSoundDenied =>
      'Android non l’ha consentito. Per cambiarlo, apri Ferret nelle impostazioni delle app di Android, poi Autorizzazioni → Microfono.';

  @override
  String get settingsSendSoundUnsupported =>
      'Per inviare l’audio serve Android 10 o successivo.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Questo tablet',
        'other': 'Questo telefono',
      },
    );
    return '$_temp0 non può acquisire il suo schermo';
  }

  @override
  String get settingsHistoryTitle => 'Cronologia';

  @override
  String get settingsHistoryEmptyShared =>
      'Nessuno ha ancora visto questo schermo.';

  @override
  String get clearHistory => 'Cancella cronologia';

  @override
  String get settingsPerDevice =>
      'Per impedire a un computer di chiedere, aprilo dalla Home.';

  @override
  String get summaryOff => 'Disattivato';

  @override
  String get summaryAsks => 'Chiede ogni volta';

  @override
  String get summaryCantCapture => 'Non può acquisire';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Chiedi di vedere lo schermo di $_temp0';
  }

  @override
  String get permissionAskOff =>
      'Lo schermo è disattivato per tutti i computer. Attivalo in Impostazioni → Per il tuo computer.';

  @override
  String healthAsks(String device) {
    return 'Chiede su $device ogni volta';
  }

  @override
  String get healthTryAgainHelp => 'Scegli Mostra schermo per riprovare.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Disattivato su $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Apri Impostazioni → Per il tuo computer e attiva «Consenti ai miei computer di chiedere di vedere questo schermo».';

  @override
  String healthShareBlocked(String device) {
    return 'Disattivato per $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Attiva «Chiedi di vedere lo schermo di $_temp0» per $device, più in basso in questa pagina.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Vede ora lo schermo di $_temp0';
  }

  @override
  String get healthShareAsks => 'Te lo chiede ogni volta';

  @override
  String get healthViewing => 'Mostra qui il suo schermo';

  @override
  String healthTurnedOff(String device) {
    return 'Disattivato su $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device non può condividere il suo schermo';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device non è riuscito a mostrare la domanda';
  }

  @override
  String healthFailed(String device) {
    return '$device non è riuscito ad acquisire il suo schermo';
  }

  @override
  String get healthDecoderFailed =>
      'Questo computer non è riuscito a mostrare l’immagine';

  @override
  String get healthDecoderMissing =>
      'Questo computer ha prima bisogno di un decoder video';

  @override
  String get targetCable => 'Cavo';

  @override
  String get targetWireless => 'Debug wireless';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Installa gli strumenti della piattaforma Android (includono adb) su $_temp0. Questa pagina va avanti da sola.';
  }

  @override
  String get setupDownloadToolTitle =>
      'Scarica lo strumento di aiuto di Android';

  @override
  String get setupDownloadToolBody =>
      'Ferret scarica da Google gli strumenti della piattaforma Android, circa 16 MB, una sola volta.';

  @override
  String get download => 'Scarica';

  @override
  String get downloading => 'Download in corso…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Il download non è terminato. Controlla la connessione a Internet di $_temp0 e riprova.';
  }

  @override
  String get setupStartToolTitle => 'Avvia lo strumento di aiuto di Android';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Ferret non può avviare adb su $_temp0. Apri Android Studio oppure esegui adb start-server nel Terminale. Questa pagina va avanti da sola.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Ferret ha bisogno del tuo consenso su $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Consenti Ferret in Rete locale, nelle impostazioni di privacy di $_temp0.';
  }

  @override
  String get buttonBack => 'Indietro';

  @override
  String get buttonHome => 'Home';

  @override
  String get buttonRecents => 'Recenti';

  @override
  String get receiverAirplayTitle => 'Mostra qui gli schermi di iPhone e iPad';

  @override
  String get receiverAirplayBody =>
      'Questo computer compare in Mirroring dello schermo nel Centro di Controllo dell’iPhone. Ti viene chiesto prima che compaia qualcosa.';

  @override
  String get receiverOtherTitle =>
      'Lascia che altri dispositivi inviino qui il loro schermo';

  @override
  String get receiverOtherBody =>
      'Ti viene chiesto prima che compaia qualcosa.';

  @override
  String allowTitle(String device) {
    return '$device vuole mostrare qui il suo schermo';
  }

  @override
  String get allow => 'Mostra';

  @override
  String get dontAllow => 'Non consentire';

  @override
  String get close => 'Chiudi';

  @override
  String get showAgain => 'Mostra di nuovo';

  @override
  String get askAgain => 'Chiedi di nuovo';

  @override
  String askAgainIn(String time) {
    return 'Potrai chiedere di nuovo tra $time.';
  }

  @override
  String get how => 'Come';

  @override
  String get why => 'Perché?';

  @override
  String get wake => 'Riattiva';

  @override
  String get notMine => 'Non è mio';

  @override
  String get showIt => 'Mostra';

  @override
  String startingCableTitle(String device) {
    return 'Mostro $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'Non c’è niente su $device? Apri la notifica di Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android lo chiede ogni volta. Ferret non può saltarlo e non lo farebbe.';

  @override
  String timeLeft(String time) {
    return '$time rimasti';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Riconnessione a $device…';
  }

  @override
  String lostTitle(String device) {
    return 'Connessione persa con $device';
  }

  @override
  String lostBody(String device) {
    return 'Riparte quando $device torna disponibile.';
  }

  @override
  String lostCableBody(String device) {
    return 'Ricollega $device. L’immagine riparte da sola.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Parte da solo quando $device si connette.';
  }

  @override
  String get orDivider => 'oppure';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Collega $device a $_temp0';
  }

  @override
  String get plugInBody => 'Puoi anche fare clic e scrivere su di esso.';

  @override
  String get buttonRotate => 'Ruota';

  @override
  String get buttonKeyboard => 'Tastiera';

  @override
  String get buttonScreenshot => 'Screenshot';

  @override
  String screenshotSaved(String folder) {
    return 'Salvato in $folder';
  }

  @override
  String get screenshotFailed => 'Impossibile salvare lo screenshot.';

  @override
  String get showInFinder => 'Mostra nel Finder';

  @override
  String get showInFolder => 'Mostra nella cartella';

  @override
  String get buttonNotifications => 'Pannello notifiche';

  @override
  String get buttonVolumeUp => 'Alza volume';

  @override
  String get buttonVolumeDown => 'Abbassa volume';

  @override
  String get buttonPower => 'Accensione';

  @override
  String get more => 'Altro';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'clic destro';

  @override
  String get keyMiddleClick => 'clic centrale';

  @override
  String get viewOnly => 'Solo visualizzazione';

  @override
  String viewOnlyBody(String device) {
    return '$device condivide l’immagine, non i controlli. Per fare clic e scrivere, collegalo con un cavo.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'Un iPhone o un iPad condivide l’immagine, non i controlli.';

  @override
  String get controlWithCable => 'Controlla con il cavo';

  @override
  String get viewOnlyToast => 'Solo visualizzazione.';

  @override
  String get keepToolbar => 'Mantieni visibile la barra degli strumenti';

  @override
  String get phoneScreenOff => 'Schermo del telefono spento';

  @override
  String get soundTitle => 'Audio';

  @override
  String get soundDetailHere => 'Qui';

  @override
  String get soundDetailThere => 'Sul telefono';

  @override
  String get soundDetailNone => 'Nessuno';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Su $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'Su $device';
  }

  @override
  String get soundVolume => 'Volume';

  @override
  String soundMovesNote(String device) {
    return '$device resta in silenzio mentre il suo audio si sente qui.';
  }

  @override
  String soundCopiesNote(String device) {
    return 'Anche $device continua a riprodurre: abbassa il suo volume per sentirlo solo qui. Le app che bloccano l’acquisizione, come alcune app video, restano mute.';
  }

  @override
  String soundNextTime(String device) {
    return '$device deve dire di sì di nuovo, quindi l’audio parte la prossima volta.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device non sta inviando il suo audio. Sul telefono apri Ferret, poi Impostazioni → Schermo, e attiva «Invia anche l’audio».';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device non può inviare il suo audio. Servono Android 11 o successivo e uno schermo sbloccato quando parte l’immagine.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device non può inviare il suo audio. Servono Android 10 o successivo e l’ultima versione di Ferret.';
  }

  @override
  String soundFailed(String device) {
    return '$device non è riuscito ad acquisire il suo audio. Interrompi, poi mostra di nuovo lo schermo.';
  }

  @override
  String get soundNoOutput =>
      'Questo computer non è riuscito a riprodurre l’audio. Controlla l’uscita audio.';

  @override
  String get soundAirplay =>
      'L’audio tramite AirPlay non c’è ancora. Resta sull’iPhone.';

  @override
  String get soundWaiting => 'In attesa dell’audio…';

  @override
  String get qualityGood => 'Buona';

  @override
  String get qualitySlow => 'Lenta';

  @override
  String get qualityPoor => 'Scarsa';

  @override
  String get pictureTitle => 'Immagine';

  @override
  String pictureTooltip(String quality) {
    return 'Immagine: $quality';
  }

  @override
  String get presetAuto => 'Auto';

  @override
  String get presetAutoBody => 'Ferret si adatta';

  @override
  String get presetSharp => 'Nitida';

  @override
  String get presetSharpBody => 'Dimensione intera';

  @override
  String get presetFast => 'Veloce';

  @override
  String get presetFastBody => 'Più piccola, fluida';

  @override
  String get presetRestarts => 'Cambiarla riavvia l’immagine.';

  @override
  String presetNextTime(String device) {
    return '$device deve dire di sì di nuovo per una modifica, quindi vale dalla prossima volta.';
  }

  @override
  String get presetAirplay => 'La qualità la sceglie l’iPhone.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Per ora immagine di base su $_temp0 (circa 10 al secondo).';
  }

  @override
  String get details => 'Dettagli';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Cavo';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Lo mostro invece tramite il cavo.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Con un cavo, $device non chiede ogni volta. Fallo solo con il tuo telefono.';
  }

  @override
  String noticeSlow(String device) {
    return 'Connessione lenta con $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Connessione lenta con $device. Avvicinati al Wi-Fi oppure collegalo con un cavo.';
  }

  @override
  String get useFast => 'Usa Veloce';

  @override
  String get textFieldHint => 'Scrivi o incolla, poi premi Invio';

  @override
  String get send => 'Invia';

  @override
  String replaceTitle(String current, String next) {
    return 'Smettere di mostrare $current e mostrare $next?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Mostra $device';
  }

  @override
  String leaveTitle(String device) {
    return 'Smettere di mostrare $device?';
  }

  @override
  String get leaveBody =>
      'Uscire da questa pagina interrompe la condivisione su entrambi i dispositivi.';

  @override
  String get keepShowing => 'Continua a mostrare';

  @override
  String setupTitle(String device) {
    return 'Mostra $device con un cavo';
  }

  @override
  String get setupSubtitle => 'Non serve nessuna app sul telefono.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Collega il telefono a $_temp0';
  }

  @override
  String get stepDebugging => 'Attiva il debug USB';

  @override
  String get stepDebuggingOn => 'Sul telefono:';

  @override
  String get stepDebugging1 => 'Impostazioni → Informazioni sul telefono';

  @override
  String get stepDebugging2 => 'Tocca 7 volte Numero build';

  @override
  String get stepDebugging3 =>
      'Impostazioni → Sistema → Opzioni sviluppatore → Debug USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, altri';

  @override
  String get brandsBody =>
      'Samsung: Numero build è sotto Informazioni sul telefono → Informazioni sul software.\nXiaomi: tocca la versione del sistema operativo invece di Numero build e attiva anche il debug USB (impostazioni di sicurezza), altrimenti i clic non funzionano.\nAltri telefoni: cerca Numero build nelle Impostazioni.';

  @override
  String get stepAllow => 'Tocca Consenti sul telefono';

  @override
  String stepAllowNamed(String device) {
    return 'Su $device: tocca Consenti. Seleziona «Consenti sempre da questo computer».';
  }

  @override
  String get setupWaiting => 'In attesa del telefono…';

  @override
  String get setupCables =>
      'Molti cavi servono solo per ricaricare. Prova con un altro.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Una volta consentito, $_temp0 può vedere e controllare il telefono senza chiedere. Fallo solo con il tuo telefono.';
  }

  @override
  String get setupUnsupported =>
      'Questo computer non può mostrare un telefono tramite cavo.';

  @override
  String airplayOn(String device) {
    return 'Su $device:';
  }

  @override
  String get airplayStep1 =>
      'Apri il Centro di Controllo (scorri verso il basso dall’angolo in alto a destra)';

  @override
  String get airplayStep2 => 'Tocca Mirroring dello schermo';

  @override
  String airplayStep3(String computer) {
    return 'Scegli «$computer»';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'In ascolto… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Solo visualizzazione. Senza audio. Beta: un aggiornamento di iOS può romperlo.';

  @override
  String get airplayMacTitle => 'I Mac lo fanno già';

  @override
  String airplayMacBody(String device) {
    return 'Su $device, scegli questo Mac in Mirroring dello schermo, oppure usa Mirroring iPhone.';
  }

  @override
  String get useFerretAnyway => 'Usa Ferret lo stesso';

  @override
  String airplayConnecting(String device) {
    return '$device si sta connettendo';
  }

  @override
  String get airplayConnectingBody =>
      'Il nome è quello che il dispositivo si dà da solo. Di’ di sì solo se è tuo.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Nessuno ha scelto $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret è stato in ascolto per due minuti, poi si è fermato.';

  @override
  String get listenAgain => 'Ascolta di nuovo';

  @override
  String viewingDetail(String time, String way) {
    return 'Dalle $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Chiedo a $device…';
  }

  @override
  String get lookForCableTitle => 'Cerca telefoni collegati con un cavo';

  @override
  String get lookForCableBody =>
      'Mostra ogni telefono Android collegato con il debug USB attivo.';

  @override
  String get summaryCable => 'Cerca un cavo';

  @override
  String sharingReconnecting(String device) {
    return '$device si è disconnesso. Aspetto un momento che torni.';
  }

  @override
  String get endStoppedHereTitle => 'Interrotto';

  @override
  String endStoppedHereBody(String device) {
    return '$device non condivide più il suo schermo.';
  }

  @override
  String get allowNoticeBody => 'Di’ di sì solo se è tuo.';

  @override
  String get controlAsk => 'Controlla';

  @override
  String get controlAsking => 'Chiedo…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Su $device, tocca Una volta o Sempre per lasciare che $_temp0 faccia clic e scriva lì.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Ora puoi fare clic e scrivere su $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device ha detto di no al controllo. Puoi comunque guardare.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Nessuno ha risposto su $device. Fai clic su Controlla per chiedere di nuovo.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device ha interrotto il controllo. Puoi comunque guardare.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Per fare clic e scrivere tramite Wi-Fi, attiva il controllo di Ferret su $device: apri Ferret lì, poi Impostazioni → Per il tuo computer.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Lasciare che $computer controlli $phone mentre ne mostra lo schermo?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Lasciare che $computer controlli $phone?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Mentre mostra questo schermo, $computer può toccare, scorrere e scrivere qui, finché non lo interrompi.';
  }

  @override
  String get controlAlways => 'Sempre';

  @override
  String get controlOnce => 'Una volta';

  @override
  String get controlNo => 'No';

  @override
  String controlledTitle(String computer) {
    return 'Controllato da $computer';
  }

  @override
  String get controlledBody =>
      'Può toccare e scrivere qui mentre mostra questo schermo.';

  @override
  String get controlStop => 'Interrompi controllo';

  @override
  String get controlStopSharing => 'Interrompi condivisione';

  @override
  String get noticeControlChannel => 'Controllo da un computer';

  @override
  String get settingsControlTitle => 'Controllo da un computer';

  @override
  String get settingsControlPowerUps =>
      'Un computer che mostra questo schermo può toccare e scrivere qui, tramite i Potenziamenti. Te lo chiede prima.';

  @override
  String get settingsControlService =>
      'Il controllo di Ferret è attivo. Un computer che mostra questo schermo può toccare e scrivere qui dopo avertelo chiesto.';

  @override
  String get settingsControlOff =>
      'Per lasciare che un computer che mostra questo schermo tocchi e scriva qui, attiva il controllo di Ferret nelle impostazioni di Accessibilità di Android.';

  @override
  String get settingsControlTurnOn => 'Attiva il controllo di Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Attiva controllo…';

  @override
  String get settingsControlOpen => 'Impostazioni di Accessibilità';

  @override
  String get settingsControlOpenShort => 'Apri impostazioni';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count computer controllano',
      one: '1 computer controlla',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return '$_temp0 $_temp1 senza chiedere.';
  }

  @override
  String get settingsControlAskAgain => 'Chiedi ogni volta';

  @override
  String get controlDisclosureTitle => 'Attivare il controllo di Ferret?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Il controllo di Ferret è un servizio di accessibilità di Android. Con esso, un computer che hai accoppiato può toccare, scorrere, premere Indietro e Home e scrivere su $_temp0.\n\nAgisce solo mentre mostri questo schermo a quel computer e hai detto di sì al controllo. Una notifica lo ricorda per tutto il tempo, con Interrompi.\n\nPer scrivere, legge il campo di testo in cui digiti. Non legge nient’altro, non conserva nulla e non invia nulla da nessuna parte.';
  }

  @override
  String get controlDisclosureSteps =>
      'Poi, in Accessibilità, tocca Controllo di Ferret e attivalo.';

  @override
  String get controlDisclosureOpen => 'Apri impostazioni';

  @override
  String get notNow => 'Non ora';

  @override
  String useCamera(String device) {
    return 'Usa la fotocamera di $device';
  }

  @override
  String get useCameraShort => 'Usa fotocamera';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Fotocamera';
  }

  @override
  String get cameraSavePicture => 'Salva un’immagine';

  @override
  String get cameraSwitch => 'Cambia fotocamera';

  @override
  String get cameraUseAgain => 'Usa di nuovo';

  @override
  String get cameraPictureNote =>
      '720p a 30 fotogrammi al secondo, come una webcam.';

  @override
  String cameraWaitingBody(String device) {
    return 'Su $device, tocca Una volta o Sempre per attivare la fotocamera.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Non c’è niente su $device? Apri Ferret lì.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Qualcuno ha toccato No su $device.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device è occupato';
  }

  @override
  String get cameraBusyBody =>
      'Il suo schermo o la sua fotocamera sono già attivi per un dispositivo. Interrompi prima quello.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device non può condividere la sua fotocamera';
  }

  @override
  String get cameraUnsupportedBody =>
      'Per usare la fotocamera di un telefono serve un telefono Android con l’ultima versione di Ferret.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'La fotocamera è disattivata su $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Su $device: apri Ferret → Impostazioni → Per il tuo computer e attiva «Consenti ai miei computer di chiedere di usare questa fotocamera». Poi apri lì $_temp0 e controlla che possa chiedere.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device non è riuscito ad attivare la sua fotocamera';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'Su $device: apri Ferret e consenti la fotocamera. Poi chiedi di nuovo.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'La fotocamera di $device è spenta.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device ha spento la sua fotocamera';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android ha chiuso la fotocamera, oppure l’ha presa un’altra app. Usala di nuovo quando $device è pronto.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device non è riuscito ad avviare la sua fotocamera.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Stai usando la fotocamera di $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Hai usato la fotocamera di $device per $duration alle $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return '$device ha usato la fotocamera di $_temp0 per $duration alle $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Smettere di usare la fotocamera di $device?';
  }

  @override
  String get cameraLeaveBody => 'Uscire da questa pagina spegne la fotocamera.';

  @override
  String get cameraKeep => 'Lascia accesa';

  @override
  String cameraAskTitle(String computer) {
    return '$computer vuole usare la tua fotocamera';
  }

  @override
  String get cameraAskBody =>
      'Vedrà attraverso la fotocamera e sentirà il microfono, finché non lo interrompi.';

  @override
  String cameraOnTitle(String computer) {
    return 'Fotocamera attiva per $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Vede e sente attraverso $_temp0. Dalle $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Vede attraverso la fotocamera di $_temp0. Il microfono è spento. Dalle $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Vede e sente attraverso $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Vede attraverso la fotocamera di $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Fotocamera per un computer';

  @override
  String get settingsCameraTitle => 'Fotocamera per un computer';

  @override
  String get settingsCameraAllow =>
      'Consenti ai miei computer di chiedere di usare questa fotocamera';

  @override
  String get settingsCameraAllowBody =>
      'Rispondi Una volta, Sempre o No. Una notifica con Interrompi resta visibile finché la fotocamera è accesa.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count computer usano questa fotocamera senza chiedere.',
      one: '1 computer usa questa fotocamera senza chiedere.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Chiedi di usare la fotocamera di $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'La fotocamera è disattivata per tutti i computer. Attivala in Impostazioni → Per il tuo computer.';

  @override
  String get cameraTitle => 'Fotocamera';

  @override
  String displayUse(String device) {
    return 'Usa $device come schermo';
  }

  @override
  String displayStopUsing(String device) {
    return 'Smetti di usare $device come schermo';
  }

  @override
  String get displayUseShort => 'Usa come schermo';

  @override
  String get displayStopShort => 'Interrompi schermo';

  @override
  String displayAskingTitle(String device) {
    return 'Chiedo a $device di fare da schermo…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Qualcuno su $device deve dire di sì lì.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Creo uno schermo per $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device è uno schermo per $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Dalle $time · Disponilo in Impostazioni di Sistema → Monitor';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device ha detto di no a fare da schermo',
        'timedOut': 'Nessuno ha risposto su $device',
        'busy': '$device è già lo schermo di un altro computer',
        'unsupported':
            '$device non può ancora fare da schermo. Aggiorna Ferret lì.',
        'notConnected': '$device non è connesso',
        'noAnswer': '$device non ha risposto',
        'cannotExtend': 'Questo Mac non può creare uno schermo aggiuntivo. Serve macOS 12.3 o successivo.',
        'needsScreenRecording':
            'Consenti Ferret in Registrazione schermo per usare $device come schermo',
        'stoppedHere': 'Hai smesso di usare $device come schermo',
        'stoppedThere': '$device ha smesso di fare da schermo',
        'lostConnection':
            'Connessione persa con $device, quindi il suo schermo è sparito',
        'systemEnded': 'macOS ha terminato lo schermo su $device',
        'other': 'Lo schermo su $device ha smesso di funzionare',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Impostazioni di Sistema → Privacy e sicurezza → Registrazione schermo. Attiva Ferret, poi chiudilo e riaprilo. L’interruttore è disattivato? Su un Mac di lavoro decide il reparto IT.';

  @override
  String get displayOpenSettings => 'Apri Impostazioni';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'android': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$device vuole usare $_temp0 come schermo';
  }

  @override
  String get displayAllowBody =>
      'Mouse e tastiera funzioneranno sul suo desktop. Consenti solo se è tuo.';

  @override
  String get displayAllow => 'Consenti';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Questo Mac',
        'windows': 'Questo PC',
        'android': 'Questo telefono',
        'tablet': 'Questo tablet',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 è lo schermo di $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Dalle $time · Esc esce da schermo intero';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Schermo aggiuntivo';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Connessione a $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device sta creando uno schermo grande come questo.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Schermo di $device';
  }

  @override
  String get displayEscHint => 'Esc esce da schermo intero';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'android': 'questo telefono',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device ha smesso di usare $_temp0 come schermo',
        'stoppedHere': 'Hai smesso di fare da schermo per $device',
        'lostConnection': 'Connessione persa con $device',
        'noAnswer': '$device non ha inviato il suo schermo',
        'denied': '$device ha ritirato la sua offerta',
        'other': 'Lo schermo di $device ha smesso di funzionare',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device non può ancora ricevere i tuoi clic: consenti Ferret in Accessibilità lì.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Le tue dita funzioneranno come mouse. Consenti solo se è tuo.';

  @override
  String displayShowingSince(String time) {
    return 'Dalle $time';
  }

  @override
  String get displayTouchHint =>
      'Tocca per fare clic · Tieni premuto per il clic destro · Due dita per scorrere';

  @override
  String displayHandleLabel(String device) {
    return 'Mostra la barra dello schermo di $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'Smettere di fare da schermo per $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'Le sue finestre su questo schermo tornano su $device.';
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
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Questo tablet',
        'other': 'Questo telefono',
      },
    );
    return '$_temp0 è lo schermo di $device';
  }

  @override
  String get displayingBody =>
      'Tocca per vederlo di nuovo. Si interrompe da solo dopo 10 minuti in background.';

  @override
  String get desktop => 'Desktop';

  @override
  String get openAppShort => 'Apri app';

  @override
  String openAppOn(String device) {
    return 'Apri un\'app di $device in una finestra';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Desktop';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key esce da schermo intero';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Cerca nelle app di $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Aperte su $device';
  }

  @override
  String get appKeepOnTop => 'Mantieni in primo piano';

  @override
  String appMoveToPhone(String device) {
    return 'Sposta su $device';
  }

  @override
  String get appOpenOwnWindow => 'Apri in una finestra a sé';

  @override
  String get appMoveToDesktop => 'Sposta sul Desktop';

  @override
  String get desktopFavourites => 'Preferite';

  @override
  String get desktopRecent => 'Recenti';

  @override
  String get desktopAllApps => 'Tutte le app';

  @override
  String desktopNoResults(String query) {
    return 'Nessuna app corrisponde a «$query»';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Impostazioni';

  @override
  String get desktopSettingsApp => 'Impostazioni del Desktop';

  @override
  String get desktopWallpaperTracks => 'Tracce';

  @override
  String get desktopWallpaperPaws => 'Zampe';

  @override
  String get desktopWallpaperRelay => 'Staffetta';

  @override
  String get desktopWallpaperOled => 'Nero (OLED)';

  @override
  String get desktopPhoneApps => 'App del telefono';

  @override
  String get desktopAppSize => 'Dimensione delle app';

  @override
  String get desktopAppSizeKeywords =>
      'scala zoom più grande più piccolo testo';

  @override
  String get desktopAppSizeNote =>
      'Le app che apri da ora in poi hanno la nuova dimensione.';

  @override
  String get desktopPictures => 'Immagini';

  @override
  String get desktopAddFavourite => 'Aggiungi alle preferite';

  @override
  String get desktopRemoveFavourite => 'Rimuovi dalle preferite';

  @override
  String desktopLoading(String device) {
    return 'Ricerca delle app di $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Collega $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Desktop apre le app del telefono tramite adb: un cavo USB con il debug USB, o il debug wireless sulla stessa rete Wi-Fi.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Desktop richiede Android 10 o versioni successive';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device ha Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Nessuna app trovata';

  @override
  String desktopNoAppsBody(String device) {
    return 'Sblocca $device e riprova.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device non può inviare altre app insieme';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Chiudi una delle sue finestre per aprire $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app è tornata su $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret non è riuscito a portarla in primo piano. Aprila dalle app recenti del telefono.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Le app di $device sono nel Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Fai clic su una per aprirla in una finestra, o premi $keys per cercarle tutte.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Fai clic su una per aprirla in una finestra, o cercale tutte con la lente.';

  @override
  String appOpening(String app) {
    return 'Apertura di $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'Spostamento di $app da $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app è rimasta su $device';
  }

  @override
  String get appStayedBody =>
      'Alcune app si aprono solo sullo schermo del telefono. In schermo diviso? Escine e riprova.';

  @override
  String appLockedTitle(String device) {
    return 'Sblocca $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app si apre qui appena viene sbloccato.';
  }

  @override
  String get endPhoneLockedBody => 'Sbloccalo e riprova.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device non è riuscito a inviare $app';
  }

  @override
  String get appFailedBody => 'Riprova, oppure riavvia il telefono.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device non è più collegato';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Ricollegalo, poi riapri $app.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Impossibile vedere le app di $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Rilascia per inviare a $device';
  }

  @override
  String get dropHoverAdb =>
      'Le app (.apk) vengono installate. Gli altri file vanno in Download.';

  @override
  String get dropHoverFerret =>
      'I file vanno dove Ferret salva ciò che riceve. Per installare app, collega un cavo o attiva il Debug wireless.';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Copia di $file su $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copia di $count file su $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Invio di $file a $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invio di $count file a $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Copia di $app su $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Installazione di $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Installazione di $app, $index di $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Installazione di $app… Controlla $device, potrebbe chiederti qualcosa.';
  }

  @override
  String appInstalled(String app) {
    return '$app installata.';
  }

  @override
  String appUpdated(String app) {
    return '$app aggiornata.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count app installate.',
      one: '1 app installata.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed app installate',
      one: '1 app installata',
    );
    return '$_temp0, $failed no.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device ha una versione più recente di $app. I suoi dati potrebbero non funzionare con questa più vecchia.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device mantiene la versione più recente di $app. Android consente di tornare a una versione precedente solo per le build di test.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app su $device viene da qualcun altro. Disinstallala prima lì per installare questa. Così si cancellano i suoi dati: fanne prima un backup.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Spazio insufficiente su $device per $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app non è fatta per $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app richiede un Android più recente.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device blocca le installazioni da computer.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Impossibile installare $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android dice: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file è in Download su $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file sono in Download su $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret non sa ancora installare i file .$extension. Il file è in Download su $device.';
  }

  @override
  String get foldersNotYet => 'Non è ancora possibile inviare cartelle.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Impossibile inviare $file a $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile inviare $count file a $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file è su $device. Per installarlo da qui, collega un cavo o attiva il Debug wireless.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file inviato a $device.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file inviati a $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Prova comunque';

  @override
  String get openApp => 'Apri';

  @override
  String get showDetails => 'Dettagli';

  @override
  String get showFailed => 'Mostra';

  @override
  String get sendFile => 'Invia file…';

  @override
  String closeAppTitle(String app) {
    return 'Chiudere $app?';
  }

  @override
  String closeAppBody(String device) {
    return 'Si chiude anche su $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Chiudi $app';
  }

  @override
  String get dontAskAgain => 'Non chiedere più';

  @override
  String get forceStop => 'Termina';

  @override
  String forceStopTitle(String app) {
    return 'Terminare $app?';
  }

  @override
  String forceStopBody(String device) {
    return 'Tutto ciò che fa su $device si ferma, anche in background. Ciò che non è salvato potrebbe andare perso.';
  }

  @override
  String get desktopAskBeforeClosing => 'Chiedi prima di chiudere un\'app';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'chiudi esci ferma conferma finestra';

  @override
  String get desktopOpenInWindow => 'Apri in una finestra';
}
