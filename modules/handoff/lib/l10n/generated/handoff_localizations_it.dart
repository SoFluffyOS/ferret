// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class HandoffLocalizationsIt extends HandoffLocalizations {
  HandoffLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Continua';

  @override
  String get cardTitle => 'Continua';

  @override
  String continueFrom(String title, String device) {
    return 'Continua «$title» da $device';
  }

  @override
  String get open => 'Apri';

  @override
  String get dismiss => 'Ignora';

  @override
  String get cancel => 'Annulla';

  @override
  String get openFailed =>
      'Questo dispositivo non riesce ad aprirlo. Potrebbe servire un’app che qui non è installata.';

  @override
  String get openDeferred => 'Apri Ferret per continuare.';

  @override
  String get actionSendLink => 'Invia un link…';

  @override
  String get actionSendCurrentPage => 'Invia pagina attuale';

  @override
  String sendLinkTitle(String device) {
    return 'Invia a $device';
  }

  @override
  String get sendLinkLabel => 'Link o testo';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Invia';

  @override
  String get sendEmpty => 'Niente da inviare. Incolla un link o del testo.';

  @override
  String sendOpened(String device) {
    return 'Aperto su $device';
  }

  @override
  String sendSuggested(String device) {
    return 'Su $device: tocca la notifica per aprirlo.';
  }

  @override
  String sendFailed(String device) {
    return '$device non è riuscito ad aprirlo. Potrebbe servire un’app che lì non è installata.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Impossibile raggiungere $device. Controlla che sia acceso e sulla stessa rete Wi-Fi.';
  }

  @override
  String get currentPageNone =>
      'Nessuna pagina del browser trovata. Apri una pagina in Safari o in un browser Chromium, poi riprova.';

  @override
  String get currentPageDenied =>
      'macOS ha impedito a Ferret di leggere il browser. Consentilo in Impostazioni di Sistema, Privacy e sicurezza, Automazione.';

  @override
  String get currentPageFailed =>
      'Impossibile leggere la pagina del browser. Riprova, oppure invia il link con «Invia un link…».';

  @override
  String get settingsPassive => 'Suggerisci ciò che sto facendo';

  @override
  String get settingsPassiveBody =>
      'Gli altri tuoi dispositivi propongono in silenzio di continuare la pagina che stai guardando. I suggerimenti spariscono dopo 5 minuti.';

  @override
  String get settingsOpenAutomatically => 'Apri subito i link inviati';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Se è disattivato, ciò che ti viene inviato aspetta in una notifica finché non lo apri.';

  @override
  String get settingsBrowserTab => 'Leggi la pagina attuale del browser';

  @override
  String get settingsBrowserTabBody =>
      'Aggiunge «Invia pagina attuale» e suggerisce la pagina che lasci. macOS lo chiede una volta per browser.';

  @override
  String get settingsAssistantTitle => 'Continua da qualsiasi app';

  @override
  String get settingsAssistantBody =>
      'Rendi Ferret il tuo assistente digitale, poi tieni premuto Home (o scorri verso l’alto da un angolo in basso) su qualsiasi schermata per inviarla a un altro dispositivo. Attiva «Usa testo dalla schermata» nella stessa pagina delle impostazioni.';

  @override
  String get settingsAssistantOn => 'Ferret è il tuo assistente';

  @override
  String get settingsAssistantOff => 'Ferret non è ancora il tuo assistente';

  @override
  String get settingsAssistantOpen => 'Impostazioni assistente';

  @override
  String get settingsShareHint =>
      'Puoi anche condividere qualsiasi link con «Invia con Ferret» e scegliere «Apri su…».';

  @override
  String get summaryPassive => 'Propone la pagina che stai guardando';

  @override
  String get summarySendsOnly => 'Solo ciò che invii';

  @override
  String get summaryBrowserOff => 'Disattivato';

  @override
  String get summaryNoBrowser => 'Nessun browser ancora';

  @override
  String healthUnsupported(String name) {
    return 'Serve un aggiornamento di Ferret su $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'I link da $name si aprono subito';
  }

  @override
  String healthWaits(String name) {
    return 'I link da $name aspettano in una notifica';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name non ha ricevuto l’ultimo link che hai inviato';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'Su $name: apri Ferret, poi invia di nuovo il link.';
  }

  @override
  String noticeTitle(String title) {
    return 'Continua «$title»';
  }

  @override
  String noticeFrom(String device) {
    return 'Da $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Testo copiato da $device';
  }

  @override
  String noticeSent(String device) {
    return 'Inviato a $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Impossibile inviare a $device';
  }

  @override
  String get noticeNotSentBody =>
      'Controlla che sia acceso e sulla stessa rete Wi-Fi, poi condividilo di nuovo.';

  @override
  String get noticeNothingToSend =>
      'In ciò che hai condiviso non c’era nulla da continuare.';

  @override
  String get pickDeviceTitle => 'Continua su';

  @override
  String get pickDeviceEmpty =>
      'Nessun dispositivo è connesso al momento. Apri Ferret sull’altro dispositivo, sulla stessa rete Wi-Fi.';

  @override
  String get back => 'Indietro';

  @override
  String browserPairTitle(String browser) {
    return 'Consentire a $browser di usare Ferret?';
  }

  @override
  String browserPairBody(String code) {
    return 'Controlla che il tuo browser mostri $code. Potrà poi inviare schede ai tuoi dispositivi e aprire qui le pagine che inviano.';
  }

  @override
  String get browserPairAllow => 'Consenti';

  @override
  String get browserPairDeny => 'Non consentire';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Codice $code. Apri Ferret per consentirlo.';
  }

  @override
  String get settingsBrowserBridge => 'Estensione del browser';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Permette all’estensione di Ferret in Chrome, Edge, Brave o Firefox di inviare schede e aprire pagine dai tuoi dispositivi. Ascolta solo su $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Per aggiungere un altro browser, esegui l’accoppiamento dalla pagina delle impostazioni dell’estensione.';

  @override
  String get browserBridgeFailed =>
      'Ferret non è riuscito ad avviare la connessione con il browser. Potrebbe essere aperta un’altra copia di Ferret: chiudila, poi riprova.';

  @override
  String get browserBridgeRetry => 'Riprova';

  @override
  String get browserClientsEmpty =>
      'Nessun browser ancora. Installa l’estensione, apri le sue impostazioni e scegli «Accoppia con Ferret».';

  @override
  String get browserClientConnected => 'Connesso';

  @override
  String get browserClientOffline => 'Non connesso';

  @override
  String get browserClientRemove => 'Rimuovi';

  @override
  String continueUntitledFrom(String device) {
    return 'Continua da $device';
  }

  @override
  String get settingsHistory => 'Cronologia';

  @override
  String get settingsHistoryBody =>
      'Ciò che hai continuato tra i dispositivi, conservato su questo dispositivo per 30 giorni al massimo.';

  @override
  String get settingsHistoryClear => 'Cancella';

  @override
  String healthLastOpenFailed(String name) {
    return '$name non è riuscito ad aprire l’ultimo link che hai inviato';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Aspetta in Attività su $name, con Copia e Apri.';
  }

  @override
  String get copy => 'Copia';

  @override
  String get copied => 'Copiato';

  @override
  String activityReceived(String device) {
    return 'Da $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Impossibile aprire ciò che ha inviato $device';
  }

  @override
  String activitySent(String device) {
    return 'Inviato a $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device non è riuscito ad aprirlo';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Impossibile aprire «$title»';
  }
}
