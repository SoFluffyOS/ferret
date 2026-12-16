// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class IphoneLocalizationsIt extends IphoneLocalizations {
  IphoneLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'In riproduzione su $device';
  }

  @override
  String pausedOn(String device) {
    return 'In pausa su $device';
  }

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get next => 'Successivo';

  @override
  String get previous => 'Precedente';

  @override
  String get volumeUp => 'Alza il volume';

  @override
  String get volumeDown => 'Abbassa il volume';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device non ha risposto. Tienilo vicino a $_temp0, poi riprova.';
  }

  @override
  String get problemBluetoothOffTitle => 'Il Bluetooth è disattivato';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Attiva il Bluetooth su $_temp0 per ricevere qui le notifiche e i contenuti multimediali del tuo iPhone.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret non può usare il Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Consenti il Bluetooth a Ferret nelle impostazioni della privacy di $_temp0, poi riprova.';
  }

  @override
  String get problemNoDeviceTitle => 'Scegli il tuo iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Accoppialo con $_temp0, poi sceglilo in Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device non condivide con $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Su $device: Impostazioni → Bluetooth, tocca ⓘ accanto a $_temp0, poi attiva Condividi notifiche di sistema. Non è nell’elenco? Accoppialo di nuovo.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Impostazioni Bluetooth';

  @override
  String get openFailed =>
      'Impossibile aprire le impostazioni Bluetooth. Aprile dalle impostazioni di sistema.';

  @override
  String get setUp => 'Configura';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get settingsEnable => 'Collega un iPhone';

  @override
  String get settingsEnableBody =>
      'Mostra le sue notifiche e ciò che riproduce, tramite Bluetooth. Non c’è nulla da installare sull’iPhone.';

  @override
  String get worksTitle => 'Cosa funziona con un iPhone';

  @override
  String get worksBody =>
      'Le notifiche appena arrivano, con Cancella, Rispondi e Rifiuta. Riproduci, pausa, brano successivo e volume per ciò che riproduce l’iPhone.';

  @override
  String get limitsTitle => 'Non ancora';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Leggere e inviare messaggi (SMS e iMessage) e rispondere alle chiamate su $_temp0. Apple tiene file, appunti e Handoff solo per i propri dispositivi.';
  }

  @override
  String get macNoteTitle => 'Beta su Mac';

  @override
  String get macNote =>
      'Funziona solo mentre macOS stesso è connesso all’iPhone tramite Bluetooth, e macOS potrebbe tenere per sé le notifiche dell’iPhone.';

  @override
  String get statusUnsupported =>
      'Questo computer non ha il Bluetooth LE, che serve per il collegamento con l’iPhone.';

  @override
  String get statusNotConfigured =>
      'Questa versione di Ferret non può usare il Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Connessione a $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Connesso a $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device è fuori portata. Ferret si riconnette appena torna.';
  }

  @override
  String statusFailed(String device) {
    return 'Impossibile comunicare con $device. Riprovo a breve.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Non disponibile su $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device è fuori portata';
  }

  @override
  String summaryNotShared(String device) {
    return '$device non condivide';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device non condivide le sue notifiche. Su $device: Impostazioni → Bluetooth, tocca ⓘ accanto a $_temp0, poi attiva Condividi notifiche di sistema.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device non condivide con $_temp0 ciò che sta riproducendo.';
  }

  @override
  String get setupTitle => 'Accoppia il tuo iPhone';

  @override
  String get setupStepUnlock =>
      'Sull’iPhone: sbloccalo e apri Impostazioni → Bluetooth. Tieni aperta quella schermata.';

  @override
  String get setupStepPairWindows =>
      'Su questo PC, apri le impostazioni Bluetooth, scegli Aggiungi dispositivo → Bluetooth e seleziona l’iPhone. Conferma il codice su entrambi.';

  @override
  String get setupStepPairMac =>
      'Tieni l’iPhone con l’accesso effettuato e vicino a questo Mac con il Bluetooth attivo, così macOS si connette.';

  @override
  String get setupStepPairLinux =>
      'Questo computer ora compare sull’iPhone sotto Altri dispositivi. Toccalo lì e conferma il codice su entrambi.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Quando l’iPhone lo chiede, consentigli di mostrare le notifiche su $_temp0.';
  }

  @override
  String get setupStepChoose => 'Scegli l’iPhone qui sotto.';

  @override
  String get devicesTitle => 'Dispositivi accoppiati';

  @override
  String get devicesEmpty => 'Nessun iPhone accoppiato trovato per ora.';

  @override
  String get devicesRefresh => 'Cerca di nuovo';

  @override
  String get deviceUse => 'Usa';

  @override
  String get deviceConnected => 'Connesso';

  @override
  String get deviceUnnamed => 'Dispositivo senza nome';

  @override
  String get forget => 'Usa un altro iPhone';

  @override
  String get settingsNotifications => 'Mostra le notifiche';

  @override
  String get settingsNotificationsBody =>
      'Solo le nuove. Ciò che era già sull’iPhone resta lì.';

  @override
  String get settingsMedia => 'Controlli multimediali';

  @override
  String get settingsMediaBody =>
      'Una scheda con ciò che riproduce l’iPhone e i suoi controlli.';

  @override
  String get settingsHidePreviews => 'Nascondi il testo delle notifiche';

  @override
  String get settingsHidePreviewsBody =>
      'Mostra solo di quale app si tratta, per quando altri possono vedere il tuo schermo.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Nuova notifica';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Cancella';

  @override
  String get actionAnswer => 'Rispondi';

  @override
  String get actionDecline => 'Rifiuta';

  @override
  String get actionCallBack => 'Richiama';

  @override
  String get actionAccept => 'Accetta';

  @override
  String actionFailedTitle(String device) {
    return '$device non ha risposto';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Non è arrivato a $device. Tienilo vicino a $_temp0, poi riprova.';
  }
}
