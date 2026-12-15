// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class ActionsLocalizationsIt extends ActionsLocalizations {
  ActionsLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Azioni del computer';

  @override
  String get dismiss => 'Ignora';

  @override
  String get cancel => 'Annulla';

  @override
  String get allowOnce => 'Consenti una volta';

  @override
  String get allowAlways => 'Consenti sempre';

  @override
  String get dontAllow => 'Non consentire';

  @override
  String get actionLock => 'Blocca';

  @override
  String get actionSleep => 'Sospendi';

  @override
  String get actionRestart => 'Riavvia';

  @override
  String get actionShutDown => 'Spegni';

  @override
  String get actionMute => 'Muto / audio attivo';

  @override
  String get actionVolumeUp => 'Alza il volume';

  @override
  String get actionVolumeDown => 'Abbassa il volume';

  @override
  String get actionVolume => 'Volume';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Vuoi permettere a $device di sospendere $_temp0?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Vuoi permettere a $device di riavviare $_temp0?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Vuoi permettere a $device di spegnere $_temp0?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Vuoi permettere a $device di cambiare il volume di $_temp0?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Vuoi permettere a $device di eseguire «$name» su $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Se scegli «Consenti sempre», la prossima volta $device lo farà senza chiedere. Puoi revocarlo dalla sua pagina.';
  }

  @override
  String get consentCountsDown =>
      'Hai 10 secondi per annullare prima che succeda.';

  @override
  String get consentCommandLabel => 'Esegue esattamente questo:';

  @override
  String consentCommandNotice(String command) {
    return 'Esegue: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondi',
      one: '1 secondo',
    );
    return 'Riavvio di $_temp0 tra $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondi',
      one: '1 secondo',
    );
    return 'Spegnimento di $_temp0 tra $_temp1';
  }

  @override
  String countdownBody(String device) {
    return 'Lo ha chiesto $device. Salva il tuo lavoro oppure annulla.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device sta riavviando $_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return '$device sta spegnendo $_temp0';
  }

  @override
  String get countdownNoticeBody =>
      'Succede tra 10 secondi. Annulla per fermarlo.';

  @override
  String recordTitle(String action, String device) {
    return '$action, richiesto da $device';
  }

  @override
  String get recordDone => 'Fatto';

  @override
  String get recordDenied => 'Hai detto di no.';

  @override
  String get recordNotAnswered => 'Nessuno ha risposto qui.';

  @override
  String get recordCancelled => 'Annullato qui.';

  @override
  String get recordFailed => 'Non ha funzionato.';

  @override
  String recordExitCode(int code) {
    return 'Terminato con codice $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Interrotto: è durato più di $seconds secondi.';
  }

  @override
  String get recordNotStarted =>
      'Non è partito. Controlla il comando nelle Impostazioni.';

  @override
  String get groupTitle => 'Alimentazione e audio';

  @override
  String groupHint(String device) {
    return 'La prima volta, $device chiede sul proprio schermo.';
  }

  @override
  String get groupYourActions => 'Le tue azioni';

  @override
  String get restartEllipsis => 'Riavvia…';

  @override
  String get shutDownEllipsis => 'Spegni…';

  @override
  String confirmRestartTitle(String device) {
    return 'Riavviare $device?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Prima parte un conto alla rovescia di 10 secondi, e chiunque sia davanti a $device può annullare. Ferret si riconnette appena torna acceso.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'Spegnere $device?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Prima parte un conto alla rovescia di 10 secondi, e chiunque sia davanti a $device può annullare. Una volta spento, Ferret non lo raggiunge finché qualcuno non lo riaccende.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Richiesta a $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Se te lo chiede, rispondi su $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device fa prima un conto alla rovescia di 10 secondi.';
  }

  @override
  String outSleep(String device) {
    return '$device si sta sospendendo';
  }

  @override
  String outRestart(String device) {
    return '$device si sta riavviando';
  }

  @override
  String outShutDown(String device) {
    return '$device si sta spegnendo';
  }

  @override
  String outCustom(String device, String name) {
    return '$device ha eseguito «$name»';
  }

  @override
  String outDenied(String device) {
    return '$device ha detto di no';
  }

  @override
  String outNotAnswered(String device) {
    return 'Nessuno ha risposto su $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'La domanda resta sullo schermo per un minuto. Riprova quando c’è qualcuno.';

  @override
  String outBusy(String device) {
    return '$device è occupato con un’altra richiesta';
  }

  @override
  String outTurnedOff(String device) {
    return 'Le azioni sono disattivate su $device';
  }

  @override
  String get outTurnedOffDetail => 'Attivale da lì: Impostazioni → Controllo.';

  @override
  String outUnknown(String device) {
    return '$device non ha più quell’azione';
  }

  @override
  String outFailed(String device) {
    return 'Non ha funzionato su $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '«$name» è terminato lì con codice $code.';
  }

  @override
  String outCancelled(String device) {
    return 'Annullato su $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '«$name» è durato troppo su $device';
  }

  @override
  String get outTimedOutDetail => 'È stato interrotto lì.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Permetti ai tuoi dispositivi di eseguire azioni su $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Sospendi, riavvia, spegni, volume e le tue azioni. Ogni dispositivo chiede qui la prima volta.';

  @override
  String get settingsPerDevice =>
      'Ciò che un dispositivo può fare senza chiedere è nella sua pagina.';

  @override
  String get yourActionsTitle => 'Le tue azioni';

  @override
  String get yourActionsEmpty =>
      'Un tuo comando, script o comando rapido, con un nome. I tuoi dispositivi vedono solo il nome.';

  @override
  String get addAction => 'Aggiungi azione';

  @override
  String get editAction => 'Modifica';

  @override
  String get editNewTitle => 'Nuova azione';

  @override
  String get editTitle => 'Modifica azione';

  @override
  String get editName => 'Nome';

  @override
  String get editNameHint => 'Buonanotte';

  @override
  String get editCommand => 'Comando, script o comando rapido';

  @override
  String editCommandHelp(int seconds) {
    return 'Viene eseguito come te, senza shell: niente pipe né &&. Mettili in uno script e indica il suo percorso. Viene interrotto dopo $seconds secondi.';
  }

  @override
  String get editCommandChanged =>
      'Un nuovo comando lo richiede di nuovo a ogni dispositivo.';

  @override
  String get save => 'Salva';

  @override
  String get remove => 'Rimuovi';

  @override
  String get historyTitle => 'Azioni eseguite qui';

  @override
  String get historyEmpty => 'Non è stato eseguito ancora nulla.';

  @override
  String get clearHistory => 'Cancella cronologia';

  @override
  String get summaryOff => 'Disattivate';

  @override
  String get summaryOn => 'Chiede prima';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tue',
      one: '1 tua',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Blocca $_temp0 con un tocco';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Sospendi $_temp0 senza chiedere';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Riavvia $_temp0 senza chiedere';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Spegni $_temp0 senza chiedere';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Cambia il volume di $_temp0 senza chiedere';
  }

  @override
  String permissionCustom(String name) {
    return 'Esegui «$name» senza chiedere';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count azioni',
      one: '1 azione',
    );
    return '$_temp0. $device chiede la prima volta.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Le azioni sono disattivate su $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'Su $device, apri Impostazioni → Controllo e attiva Azioni del computer.';
  }

  @override
  String get healthHostAsks => 'Te lo chiede qui la prima volta';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Le azioni sono disattivate su $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Attiva Azioni del computer in Impostazioni → Controllo.';

  @override
  String get leaveTitle => 'Blocca quando il telefono si allontana';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Blocca $_temp0 quando $device si allontana';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return 'Quando $device esce dal Wi-Fi e resta via per $_temp0.';
  }

  @override
  String get leaveAfter => 'Blocca dopo';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Aspetta che nessuno tocchi tastiera o mouse per un minuto, poi ti dà 10 secondi per annullare. Non sblocca mai. Mettere in pausa Ferret sul telefono non conta come allontanarsi.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Accoppia un telefono Android per bloccare $_temp0 quando si allontana. L’iPhone non può: iOS ferma Ferret in background, quindi sembrerebbe sempre lontano.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondi',
      one: '1 secondo',
    );
    return 'Blocco di $_temp0 tra $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device si è allontanato. Annulla se sei ancora qui.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Blocco di $_temp0: $device si è allontanato';
  }

  @override
  String get leaveNoticeBody => 'Annulla per lasciarlo sbloccato.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Questo Mac',
        'windows': 'Questo PC',
        'other': 'Questo computer',
      },
    );
    return '$_temp0 è stato bloccato: $device si è allontanato';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return 'Via da $_temp0, con nessuno alla tastiera';
  }

  @override
  String leaveCancelled(String device) {
    return 'Rimasto sbloccato dopo l’allontanamento di $device';
  }

  @override
  String get leaveCancelledDetail => 'Hai annullato il blocco';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Impossibile bloccare $_temp0 dopo l’allontanamento di $device';
  }

  @override
  String get leaveFailedDetail => 'Il sistema ha detto di no. Bloccalo a mano.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return 'Dopo $_temp0 di assenza, quando nessuno è alla tastiera';
  }
}
