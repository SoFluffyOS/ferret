// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DropLocalizationsDe extends DropLocalizations {
  DropLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Dateien';

  @override
  String get cardEmpty =>
      'Lege Dateien hier ab, um sie an deine Geräte zu senden.';

  @override
  String get cardEmptyPhone =>
      'Sende Fotos und Dateien an deine anderen Geräte.';

  @override
  String get otherApps => 'Andere Telefone dürfen dir Dateien senden';

  @override
  String get sendFiles => 'Dateien senden';

  @override
  String activityFrom(String what, String device) {
    return '$what von $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what an $device';
  }

  @override
  String get activityText => 'Text';

  @override
  String activitySavedTo(String folder) {
    return 'Gespeichert in $folder';
  }

  @override
  String get activitySaved => 'Gespeichert';

  @override
  String get activitySent => 'Gesendet';

  @override
  String activityProgress(String done, String total) {
    return '$done von $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done von $total · noch $eta';
  }

  @override
  String get activityWaiting => 'Warten auf eine Antwort …';

  @override
  String activityOffer(String device) {
    return '$device möchte etwas senden';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Im Finder anzeigen';

  @override
  String get guestTitle => 'Datei mit Quick Share oder LocalSend empfangen';

  @override
  String get guestTitleLocalSend => 'Datei mit LocalSend empfangen';

  @override
  String get guestBody =>
      'Jemand, der nicht gekoppelt ist, kann eine Datei mit Quick Share, LocalSend oder Ferret hierher senden. Sonst sieht er hier nichts. Schließt nach 10 Minuten oder sobald die Datei da ist.';

  @override
  String get guestBodyLocalSend =>
      'Jemand, der nicht gekoppelt ist, kann eine Datei mit LocalSend oder Ferret hierher senden. Sonst sieht er hier nichts. Schließt nach 10 Minuten oder sobald die Datei da ist.';

  @override
  String get guestBodyFerret =>
      'Jemand, der nicht gekoppelt ist, kann eine Datei mit Ferret hierher senden. Sonst sieht er hier nichts. Schließt nach 10 Minuten oder sobald die Datei da ist.';

  @override
  String get guestBodyQuickShare =>
      'Jemand, der nicht gekoppelt ist, kann eine Datei mit Quick Share oder Ferret hierher senden. Sonst sieht er hier nichts. Schließt nach 10 Minuten oder sobald die Datei da ist.';

  @override
  String get guestTitleQuickShare => 'Datei mit Quick Share empfangen';

  @override
  String get guestTitleFerret => 'Datei mit Ferret empfangen';

  @override
  String get guestAction => 'Einmal erlauben';

  @override
  String get guestWaiting =>
      'Offen für eine Datei von einem Gast. Auf dem Gerät des Gasts wählt die Person den Namen unten, und du sagst zuerst Ja. Schließt, sobald die Datei angekommen ist.';

  @override
  String get guestUnseen =>
      'Du wirst nicht angezeigt? In Hotel- und Gast-WLANs sind Geräte oft voneinander getrennt. Probiere den Hotspot eines Telefons.';

  @override
  String get clearFinished => 'Fertige entfernen';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Text';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Warten, bis $device annimmt …';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device möchte das senden';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'An $device · $done von $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'Von $device · $done von $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/s · noch $eta';
  }

  @override
  String get statusVerifying => 'Datei wird geprüft …';

  @override
  String statusSent(String device) {
    return 'An $device gesendet ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Gespeichert ✓ · von $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'Von $device';
  }

  @override
  String get statusCancelled => 'Abgebrochen';

  @override
  String get statusDeclined => 'Abgelehnt';

  @override
  String failureDeclined(String device) {
    return '$device hat abgelehnt.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device hat nicht rechtzeitig geantwortet.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device ist offline gegangen. Es geht weiter, sobald $device wieder da ist.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device ist offline gegangen. Es geht weiter, sobald $device wieder da ist.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'Pausiert bei $done von $total. Es geht weiter, sobald $device wieder da ist.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Warten auf $device. Es geht los, sobald $device wieder da ist.';
  }

  @override
  String noticePaused(String device) {
    return 'Mit $device pausiert';
  }

  @override
  String get actionTryNow => 'Jetzt versuchen';

  @override
  String failureNotConnected(String device) {
    return '$device ist nicht verbunden. Öffne auf $device Ferret und versuche es hier erneut.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device braucht ein neueres Ferret, um Dateien zu empfangen.';
  }

  @override
  String get failureStorage =>
      'Die Datei konnte nicht gespeichert werden. Prüfe den freien Speicherplatz und den Ordner für empfangene Dateien.';

  @override
  String failureStorageSending(String device) {
    return '$device konnte die Datei nicht speichern. Vielleicht ist der Speicher voll.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Nicht genug Platz für $name: $needed nötig, $free frei';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return 'Auf $device ist nicht genug Platz: $needed nötig, $free frei';
  }

  @override
  String get actionStorageSettings => 'Einstellungen öffnen';

  @override
  String get failureChecksum =>
      'Die Datei ist beschädigt angekommen. Versuche es erneut, um sie noch einmal zu senden.';

  @override
  String get failureSourceChanged =>
      'Die Datei wurde beim Senden geändert oder verschoben. Sende sie erneut.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device hat abgebrochen.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device hat diese Übertragung verloren. Sende sie erneut.';
  }

  @override
  String failureProtocol(String device) {
    return 'Mit $device ist etwas schiefgelaufen. Versuche es erneut, um fortzufahren.';
  }

  @override
  String get actionOpen => 'Öffnen';

  @override
  String get actionReveal => 'Im Ordner anzeigen';

  @override
  String get actionRetry => 'Erneut versuchen';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionAccept => 'Annehmen';

  @override
  String get actionDecline => 'Ablehnen';

  @override
  String get actionCopy => 'Kopieren';

  @override
  String get actionDismiss => 'Ausblenden';

  @override
  String noticeSending(String device) {
    return 'Senden an $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Empfangen von $device';
  }

  @override
  String noticeSent(String device) {
    return 'An $device gesendet';
  }

  @override
  String noticeText(String device) {
    return 'Text von $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Übertragung mit $device gestoppt';
  }

  @override
  String noticeOffer(String device) {
    return '$device möchte dir etwas senden';
  }

  @override
  String get noticeNoDevice => 'Kein Gerät zum Senden';

  @override
  String get noticeNoDeviceBody =>
      'Öffne Ferret auf einem deiner Geräte und versuche es dann erneut.';

  @override
  String get noticeNothing => 'Nichts zu senden';

  @override
  String get noticeNothingBody =>
      'Ordner können noch nicht gesendet werden. Wähle stattdessen die Dateien darin aus.';

  @override
  String get pickerTitle => 'An welches Gerät senden?';

  @override
  String get settingsReceiveFolder => 'Ordner für empfangene Dateien';

  @override
  String get settingsChange => 'Ändern …';

  @override
  String get settingsUseDefault => 'Standard verwenden';

  @override
  String get settingsFolderName => 'Ordnername in Downloads';

  @override
  String get settingsSave => 'Speichern';

  @override
  String get settingsAutoAccept => 'Von meinen Geräten annehmen';

  @override
  String get settingsAutoAcceptBody =>
      'Dateien von deinen gekoppelten Geräten landen direkt im Ordner für empfangene Dateien. Schalte das aus, um jede einzeln zu bestätigen.';

  @override
  String failurePinRequired(String device) {
    return '$device verlangt eine PIN. Frage die Person, der das Gerät gehört, und gib sie dann ein.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Zu viele falsche PINs für $device. Warte einen Moment und versuche es dann erneut.';
  }

  @override
  String failureBusy(String device) {
    return '$device ist mit einer anderen Übertragung beschäftigt. Versuche es erneut, wenn sie fertig ist.';
  }

  @override
  String failureUnreachable(String device) {
    return '$device war nicht erreichbar. Lass auf $device LocalSend geöffnet, im selben Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device ist nicht das Gerät, für das es sich ausgibt. Es wurde nichts gesendet.';
  }

  @override
  String get actionEnterPin => 'PIN eingeben';

  @override
  String pinTitle(String device) {
    return 'PIN für $device';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'Senden';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Kennung $fingerprint';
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
      other: '$count weitere',
    );
    return '$names und $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device ist nicht mit Ferret gekoppelt. Nimm nur an, wenn du es erwartest.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Suche nach LocalSend-Geräten …';

  @override
  String get pickerNoLocalSend =>
      'Keine LocalSend-Geräte gefunden. Öffne auf dem anderen Gerät LocalSend, im selben Wi-Fi.';

  @override
  String get pickerNoDevices => 'Keines deiner Geräte ist verbunden.';

  @override
  String get pickerSearchAgain => 'Erneut suchen';

  @override
  String get pickerLinkTitle => 'An welches Gerät den Link senden?';

  @override
  String get pickerOpenTitle => 'Oder dort öffnen';

  @override
  String pickerOpenOn(String device) {
    return 'Auf $device öffnen';
  }

  @override
  String noticeGone(String device) {
    return '$device wurde nicht gefunden';
  }

  @override
  String noticeGoneBody(String device) {
    return 'Öffne auf $device LocalSend und sende dann erneut.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Geräte mit der LocalSend-App dürfen hierher senden.';

  @override
  String get receiveStarting => 'Wird eingeschaltet …';

  @override
  String receiveTimed(String alias, String time) {
    return 'Sichtbar als $alias · noch $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Sichtbar als $alias · bleibt an';
  }

  @override
  String get receiveCannotListen =>
      'Der Start hat nicht geklappt. Vielleicht blockiert eine Firewall oder eine andere App.';

  @override
  String get receiveNoIdentity =>
      'Dieses Gerät konnte nicht für LocalSend vorbereitet werden.';

  @override
  String get receiveTurnOn => '10 Min. erlauben';

  @override
  String get receiveTryAgain => 'Erneut versuchen';

  @override
  String get receiveStop => 'Stoppen';

  @override
  String get settingsLocalSend => 'Mit LocalSend zusammenarbeiten';

  @override
  String get settingsLocalSendBody =>
      'Sende Dateien an Geräte mit der LocalSend-App und empfange von ihnen, wenn du es einschaltest. Jede Datei von LocalSend fragt zuerst nach.';

  @override
  String get settingsReceiveAlways => 'Immer von LocalSend empfangen';

  @override
  String get settingsReceiveAlwaysBody =>
      'Hält dieses Gerät für LocalSend-Geräte in deinem Netzwerk sichtbar, auch nach einem Neustart. Wenn es aus ist, ist es auf Anfrage 10 Minuten lang sichtbar.';

  @override
  String failureConnectionLost(String device) {
    return 'Die Verbindung zu $device ist abgebrochen. Sende es auf $device erneut.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Mit $device ist etwas schiefgelaufen. Sende es auf $device erneut.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. Sie muss mit der auf $device übereinstimmen.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Code $code. Er muss mit dem auf $device übereinstimmen.';
  }

  @override
  String noticeCode(String code) {
    return 'Code $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Prüfe, ob $device den Code $code zeigt.';
  }

  @override
  String get pickerGuest => 'Ferret, nicht gekoppelt';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Android-Telefone ohne Ferret dürfen hierher senden.';

  @override
  String get quickShareFinishing =>
      'Nicht mehr sichtbar. Eine Übertragung wird abgeschlossen …';

  @override
  String get quickShareCannotAdvertise =>
      'Die Sichtbarkeit konnte nicht eingeschaltet werden. Vielleicht blockiert eine Firewall oder ein VPN.';

  @override
  String get quickShareTurnOn => '10 Min. zeigen';

  @override
  String get settingsQuickShare => 'Mit Quick Share zusammenarbeiten';

  @override
  String get settingsQuickShareBody =>
      'Android-Telefone können mit Quick Share Dateien an dieses Gerät senden, solange du es sichtbar machst. Jede Datei fragt zuerst nach.';

  @override
  String get healthOk => 'Noch nichts gesendet';

  @override
  String healthArrive(String folder) {
    return 'Landen in $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name hat das Letzte erhalten, das du gesendet hast';
  }

  @override
  String healthLastReceived(String name) {
    return 'Das Letzte, das $name gesendet hat, ist angekommen';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name hat das Letzte abgelehnt, das du gesendet hast';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Du hast das Letzte abgelehnt, das $name gesendet hat';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name hat die letzte Übertragung abgebrochen';
  }

  @override
  String get healthCancelledHere =>
      'Du hast die letzte Übertragung abgebrochen';

  @override
  String healthNoAnswerThere(String name) {
    return '$name hat beim letzten Senden nicht geantwortet';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Das Letzte, das $name gesendet hat, wurde nicht rechtzeitig angenommen';
  }

  @override
  String get healthSendAgain => 'Sende die Dateien von hier erneut.';

  @override
  String healthSendAgainThere(String name) {
    return 'Sende die Dateien auf $name erneut.';
  }

  @override
  String summaryFolder(String folder) {
    return 'In $folder';
  }

  @override
  String get summaryOff => 'Aus';

  @override
  String get summaryAlwaysReceives => 'Empfängt immer';

  @override
  String get summaryReceivingNow => 'Empfängt gerade';

  @override
  String get summaryReceivesOnAsk => 'Empfängt, wenn du es erlaubst';

  @override
  String get summaryCannotReceive => 'Kann gerade nicht empfangen';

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
      other: '$seconds Sek.',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min.',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Std.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min.',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return 'Lege Dateien hier ab, um sie an $device zu senden.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Wähle Fotos und Dateien aus, die du an $device senden willst.';
  }

  @override
  String get filesChoose => 'Dateien auswählen …';

  @override
  String filesOffline(String device) {
    return '$device ist nicht verbunden. Sende Dateien, sobald es verbunden ist.';
  }

  @override
  String get filesRecent => 'Gesendet und empfangen';

  @override
  String filesNone(String device) {
    return 'Dateien, die du an $device sendest, und die, die es dir sendet, erscheinen hier.';
  }

  @override
  String get back => 'Zurück';

  @override
  String progressWeak(String progress) {
    return 'Schwache Verbindung · $progress';
  }

  @override
  String get actionTryAll => 'Alle erneut versuchen';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret auf $device ist zu alt für Ordner. Aktualisiere es oder sende die Dateien.';
  }

  @override
  String get actionSendLoose => 'Dateien senden';

  @override
  String get filesChooseFolder => 'Ordner auswählen …';

  @override
  String get sendFolder => 'Ordner senden';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total Dateien',
      one: '1 Datei',
    );
    return '$done von $_temp0';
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
      other: '$count Links oder Spezialdateien ausgelassen',
      one: '1 Link oder Spezialdatei ausgelassen',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'Dateien › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem iPad',
        'other': 'diesem iPhone',
      },
    );
    return 'Lass Ferret auf $_temp0 geöffnet, während gesendet wird.';
  }

  @override
  String get heldTitle => 'Senden, was ankam, während Ferret gesperrt war?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Elemente wurden mit Ferret geteilt, während es gesperrt war.',
      one: '1 Element wurde mit Ferret geteilt, während es gesperrt war.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Senden';

  @override
  String get heldDiscard => 'Verwerfen';
}
