// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class DropLocalizationsIt extends DropLocalizations {
  DropLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'File';

  @override
  String get cardEmpty =>
      'Trascina qui i file per inviarli ai tuoi dispositivi.';

  @override
  String get cardEmptyPhone => 'Invia foto e file agli altri tuoi dispositivi.';

  @override
  String get otherApps => 'Permetti ad altri telefoni di inviarti file';

  @override
  String get sendFiles => 'Invia file';

  @override
  String activityFrom(String what, String device) {
    return '$what da $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what a $device';
  }

  @override
  String get activityText => 'Testo';

  @override
  String activitySavedTo(String folder) {
    return 'Salvato in $folder';
  }

  @override
  String get activitySaved => 'Salvato';

  @override
  String get activitySent => 'Inviato';

  @override
  String activityProgress(String done, String total) {
    return '$done di $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done di $total · $eta rimanenti';
  }

  @override
  String get activityWaiting => 'In attesa di una risposta…';

  @override
  String activityOffer(String device) {
    return '$device vuole inviare';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Mostra nel Finder';

  @override
  String get guestTitle => 'Ricevi un file con Quick Share o LocalSend';

  @override
  String get guestTitleLocalSend => 'Ricevi un file con LocalSend';

  @override
  String get guestBody =>
      'Chi non è abbinato può inviare un file qui con Quick Share, LocalSend o Ferret. Non vede nient’altro qui. Si chiude dopo 10 minuti o appena arriva il file.';

  @override
  String get guestBodyLocalSend =>
      'Chi non è abbinato può inviare un file qui con LocalSend o Ferret. Non vede nient’altro qui. Si chiude dopo 10 minuti o appena arriva il file.';

  @override
  String get guestBodyFerret =>
      'Chi non è abbinato può inviare un file qui con Ferret. Non vede nient’altro qui. Si chiude dopo 10 minuti o appena arriva il file.';

  @override
  String get guestBodyQuickShare =>
      'Chi non è abbinato può inviare un file qui con Quick Share o Ferret. Non vede nient’altro qui. Si chiude dopo 10 minuti o appena arriva il file.';

  @override
  String get guestTitleQuickShare => 'Ricevi un file con Quick Share';

  @override
  String get guestTitleFerret => 'Ricevi un file con Ferret';

  @override
  String get guestAction => 'Consenti una volta';

  @override
  String get guestWaiting =>
      'Aperto per un file da un ospite. Sul suo dispositivo sceglie il nome qui sotto e tu devi prima dire di sì. Si chiude appena il file arriva.';

  @override
  String get guestUnseen =>
      'Non compare sul suo dispositivo? Le reti Wi-Fi di hotel e per ospiti spesso tengono i dispositivi separati. Prova con l’hotspot di un telefono.';

  @override
  String get clearFinished => 'Cancella completati';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Testo';

  @override
  String statusWaitingOutgoing(String device) {
    return 'In attesa che $device accetti…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device vuole inviarti questo';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'A $device · $done di $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'Da $device · $done di $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/s · $eta rimanenti';
  }

  @override
  String get statusVerifying => 'Controllo del file…';

  @override
  String statusSent(String device) {
    return 'Inviato a $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Salvato ✓ · da $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'Da $device';
  }

  @override
  String get statusCancelled => 'Annullato';

  @override
  String get statusDeclined => 'Rifiutato';

  @override
  String failureDeclined(String device) {
    return '$device ha rifiutato.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device non ha risposto in tempo.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device è andato offline. Riprende quando $device torna.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device è andato offline. Prosegue quando $device torna.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'In pausa a $done di $total. Prosegue quando $device torna.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'In attesa di $device. Parte appena $device torna.';
  }

  @override
  String noticePaused(String device) {
    return 'In pausa con $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device non è connesso. Su $device: apri Ferret, poi riprova da qui.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device ha bisogno di una versione più recente di Ferret per ricevere file.';
  }

  @override
  String get failureStorage =>
      'Impossibile salvare il file. Controlla lo spazio libero e la cartella di ricezione.';

  @override
  String failureStorageSending(String device) {
    return '$device non è riuscito a salvare il file. Forse non ha più spazio.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Spazio insufficiente per $name: servono $needed, ce ne sono $free liberi';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device non ha più spazio: servono $needed, ce ne sono $free liberi';
  }

  @override
  String get actionStorageSettings => 'Apri Impostazioni';

  @override
  String get failureChecksum => 'Il file è arrivato danneggiato.';

  @override
  String get failureSourceChanged =>
      'Il file è cambiato o è stato spostato durante l’invio.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device ha annullato.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device ha perso traccia di questo trasferimento. Invialo di nuovo.';
  }

  @override
  String failureProtocol(String device) {
    return 'Qualcosa è andato storto con $device.';
  }

  @override
  String get actionOpen => 'Apri';

  @override
  String get actionReveal => 'Mostra nella cartella';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get actionResume => 'Riprendi';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionAccept => 'Accetta';

  @override
  String get actionDecline => 'Rifiuta';

  @override
  String get actionCopy => 'Copia';

  @override
  String get actionDismiss => 'Ignora';

  @override
  String noticeSending(String device) {
    return 'Invio a $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Ricezione da $device';
  }

  @override
  String noticeSent(String device) {
    return 'Inviato a $device';
  }

  @override
  String noticeText(String device) {
    return 'Testo da $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Trasferimento con $device interrotto';
  }

  @override
  String noticeOffer(String device) {
    return '$device vuole inviarti qualcosa';
  }

  @override
  String get noticeNoDevice => 'Nessun dispositivo a cui inviare';

  @override
  String get noticeNoDeviceBody =>
      'Apri Ferret su uno dei tuoi dispositivi, poi riprova.';

  @override
  String get noticeNothing => 'Niente da inviare';

  @override
  String get noticeNothingBody =>
      'Le cartelle non si possono ancora inviare. Scegli i file al loro interno.';

  @override
  String get pickerTitle => 'A quale dispositivo inviare?';

  @override
  String get settingsReceiveFolder => 'Cartella di ricezione';

  @override
  String get settingsChange => 'Cambia…';

  @override
  String get settingsUseDefault => 'Usa predefinita';

  @override
  String get settingsFolderName => 'Nome della cartella in Download';

  @override
  String get settingsSave => 'Salva';

  @override
  String get settingsAutoAccept => 'Accetta dai miei dispositivi';

  @override
  String get settingsAutoAcceptBody =>
      'I file dei tuoi dispositivi accoppiati vanno direttamente nella cartella di ricezione. Disattivalo per approvarli uno per uno.';

  @override
  String failurePinRequired(String device) {
    return '$device chiede un PIN. Chiedilo al suo proprietario, poi inseriscilo.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Troppi PIN sbagliati per $device. Aspetta un attimo, poi riprova.';
  }

  @override
  String failureBusy(String device) {
    return '$device è occupato con un altro trasferimento. Riprova quando ha finito.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Impossibile raggiungere $device. Su $device: tieni LocalSend aperto, sulla stessa rete Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device non è il dispositivo che diceva di essere. Non è stato inviato nulla.';
  }

  @override
  String get actionEnterPin => 'Inserisci PIN';

  @override
  String pinTitle(String device) {
    return 'PIN per $device';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'Invia';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Impronta $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'altri $count',
    );
    return '$names e $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device non è accoppiato con Ferret. Accetta solo se te lo aspetti.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Ricerca di dispositivi LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'Nessun dispositivo LocalSend trovato. Sull’altro dispositivo: apri LocalSend, sulla stessa rete Wi-Fi.';

  @override
  String get pickerNoDevices => 'Nessuno dei tuoi dispositivi è connesso.';

  @override
  String get pickerSearchAgain => 'Cerca di nuovo';

  @override
  String get pickerLinkTitle => 'A quale dispositivo inviare il link?';

  @override
  String get pickerOpenTitle => 'Oppure aprilo lì';

  @override
  String pickerOpenOn(String device) {
    return 'Apri su $device';
  }

  @override
  String noticeGone(String device) {
    return 'Impossibile trovare $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'Su $device: apri LocalSend, poi invia di nuovo.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Permetti ai dispositivi con l’app LocalSend di inviare qui.';

  @override
  String get receiveStarting => 'Attivazione in corso…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Visibile come $alias · $time rimanenti';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Visibile come $alias · resta attivo';
  }

  @override
  String get receiveCannotListen =>
      'Impossibile avviare. Un firewall o un’altra app potrebbe bloccarlo.';

  @override
  String get receiveNoIdentity =>
      'Impossibile preparare questo dispositivo per LocalSend.';

  @override
  String get receiveTurnOn => 'Consenti 10 min';

  @override
  String get receiveTryAgain => 'Riprova';

  @override
  String get receiveStop => 'Interrompi';

  @override
  String get settingsLocalSend => 'Collabora con LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Invia file ai dispositivi che usano l’app LocalSend e ricevi da loro quando lo attivi. Ogni file da LocalSend chiede prima.';

  @override
  String get settingsReceiveAlways => 'Ricevi sempre da LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Mantiene questo dispositivo visibile ai dispositivi LocalSend sulla tua rete, anche dopo un riavvio. Se è disattivato, è visibile per 10 minuti quando lo chiedi.';

  @override
  String failureConnectionLost(String device) {
    return 'La connessione con $device si è interrotta. Su $device: invialo di nuovo.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Qualcosa è andato storto con $device. Su $device: invialo di nuovo.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. Deve corrispondere a quello su $device.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Codice $code. Deve corrispondere a quello su $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Codice $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Controlla che $device mostri il codice $code.';
  }

  @override
  String get pickerGuest => 'Ferret, non abbinato';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Permetti ai telefoni Android senza Ferret di inviare qui.';

  @override
  String get quickShareFinishing =>
      'Non più visibile. Completamento di un trasferimento…';

  @override
  String get quickShareCannotAdvertise =>
      'Impossibile diventare visibile. Un firewall o una VPN potrebbe bloccarlo.';

  @override
  String get quickShareTurnOn => 'Mostra 10 min';

  @override
  String get settingsQuickShare => 'Collabora con Quick Share';

  @override
  String get settingsQuickShareBody =>
      'I telefoni Android possono inviare file a questo dispositivo con Quick Share mentre lo rendi visibile. Ogni file chiede prima.';

  @override
  String get healthOk => 'Ancora nulla inviato';

  @override
  String healthArrive(String folder) {
    return 'Arrivano in $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name ha ricevuto l’ultima cosa che hai inviato';
  }

  @override
  String healthLastReceived(String name) {
    return 'L’ultima cosa inviata da $name è arrivata';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name ha rifiutato l’ultima cosa che hai inviato';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Hai rifiutato l’ultima cosa inviata da $name';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name ha annullato l’ultimo trasferimento';
  }

  @override
  String get healthCancelledHere => 'Hai annullato l’ultimo trasferimento';

  @override
  String healthNoAnswerThere(String name) {
    return '$name non ha risposto l’ultima volta che hai inviato';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'L’ultima cosa inviata da $name non è stata accettata in tempo';
  }

  @override
  String get healthSendAgain => 'Invia di nuovo i file da qui.';

  @override
  String healthSendAgainThere(String name) {
    return 'Su $name: invia di nuovo i file.';
  }

  @override
  String summaryFolder(String folder) {
    return 'In $folder';
  }

  @override
  String get summaryOff => 'Disattivato';

  @override
  String get summaryAlwaysReceives => 'Riceve sempre';

  @override
  String get summaryReceivingNow => 'Ricezione in corso';

  @override
  String get summaryReceivesOnAsk => 'Riceve quando lo consenti';

  @override
  String get summaryCannotReceive => 'Al momento non può ricevere';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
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
  String filesDropHere(String device) {
    return 'Trascina qui i file per inviarli a $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Scegli foto e file da inviare a $device.';
  }

  @override
  String get filesChoose => 'Scegli file…';

  @override
  String filesOffline(String device) {
    return '$device non è connesso. Invia i file quando lo sarà.';
  }

  @override
  String get filesRecent => 'Inviati e ricevuti';

  @override
  String filesNone(String device) {
    return 'I file che invii a $device, e quelli che ti invia, compaiono qui.';
  }

  @override
  String get back => 'Indietro';

  @override
  String progressWeak(String progress) {
    return 'Connessione debole · $progress';
  }

  @override
  String get actionTryAll => 'Riprova tutti';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret su $device è troppo vecchio per le cartelle. Aggiornalo, oppure invia i file.';
  }

  @override
  String get actionSendLoose => 'Invia i file';

  @override
  String get filesChooseFolder => 'Scegli una cartella…';

  @override
  String get sendFolder => 'Invia una cartella';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total file',
      one: '1 file',
    );
    return '$done di $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count link o file speciali esclusi',
      one: '1 link o file speciale escluso',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'File › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo iPad',
        'other': 'questo iPhone',
      },
    );
    return 'Tieni Ferret aperto su $_temp0 mentre inviano.';
  }

  @override
  String get heldTitle =>
      'Inviare ciò che è arrivato mentre Ferret era bloccato?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementi sono stati condivisi con Ferret mentre era bloccato.',
      one: '1 elemento è stato condiviso con Ferret mentre era bloccato.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Invia';

  @override
  String get heldDiscard => 'Scarta';
}
