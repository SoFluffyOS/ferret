// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class PowerLocalizationsIt extends PowerLocalizations {
  PowerLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Potenziamenti';

  @override
  String get back => 'Indietro';

  @override
  String get settingsUnsupported =>
      'I potenziamenti sono funzioni extra per i telefoni Android. Qui non c’è nulla da configurare.';

  @override
  String get settingsSummaryStandard =>
      'Ferret funziona come una normale app. Con Shizuku o root può anche inviare i tuoi appunti in background.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku è attivo. Ferret può inviare i tuoi appunti in background.';

  @override
  String get settingsSummaryRoot =>
      'Root è attivo. Ferret può inviare i tuoi appunti in background, anche dopo un riavvio.';

  @override
  String get settingsOpen => 'Apri Potenziamenti';

  @override
  String get settingsShortStandard => 'Disattivato';

  @override
  String get settingsShortShizuku => 'Shizuku attivo';

  @override
  String get settingsShortRoot => 'Root attivo';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Cosa permette a Ferret di fare $_temp0';
  }

  @override
  String get rungBasic => 'Base';

  @override
  String get rungNotifications => '+ Notifiche';

  @override
  String get rungMessagesAndCalls => '+ Messaggi e chiamate';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Attivo';

  @override
  String get rungOff => 'Non ancora attivo';

  @override
  String get perkFiles => 'Invia e ricevi file';

  @override
  String get perkClipboardTap => 'Invia gli appunti con un tocco';

  @override
  String get perkHandoff => 'Continua una pagina su un altro dispositivo';

  @override
  String get perkMedia => 'Controlla ciò che si sta riproducendo';

  @override
  String get perkFind => 'Fai squillare un dispositivo smarrito';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'di questo tablet',
        'other': 'di questo telefono',
      },
    );
    return 'Vedi sugli altri tuoi dispositivi le notifiche $_temp0';
  }

  @override
  String get perkReplies => 'Rispondi e ignorale da lì';

  @override
  String get perkMessages => 'Leggi e rispondi agli SMS dal computer';

  @override
  String get perkCalls => 'Guarda chi chiama, poi rispondi o rifiuta';

  @override
  String get perkClipboardBackground =>
      'Invia da solo ciò che copi, anche in background';

  @override
  String get perkOneTapSetup =>
      'Attiva l’accesso alle notifiche e l’esecuzione in background con un tocco';

  @override
  String get perkSameAsShizuku => 'Tutto ciò che aggiunge Shizuku';

  @override
  String get perkSurvivesRestart =>
      'Continua a funzionare dopo il riavvio del telefono';

  @override
  String get notificationsOpenSettings => 'Apri Accesso alle notifiche';

  @override
  String get notificationsOpenShort => 'Apri impostazioni';

  @override
  String get notificationsTurnOnNow => 'Attiva ora';

  @override
  String get notificationsRestricted =>
      'Se Android dice che l’impostazione è con restrizioni, apri Info app, tocca i tre puntini e scegli Consenti impostazioni con restrizioni. Poi riprova.';

  @override
  String get appInfo => 'Info app';

  @override
  String get messagesHint =>
      'Ferret li chiede quando attivi Messaggi o Chiamate. Hai detto di no per sbaglio? Cambialo in Info app.';

  @override
  String get shizukuTitle => 'Configura Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku è un’app gratuita e open source. Permette a Ferret di fare alcune cose che Android riserva al sistema, senza fare il root del telefono.';

  @override
  String get stepInstallTitle => '1. Installa Shizuku';

  @override
  String get stepInstallBody => 'Scaricalo dal suo sito. È anche su F-Droid.';

  @override
  String get stepInstallButton => 'Scarica Shizuku';

  @override
  String get stepStartTitle => '2. Avvia Shizuku';

  @override
  String get stepStartBody =>
      'Apri Shizuku e segui i suoi passaggi di avvio, poi torna qui. Ferret controlla di nuovo quando torni.';

  @override
  String get stepStartButton => 'Apri Shizuku';

  @override
  String get stepAllowTitle => '3. Consenti Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku chiede se Ferret può usarlo. Scegli Consenti sempre.';

  @override
  String get stepAllowButton => 'Consenti Ferret';

  @override
  String get shizukuOn => 'Shizuku è attivo.';

  @override
  String get shizukuOnBody =>
      'Ora: attiva Invia automaticamente in background in Impostazioni → Appunti. Shizuku si ferma quando il telefono si riavvia; avvialo di nuovo dalla sua app.';

  @override
  String get stopUsingShizuku => 'Smetti di usare Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku ha detto di no. Apri Shizuku, consenti Ferret nel suo elenco di app, poi riprova.';

  @override
  String get noticeShizukuNotOpened =>
      'Impossibile aprire Shizuku. Controlla che sia installato.';

  @override
  String get noticeLinkFailed =>
      'Impossibile aprire il browser. Cerca Shizuku su F-Droid o GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'di questo tablet',
        'other': 'di questo telefono',
      },
    );
    return 'Android non ha accettato la modifica. Riprova, oppure attivalo nelle Impostazioni $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'L’accesso root è stato negato. Consenti Ferret nel tuo gestore root, poi riprova.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'di questo tablet',
        'other': 'di questo telefono',
      },
    );
    return 'Impossibile aprire le Impostazioni $_temp0. Apri Impostazioni, poi App, poi Ferret.';
  }

  @override
  String get batteryTitle => 'Mantieni Ferret attivo in background';

  @override
  String get batteryBody =>
      'Impedisce ad Android di mettere Ferret in sospensione, così i tuoi dispositivi restano connessi.';

  @override
  String get batteryOn => 'Ferret può funzionare in background.';

  @override
  String get turnOn => 'Attiva';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Questo tablet',
        'other': 'Questo telefono',
      },
    );
    return '$_temp0 non ha il root, e non serve: Shizuku aggiunge le stesse funzioni.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Root trovato su $_temp0.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Root trovato su $_temp0 ($manager).';
  }

  @override
  String get rootWarning =>
      'Il root dà a un’app il pieno controllo del telefono. Attivalo solo se hai fatto tu il root del telefono. Ferret usa il root per ciò che è elencato sopra e nient’altro, e solo finché è attivo.';

  @override
  String get useRoot => 'Usa il root';

  @override
  String get rootPromptHint => 'Il tuo gestore root ti chiederà di confermare.';

  @override
  String get rootOn => 'Il root è attivo.';

  @override
  String get stopUsingRoot => 'Smetti di usare il root';

  @override
  String get cardStartShizuku =>
      'Avvia Shizuku e Ferret invia da solo ciò che copi.';

  @override
  String get cardAllowShizuku =>
      'Consenti Shizuku e Ferret invia da solo ciò che copi.';

  @override
  String get cardShizukuStopped =>
      'Shizuku si è fermato, quindi gli appunti in background sono in pausa. Si ferma a ogni riavvio del telefono. Avvialo di nuovo.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku non consente più Ferret, quindi gli appunti in background sono in pausa.';

  @override
  String get cardUseRoot => 'Usa il root e Ferret invia da solo ciò che copi.';

  @override
  String get cardRootLost =>
      'L’accesso root è stato revocato, quindi gli appunti in background sono in pausa.';

  @override
  String get cardSetUp => 'Apri Potenziamenti';

  @override
  String get cardAskAgain => 'Chiedi di nuovo';
}
