// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class IphoneLocalizationsDe extends IphoneLocalizations {
  IphoneLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Wiedergabe auf $device';
  }

  @override
  String pausedOn(String device) {
    return 'Pausiert auf $device';
  }

  @override
  String get play => 'Wiedergabe';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Nächster Titel';

  @override
  String get previous => 'Vorheriger Titel';

  @override
  String get volumeUp => 'Lauter';

  @override
  String get volumeDown => 'Leiser';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return '$device hat nicht geantwortet. Halte es in der Nähe von $_temp0, und versuche es dann erneut.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth ist ausgeschaltet';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Schalte Bluetooth auf $_temp0 ein, um die Mitteilungen und Medien deines iPhone hier zu erhalten.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret kann Bluetooth nicht nutzen';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Erlaube Bluetooth für Ferret in den Datenschutzeinstellungen von $_temp0, und versuche es dann erneut.';
  }

  @override
  String get problemNoDeviceTitle => 'Wähle dein iPhone aus';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Koppele es mit $_temp0 und wähle es dann in Ferret aus.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return '$device teilt nichts mit $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Auf $device: Einstellungen → Bluetooth, tippe auf ⓘ neben $_temp0 und schalte „Systembenachrichtigungen teilen“ ein. Wird es dort nicht angezeigt? Koppele es erneut.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Bluetooth-Einstellungen';

  @override
  String get openFailed =>
      'Die Bluetooth-Einstellungen konnten nicht geöffnet werden. Öffne sie in deinen Systemeinstellungen.';

  @override
  String get setUp => 'Einrichten';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get settingsEnable => 'iPhone verbinden';

  @override
  String get settingsEnableBody =>
      'Zeigt seine Mitteilungen und was es abspielt, über Bluetooth. Auf dem iPhone muss nichts installiert werden.';

  @override
  String get worksTitle => 'Was mit einem iPhone funktioniert';

  @override
  String get worksBody =>
      'Mitteilungen, sobald sie ankommen, mit „Entfernen“, „Annehmen“ und „Ablehnen“. Wiedergabe, Pause, Überspringen und Lautstärke für alles, was das iPhone abspielt.';

  @override
  String get limitsTitle => 'Noch nicht';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Nachrichten (SMS und iMessage) lesen und senden und Anrufe auf $_temp0 annehmen. Dateien, Zwischenablage und Handoff hält Apple seinen eigenen Geräten vor.';
  }

  @override
  String get macNoteTitle => 'Beta auf einem Mac';

  @override
  String get macNote =>
      'Es funktioniert nur, solange macOS selbst per Bluetooth mit dem iPhone verbunden ist, und macOS behält die Mitteilungen des iPhone womöglich für sich.';

  @override
  String get statusUnsupported =>
      'Dieser Computer hat kein Bluetooth LE, das die iPhone-Verbindung braucht.';

  @override
  String get statusNotConfigured =>
      'Diese Version von Ferret darf Bluetooth nicht nutzen.';

  @override
  String statusConnecting(String device) {
    return 'Verbindung mit $device wird hergestellt …';
  }

  @override
  String statusConnected(String device) {
    return 'Mit $device verbunden';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device ist außer Reichweite. Ferret verbindet sich wieder, sobald es zurück ist.';
  }

  @override
  String statusFailed(String device) {
    return 'Keine Verbindung zu $device. Ein neuer Versuch folgt gleich.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Auf $_temp0 nicht verfügbar';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device ist außer Reichweite';
  }

  @override
  String summaryNotShared(String device) {
    return '$device teilt nichts';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return '$device teilt seine Mitteilungen nicht. Auf $device: Einstellungen → Bluetooth, tippe auf ⓘ neben $_temp0 und schalte „Systembenachrichtigungen teilen“ ein.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return '$device teilt nicht, was es abspielt, mit $_temp0.';
  }

  @override
  String get setupTitle => 'iPhone koppeln';

  @override
  String get setupStepUnlock =>
      'Auf dem iPhone: Entsperre es und öffne Einstellungen → Bluetooth. Lass diesen Bildschirm geöffnet.';

  @override
  String get setupStepPairWindows =>
      'Öffne auf diesem PC die Bluetooth-Einstellungen, wähle „Gerät hinzufügen“ → „Bluetooth“ und dann das iPhone. Bestätige den Code auf beiden Geräten.';

  @override
  String get setupStepPairMac =>
      'Lass das iPhone angemeldet und in der Nähe dieses Mac mit eingeschaltetem Bluetooth, damit macOS sich damit verbindet.';

  @override
  String get setupStepPairLinux =>
      'Dieser Computer erscheint jetzt auf dem iPhone unter „Andere Geräte“. Tippe dort darauf und bestätige den Code auf beiden Geräten.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Wenn das iPhone fragt, erlaube ihm, Mitteilungen auf $_temp0 anzuzeigen.';
  }

  @override
  String get setupStepChoose => 'Wähle unten das iPhone aus.';

  @override
  String get devicesTitle => 'Gekoppelte Geräte';

  @override
  String get devicesEmpty => 'Noch kein gekoppeltes iPhone gefunden.';

  @override
  String get devicesRefresh => 'Erneut suchen';

  @override
  String get deviceUse => 'Verwenden';

  @override
  String get deviceConnected => 'Verbunden';

  @override
  String get deviceUnnamed => 'Gerät ohne Namen';

  @override
  String get forget => 'Anderes iPhone verwenden';

  @override
  String get settingsNotifications => 'Mitteilungen anzeigen';

  @override
  String get settingsNotificationsBody =>
      'Nur neue. Was schon auf dem iPhone war, bleibt dort.';

  @override
  String get settingsMedia => 'Mediensteuerung';

  @override
  String get settingsMediaBody =>
      'Eine Karte mit dem, was das iPhone abspielt, und seiner Steuerung.';

  @override
  String get settingsHidePreviews => 'Inhalt von Mitteilungen ausblenden';

  @override
  String get settingsHidePreviewsBody =>
      'Zeigt nur, von welcher App sie ist, für den Fall, dass andere deinen Bildschirm sehen können.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Neue Mitteilung';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Entfernen';

  @override
  String get actionAnswer => 'Annehmen';

  @override
  String get actionDecline => 'Ablehnen';

  @override
  String get actionCallBack => 'Zurückrufen';

  @override
  String get actionAccept => 'Annehmen';

  @override
  String actionFailedTitle(String device) {
    return '$device hat nicht geantwortet';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Das ist nicht bei $device angekommen. Halte es in der Nähe von $_temp0, und versuche es dann erneut.';
  }
}
