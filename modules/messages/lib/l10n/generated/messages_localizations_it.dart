// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class MessagesLocalizationsIt extends MessagesLocalizations {
  MessagesLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Messaggi';

  @override
  String cardTitle(String phone) {
    return 'Messaggi · $phone';
  }

  @override
  String get back => 'Indietro';

  @override
  String get explainer => 'Leggi e rispondi ai tuoi SMS dal computer.';

  @override
  String get explainerDetail =>
      'Ferret legge gli SMS di questo telefono e li mostra solo sui tuoi computer. Niente esce dalla tua rete. I contatti danno nomi e foto alle conversazioni.';

  @override
  String get rcsNote =>
      'Le chat di Google Messaggi (RCS, quelle con i puntini che indicano la scrittura) non possono essere lette da altre app. Arrivano comunque al computer come notifiche e puoi rispondere da lì.';

  @override
  String get turnOn => 'Attiva';

  @override
  String get turnOff => 'Disattiva';

  @override
  String get noTelephony =>
      'Questo dispositivo non può inviare né ricevere SMS, quindi non c’è nulla da condividere.';

  @override
  String get accessOff => 'L’accesso agli SMS è disattivato';

  @override
  String get accessStillOff =>
      'Ancora disattivato. Consenti gli SMS così Ferret può leggerli.';

  @override
  String get accessHowTo =>
      'Ferret ha bisogno di SMS per leggere e inviare messaggi, e di Contatti per mostrare i nomi.';

  @override
  String get allowAccess => 'Consenti l’accesso';

  @override
  String get accessBlocked =>
      'Android non lo chiede più. Apri le impostazioni di Ferret, tocca Autorizzazioni, poi consenti SMS e Contatti.';

  @override
  String get openAppSettings => 'Apri impostazioni';

  @override
  String get openSettingsFailed =>
      'Impossibile aprire le Impostazioni. Apri tu Impostazioni di Android → App → Ferret → Autorizzazioni.';

  @override
  String get accessOn =>
      'I tuoi computer possono leggere e rispondere ai tuoi SMS';

  @override
  String get contactsOff =>
      'I contatti sono disattivati, quindi le conversazioni mostrano i numeri invece dei nomi.';

  @override
  String get sendOff =>
      'L’invio è disattivato, quindi le risposte dal computer non partiranno.';

  @override
  String get offerDescription => 'Leggi e rispondi agli SMS dal computer.';

  @override
  String get phoneCardNeedsAccess =>
      'I messaggi sono attivi, ma Ferret non può ancora leggere gli SMS di questo telefono.';

  @override
  String get fix => 'Ripara';

  @override
  String get setUp => 'Configura';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SMS da leggere',
      one: '1 SMS da leggere',
      zero: 'Nessun SMS da leggere',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Apri';

  @override
  String get conversationsEmpty => 'Ancora nessuna conversazione.';

  @override
  String statusOffline(String name) {
    return '$name è offline. Puoi leggere gli SMS salvati e rispondere quando torna.';
  }

  @override
  String statusChecking(String name) {
    return 'Connessione a $name…';
  }

  @override
  String statusOff(String name) {
    return 'I messaggi sono disattivati su $name. Su $name: Ferret → Fai di più → Messaggi.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret su $name non può ancora leggere gli SMS. Su $name: apri Ferret e consenti gli SMS.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name non ha risposto. Su $name: apri Ferret, poi riprova.';
  }

  @override
  String get healthOk => 'SMS e risposte';

  @override
  String healthOff(String name) {
    return 'Disattivato su $name';
  }

  @override
  String get healthNoAccess => 'Android ha disattivato l’accesso di Ferret';

  @override
  String get healthChecking => 'Controllo in corso…';

  @override
  String healthOffHelp(String name) {
    return 'Su $name: Ferret → Fai di più → Messaggi.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'Su $name: apri Ferret e consenti gli SMS.';
  }

  @override
  String get healthOffThisPhone => 'Disattivato su questo telefono';

  @override
  String get healthOffThisPhoneHelp =>
      'Su questo telefono: Impostazioni → Verso il computer → Messaggi.';

  @override
  String get settingsNeedsAccess => 'Serve l’accesso';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Serve l’accesso su $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name non ha risposto';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get syncing => 'Sincronizzazione delle conversazioni recenti…';

  @override
  String get loadingOlder => 'Caricamento degli SMS meno recenti…';

  @override
  String loadFailed(String name) {
    return 'Impossibile caricare gli SMS da $name.';
  }

  @override
  String get pickConversation => 'Scegli una conversazione';

  @override
  String get composerHint => 'Messaggio';

  @override
  String get send => 'Invia';

  @override
  String composerOffline(String name) {
    return 'Rispondi quando $name torna.';
  }

  @override
  String composerGroup(String name) {
    return 'I messaggi di gruppo richiedono MMS, che può inviare solo l’app di messaggi di $name. Rispondi su $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'L’invio è disattivato su $name. Su $name: apri Ferret e consenti gli SMS per rispondere da qui.';
  }

  @override
  String get sending => 'Invio in corso…';

  @override
  String notSentBecause(String reason) {
    return 'Non inviato. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name non è connesso.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret non può inviare SMS su $name. Su $name: apri Ferret e consenti gli SMS.';
  }

  @override
  String get outcomeNoRecipient =>
      'Questa conversazione non ha nessuno a cui inviare.';

  @override
  String outcomeGroup(String name) {
    return 'I messaggi di gruppo si possono inviare solo da $name.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name non ha segnale.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name non ha confermato in tempo. Controlla la conversazione su $name prima di inviare di nuovo.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name non è riuscito a inviarlo. Invia di nuovo, oppure invialo da $name.';
  }

  @override
  String get retrySend => 'Invia di nuovo';

  @override
  String get discard => 'Elimina';

  @override
  String get kindFailed => 'Non consegnato';

  @override
  String get kindQueued => 'In attesa di invio';

  @override
  String get kindOutbox => 'Invio in corso…';

  @override
  String get photo => 'Foto';

  @override
  String get video => 'Video';

  @override
  String get audio => 'Audio';

  @override
  String get contactCard => 'Contatto';

  @override
  String get attachment => 'Allegato';

  @override
  String attachmentFrom(String name) {
    return '$name: Allegato';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get you => 'Tu';

  @override
  String imageFailed(String name) {
    return 'Impossibile caricare l’immagine da $name.';
  }

  @override
  String get rcsComputerNote =>
      'Le chat RCS non compaiono qui. Arrivano con le notifiche del telefono, dove puoi rispondere.';

  @override
  String get replyAction => 'Rispondi';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Nuovo SMS su $device';
  }

  @override
  String get markReadAction => 'Segna come letto';

  @override
  String get replyFailedTitle => 'Risposta non inviata';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuovi',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Mostra i nuovi SMS come notifiche';

  @override
  String get notifyDetail =>
      'Con Rispondi, a meno che la conversazione non sia già aperta qui.';

  @override
  String get forgetHistory => 'Elimina gli SMS salvati';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Ferret tiene gli SMS recenti su $_temp0 così si vedono anche quando il telefono è offline.';
  }

  @override
  String get forgetConfirmTitle => 'Eliminare gli SMS salvati?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Questo elimina gli SMS salvati su $_temp0. Il tuo telefono li conserva tutti.';
  }

  @override
  String get forgetConfirm => 'Elimina';

  @override
  String get cancel => 'Annulla';

  @override
  String get searchHint => 'Cerca nomi, numeri e SMS';

  @override
  String get searchNoMatch => 'Nessuna conversazione corrisponde.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cercato in $count conversazioni su questo computer.',
      one: 'Cercato in 1 conversazione su questo computer.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Cerca più indietro';

  @override
  String get copyCode => 'Copia codice';

  @override
  String get codeCopied => 'Copiato';
}
