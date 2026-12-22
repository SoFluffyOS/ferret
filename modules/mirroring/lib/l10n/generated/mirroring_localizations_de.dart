// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class MirroringLocalizationsDe extends MirroringLocalizations {
  MirroringLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Bildschirm';

  @override
  String get showScreen => 'Bildschirm anzeigen';

  @override
  String windowTitle(String device) {
    return '$device — Bildschirm';
  }

  @override
  String inWindowTitle(String device) {
    return 'Der Bildschirm von $device hat ein eigenes Fenster';
  }

  @override
  String get bringToFront => 'In den Vordergrund';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Bildschirm von $device auf $_temp0 anzeigen';
  }

  @override
  String launcherBody(String device) {
    return '$device fragt jedes Mal nach, außer es hängt an einem Kabel, das du erlaubt hast.';
  }

  @override
  String get stop => 'Stopp';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get back => 'Zurück';

  @override
  String get dismiss => 'Ausblenden';

  @override
  String get fullScreen => 'Vollbild';

  @override
  String get exitFullScreen => 'Vollbild beenden';

  @override
  String requestingTitle(String device) {
    return '$device wird gefragt …';
  }

  @override
  String waitingTitle(String device) {
    return 'Antworte auf $device';
  }

  @override
  String waitingBody(String device) {
    return 'Wähle auf $device, den gesamten Bildschirm zu teilen, und dann „Starten“.';
  }

  @override
  String startingTitle(String device) {
    return '$device hat zugestimmt';
  }

  @override
  String get startingBody => 'Warte auf das erste Bild …';

  @override
  String screenOffTitle(String device) {
    return 'Der Bildschirm von $device ist aus';
  }

  @override
  String screenOffBody(String device) {
    return 'Wecke $device auf, um ihn wieder zu sehen.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device hat abgelehnt';
  }

  @override
  String endDeniedBody(String device) {
    return 'Jemand hat auf $device „Abbrechen“ getippt.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Niemand hat auf $device geantwortet';
  }

  @override
  String endTimedOutBody(String device) {
    return 'Die Frage bleibt eine Minute auf $device. Wecke $device auf und frage dann noch einmal.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device zeigt seinen Bildschirm schon';
  }

  @override
  String get endBusyBody =>
      'Ein Telefon zeigt seinen Bildschirm jeweils einem Gerät. Beende zuerst die andere Anzeige.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device kann seinen Bildschirm nicht zeigen';
  }

  @override
  String get endUnsupportedBody =>
      'Zum Anzeigen eines Bildschirms braucht es ein Android-Telefon mit Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Die Bildschirmanzeige ist auf $device aus';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Auf $device: Öffne Ferret → Einstellungen → Für deinen Computer und schalte „Meine Computer dürfen fragen, diesen Bildschirm zu sehen“ ein. Öffne dort dann die Seite für $_temp0 und prüfe, ob Fragen erlaubt sind.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device konnte die Frage nicht anzeigen';
  }

  @override
  String endCannotAskBody(String device) {
    return 'Öffne auf $device Ferret oder erlaube die Benachrichtigungen. Frage dann noch einmal.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device braucht eine neuere Ferret-Version';
  }

  @override
  String endVersionBody(String device) {
    return 'Aktualisiere Ferret auf $device und versuche es dann erneut.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return '$device kann kein Bild senden, das $_temp0 anzeigen kann';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Aktualisiere Ferret auf $device und auf $_temp0 und versuche es dann erneut.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device ist nicht verbunden';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return 'Öffne auf $device Ferret. Im selben Wi-Fi wie $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device hat nicht geantwortet';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'Öffne auf $device Ferret und versuche es dann erneut.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Auf $device beendet';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Jemand hat auf $device „Stopp“ getippt.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device hat die Anzeige beendet';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android beendet die Anzeige, wenn $device sich sperrt oder jemand sie in der Statusleiste stoppt. Entsperre $device und zeige den Bildschirm dann erneut an.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Verbindung zu $device verloren';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return 'Prüfe, ob $device eingeschaltet und im selben Wi-Fi wie $_temp0 ist.';
  }

  @override
  String get endFailedTitle => 'Das Bild wurde angehalten';

  @override
  String endFailedBody(String device) {
    return '$device konnte seinen Bildschirm nicht aufnehmen.';
  }

  @override
  String get endDecoderFailedTitle =>
      'Dieser Computer konnte das Bild nicht anzeigen';

  @override
  String endDecoderFailedBody(String device) {
    return 'Das Video von $device wurde hier nicht abgespielt.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Dieser Computer kann das Video noch nicht abspielen';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Um $device hier zu zeigen, installiere $package und versuche es dann erneut.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Um $device hier zu zeigen, braucht Windows das Media Feature Pack. Windows 11: Einstellungen → System → Optionale Features → Features anzeigen. Windows 10: Einstellungen → Apps → Apps & Features → Optionale Features → Feature hinzufügen. Installiere es, starte den PC neu und versuche es dann erneut.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbit/s';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verworfen',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Bildschirm von $device wird angezeigt';
  }

  @override
  String sharingTitle(String device) {
    return 'Bildschirm wird an $device übertragen';
  }

  @override
  String sharingBody(String time) {
    return 'Alles auf diesem Bildschirm ist dort sichtbar. Seit $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device möchte diesen Bildschirm sehen';
  }

  @override
  String get askingBody =>
      'Beantworte die Abfrage von Android. Wird sie nicht angezeigt, tippe auf die Benachrichtigung von Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return '$device hat den Bildschirm $_temp0 für $duration um $time gesehen';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Du hast den Bildschirm von $device für $duration um $time angesehen';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min.',
      one: '1 Min.',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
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
  String get noticeAskBody => 'Zum Antworten tippen';

  @override
  String get noticeAskChannel => 'Anfragen zur Bildschirmanzeige';

  @override
  String get noticeSharingBody =>
      'Alles auf diesem Bildschirm ist dort sichtbar';

  @override
  String get noticeSharingChannel => 'Bildschirmanzeige';

  @override
  String get settingsAllow =>
      'Meine Computer dürfen fragen, diesen Bildschirm zu sehen';

  @override
  String get settingsAllowBody =>
      'Android fragt dich jedes Mal. Vor deinem Ja wird nichts geteilt.';

  @override
  String sharingTitleSound(String device) {
    return 'Bildschirm und Ton werden an $device übertragen';
  }

  @override
  String sharingBodySound(String time) {
    return 'Alles auf diesem Bildschirm ist dort sichtbar, mit Ton. Seit $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Alles auf diesem Bildschirm ist dort sichtbar, mit Ton';

  @override
  String get settingsSendSound => 'Auch Ton senden';

  @override
  String get settingsSendSoundBody =>
      'Computer, die diesen Bildschirm anzeigen, hören auch, was er abspielt: Musik, Videos, Spiele. Nur solange der Bildschirm geteilt wird, und nie das Mikrofon. Manche Apps blockieren das und bleiben stumm.';

  @override
  String get settingsSendSoundPermission =>
      'Android nennt diese Berechtigung „Audio aufnehmen“ und ordnet sie unter „Mikrofon“ ein. Ferret nimmt nur auf, was das Telefon abspielt.';

  @override
  String get settingsSendSoundDenied =>
      'Android hat es nicht erlaubt. Zum Ändern öffne Ferret in den App-Einstellungen von Android, dann „Berechtigungen“ → „Mikrofon“.';

  @override
  String get settingsSendSoundUnsupported =>
      'Ton senden braucht Android 10 oder neuer.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Dieses Tablet',
        'other': 'Dieses Telefon',
      },
    );
    return '$_temp0 kann seinen Bildschirm nicht aufnehmen';
  }

  @override
  String get settingsHistoryTitle => 'Verlauf';

  @override
  String get settingsHistoryEmptyShared =>
      'Noch hat niemand diesen Bildschirm gesehen.';

  @override
  String get clearHistory => 'Verlauf löschen';

  @override
  String get settingsPerDevice =>
      'Damit ein Computer nicht mehr fragt, öffne ihn auf der Startseite.';

  @override
  String get summaryOff => 'Aus';

  @override
  String get summaryAsks => 'Fragt jedes Mal';

  @override
  String get summaryCantCapture => 'Kann nicht aufnehmen';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Fragen, den Bildschirm $_temp0 zu sehen';
  }

  @override
  String get permissionAskOff =>
      'Die Bildschirmanzeige ist für alle Computer aus. Schalte sie unter Einstellungen → Für deinen Computer ein.';

  @override
  String healthAsks(String device) {
    return 'Fragt auf $device jedes Mal';
  }

  @override
  String get healthTryAgainHelp =>
      'Wähle „Bildschirm anzeigen“, um es erneut zu versuchen.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Aus auf $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Öffne Einstellungen → Für deinen Computer und schalte „Meine Computer dürfen fragen, diesen Bildschirm zu sehen“ ein.';

  @override
  String healthShareBlocked(String device) {
    return 'Aus für $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Schalte weiter unten auf dieser Seite „Fragen, den Bildschirm $_temp0 zu sehen“ für $device ein.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Sieht den Bildschirm $_temp0 gerade';
  }

  @override
  String get healthShareAsks => 'Fragt dich jedes Mal';

  @override
  String get healthViewing => 'Zeigt seinen Bildschirm hier';

  @override
  String healthTurnedOff(String device) {
    return 'Aus auf $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device kann seinen Bildschirm nicht zeigen';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device konnte die Frage nicht anzeigen';
  }

  @override
  String healthFailed(String device) {
    return '$device konnte seinen Bildschirm nicht aufnehmen';
  }

  @override
  String get healthDecoderFailed =>
      'Dieser Computer konnte das Bild nicht anzeigen';

  @override
  String get healthDecoderMissing =>
      'Dieser Computer braucht zuerst einen Video-Decoder';

  @override
  String get targetCable => 'Kabel';

  @override
  String get targetWireless => 'Kabelloses Debugging';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Installiere die Plattform-Tools von Android (sie enthalten adb) auf $_temp0. Diese Seite geht von selbst weiter.';
  }

  @override
  String get setupDownloadToolTitle => 'Hilfswerkzeug von Android laden';

  @override
  String get setupDownloadToolBody =>
      'Ferret lädt die Plattform-Tools von Android einmalig von Google herunter, etwa 16 MB.';

  @override
  String get download => 'Herunterladen';

  @override
  String get downloading => 'Wird heruntergeladen …';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieses Macs',
        'windows': 'dieses PCs',
        'other': 'dieses Computers',
      },
    );
    return 'Der Download wurde nicht abgeschlossen. Prüfe die Internetverbindung $_temp0 und versuche es erneut.';
  }

  @override
  String get setupStartToolTitle => 'Hilfswerkzeug von Android starten';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Ferret darf adb auf $_temp0 nicht starten. Öffne Android Studio oder führe im Terminal adb start-server aus. Diese Seite geht von selbst weiter.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Ferret braucht dein Okay auf $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieses Macs',
        'windows': 'dieses PCs',
        'other': 'dieses Computers',
      },
    );
    return 'Erlaube Ferret unter „Lokales Netzwerk“ in den Datenschutzeinstellungen $_temp0.';
  }

  @override
  String get buttonBack => 'Zurück';

  @override
  String get buttonHome => 'Home';

  @override
  String get buttonRecents => 'Übersicht';

  @override
  String get receiverAirplayTitle =>
      'iPhone- und iPad-Bildschirme hier anzeigen';

  @override
  String get receiverAirplayBody =>
      'Dieser Computer erscheint unter „Bildschirmsynchronisierung“ im Kontrollzentrum des iPhone. Bevor etwas angezeigt wird, wirst du gefragt.';

  @override
  String get receiverOtherTitle =>
      'Andere Geräte ihren Bildschirm hierher senden lassen';

  @override
  String get receiverOtherBody =>
      'Bevor etwas angezeigt wird, wirst du gefragt.';

  @override
  String allowTitle(String device) {
    return '$device möchte seinen Bildschirm hier zeigen';
  }

  @override
  String get allow => 'Anzeigen';

  @override
  String get dontAllow => 'Nicht erlauben';

  @override
  String get close => 'Schließen';

  @override
  String get showAgain => 'Erneut anzeigen';

  @override
  String get askAgain => 'Erneut fragen';

  @override
  String askAgainIn(String time) {
    return 'Du kannst in $time erneut fragen.';
  }

  @override
  String get how => 'Wie';

  @override
  String get why => 'Warum?';

  @override
  String get wake => 'Aufwecken';

  @override
  String get notMine => 'Nicht meins';

  @override
  String get showIt => 'Anzeigen';

  @override
  String startingCableTitle(String device) {
    return '$device wird angezeigt …';
  }

  @override
  String waitingNothing(String device) {
    return 'Nichts auf $device? Öffne die Benachrichtigung von Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android fragt jedes Mal. Ferret kann das nicht überspringen und würde es nicht tun.';

  @override
  String timeLeft(String time) {
    return 'Noch $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Verbindung mit $device wird wiederhergestellt …';
  }

  @override
  String lostTitle(String device) {
    return 'Verbindung zu $device verloren';
  }

  @override
  String lostBody(String device) {
    return 'Es geht weiter, sobald $device wieder da ist.';
  }

  @override
  String lostCableBody(String device) {
    return 'Schließe $device wieder an. Das Bild geht von selbst weiter.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Das startet von selbst, sobald $device sich verbindet.';
  }

  @override
  String get orDivider => 'oder';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Schließe $device an $_temp0 an';
  }

  @override
  String get plugInBody => 'Du kannst dort auch klicken und tippen.';

  @override
  String get buttonRotate => 'Drehen';

  @override
  String get buttonKeyboard => 'Tastatur';

  @override
  String get buttonScreenshot => 'Screenshot';

  @override
  String screenshotSaved(String folder) {
    return 'In $folder gespeichert';
  }

  @override
  String get screenshotFailed =>
      'Der Screenshot konnte nicht gespeichert werden.';

  @override
  String get showInFinder => 'Im Finder anzeigen';

  @override
  String get showInFolder => 'Im Ordner anzeigen';

  @override
  String get buttonNotifications => 'Benachrichtigungen';

  @override
  String get buttonVolumeUp => 'Lauter';

  @override
  String get buttonVolumeDown => 'Leiser';

  @override
  String get buttonPower => 'Ein/Aus';

  @override
  String get more => 'Mehr';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'Rechtsklick';

  @override
  String get keyMiddleClick => 'Mittelklick';

  @override
  String get viewOnly => 'Nur ansehen';

  @override
  String viewOnlyBody(String device) {
    return '$device teilt sein Bild, nicht seine Bedienelemente. Zum Klicken und Tippen schließe es an.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'Ein iPhone oder iPad teilt sein Bild, nicht seine Bedienelemente.';

  @override
  String get controlWithCable => 'Per Kabel steuern';

  @override
  String get viewOnlyToast => 'Nur ansehen.';

  @override
  String get keepToolbar => 'Symbolleiste sichtbar lassen';

  @override
  String get phoneScreenOff => 'Handybildschirm aus';

  @override
  String get soundTitle => 'Ton';

  @override
  String get soundDetailHere => 'Hier';

  @override
  String get soundDetailThere => 'Auf dem Telefon';

  @override
  String get soundDetailNone => 'Keiner';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Auf $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'Auf $device';
  }

  @override
  String get soundVolume => 'Lautstärke';

  @override
  String soundMovesNote(String device) {
    return '$device wird stumm, solange sein Ton hier läuft.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device spielt weiterhin auch ab: Stelle die Lautstärke dort leiser, um es nur hier zu hören. Apps, die die Aufnahme blockieren, wie manche Video-Apps, bleiben stumm.';
  }

  @override
  String soundNextTime(String device) {
    return '$device muss erneut zustimmen, deshalb startet der Ton beim nächsten Mal.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device sendet seinen Ton nicht. Öffne auf dem Telefon Ferret, dann „Einstellungen“ → „Bildschirm“, und schalte „Auch Ton senden“ ein.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device kann seinen Ton nicht senden. Dafür braucht es Android 11 oder neuer und einen entsperrten Bildschirm, wenn das Bild startet.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device kann seinen Ton nicht senden. Dafür braucht es Android 10 oder neuer und die neueste Ferret-Version darauf.';
  }

  @override
  String soundFailed(String device) {
    return '$device konnte seinen Ton nicht aufnehmen. Beende die Anzeige und zeige den Bildschirm erneut an.';
  }

  @override
  String get soundNoOutput =>
      'Dieser Computer konnte den Ton nicht abspielen. Prüfe seine Tonausgabe.';

  @override
  String get soundAirplay =>
      'Ton über AirPlay gibt es hier noch nicht. Er bleibt auf dem iPhone.';

  @override
  String get soundWaiting => 'Warte auf den Ton …';

  @override
  String get qualityGood => 'Gut';

  @override
  String get qualitySlow => 'Langsam';

  @override
  String get qualityPoor => 'Schlecht';

  @override
  String get pictureTitle => 'Bild';

  @override
  String pictureTooltip(String quality) {
    return 'Bild: $quality';
  }

  @override
  String get presetAuto => 'Automatisch';

  @override
  String get presetAutoBody => 'Ferret passt sich an';

  @override
  String get presetSharp => 'Scharf';

  @override
  String get presetSharpBody => 'Volle Größe';

  @override
  String get presetFast => 'Schnell';

  @override
  String get presetFastBody => 'Kleiner, flüssig';

  @override
  String get presetRestarts => 'Eine Änderung startet das Bild neu.';

  @override
  String presetNextTime(String device) {
    return '$device muss für eine Änderung erneut zustimmen, deshalb gilt sie beim nächsten Mal.';
  }

  @override
  String get presetAirplay => 'Das iPhone wählt die Qualität.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Vorerst ein einfaches Bild auf $_temp0 (etwa 10 pro Sekunde).';
  }

  @override
  String get details => 'Details';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Kabel';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Stattdessen wird per Kabel angezeigt.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Über ein Kabel fragt $device nicht jedes Mal. Mach das nur mit deinem eigenen Telefon.';
  }

  @override
  String noticeSlow(String device) {
    return 'Langsame Verbindung zu $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Langsame Verbindung zu $device. Geh näher an das Wi-Fi oder schließe es an.';
  }

  @override
  String get useFast => '„Schnell“ nutzen';

  @override
  String get textFieldHint =>
      'Tippe oder füge ein, dann drücke die Eingabetaste';

  @override
  String get send => 'Senden';

  @override
  String replaceTitle(String current, String next) {
    return 'Anzeige von $current beenden und $next anzeigen?';
  }

  @override
  String replaceConfirm(String device) {
    return '$device anzeigen';
  }

  @override
  String leaveTitle(String device) {
    return 'Anzeige von $device beenden?';
  }

  @override
  String get leaveBody =>
      'Wenn du diese Seite verlässt, wird die Anzeige auf beiden Geräten beendet.';

  @override
  String get keepShowing => 'Weiter anzeigen';

  @override
  String setupTitle(String device) {
    return '$device per Kabel anzeigen';
  }

  @override
  String get setupSubtitle => 'Keine App auf dem Telefon nötig.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Schließe das Telefon an $_temp0 an';
  }

  @override
  String get stepDebugging => 'USB-Debugging einschalten';

  @override
  String get stepDebuggingOn => 'Auf dem Telefon:';

  @override
  String get stepDebugging1 => 'Einstellungen → Über das Telefon';

  @override
  String get stepDebugging2 => 'Tippe 7-mal auf „Build-Nummer“';

  @override
  String get stepDebugging3 =>
      'Einstellungen → System → Entwickleroptionen → USB-Debugging';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, andere';

  @override
  String get brandsBody =>
      'Samsung: Die Build-Nummer steht unter „Über das Telefon“ → „Softwareinformationen“.\nXiaomi: Tippe statt auf die Build-Nummer auf die Betriebssystemversion und schalte auch USB-Debugging (Sicherheitseinstellungen) ein, sonst funktionieren Klicks nicht.\nJedes andere Telefon: Suche in den Einstellungen nach „Build-Nummer“.';

  @override
  String get stepAllow => 'Tippe auf dem Telefon auf „Zulassen“';

  @override
  String stepAllowNamed(String device) {
    return 'Auf $device: Tippe auf „Zulassen“. Setze ein Häkchen bei „Immer von diesem Computer zulassen“.';
  }

  @override
  String get setupWaiting => 'Warte auf das Telefon …';

  @override
  String get setupCables => 'Viele Kabel laden nur. Probiere ein anderes.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return 'Sobald es erlaubt ist, kann $_temp0 das Telefon ohne Nachfrage sehen und steuern. Mach das nur mit deinem eigenen Telefon.';
  }

  @override
  String get setupUnsupported =>
      'Dieser Computer kann ein Telefon nicht per Kabel anzeigen.';

  @override
  String airplayOn(String device) {
    return 'Auf $device:';
  }

  @override
  String get airplayStep1 =>
      'Öffne das Kontrollzentrum (vom oberen rechten Rand nach unten wischen)';

  @override
  String get airplayStep2 => 'Tippe auf „Bildschirmsynchronisierung“';

  @override
  String airplayStep3(String computer) {
    return 'Wähle „$computer“';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Warte auf Verbindung … $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Nur ansehen. Kein Ton. Beta: Ein iOS-Update kann es kaputtmachen.';

  @override
  String get airplayMacTitle => 'Das können Macs schon';

  @override
  String airplayMacBody(String device) {
    return 'Wähle auf $device unter „Bildschirmsynchronisierung“ diesen Mac aus oder nutze die iPhone-Synchronisierung.';
  }

  @override
  String get useFerretAnyway => 'Trotzdem Ferret nutzen';

  @override
  String airplayConnecting(String device) {
    return '$device verbindet sich';
  }

  @override
  String get airplayConnectingBody =>
      'Der Name ist der, den sich das Gerät selbst gibt. Sag nur Ja, wenn es dein eigenes ist.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Niemand hat $_temp0 gewählt';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret hat zwei Minuten gewartet und dann aufgehört.';

  @override
  String get listenAgain => 'Erneut warten';

  @override
  String viewingDetail(String time, String way) {
    return 'Seit $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return '$device wird gefragt …';
  }

  @override
  String get lookForCableTitle => 'Nach Telefonen am Kabel suchen';

  @override
  String get lookForCableBody =>
      'Zeigt jedes Android-Telefon, das per USB angeschlossen ist und bei dem USB-Debugging an ist.';

  @override
  String get summaryCable => 'Sucht nach einem Kabel';

  @override
  String sharingReconnecting(String device) {
    return '$device ist weg. Kurz warten, bis es zurückkommt.';
  }

  @override
  String get endStoppedHereTitle => 'Beendet';

  @override
  String endStoppedHereBody(String device) {
    return '$device zeigt seinen Bildschirm nicht mehr.';
  }

  @override
  String get allowNoticeBody => 'Sag nur Ja, wenn es dein eigenes ist.';

  @override
  String get controlAsk => 'Steuern';

  @override
  String get controlAsking => 'Frage läuft …';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'dieser Mac',
        'windows': 'dieser PC',
        'other': 'dieser Computer',
      },
    );
    return 'Tippe auf $device auf „Einmal“ oder „Immer“, damit $_temp0 dort klicken und tippen darf.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Du kannst jetzt auf $device klicken und tippen.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device hat die Steuerung abgelehnt. Zuschauen geht weiterhin.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Niemand hat auf $device geantwortet. Klicke auf „Steuern“, um erneut zu fragen.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device hat die Steuerung beendet. Zuschauen geht weiterhin.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Um über Wi-Fi zu klicken und zu tippen, schalte die Ferret-Steuerung auf $device ein: Öffne dort Ferret, dann Einstellungen → Für deinen Computer.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Soll $computer $phone steuern dürfen, während der Bildschirm angezeigt wird?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Soll $computer $phone steuern dürfen?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Solange dieser Bildschirm angezeigt wird, kann $computer hier tippen, wischen und Text eingeben, bis du es beendest.';
  }

  @override
  String get controlAlways => 'Immer';

  @override
  String get controlOnce => 'Einmal';

  @override
  String get controlNo => 'Nein';

  @override
  String controlledTitle(String computer) {
    return 'Wird von $computer gesteuert';
  }

  @override
  String get controlledBody =>
      'Solange der Bildschirm angezeigt wird, kann der Computer hier tippen und Text eingeben.';

  @override
  String get controlStop => 'Steuerung beenden';

  @override
  String get controlStopSharing => 'Anzeige beenden';

  @override
  String get noticeControlChannel => 'Steuerung durch einen Computer';

  @override
  String get settingsControlTitle => 'Steuerung durch einen Computer';

  @override
  String get settingsControlPowerUps =>
      'Ein Computer, der diesen Bildschirm anzeigt, kann hier über „Power-ups“ tippen und Text eingeben. Vorher wirst du gefragt.';

  @override
  String get settingsControlService =>
      'Die Ferret-Steuerung ist an. Ein Computer, der diesen Bildschirm anzeigt, kann hier tippen und Text eingeben, nachdem du es erlaubt hast.';

  @override
  String get settingsControlOff =>
      'Damit ein Computer, der diesen Bildschirm anzeigt, hier tippen und Text eingeben kann, schalte die Ferret-Steuerung in den Bedienungshilfen von Android ein.';

  @override
  String get settingsControlTurnOn => 'Ferret-Steuerung einschalten…';

  @override
  String get settingsControlTurnOnShort => 'Steuerung einschalten…';

  @override
  String get settingsControlOpen => 'Bedienungshilfen';

  @override
  String get settingsControlOpenShort => 'Einstellungen öffnen';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Computer steuern',
      one: '1 Computer steuert',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablet',
        'other': 'dieses Telefon',
      },
    );
    return '$_temp0 $_temp1 ohne Nachfrage.';
  }

  @override
  String get settingsControlAskAgain => 'Jedes Mal fragen';

  @override
  String get controlDisclosureTitle => 'Ferret-Steuerung einschalten?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Die Ferret-Steuerung ist ein Bedienungshilfen-Dienst von Android. Damit kann ein Computer, den du gekoppelt hast, auf $_temp0 tippen, wischen, „Zurück“ und „Home“ drücken und Text eingeben.\n\nSie wirkt nur, solange du diesen Bildschirm diesem Computer zeigst und der Steuerung zugestimmt hast. Eine Benachrichtigung weist die ganze Zeit darauf hin, mit „Stopp“.\n\nZum Tippen liest sie das Textfeld, in das du schreibst. Sonst liest sie nichts, speichert nichts und sendet nichts irgendwohin.';
  }

  @override
  String get controlDisclosureSteps =>
      'Tippe als Nächstes in den Bedienungshilfen auf „Ferret-Steuerung“ und schalte sie ein.';

  @override
  String get controlDisclosureOpen => 'Einstellungen öffnen';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String useCamera(String device) {
    return 'Kamera von $device verwenden';
  }

  @override
  String get useCameraShort => 'Kamera nutzen';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Kamera';
  }

  @override
  String get cameraSavePicture => 'Bild speichern';

  @override
  String get cameraSwitch => 'Kamera wechseln';

  @override
  String get cameraUseAgain => 'Erneut verwenden';

  @override
  String get cameraPictureNote =>
      '720p mit 30 Bildern pro Sekunde, wie eine Webcam.';

  @override
  String cameraWaitingBody(String device) {
    return 'Tippe auf $device auf „Einmal“ oder „Immer“, um die Kamera einzuschalten.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Nichts auf $device? Öffne dort Ferret.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Jemand hat auf $device „Nein“ getippt.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device ist beschäftigt';
  }

  @override
  String get cameraBusyBody =>
      'Sein Bildschirm oder seine Kamera ist schon für ein Gerät eingeschaltet. Beende zuerst diese Anzeige.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device kann seine Kamera nicht teilen';
  }

  @override
  String get cameraUnsupportedBody =>
      'Die Kamera eines Telefons zu nutzen braucht ein Android-Telefon mit der neuesten Ferret-Version.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'Die Kamera ist auf $device aus';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Auf $device: Öffne Ferret → Einstellungen → Für deinen Computer und schalte „Meine Computer dürfen fragen, diese Kamera zu nutzen“ ein. Öffne dort dann die Seite für $_temp0 und prüfe, ob Fragen erlaubt sind.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device konnte seine Kamera nicht einschalten';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'Öffne auf $device Ferret und erlaube die Kamera. Frage dann noch einmal.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'Die Kamera von $device ist aus.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device hat seine Kamera ausgeschaltet';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android hat die Kamera geschlossen, oder eine andere App hat sie übernommen. Verwende sie erneut, wenn $device bereit ist.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device konnte seine Kamera nicht starten.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Kamera von $device wird genutzt';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Du hast die Kamera von $device für $duration um $time genutzt';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return '$device hat die Kamera $_temp0 für $duration um $time genutzt';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Kamera von $device nicht mehr nutzen?';
  }

  @override
  String get cameraLeaveBody =>
      'Wenn du diese Seite verlässt, wird die Kamera ausgeschaltet.';

  @override
  String get cameraKeep => 'Eingeschaltet lassen';

  @override
  String cameraAskTitle(String computer) {
    return '$computer möchte deine Kamera nutzen';
  }

  @override
  String get cameraAskBody =>
      'Der Computer sieht durch die Kamera und hört über das Mikrofon, bis du es beendest.';

  @override
  String cameraOnTitle(String computer) {
    return 'Kamera ist für $computer an';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablet',
        'other': 'dieses Telefon',
      },
    );
    return 'Sieht und hört über $_temp0. Seit $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Sieht durch die Kamera $_temp0. Das Mikrofon ist aus. Seit $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablet',
        'other': 'dieses Telefon',
      },
    );
    return 'Sieht und hört über $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Sieht durch die Kamera $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Kamera für einen Computer';

  @override
  String get settingsCameraTitle => 'Kamera für einen Computer';

  @override
  String get settingsCameraAllow =>
      'Meine Computer dürfen fragen, diese Kamera zu nutzen';

  @override
  String get settingsCameraAllowBody =>
      'Du antwortest „Einmal“, „Immer“ oder „Nein“. Eine Benachrichtigung mit „Stopp“ bleibt sichtbar, solange die Kamera an ist.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Computer nutzen diese Kamera ohne Nachfrage.',
      one: '1 Computer nutzt diese Kamera ohne Nachfrage.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Fragen, die Kamera $_temp0 zu nutzen';
  }

  @override
  String get permissionCameraAskOff =>
      'Die Kamera ist für alle Computer aus. Schalte sie unter Einstellungen → Für deinen Computer ein.';

  @override
  String get cameraTitle => 'Kamera';

  @override
  String displayUse(String device) {
    return '$device als Bildschirm nutzen';
  }

  @override
  String displayStopUsing(String device) {
    return '$device nicht mehr als Bildschirm nutzen';
  }

  @override
  String get displayUseShort => 'Als Bildschirm nutzen';

  @override
  String get displayStopShort => 'Bildschirm beenden';

  @override
  String displayAskingTitle(String device) {
    return '$device wird gefragt, ob es ein Bildschirm sein kann …';
  }

  @override
  String displayAskingBody(String device) {
    return 'Auf $device muss jemand zustimmen.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Ein Bildschirm für $device wird erstellt …';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device ist ein Bildschirm für $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Seit $time · Anordnen unter Systemeinstellungen → Displays';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device hat abgelehnt, ein Bildschirm zu sein',
        'timedOut': 'Niemand hat auf $device geantwortet',
        'busy': '$device ist schon der Bildschirm eines anderen Computers',
        'unsupported':
            '$device kann noch kein Bildschirm sein. Aktualisiere dort Ferret.',
        'notConnected': '$device ist nicht verbunden',
        'noAnswer': '$device hat nicht geantwortet',
        'cannotExtend': 'Dieser Mac kann keinen zusätzlichen Bildschirm erstellen. Dafür braucht es macOS 12.3 oder neuer.',
        'needsScreenRecording':
            'Erlaube Ferret unter „Bildschirmaufnahme“, um $device als Bildschirm zu nutzen',
        'stoppedHere': '$device wird nicht mehr als Bildschirm genutzt',
        'stoppedThere': '$device ist kein Bildschirm mehr',
        'lostConnection':
            'Verbindung zu $device verloren, deshalb ist der Bildschirm weg',
        'systemEnded': 'macOS hat den Bildschirm auf $device beendet',
        'other': 'Der Bildschirm auf $device funktioniert nicht mehr',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Systemeinstellungen → Datenschutz & Sicherheit → Bildschirmaufnahme. Schalte Ferret ein, beende es dann und öffne es erneut. Der Schalter ist ausgegraut? Auf einem Arbeits-Mac entscheidet deine IT-Abteilung.';

  @override
  String get displayOpenSettings => 'Einstellungen öffnen';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'android': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'diesen Computer',
      },
    );
    return '$device möchte $_temp0 als Bildschirm nutzen';
  }

  @override
  String get displayAllowBody =>
      'Maus und Tastatur funktionieren dann auch auf seinem Schreibtisch. Erlaube es nur, wenn es deins ist.';

  @override
  String get displayAllow => 'Erlauben';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Dieser Mac',
        'windows': 'Dieser PC',
        'android': 'Dieses Telefon',
        'tablet': 'Dieses Tablet',
        'other': 'Dieser Computer',
      },
    );
    return '$_temp0 ist der Bildschirm von $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Seit $time · Esc beendet den Vollbildmodus';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Zweiter Bildschirm';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Verbindung mit $device wird hergestellt …';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device erstellt einen Bildschirm in der Größe dieses Bildschirms.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Bildschirm von $device';
  }

  @override
  String get displayEscHint => 'Esc beendet den Vollbildmodus';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'android': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'diesen Computer',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device nutzt $_temp0 nicht mehr als Bildschirm',
        'stoppedHere': 'Nicht mehr der Bildschirm von $device',
        'lostConnection': 'Verbindung zu $device verloren',
        'noAnswer': '$device hat seinen Bildschirm nicht gesendet',
        'denied': '$device hat sein Angebot zurückgenommen',
        'other': 'Der Bildschirm von $device funktioniert nicht mehr',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device kann deine Klicks noch nicht annehmen: Erlaube dort Ferret in den Bedienungshilfen.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Deine Finger funktionieren als seine Maus. Erlaube es nur, wenn es deins ist.';

  @override
  String displayShowingSince(String time) {
    return 'Seit $time';
  }

  @override
  String get displayTouchHint =>
      'Tippen zum Klicken · Halten für Rechtsklick · Zwei Finger zum Scrollen';

  @override
  String displayHandleLabel(String device) {
    return 'Leiste für den Bildschirm von $device anzeigen';
  }

  @override
  String displayStopTitle(String device) {
    return 'Nicht mehr der Bildschirm von $device sein?';
  }

  @override
  String displayStopBody(String device) {
    return 'Seine Fenster auf diesem Bildschirm gehen zurück zu $device.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Funktioniert in unseren Tests, aber noch nicht auf genug echten Geräten';

  @override
  String inBeta(String text) {
    return '$text (Beta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Dieses Tablet',
        'other': 'Dieses Telefon',
      },
    );
    return '$_temp0 ist der Bildschirm von $device';
  }

  @override
  String get displayingBody =>
      'Tippe, um ihn wieder zu sehen. Im Hintergrund endet er nach 10 Minuten von selbst.';

  @override
  String get desktop => 'Desktop';

  @override
  String get openAppShort => 'App öffnen';

  @override
  String openAppOn(String device) {
    return 'Eine App von $device in einem Fenster öffnen';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Desktop';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key beendet den Vollbildmodus';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Apps auf $device suchen';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Offen auf $device';
  }

  @override
  String get appKeepOnTop => 'Immer im Vordergrund';

  @override
  String appMoveToPhone(String device) {
    return 'Auf $device verschieben';
  }

  @override
  String get appOpenOwnWindow => 'In eigenem Fenster öffnen';

  @override
  String get appMoveToDesktop => 'Auf den Desktop verschieben';

  @override
  String get desktopFavourites => 'Favoriten';

  @override
  String get desktopRecent => 'Zuletzt';

  @override
  String get desktopAllApps => 'Alle Apps';

  @override
  String desktopNoResults(String query) {
    return 'Keine App passt zu „$query“';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Einstellungen';

  @override
  String get desktopSettingsApp => 'Desktop-Einstellungen';

  @override
  String get desktopWallpaperTracks => 'Spuren';

  @override
  String get desktopWallpaperPaws => 'Pfoten';

  @override
  String get desktopWallpaperRelay => 'Relais';

  @override
  String get desktopWallpaperOled => 'Schwarz (OLED)';

  @override
  String get desktopPhoneApps => 'Telefon-Apps';

  @override
  String get desktopAppSize => 'App-Größe';

  @override
  String get desktopAppSizeKeywords => 'Skalierung Zoom größer kleiner Text';

  @override
  String get desktopAppSizeNote =>
      'Apps, die du ab jetzt öffnest, haben die neue Größe.';

  @override
  String get desktopPictures => 'Bilder';

  @override
  String get desktopAddFavourite => 'Zu Favoriten hinzufügen';

  @override
  String get desktopRemoveFavourite => 'Aus Favoriten entfernen';

  @override
  String desktopLoading(String device) {
    return 'Apps auf $device werden gesucht…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return '$device verbinden';
  }

  @override
  String get desktopNeedsCableBody =>
      'Desktop öffnet die Apps des Telefons über adb: per USB-Kabel mit USB-Debugging oder per WLAN-Debugging im selben WLAN.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Desktop braucht Android 10 oder neuer';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device hat Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Keine Apps gefunden';

  @override
  String desktopNoAppsBody(String device) {
    return 'Entsperre $device und versuche es noch einmal.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device kann nicht mehr Apps gleichzeitig senden';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Schließe eines seiner Fenster, um $app zu öffnen.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app ist zurück auf $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret konnte die App nicht in den Vordergrund holen. Öffne sie über die letzten Apps des Telefons.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Die Apps von $device sind im Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Klicke auf eine, um sie in einem Fenster zu öffnen, oder drücke $keys, um alle zu durchsuchen.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Klicke auf eine, um sie in einem Fenster zu öffnen, oder durchsuche alle mit der Lupe.';

  @override
  String appOpening(String app) {
    return '$app wird geöffnet…';
  }

  @override
  String appMoving(String app, String device) {
    return '$app wird von $device geholt…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app ist auf $device geblieben';
  }

  @override
  String get appStayedBody =>
      'Manche Apps öffnen sich nur auf dem Bildschirm des Telefons. Im geteilten Bildschirm? Beende ihn und versuche es erneut.';

  @override
  String appLockedTitle(String device) {
    return '$device entsperren';
  }

  @override
  String appLockedBody(String app) {
    return '$app öffnet sich hier, sobald es entsperrt ist.';
  }

  @override
  String get endPhoneLockedBody => 'Entsperre es und versuche es noch einmal.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device konnte $app nicht senden';
  }

  @override
  String get appFailedBody =>
      'Versuche es noch einmal oder starte das Telefon neu.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device ist nicht mehr verbunden';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Verbinde es erneut und öffne $app noch einmal.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Apps auf $device konnten nicht angesehen werden';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Loslassen, um an $device zu senden';
  }

  @override
  String get dropHoverAdb =>
      'Apps (.apk) werden installiert. Andere Dateien landen in Downloads.';

  @override
  String get dropHoverFerret =>
      'Dateien landen dort, wo Ferret Empfangenes speichert. Um Apps zu installieren, schließ ein Kabel an oder schalte Kabelloses Debugging ein.';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Kopiere $file auf $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kopiere $count Dateien auf $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Sende $file an $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sende $count Dateien an $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Kopiere $app auf $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return '$app wird installiert…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return '$app wird installiert, $index von $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return '$app wird installiert… Schau auf $device, vielleicht fragt es dich etwas.';
  }

  @override
  String appInstalled(String app) {
    return '$app installiert.';
  }

  @override
  String appUpdated(String app) {
    return '$app aktualisiert.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Apps installiert.',
      one: '1 App installiert.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed Apps installiert',
      one: '1 App installiert',
    );
    return '$_temp0, $failed nicht.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device hat eine neuere Version von $app. Ihre Daten funktionieren mit dieser älteren vielleicht nicht.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device behält die neuere Version von $app. Android lässt nur Testversionen auf eine ältere Version zurück.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app auf $device stammt von jemand anderem. Deinstalliere es dort zuerst, um diese Version zu installieren. Dabei werden seine Daten gelöscht, also sichere sie vorher.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Nicht genug Platz auf $device für $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app ist nicht für $device gemacht.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app braucht ein neueres Android.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device blockiert Installationen von einem Computer.';
  }

  @override
  String appCouldNotInstall(String app) {
    return '$app konnte nicht installiert werden.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android meldet: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file ist in Downloads auf $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien sind in Downloads auf $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret kann .$extension-Dateien noch nicht installieren. Die Datei ist in Downloads auf $device.';
  }

  @override
  String get foldersNotYet => 'Ordner können noch nicht gesendet werden.';

  @override
  String filesCouldNotSend(String file, String device) {
    return '$file konnte nicht an $device gesendet werden.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien konnten nicht an $device gesendet werden.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file ist auf $device. Um es von hier zu installieren, schließ ein Kabel an oder schalte Kabelloses Debugging ein.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file an $device gesendet.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien an $device gesendet.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Trotzdem versuchen';

  @override
  String get openApp => 'Öffnen';

  @override
  String get showDetails => 'Details';

  @override
  String get showFailed => 'Anzeigen';

  @override
  String get sendFile => 'Datei senden…';

  @override
  String closeAppTitle(String app) {
    return '$app schließen?';
  }

  @override
  String closeAppBody(String device) {
    return 'Die App wird auch auf $device geschlossen.';
  }

  @override
  String closeAppNamed(String app) {
    return '$app schließen';
  }

  @override
  String get dontAskAgain => 'Nicht mehr fragen';

  @override
  String get forceStop => 'Beenden erzwingen';

  @override
  String forceStopTitle(String app) {
    return 'Beenden von $app erzwingen?';
  }

  @override
  String forceStopBody(String device) {
    return 'Alles, was sie auf $device tut, stoppt, auch im Hintergrund. Nicht Gespeichertes kann verloren gehen.';
  }

  @override
  String get desktopAskBeforeClosing => 'Vor dem Schließen einer App fragen';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'schließen beenden stoppen bestätigen Fenster';

  @override
  String get desktopOpenInWindow => 'In einem Fenster öffnen';
}
