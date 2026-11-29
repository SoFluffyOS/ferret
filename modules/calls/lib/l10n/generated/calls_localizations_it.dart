// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class CallsLocalizationsIt extends CallsLocalizations {
  CallsLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Chiamate';

  @override
  String get back => 'Indietro';

  @override
  String get unknownCaller => 'Chiamante sconosciuto';

  @override
  String incomingOn(String device) {
    return 'Chiamata in arrivo su $device';
  }

  @override
  String callingOn(String device) {
    return 'Chiamata da $device';
  }

  @override
  String onCallOn(String device) {
    return 'In chiamata su $device';
  }

  @override
  String onHoldOn(String device) {
    return 'In attesa su $device';
  }

  @override
  String get answer => 'Rispondi';

  @override
  String get decline => 'Rifiuta';

  @override
  String get hangUp => 'Termina';

  @override
  String activityRinging(String caller, String device) {
    return '$caller sta chiamando $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'In chiamata con $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Chiamata a $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'In attesa con $caller';
  }

  @override
  String get silence => 'Silenzia';

  @override
  String get silenced => 'Suoneria silenziata';

  @override
  String audioStays(String device) {
    return 'Per ora l’audio resta su $device. Parla su $device o con i suoi auricolari.';
  }

  @override
  String get outcomeNoCall => 'Quella chiamata è già finita.';

  @override
  String outcomeDisabled(String device) {
    return 'Le chiamate sono disattivate su $device. Su $device: Ferret → Fai di più → Chiamate.';
  }

  @override
  String outcomePermission(String device) {
    return '$device non l’ha ancora consentito. Su $device: Ferret → Impostazioni → Per il tuo computer, poi consentilo in Chiamate.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'La versione di Android di $device non può farlo.';
  }

  @override
  String get outcomeInvalidNumber => 'Non sembra un numero di telefono.';

  @override
  String outcomeFailed(String device) {
    return '$device non è riuscito a farlo. Provaci direttamente su $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device non ha risposto. Controlla che sia connesso.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Chiamata in arrivo · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Chiamata su $device';
  }

  @override
  String get noticeMissedTitle => 'Chiamata persa';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Chiama…';

  @override
  String dialerTitle(String device) {
    return 'Chiama da $device';
  }

  @override
  String get numberLabel => 'Numero di telefono';

  @override
  String get numberHint => 'Scrivi il numero da chiamare';

  @override
  String get call => 'Chiama';

  @override
  String callStarted(String device) {
    return '$device sta chiamando. Per ora l’audio resta su $device.';
  }

  @override
  String get dialSection => 'Nuova chiamata';

  @override
  String get recentCalls => 'Chiamate recenti';

  @override
  String get recentEmpty => 'Nessuna chiamata recente.';

  @override
  String get recentLoading => 'Caricamento delle chiamate recenti…';

  @override
  String logUnreachable(String device) {
    return '$device non ha risposto. Controlla che sia connesso.';
  }

  @override
  String logPermission(String device) {
    return '$device non permette a Ferret di leggere le chiamate recenti. Su $device: Ferret → Impostazioni → Per il tuo computer, poi consenti Registro chiamate in Chiamate.';
  }

  @override
  String logDisabled(String device) {
    return 'Le chiamate sono disattivate su $device. Su $device: Ferret → Fai di più → Chiamate.';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get typeIncoming => 'In arrivo';

  @override
  String get typeOutgoing => 'In uscita';

  @override
  String get typeMissed => 'Perse';

  @override
  String get typeRejected => 'Rifiutata';

  @override
  String get privateNumber => 'Numero privato';

  @override
  String get explainer => 'Guarda chi chiama e rispondi dal computer.';

  @override
  String get explainerDetail =>
      'Android chiederà l’accesso a Telefono, Registro chiamate e Contatti. Le chiamate vanno solo ai tuoi dispositivi accoppiati. Per ora l’audio resta su questo telefono.';

  @override
  String get turnOn => 'Attiva';

  @override
  String get turnOff => 'Disattiva';

  @override
  String get setUp => 'Configura';

  @override
  String get fix => 'Ripara';

  @override
  String get phoneHomePaused =>
      'Le chiamate sono attive, ma Ferret non vede ancora le chiamate di questo telefono.';

  @override
  String get permissionOff => 'Ferret non vede ancora le chiamate';

  @override
  String get permissionStillOff =>
      'Ancora disattivato. Android non lo chiede più, quindi consentilo nelle impostazioni dell’app.';

  @override
  String get permissionHowTo =>
      'Consenti Telefono così Ferret può avvisare il computer quando arriva una chiamata.';

  @override
  String get permissionHowToSettings =>
      'Nelle impostazioni dell’app, apri Autorizzazioni, poi Telefono, poi Consenti. Fai lo stesso per Registro chiamate e Contatti.';

  @override
  String get allow => 'Consenti l’accesso';

  @override
  String get allowRest => 'Consenti il resto';

  @override
  String get openSettings => 'Apri impostazioni app';

  @override
  String get openSettingsFailed =>
      'Impossibile aprire le Impostazioni. Apri le Impostazioni di Android, poi App, poi Ferret, poi Autorizzazioni.';

  @override
  String get ready => 'I tuoi computer vedono le chiamate di questo telefono';

  @override
  String get capNumbers => 'Chi chiama e le chiamate recenti';

  @override
  String get capContacts => 'Nomi e foto';

  @override
  String get capAnswer => 'Rispondere, rifiutare e terminare';

  @override
  String get capDial => 'Avviare chiamate dal computer';

  @override
  String get audioOnPhone =>
      'Per ora l’audio delle chiamate resta su questo telefono.';

  @override
  String get showIncoming => 'Mostra le chiamate in arrivo';

  @override
  String get showIncomingDetail =>
      'Una notifica con Rispondi e Rifiuta quando il telefono squilla.';

  @override
  String get settingsAudio =>
      'Per ora l’audio delle chiamate resta sul telefono. Ferret risponde alla chiamata; tu parli sul telefono o con i suoi auricolari.';

  @override
  String healthNoAnswer(String device) {
    return '$device non ha risposto';
  }

  @override
  String healthOff(String device) {
    return 'Disattivato su $device';
  }

  @override
  String get healthNeedsPermission =>
      'Android ha disattivato l’accesso di Ferret';

  @override
  String healthLimited(String device) {
    return 'Mostra le chiamate. Rispondi su $device';
  }

  @override
  String get healthOk => 'Rispondi e rifiuta';

  @override
  String get healthChecking => 'Controllo in corso…';

  @override
  String healthOffHelp(String device) {
    return 'Su $device: Ferret → Fai di più → Chiamate.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Su $device: apri Ferret e tocca Ripara.';
  }

  @override
  String get healthLocalOffHelp =>
      'Su questo telefono: Impostazioni → Per il tuo computer → Chiamate.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'Su $device: apri Ferret. La prossima chiamata comparirà lì.';
  }

  @override
  String get settingsNeedsAccess => 'Serve l’accesso';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Serve l’accesso su $device';
  }

  @override
  String get healthLocalOff => 'Disattivato su questo telefono';

  @override
  String get healthLocalNeedsPermission =>
      'Android ha disattivato l’accesso di Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'L’ultima chiamata non è arrivata a $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device vede le chiamate di questo telefono';
  }

  @override
  String get callBack => 'Richiama';
}
