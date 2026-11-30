// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class UpdatesLocalizationsIt extends UpdatesLocalizations {
  UpdatesLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Aggiornamenti';

  @override
  String get checkSwitch => 'Verifica aggiornamenti';

  @override
  String get checkSwitchBody =>
      'Una volta al giorno, Ferret chiede a GitHub la sua versione più recente. Non invia nulla su di te o sui tuoi dispositivi.';

  @override
  String get betaSwitch => 'Includi versioni beta';

  @override
  String get betaSwitchBody =>
      'Prova le novità prima di tutti. Le versioni beta possono avere qualche difetto.';

  @override
  String get checkNow => 'Verifica ora';

  @override
  String get checkNowTooltip =>
      'Chiedi ora a GitHub la versione più recente di Ferret';

  @override
  String get checking => 'Verifica in corso…';

  @override
  String upToDate(String version) {
    return 'Ferret $version è la versione più recente.';
  }

  @override
  String get checkFailed =>
      'Impossibile raggiungere GitHub. Riprova più tardi. In una rete di lavoro, un proxy o un firewall potrebbe bloccarlo.';

  @override
  String statusOff(String version) {
    return 'Ferret non verifica gli aggiornamenti. Hai la versione $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version è pronto';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version è uscito';
  }

  @override
  String youHave(String version) {
    return 'Hai la versione $version';
  }

  @override
  String get packageManager =>
      'Aggiornalo con il tuo gestore di pacchetti o con il centro software.';

  @override
  String get manualInstall => 'Scaricalo dal sito per installarlo.';

  @override
  String get install => 'Installa';

  @override
  String installTooltip(String version) {
    return 'Scarica, controlla e installa Ferret $version, poi riavvia';
  }

  @override
  String get whatsNew => 'Novità';

  @override
  String whatsNewTitle(String version) {
    return 'Novità di Ferret $version';
  }

  @override
  String get noNotes => 'Questa versione non ha note.';

  @override
  String get later => 'Più tardi';

  @override
  String get close => 'Chiudi';

  @override
  String get downloadPage => 'Pagina di download';

  @override
  String get downloadPageTooltip =>
      'Apri la pagina di download di Ferret nel browser';

  @override
  String downloading(int percent) {
    return 'Download in corso… $percent%';
  }

  @override
  String get downloadingNoSize => 'Download in corso…';

  @override
  String get verifying => 'Controllo del download…';

  @override
  String get installing => 'Installazione in corso…';

  @override
  String get restarting => 'Ferret si riavvia tra un momento.';

  @override
  String get cancel => 'Annulla';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get notInstalled => 'Aggiornamento non installato';

  @override
  String get downloadFailed =>
      'Il download non è terminato. Controlla la connessione e riprova.';

  @override
  String get noFile =>
      'Questa versione non ha ancora un file per questo sistema.';

  @override
  String get checksumMissing =>
      'Questa versione non indica nessun checksum per il file, quindi Ferret non può controllarlo. Non è stato installato nulla.';

  @override
  String get checksumMismatch =>
      'Il download non corrisponde al checksum su GitHub, quindi potrebbe essere danneggiato o modificato. Non è stato installato nulla.';

  @override
  String get notSigned =>
      'Il download non è firmato correttamente. Non è stato installato nulla.';

  @override
  String get wrongPublisher =>
      'Il download non è firmato dallo sviluppatore di Ferret. Non è stato installato nulla.';

  @override
  String get notNotarized =>
      'Apple non ha controllato questo download (non è notarizzato). Non è stato installato nulla.';

  @override
  String get unsignedHere =>
      'Questa copia di Ferret non è firmata, quindi non può sapere chi ha creato l’aggiornamento. Installalo dalla pagina di download.';

  @override
  String get installFailed =>
      'Ferret non è riuscito a installare l’aggiornamento. Installalo dalla pagina di download.';

  @override
  String get permissionTitle =>
      'Consenti a Ferret di installare il suo aggiornamento';

  @override
  String get permissionBody =>
      'Android lo chiede una volta. Ferret installa solo i propri aggiornamenti, controllati prima.';

  @override
  String get openSettings => 'Apri impostazioni';

  @override
  String get openSettingsTooltip =>
      'Apri l’interruttore «Installa app sconosciute» di Android per Ferret';

  @override
  String get confirmOnPhone =>
      'Conferma l’aggiornamento nella richiesta di Android.';

  @override
  String get showPrompt => 'Mostra richiesta';

  @override
  String get showPromptTooltip =>
      'Mostra di nuovo la richiesta di installazione di Android';

  @override
  String get dragTitle => 'Trascina Ferret in Applicazioni';

  @override
  String get dragBody =>
      'Ferret non può sostituirsi in quella cartella senza un amministratore, quindi l’aggiornamento controllato è aperto nel Finder.';

  @override
  String get openPlayStore => 'Apri Play Store';

  @override
  String get openPlayStoreTooltip => 'Aggiorna Ferret nel Play Store';

  @override
  String get playStoreInstall =>
      'Aggiornalo da Google Play. Può comparire lì anche un giorno dopo.';
}
