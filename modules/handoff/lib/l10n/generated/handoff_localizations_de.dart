// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class HandoffLocalizationsDe extends HandoffLocalizations {
  HandoffLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Fortsetzen';

  @override
  String get cardTitle => 'Fortsetzen';

  @override
  String continueFrom(String title, String device) {
    return '„$title“ von $device fortsetzen';
  }

  @override
  String get open => 'Öffnen';

  @override
  String get dismiss => 'Schließen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get openFailed =>
      'Dieses Gerät kann das nicht öffnen. Vielleicht fehlt hier eine App.';

  @override
  String get openDeferred => 'Öffne Ferret, um es fortzusetzen.';

  @override
  String get actionSendLink => 'Link senden …';

  @override
  String get actionSendCurrentPage => 'Aktuelle Seite senden';

  @override
  String sendLinkTitle(String device) {
    return 'An $device senden';
  }

  @override
  String get sendLinkLabel => 'Link oder Text';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Senden';

  @override
  String get sendEmpty =>
      'Nichts zu senden. Füge einen Link oder einen Text ein.';

  @override
  String sendOpened(String device) {
    return 'Auf $device geöffnet';
  }

  @override
  String sendSuggested(String device) {
    return 'Auf $device: Tippe auf die Benachrichtigung, um es zu öffnen.';
  }

  @override
  String sendFailed(String device) {
    return '$device konnte es nicht öffnen. Vielleicht fehlt dort eine App.';
  }

  @override
  String sendUnreachable(String device) {
    return '$device war nicht erreichbar. Prüfe, ob es eingeschaltet und im selben Wi-Fi ist.';
  }

  @override
  String get currentPageNone =>
      'Keine Browserseite gefunden. Öffne eine Seite in Safari oder einem Chromium-Browser und versuche es dann erneut.';

  @override
  String get currentPageDenied =>
      'macOS hat Ferret das Lesen deines Browsers verwehrt. Erlaube es in den Systemeinstellungen unter „Datenschutz & Sicherheit“ → „Automation“.';

  @override
  String get currentPageFailed =>
      'Die Browserseite konnte nicht gelesen werden. Versuche es erneut oder sende den Link mit „Link senden …“.';

  @override
  String get settingsPassive => 'Vorschlagen, was ich gerade mache';

  @override
  String get settingsPassiveBody =>
      'Deine anderen Geräte bieten dir unaufdringlich an, die Seite fortzusetzen, auf der du gerade bist. Vorschläge verschwinden nach 5 Minuten.';

  @override
  String get settingsOpenAutomatically => 'Gesendete Links sofort öffnen';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Wenn es aus ist, warten hierher gesendete Inhalte in einer Benachrichtigung, bis du sie öffnest.';

  @override
  String get settingsBrowserTab => 'Aktuelle Browserseite lesen';

  @override
  String get settingsBrowserTabBody =>
      'Fügt „Aktuelle Seite senden“ hinzu und schlägt die Seite vor, die du verlässt. macOS fragt einmal pro Browser nach.';

  @override
  String get settingsAssistantTitle => 'Aus jeder App fortsetzen';

  @override
  String get settingsAssistantBody =>
      'Mache Ferret zu deinem digitalen Assistenten, halte dann auf einem beliebigen Bildschirm die Home-Taste gedrückt (oder wische aus einer unteren Ecke nach oben), um etwas an ein anderes Gerät zu senden. Schalte auf derselben Einstellungsseite „Text vom Bildschirm verwenden“ ein.';

  @override
  String get settingsAssistantOn => 'Ferret ist dein Assistent';

  @override
  String get settingsAssistantOff => 'Ferret ist noch nicht dein Assistent';

  @override
  String get settingsAssistantOpen => 'Assistent-Einstellungen';

  @override
  String get settingsShareHint =>
      'Du kannst auch jeden Link über „Mit Ferret senden“ teilen und „Öffnen auf …“ wählen.';

  @override
  String get summaryPassive => 'Bietet die Seite an, auf der du bist';

  @override
  String get summarySendsOnly => 'Nur, was du sendest';

  @override
  String get summaryBrowserOff => 'Aus';

  @override
  String get summaryNoBrowser => 'Noch kein Browser';

  @override
  String healthUnsupported(String name) {
    return 'Auf $name ist ein Ferret-Update nötig';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Links von $name werden sofort geöffnet';
  }

  @override
  String healthWaits(String name) {
    return 'Links von $name warten in einer Benachrichtigung';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name hat den letzten Link nicht erhalten, den du gesendet hast';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'Öffne auf $name Ferret und sende den Link dann erneut.';
  }

  @override
  String noticeTitle(String title) {
    return '„$title“ fortsetzen';
  }

  @override
  String noticeFrom(String device) {
    return 'Von $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Text von $device kopiert';
  }

  @override
  String noticeSent(String device) {
    return 'An $device gesendet';
  }

  @override
  String noticeNotSent(String device) {
    return 'Senden an $device nicht möglich';
  }

  @override
  String get noticeNotSentBody =>
      'Prüfe, ob es eingeschaltet und im selben Wi-Fi ist, und teile es dann erneut.';

  @override
  String get noticeNothingToSend =>
      'In dem, was du geteilt hast, gab es nichts zum Fortsetzen.';

  @override
  String get pickDeviceTitle => 'Fortsetzen auf';

  @override
  String get pickDeviceEmpty =>
      'Gerade ist kein Gerät verbunden. Öffne Ferret auf deinem anderen Gerät im selben Wi-Fi.';

  @override
  String get back => 'Zurück';

  @override
  String browserPairTitle(String browser) {
    return '$browser die Nutzung von Ferret erlauben?';
  }

  @override
  String browserPairBody(String code) {
    return 'Prüfe, ob dein Browser $code anzeigt. Danach kann er Tabs an deine Geräte senden und die Seiten öffnen, die sie hierher senden.';
  }

  @override
  String get browserPairAllow => 'Erlauben';

  @override
  String get browserPairDeny => 'Nicht erlauben';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Code $code. Öffne Ferret, um es zu erlauben.';
  }

  @override
  String get settingsBrowserBridge => 'Browser-Erweiterung';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Erlaubt der Ferret-Erweiterung in Chrome, Edge, Brave oder Firefox, Tabs zu senden und Seiten von deinen Geräten zu öffnen. Sie hört nur auf $_temp0 zu.';
  }

  @override
  String get browserBridgeListening =>
      'Um einen weiteren Browser hinzuzufügen, koppele ihn auf der Einstellungsseite der Erweiterung.';

  @override
  String get browserBridgeFailed =>
      'Ferret konnte die Browserverbindung nicht starten. Vielleicht läuft eine andere Kopie von Ferret: Beende sie und versuche es dann erneut.';

  @override
  String get browserBridgeRetry => 'Erneut versuchen';

  @override
  String get browserClientsEmpty =>
      'Noch kein Browser. Installiere die Erweiterung, öffne ihre Einstellungen und wähle „Mit Ferret koppeln“.';

  @override
  String get browserClientConnected => 'Verbunden';

  @override
  String get browserClientOffline => 'Nicht verbunden';

  @override
  String get browserClientRemove => 'Entfernen';

  @override
  String continueUntitledFrom(String device) {
    return 'Von $device fortsetzen';
  }

  @override
  String get settingsHistory => 'Verlauf';

  @override
  String get settingsHistoryBody =>
      'Was du zwischen Geräten fortgesetzt hast, höchstens 30 Tage lang auf diesem Gerät gespeichert.';

  @override
  String get settingsHistoryClear => 'Löschen';

  @override
  String healthLastOpenFailed(String name) {
    return '$name konnte den letzten Link nicht öffnen, den du gesendet hast';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Er wartet in „Aktivität“ auf $name, mit „Kopieren“ und „Öffnen“.';
  }

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String activityReceived(String device) {
    return 'Von $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Von $device Gesendetes konnte nicht geöffnet werden';
  }

  @override
  String activitySent(String device) {
    return 'An $device gesendet';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device konnte es nicht öffnen';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return '„$title“ konnte nicht geöffnet werden';
  }
}
