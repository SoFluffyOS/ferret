// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class ClipboardLocalizationsIt extends ClipboardLocalizations {
  ClipboardLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Appunti';

  @override
  String sentTo(String devices) {
    return 'Inviato a $devices';
  }

  @override
  String get sentNowhere => 'Copiato qui, nessun dispositivo connesso';

  @override
  String get sentWaiting => 'In attesa che un dispositivo si connetta';

  @override
  String sentWhenBack(String devices) {
    return 'Inviato a $devices al suo ritorno';
  }

  @override
  String get skippedSensitive => 'Non sincronizzato: segnato come privato';

  @override
  String get skippedImagesOff =>
      'Non sincronizzato: le immagini sono disattivate';

  @override
  String get skippedTooLarge => 'Non sincronizzato: troppo grande';

  @override
  String writeFailed(String device) {
    return 'Da $device, non ancora negli appunti di questo dispositivo. Tocca Copia.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Copiato su $device';
  }

  @override
  String get activityNotSent => 'Appunti non inviati';

  @override
  String activityQuote(String text) {
    return '«$text»';
  }

  @override
  String get imageLabel => 'Immagine';

  @override
  String get privateCleared => 'Elemento privato, cancellato dalla memoria';

  @override
  String get privateHidden => 'Elemento privato';

  @override
  String get copy => 'Copia';

  @override
  String get copied => 'Copiato';

  @override
  String get sendClipboard => 'Invia appunti';

  @override
  String get offerBackgroundSend =>
      'Invia da solo ciò che copi, anche in background.';

  @override
  String get offerTurnOn => 'Attiva';

  @override
  String get offerTile =>
      'Invia gli appunti con un tocco dal riquadro Ferret nelle Impostazioni rapide.';

  @override
  String get offerAddTile => 'Aggiungi riquadro';

  @override
  String get resultSent => 'Inviato.';

  @override
  String get resultNothingToSend =>
      'Gli appunti sono vuoti oppure contengono qualcosa che non è testo né un’immagine.';

  @override
  String get resultDuplicate => 'Già inviato.';

  @override
  String get resultSensitive =>
      'Non inviato: l’app da cui hai copiato lo ha segnato come privato. Attiva Includi password in Impostazioni → Appunti per inviarli.';

  @override
  String get resultImagesOff =>
      'Non inviato: le immagini sono disattivate. Attiva Immagini in Impostazioni → Appunti per inviarle.';

  @override
  String get resultTooLarge => 'Non inviato: supera il limite di dimensione.';

  @override
  String get resultNoDevices =>
      'Nessun dispositivo è connesso. Apri Ferret sull’altro dispositivo, sulla stessa rete Wi-Fi.';

  @override
  String get resultFailed =>
      'Impossibile raggiungere i tuoi dispositivi. Controlla che siano sulla stessa rete Wi-Fi, poi riprova.';

  @override
  String get summarySyncs => 'Si sincronizza da solo';

  @override
  String get summarySends => 'Invia da solo';

  @override
  String get summaryByHand => 'Invio manuale';

  @override
  String get healthSyncs => 'Si sincronizza da solo';

  @override
  String get healthByHand => 'Invio manuale';

  @override
  String healthOnlyHereSends(String name) {
    return 'Invia da solo. $name invia manualmente.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name invia da solo. Da qui invii manualmente.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Serve un aggiornamento di Ferret su $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'L’invio in background si è fermato: Shizuku o root non è più attivo. Configuralo di nuovo in Impostazioni → Controllo → Potenziamenti.';

  @override
  String get settingsAutoSend => 'Invia automaticamente';

  @override
  String get settingsAutoSendBody =>
      'Invia ciò che copi qui ai dispositivi connessi.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Questo tablet',
        'other': 'Questo telefono',
      },
    );
    return '$_temp0 lo permette solo per le copie fatte dentro Ferret. Per il resto usa Invia appunti.';
  }

  @override
  String get settingsBackgroundSend => 'Invia automaticamente in background';

  @override
  String get settingsBackgroundSendBody =>
      'Invia il testo che copi in qualsiasi app, anche a Ferret chiuso. Usa il tuo potenziamento (Shizuku o root). Le immagini richiedono ancora Invia appunti.';

  @override
  String get settingsWhyManual => 'Perché Invia appunti?';

  @override
  String get settingsWhyManualAndroid =>
      'Android non permette alle app di leggere gli appunti in background. Copia, poi tocca Invia appunti in Ferret, nella sua notifica o nel riquadro delle Impostazioni rapide.';

  @override
  String get settingsWhyManualIos =>
      'L’iPhone permette alle app di leggere gli appunti solo quando glielo chiedi. Copia, poi tocca Invia appunti.';

  @override
  String get settingsBackgroundSendLocked =>
      'Serve Shizuku o root. Configurane uno in Impostazioni → Controllo → Potenziamenti.';

  @override
  String get settingsAutoReceive => 'Ricevi automaticamente';

  @override
  String get settingsAutoReceiveBody =>
      'Metti ciò che inviano i tuoi dispositivi direttamente negli appunti di questo dispositivo. Se è disattivato, tocca Copia accanto a ciò che è arrivato.';

  @override
  String get settingsImages => 'Immagini';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Sincronizza le immagini copiate fino a $megabytes MB.';
  }

  @override
  String get settingsSensitive => 'Includi password';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Disattivato per impostazione predefinita: le password copiate vengono ignorate. Se è attivo, si sincronizzano e vengono cancellate dopo $_temp0.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi nella cronologia, solo in memoria.',
      one: '1 elemento nella cronologia, solo in memoria.',
      zero: 'La cronologia è vuota. Resta in memoria, mai sul disco.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Cancella cronologia';

  @override
  String get settingsWhyManualWayland =>
      'Su Wayland, solo la finestra in primo piano viene a sapere di una nuova copia. GNOME non ha modo di aggirarlo, quindi Ferret invia ciò che hai copiato quando la sua finestra torna in primo piano, oppure quando scegli Invia appunti su un dispositivo o nella barra di sistema. Su KDE Plasma e Sway, installa wl-clipboard (2.3 o successivo su Plasma 6.5 e successivi) e Ferret controlla da solo.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Su questo desktop, le copie partono mentre la finestra di Ferret è in primo piano. Per il resto usa Invia appunti.';

  @override
  String get recentClips => 'Copiati di recente';

  @override
  String get recentClipsMenu => 'Copiati di recente…';

  @override
  String get recentClipsEmpty =>
      'Non hai ancora copiato nulla. Qui compare ciò che copi qui o sui tuoi dispositivi.';

  @override
  String get recentClipsNote =>
      'Gli ultimi 20, tenuti in memoria finché Ferret non si chiude. Gli elementi privati non compaiono mai qui.';

  @override
  String recentClipsKeys(String keys) {
    return 'Aprilo da qualsiasi app con $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'Da $device';
  }

  @override
  String get recentCopiedHere => 'Copiato qui';

  @override
  String get recentHidden =>
      'Le anteprime di questo dispositivo sono nascoste qui. Copia funziona comunque.';

  @override
  String get recentClipsDrag =>
      'Trascinane uno in qualsiasi app per rilasciarlo lì.';
}
