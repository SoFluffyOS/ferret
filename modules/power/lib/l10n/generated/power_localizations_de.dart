// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class PowerLocalizationsDe extends PowerLocalizations {
  PowerLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Power-ups';

  @override
  String get back => 'Zurück';

  @override
  String get settingsUnsupported =>
      'Power-ups sind Zusatzfunktionen für Android-Telefone. Hier gibt es nichts einzurichten.';

  @override
  String get settingsSummaryStandard =>
      'Ferret läuft als normale App. Mit Shizuku oder Root kann es deine Zwischenablage auch im Hintergrund senden.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku ist an. Ferret kann deine Zwischenablage im Hintergrund senden.';

  @override
  String get settingsSummaryRoot =>
      'Root ist an. Ferret kann deine Zwischenablage im Hintergrund senden, auch nach einem Neustart.';

  @override
  String get settingsOpen => 'Power-ups öffnen';

  @override
  String get settingsShortStandard => 'Aus';

  @override
  String get settingsShortShizuku => 'Shizuku an';

  @override
  String get settingsShortRoot => 'Root an';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablet',
        'other': 'dieses Telefon',
      },
    );
    return 'Was $_temp0 Ferret erlaubt';
  }

  @override
  String get rungBasic => 'Basis';

  @override
  String get rungNotifications => '+ Benachrichtigungen';

  @override
  String get rungMessagesAndCalls => '+ Nachrichten & Anrufe';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'An';

  @override
  String get rungOff => 'Noch nicht an';

  @override
  String get perkFiles => 'Dateien senden und empfangen';

  @override
  String get perkClipboardTap => 'Zwischenablage mit einem Tippen senden';

  @override
  String get perkHandoff => 'Eine Seite auf einem anderen Gerät fortsetzen';

  @override
  String get perkMedia => 'Steuern, was gerade läuft';

  @override
  String get perkFind => 'Ein verlorenes Gerät klingeln lassen';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Die Benachrichtigungen $_temp0 auf deinen anderen Geräten sehen';
  }

  @override
  String get perkReplies => 'Von dort darauf antworten und sie ausblenden';

  @override
  String get perkMessages => 'SMS an deinem Computer lesen und beantworten';

  @override
  String get perkCalls =>
      'Sehen, wer anruft, und Anrufe annehmen oder ablehnen';

  @override
  String get perkClipboardBackground =>
      'Kopiertes von allein senden, auch im Hintergrund';

  @override
  String get perkOneTapSetup =>
      'Benachrichtigungszugriff und Ausführung im Hintergrund mit einem Tippen einschalten';

  @override
  String get perkSameAsShizuku => 'Alles, was Shizuku hinzufügt';

  @override
  String get perkSurvivesRestart =>
      'Funktioniert auch nach einem Neustart des Telefons weiter';

  @override
  String get notificationsOpenSettings => 'Benachrichtigungszugriff öffnen';

  @override
  String get notificationsOpenShort => 'Einstellungen öffnen';

  @override
  String get notificationsTurnOnNow => 'Jetzt einschalten';

  @override
  String get notificationsRestricted =>
      'Wenn Android sagt, die Einstellung sei eingeschränkt, öffne die App-Info, tippe auf die drei Punkte und wähle „Eingeschränkte Einstellungen zulassen“. Versuche es dann erneut.';

  @override
  String get appInfo => 'App-Info';

  @override
  String get messagesHint =>
      'Ferret fragt danach, wenn du Nachrichten oder Anrufe einschaltest. Aus Versehen abgelehnt? Ändere es in der App-Info.';

  @override
  String get shizukuTitle => 'Shizuku einrichten';

  @override
  String get shizukuIntro =>
      'Shizuku ist eine kostenlose Open-Source-App. Damit kann Ferret ein paar Dinge tun, die Android dem System vorbehält, ohne dass dein Telefon gerootet werden muss.';

  @override
  String get stepInstallTitle => '1. Shizuku installieren';

  @override
  String get stepInstallBody =>
      'Lade es von der Website herunter. Es gibt es auch bei F-Droid.';

  @override
  String get stepInstallButton => 'Shizuku holen';

  @override
  String get stepStartTitle => '2. Shizuku starten';

  @override
  String get stepStartBody =>
      'Öffne Shizuku, folge den Schritten zum Starten und komm dann hierher zurück. Ferret prüft erneut, wenn du zurückkommst.';

  @override
  String get stepStartButton => 'Shizuku öffnen';

  @override
  String get stepAllowTitle => '3. Ferret erlauben';

  @override
  String get stepAllowBody =>
      'Shizuku fragt, ob Ferret es nutzen darf. Wähle „Immer erlauben“.';

  @override
  String get stepAllowButton => 'Ferret erlauben';

  @override
  String get shizukuOn => 'Shizuku ist an.';

  @override
  String get shizukuOnBody =>
      'Als Nächstes: Schalte unter Einstellungen → Zwischenablage „Automatisch im Hintergrund senden“ ein. Shizuku stoppt, wenn das Telefon neu startet. Starte es dann in seiner App erneut.';

  @override
  String get stopUsingShizuku => 'Shizuku nicht mehr nutzen';

  @override
  String get noticeShizukuRefused =>
      'Shizuku hat abgelehnt. Öffne Shizuku, erlaube Ferret in der Liste der Apps und versuche es dann erneut.';

  @override
  String get noticeShizukuNotOpened =>
      'Shizuku konnte nicht geöffnet werden. Prüfe, ob es installiert ist.';

  @override
  String get noticeLinkFailed =>
      'Der Browser konnte nicht geöffnet werden. Suche bei F-Droid oder GitHub nach Shizuku.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Android hat die Änderung nicht übernommen. Versuche es erneut oder schalte es in den Einstellungen $_temp0 ein.';
  }

  @override
  String get noticeRootRefused =>
      'Der Root-Zugriff wurde verweigert. Erlaube Ferret in deiner Root-Verwaltung und versuche es dann erneut.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Die Einstellungen $_temp0 konnten nicht geöffnet werden. Öffne die Einstellungen, dann „Apps“ und „Ferret“.';
  }

  @override
  String get batteryTitle => 'Ferret im Hintergrund am Laufen halten';

  @override
  String get batteryBody =>
      'Verhindert, dass Android Ferret in den Ruhezustand schickt, damit deine Geräte verbunden bleiben.';

  @override
  String get batteryOn => 'Ferret darf im Hintergrund laufen.';

  @override
  String get turnOn => 'Einschalten';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Dieses Tablet',
        'other': 'Dieses Telefon',
      },
    );
    return '$_temp0 ist nicht gerootet, und das muss es auch nicht sein: Shizuku bietet dieselben Funktionen.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Root auf $_temp0 gefunden.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Root auf $_temp0 gefunden ($manager).';
  }

  @override
  String get rootWarning =>
      'Root gibt einer App die volle Kontrolle über dein Telefon. Schalte das nur ein, wenn du das Telefon selbst gerootet hast. Ferret nutzt Root nur für das oben Aufgeführte und nur, solange das eingeschaltet ist.';

  @override
  String get useRoot => 'Root verwenden';

  @override
  String get rootPromptHint =>
      'Deine Root-Verwaltung bittet dich um eine Bestätigung.';

  @override
  String get rootOn => 'Root ist an.';

  @override
  String get stopUsingRoot => 'Root nicht mehr nutzen';

  @override
  String get cardStartShizuku =>
      'Starte Shizuku, und Ferret sendet, was du kopierst, von allein.';

  @override
  String get cardAllowShizuku =>
      'Erlaube Shizuku, und Ferret sendet, was du kopierst, von allein.';

  @override
  String get cardShizukuStopped =>
      'Shizuku wurde gestoppt, deshalb ist die Zwischenablage im Hintergrund pausiert. Es stoppt immer, wenn das Telefon neu startet. Starte es erneut.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku erlaubt Ferret nicht mehr, deshalb ist die Zwischenablage im Hintergrund pausiert.';

  @override
  String get cardUseRoot =>
      'Verwende Root, und Ferret sendet, was du kopierst, von allein.';

  @override
  String get cardRootLost =>
      'Der Root-Zugriff wurde entzogen, deshalb ist die Zwischenablage im Hintergrund pausiert.';

  @override
  String get cardSetUp => 'Power-ups öffnen';

  @override
  String get cardAskAgain => 'Erneut fragen';
}
