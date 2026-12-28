// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ShellLocalizationsDe extends ShellLocalizations {
  ShellLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Deine Geräte';

  @override
  String get homeNearby => 'In der Nähe';

  @override
  String get homePairDevice => 'Gerät hinzufügen';

  @override
  String get deviceConnected => 'Verbunden';

  @override
  String get deviceOffline => 'Nicht verbunden';

  @override
  String get deviceReconnecting => 'Verbindung wird wiederhergestellt …';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Verbunden · schwache Verbindung';

  @override
  String get deviceNeedsAttention => 'Verbunden, braucht Aufmerksamkeit';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Aus';

  @override
  String get spokenWarning => 'Braucht Aufmerksamkeit';

  @override
  String get spokenProblem => 'Problem';

  @override
  String get spokenChecking => 'Wird geprüft';

  @override
  String get deviceConnectsWhenOpen =>
      'Verbindet sich, sobald Ferret darauf geöffnet ist';

  @override
  String get pairTitle => 'Gerät hinzufügen';

  @override
  String get pairShowCode => 'Mit QR-Code koppeln';

  @override
  String get pairShowCodeShort => 'QR-Code nutzen';

  @override
  String get pairEnterCode => 'Andere Möglichkeiten';

  @override
  String get pairIphoneBody =>
      'Dein Computer erscheint unter „In der Nähe“, solange Ferret auf beiden geöffnet ist. Nicht dabei? Öffne Ferret auf deinem Computer, klicke auf + und dann auf „Mit QR-Code koppeln“. Scanne den Code hier oder mit der Kamera-App.';

  @override
  String get pairShowCodeBody =>
      'Öffne Ferret auf deinem Telefon, tippe auf + und dann auf „Mit QR-Code koppeln“.';

  @override
  String get pairCopyLink => 'Link kopieren';

  @override
  String get pairLinkCopied => 'Kopiert';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min.',
    );
    return 'Läuft in $_temp0 ab';
  }

  @override
  String get pairNewCode => 'Neuer Code';

  @override
  String get pairLinkLabel => 'Link einfügen';

  @override
  String get pairLinkHint => 'Einen ferret://pair-Link einfügen';

  @override
  String get pairLinkInvalid => 'Das ist kein Ferret-Kopplungslink.';

  @override
  String get pairAddressLabel => 'Adresse des anderen Geräts';

  @override
  String get pairAddressHint => 'z. B. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Prüfe, ob dein anderes Gerät diesen Code zeigt, und tippe dort auf „Koppeln“.';

  @override
  String get pairWaiting => 'Warte auf dein anderes Gerät …';

  @override
  String pairSuccess(String device) {
    return 'Mit $device gekoppelt';
  }

  @override
  String get pairFailedUnreachable =>
      'Das Gerät ist nicht erreichbar. Verbinde beide mit demselben Wi-Fi und versuche es dann erneut.';

  @override
  String get pairFailedUnreachableIphone =>
      'Der Computer ist nicht erreichbar. Prüfe, ob beide im selben Wi-Fi sind und ob Ferret in den Einstellungen das lokale Netzwerk nutzen darf.';

  @override
  String get pairFailedRejected =>
      'Dein anderes Gerät hat „Nicht jetzt“ gewählt.';

  @override
  String get pairFailedExpired =>
      'Der Code ist abgelaufen. Klicke auf deinem Computer auf „Neuer Code“ und scanne erneut.';

  @override
  String get pairFailedBadProof =>
      'Die Codes stimmten nicht überein, deshalb wurde nichts gekoppelt. Versuche es noch einmal, ganz nah am anderen Gerät.';

  @override
  String get pairFailedWrongDevice =>
      'Ein anderes Gerät hat geantwortet. Die Kopplung wurde zu deiner Sicherheit abgebrochen.';

  @override
  String get pairFailedTimedOut => 'Dein anderes Gerät hat nicht geantwortet.';

  @override
  String pairFailedUpdateHere(String name) {
    return 'Auf $name läuft eine neuere Version von Ferret. Aktualisiere Ferret hier und scanne dann erneut.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name braucht eine neuere Version von Ferret. Aktualisiere es dort und zeige den Code dann noch einmal an.';
  }

  @override
  String get pairFailedProtocol =>
      'Die Kopplung wurde abgebrochen, bevor sie fertig war. Versuche es erneut.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Code: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Mit $device koppeln?';
  }

  @override
  String promptBody(String device) {
    return 'Kopple nur, wenn $device denselben Code zeigt.';
  }

  @override
  String get promptAccept => 'Koppeln';

  @override
  String get promptReject => 'Nicht jetzt';

  @override
  String deviceIdLine(String id) {
    return 'Geräte-ID $id';
  }

  @override
  String get deviceActions => 'Aktionen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsThisDevice => 'Dieses Gerät';

  @override
  String get settingsPrivacy => 'Datenschutz';

  @override
  String get settingsPrivacyBody =>
      'Was du teilst, geht nur an Geräte, die du gekoppelt hast, direkt in deinem Netzwerk und Ende-zu-Ende-verschlüsselt. Kein Konto, keine Cloud, keine Telemetrie.';

  @override
  String get settingsQuit => 'Ferret beenden';

  @override
  String get settingsClose => 'Ferret schließen';

  @override
  String get settingsCloseTip =>
      'Schließt diese Ansicht. Ferret läuft im Hintergrund weiter, damit deine Geräte verbunden bleiben.';

  @override
  String get back => 'Zurück';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get menuOpen => 'Ferret öffnen';

  @override
  String get menuOpenWindow => 'Ferret-Fenster öffnen';

  @override
  String get homeOpenWindow => 'Ferret-Fenster öffnen';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Immer im Dock anzeigen';

  @override
  String get settingsAlwaysInDockBody =>
      'Wenn ausgeschaltet, ist Ferret nur im Dock, solange sein Fenster geöffnet ist.';

  @override
  String get menuPair => 'Gerät hinzufügen…';

  @override
  String get menuSettings => 'Einstellungen…';

  @override
  String get menuQuit => 'Ferret beenden';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Verbunden mit $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte verbunden',
      one: '1 Gerät verbunden',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Kein Gerät verbunden';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Sendet an $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Empfängt von $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Sendet';

  @override
  String get menubarTipReceiving => 'Ferret · Empfängt';

  @override
  String get menubarTipDone => 'Ferret · Fertig';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device möchte sich koppeln';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device möchte dir etwas senden';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anfragen warten auf dich',
      one: '1 Anfrage wartet auf dich',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Pausiert';

  @override
  String get welcomeTitle => 'Deine Geräte arbeiten zusammen';

  @override
  String get welcomePrivacy =>
      'Kein Konto. Keine Cloud. Bleibt in deinem Netzwerk.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Zuletzt gesehen: gerade eben';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min.',
    );
    return 'Zuletzt gesehen vor $_temp0';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '1 Stunde',
    );
    return 'Zuletzt gesehen vor $_temp0';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tagen',
      one: '1 Tag',
    );
    return 'Zuletzt gesehen vor $_temp0';
  }

  @override
  String get resume => 'Fortsetzen';

  @override
  String get pause => 'Pausieren';

  @override
  String get pauseOneHour => 'Synchronisierung für 1 Stunde pausieren';

  @override
  String get pauseUntilTomorrow => 'Synchronisierung bis morgen pausieren';

  @override
  String get pauseUntilResume =>
      'Synchronisierung pausieren, bis ich sie fortsetze';

  @override
  String get doctorTitle => 'Verbindung reparieren';

  @override
  String doctorIntro(String device) {
    return 'Es wird geprüft, warum $device nicht verbunden ist.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Dieser Mac ist mit Wi-Fi oder per Kabel verbunden',
        'windows': 'Dieser PC ist mit Wi-Fi oder per Kabel verbunden',
        'phone': 'Dieses Telefon ist mit Wi-Fi verbunden',
        'tablet': 'Dieses Tablet ist mit Wi-Fi verbunden',
        'other': 'Dieser Computer ist mit Wi-Fi oder per Kabel verbunden',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Dieser Mac',
        'windows': 'Dieser PC',
        'phone': 'Dieses Telefon',
        'tablet': 'Dieses Tablet',
        'other': 'Dieser Computer',
      },
    );
    return '$_temp0 ist mit keinem Netzwerk verbunden. Verbinde dich mit Wi-Fi oder Ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Dieser Mac',
        'windows': 'Dieser PC',
        'phone': 'Dieses Telefon',
        'tablet': 'Dieses Tablet',
        'other': 'Dieser Computer',
      },
    );
    return '$_temp0 nutzt mobile Daten, und Ferret braucht Wi-Fi, um deine Geräte zu finden. Verbinde dich mit demselben Wi-Fi wie sie.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Dieser Mac',
        'windows': 'Dieser PC',
        'phone': 'Dieses Telefon',
        'tablet': 'Dieses Tablet',
        'other': 'Dieser Computer',
      },
    );
    return '$_temp0 nutzt mobile Daten, und Ferret braucht Wi-Fi, um $device zu finden. Verbinde dich mit demselben Wi-Fi oder erreiche $device über dein eigenes VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Dieser Mac',
        'windows': 'Dieser PC',
        'phone': 'Dieses Telefon',
        'tablet': 'Dieses Tablet',
        'other': 'Dieser Computer',
      },
    );
    return '$_temp0 nutzt mobile Daten. Ferret versucht, $device über dein VPN zu erreichen.';
  }

  @override
  String doctorVpn(String name) {
    return 'Ein VPN ist aktiv ($name). Es kann Geräte in deinem Wi-Fi verbergen. Erlaube in der VPN-App den Zugriff auf das lokale Netzwerk oder schalte es aus. Frag auf einem Arbeitscomputer deine IT-Abteilung.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret nutzt Port $port, weil der übliche Port belegt war. Das ist in Ordnung.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'dieser Computer',
      },
    );
    return '$device und $_temp0 waren beim letzten Mal im selben Wi-Fi';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'diesen Computer',
      },
    );
    return '$device wurde zuletzt in einem anderen Netzwerk gesehen ($address). Verbinde $device und $_temp0 mit demselben Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Es wird bei $device angeklopft …';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device hat geantwortet';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device antwortet nicht.';
  }

  @override
  String get doctorAcceptedRunning => 'Verbindung wird hergestellt …';

  @override
  String get doctorAcceptedOk => 'Verbunden. Alles in Ordnung.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'diesen Computer',
      },
    );
    return '$device hat geantwortet, kennt $_temp0 aber nicht mehr. Vielleicht wurde es zurückgesetzt oder neu installiert. Kopple die Geräte erneut.';
  }

  @override
  String get doctorFixTryAgain => 'Erneut versuchen';

  @override
  String get doctorFixConnectByAddress => 'Per Adresse verbinden';

  @override
  String get doctorFixPairAgain => 'Erneut koppeln';

  @override
  String get doctorFixCopy => 'Details für Helfer kopieren';

  @override
  String get connectTitle => 'Per Adresse verbinden';

  @override
  String get connectBody =>
      'Öffne Ferret auf dem anderen Gerät, dann „Einstellungen“ und „Erweitert“. Gib die Adresse ein, die dort steht.';

  @override
  String get stayTitle => 'Verbindung halten';

  @override
  String get stayBody =>
      'Android stoppt Apps im Hintergrund, um Akku zu sparen. Mit diesen Schritten bleibt Ferret verbunden. Es braucht etwa 1 % Akku pro Tag.';

  @override
  String get stayNotifications =>
      'Erlaube die Benachrichtigung von Ferret, damit Android die App weiterlaufen lässt.';

  @override
  String get stayNotificationsFix => 'Erlauben';

  @override
  String get stayBattery =>
      'Android kann Ferret im Hintergrund stoppen. Lass die App weiterlaufen.';

  @override
  String get stayBatteryFix => 'Beheben';

  @override
  String get stayRestricted =>
      'Die Akkunutzung für Ferret ist auf „Eingeschränkt“ gestellt, deshalb stoppt Android Ferret jedes Mal, wenn du die App verlässt.';

  @override
  String get stayRestrictedSteps =>
      'Öffne „App-Akkunutzung“ und wähle „Uneingeschränkt“.';

  @override
  String get stayRestrictedFix => 'Beheben';

  @override
  String get stayStepsXiaomi =>
      'Einstellungen → Apps → Apps verwalten → Ferret: Schalte „Autostart“ ein und stelle „Energiesparmodus“ auf „Keine Einschränkungen“.';

  @override
  String get stayStepsSamsung =>
      'Einstellungen → Akku → Hintergrundnutzungsbeschränkungen → Nie schlafende Apps: Füge Ferret hinzu.';

  @override
  String get stayStepsOneplus =>
      'Einstellungen → Apps → Ferret → Akkunutzung: Schalte „Hintergrundaktivität zulassen“ ein. Fixiere Ferret dann in der Ansicht der zuletzt verwendeten Apps.';

  @override
  String get stayStepsHuawei =>
      'Einstellungen → Akku → App-Start → Ferret: Schalte „Automatisch verwalten“ aus und lass alle drei Schalter eingeschaltet.';

  @override
  String get stayStepsOppo =>
      'Einstellungen → Apps → Ferret → Akkunutzung: Schalte „Hintergrundaktivität zulassen“ und „Automatischen Start zulassen“ ein.';

  @override
  String get stayStepsVivo =>
      'Einstellungen → Akku → Verwaltung des Hintergrundstromverbrauchs → Ferret: Erlaube es. Schalte für Ferret auch „Autostart“ ein.';

  @override
  String stayMaker(String maker) {
    return 'Dein $maker-Telefon hat auch einen eigenen Energiesparmodus. Erlaube Ferret dort.';
  }

  @override
  String get stayMakerFix => 'Einstellungen öffnen';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: 'einmal',
    );
    return 'Android hat Ferret heute $_temp0 gestoppt.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Ferret starten, wenn $device neu startet? Sonst verbindet es sich erst, wenn du es öffnest.';
  }

  @override
  String get stayBootYes => 'Ja';

  @override
  String get stayBootNotNow => 'Nicht jetzt';

  @override
  String get settingsBackground => 'Hintergrund';

  @override
  String get settingsKeepRunning => 'Im Hintergrund weiterlaufen';

  @override
  String get settingsKeepRunningBody =>
      'Bleibt verbunden, auch wenn Ferret geschlossen ist. Zeigt eine unauffällige Benachrichtigung.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'das Tablet',
        'other': 'das Telefon',
      },
    );
    return 'Starten, wenn $_temp0 startet';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien senden an …',
      one: 'Datei senden an …',
      zero: 'Dateien senden an …',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Zum Senden ablegen';

  @override
  String get dropTilePick => 'Hierhin senden';

  @override
  String get dropTileOffline => 'Offline';

  @override
  String get dropAllDevices => 'Alle meine Geräte';

  @override
  String get dropNobody => 'Kein Gerät zum Senden';

  @override
  String get dropNobodyDetail =>
      'Öffne Ferret zuerst auf deinem anderen Gerät.';

  @override
  String dropSendingTo(String name) {
    return 'Sendet an $name';
  }

  @override
  String dropSentTo(String name) {
    return 'An $name gesendet';
  }

  @override
  String dropFailedTo(String name) {
    return 'Senden an $name fehlgeschlagen';
  }

  @override
  String get dropFailedDetail =>
      'Die Dateien wurden nicht gesendet. Versuche es gleich noch einmal.';

  @override
  String get dropAllDevicesName => 'alle meine Geräte';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ordner',
      one: '1 Ordner',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files und $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Text senden an …';

  @override
  String get dropTitleLink => 'Link öffnen auf …';

  @override
  String get dropKindText => 'Text, in seine Zwischenablage';

  @override
  String get dropKindLink => 'Link, wird dort geöffnet';

  @override
  String get dropTryAgain => 'Erneut versuchen';

  @override
  String get dropResume => 'Fortsetzen';

  @override
  String get dropClose => 'Schließen';

  @override
  String get dropCancel => 'Abbrechen';

  @override
  String get dropHide => 'Ausblenden';

  @override
  String dropSendTo(String name) {
    return 'An $name senden';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte',
    );
    return 'An alle $_temp0 senden';
  }

  @override
  String dropToSendTo(String name) {
    return 'Zum Senden auf $name ablegen';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name ist offline';
  }

  @override
  String get scanTitle => 'Code scannen';

  @override
  String get scanBody =>
      'Öffne Ferret auf deinem Computer und wähle „Mit QR-Code koppeln“. Richte dann die Kamera darauf.';

  @override
  String get scanButton => 'Code auf deinem Computer scannen';

  @override
  String get scanButtonShort => 'Code scannen';

  @override
  String get scanNotFerret =>
      'Das ist kein Ferret-Code. Öffne Ferret auf deinem Computer, klicke auf + und dann auf „Mit QR-Code koppeln“.';

  @override
  String get scanCameraOff =>
      'Ferret kann die Kamera nicht nutzen. Erlaube es in den Einstellungen und komm dann hierher zurück.';

  @override
  String get offersTitle => 'Mehr nutzen';

  @override
  String get offersSubtitle => 'Extras zum Einschalten. Alles optional.';

  @override
  String get offersNotNow => 'Nicht jetzt';

  @override
  String get offersNotNowTooltip =>
      'Nicht jetzt. „Mehr nutzen“ bleibt in den Einstellungen.';

  @override
  String get offersAllOn =>
      'Alles hier ist eingeschaltet. Neue Extras erscheinen hier.';

  @override
  String get onboardNameLabel => 'Gerätename';

  @override
  String get settingsRename => 'Umbenennen';

  @override
  String get settingsRenameTitle => 'Dieses Gerät benennen';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Andere Benutzer auf $_temp0 nutzen Ferret ebenfalls. Jeder hat seine eigenen Geräte.';
  }

  @override
  String get thisDeviceOnlyMe => 'Nur ich';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return 'Nur ich nutze $_temp0. Vorschauen werden wieder angezeigt, sofern du sie nicht für ein Gerät ausgeschaltet hast, und der Name enthält den Benutzer nicht mehr. Wenn Ferret hier einen anderen Benutzer bemerkt, gilt er wieder als geteilt.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Lauscht auf Port $port: Ein anderer Benutzer nutzt $usual.';
  }

  @override
  String get privateCoverBody => 'Öffne Ferret, um es zu sehen.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Ausgeblendet auf $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Vorschauen auf $_temp0 anzeigen';
  }

  @override
  String previewsBody(String device) {
    return 'Benachrichtigungen, SMS, Anrufer und kopierter Text von $device erscheinen auf diesem Bildschirm. Wenn ausgeschaltet, sagt Ferret nur, dass etwas angekommen ist. Sie werden immer ausgeblendet, solange der Bildschirm gesperrt ist oder ein anderer Benutzer aktiv ist.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Hier zunächst aus, weil andere Benutzer auf $_temp0 Ferret nutzen.';
  }

  @override
  String settingsAddress(String address) {
    return 'Adresse: $address';
  }

  @override
  String get settingsAddressHint =>
      'Wenn ein anderes Gerät dieses nicht findet: Öffne dort „Gerät hinzufügen“, dann „Andere Möglichkeiten“, und gib diese Adresse ein.';

  @override
  String get deviceWhyLong => 'Warum verbindet es sich nicht?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Schalte den Hotspot dieses Telefons ein und verbinde das andere Gerät damit.',
        'other': 'Probiere den Hotspot deines Telefons.',
      },
    );
    return 'Dieses Wi-Fi scheint Geräte voneinander zu trennen. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Verbindung reparieren';

  @override
  String deviceWhatWorks(String device) {
    return 'Was mit $device funktioniert';
  }

  @override
  String get deviceDetails => 'Details';

  @override
  String deviceForget(String device) {
    return 'Kopplung mit $device aufheben';
  }

  @override
  String get deviceForgetShort => 'Kopplung aufheben';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Kopplung mit $device aufheben?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'dieser Computer',
      },
    );
    return '$device und $_temp0 kennen sich dann nicht mehr. Du kannst sie jederzeit wieder koppeln.';
  }

  @override
  String get doctorTryAgainPrimary => 'Erneut versuchen';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'diesen Computer',
      },
    );
    return 'Probiere Folgendes:\n1. Öffne Ferret auf $device.\n2. Verbinde $device und $_temp0 mit demselben Wi-Fi.\n3. Gast- und Büro-Wi-Fi trennen Geräte oft voneinander. Probiere dein Wi-Fi zu Hause oder einen Hotspot.';
  }

  @override
  String get nearbyLooking => 'Suche nach deinem anderen Gerät …';

  @override
  String get nearbyNone => 'Noch keine Geräte gefunden.';

  @override
  String get nearbyLookAgain => 'Erneut suchen';

  @override
  String get nearbyPair => 'Koppeln';

  @override
  String nearbyPairWith(String name) {
    return 'Mit $name koppeln';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Verbindung mit $device wird hergestellt …';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Prüfe, ob $device diesen Code zeigt.';
  }

  @override
  String get nearbyTheyMatch => 'Sie stimmen überein';

  @override
  String nearbyTapThere(String device) {
    return 'Tippe auf $device auf „Koppeln“.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Warte auf $device …';
  }

  @override
  String get nearbyTryAgain => 'Erneut versuchen';

  @override
  String nearbyNoAnswer(String device) {
    return '$device hat nicht geantwortet.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device hat „Nicht jetzt“ gewählt.';
  }

  @override
  String nearbyUnreachable(String device) {
    return '$device ist nicht erreichbar. Sind beide im selben Wi-Fi?';
  }

  @override
  String get nearbyBlockedTitle =>
      'Ferret kann nicht nach deinen Geräten suchen';

  @override
  String get nearbyBlockedBody =>
      'Dein System braucht dein Okay. Erlaube Ferret unter „Datenschutz & Sicherheit“ → „Lokales Netzwerk“.';

  @override
  String get nearbyOpenSettings => 'Einstellungen öffnen';

  @override
  String get pairCantSeeSteps =>
      '1. Öffne Ferret auf dem anderen Gerät.\n2. Verbinde beide mit demselben Wi-Fi.\n3. Immer noch nichts? „Mein Netzwerk prüfen“ sagt dir, warum.';

  @override
  String promptAlsoOne(String first) {
    return 'Du wirst auch mit $first verbunden.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Du wirst auch mit $first und $second verbunden.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weiteren',
    );
    return 'Du wirst auch mit $first, $second und $_temp0 verbunden.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Noch $seconds Sekunden',
      one: 'Noch 1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device möchte sich koppeln';
  }

  @override
  String get promptNoticeBody => 'Öffne Ferret, um den Code zu vergleichen.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker möchte $device zu deinen Geräten hinzufügen';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Es bekommt, was $asker hier nutzen darf. „Nicht jetzt“ hält es von $_temp0 fern.';
  }

  @override
  String get groupJoinAdd => 'Hinzufügen';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return '$device zu $_temp0 hinzufügen';
  }

  @override
  String get groupJoinNotNow => 'Nicht jetzt';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return '$device von $_temp0 fernhalten';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return '$asker möchte $device von $_temp0 entfernen';
  }

  @override
  String get groupRemoveAskDetail =>
      'Dort wurde es von allen deinen Geräten entfernt. „Behalten“ lässt es hier gekoppelt.';

  @override
  String get groupRemove => 'Entfernen';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return '$device von $_temp0 entfernen';
  }

  @override
  String get groupKeep => 'Behalten';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return '$device mit $_temp0 gekoppelt lassen';
  }

  @override
  String get groupRequestNoticeBody => 'Öffne Ferret, um zu antworten.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen an deinen Geräten warten auf dich',
      one: '1 Änderung an deinen Geräten wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Gekoppelt über $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device ist auch mit deinen anderen Geräten verbunden.';
  }

  @override
  String get deviceForgetEverywhere => 'Von allen meinen Geräten entfernen';

  @override
  String get deviceForgetEverywhereShort => 'Überall entfernen';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Nur auf $_temp0 entfernen';
  }

  @override
  String get deviceForgetHereShort => 'Nur hier entfernen';

  @override
  String get settingsSharePairings => 'Einmal für alle meine Geräte koppeln';

  @override
  String get settingsSharePairingsBody =>
      'Ein Gerät, das du hier koppelst, wird auch mit deinen anderen Geräten verbunden. Wenn eines davon ein Gerät hinzufügt oder entfernt, fragt Ferret hier zuerst bei dir nach.';

  @override
  String get settingsAlwaysVisible => 'Immer sichtbar';

  @override
  String get settingsAlwaysVisibleBody =>
      'Dieses Gerät in jedem Wi-Fi anzeigen. Wenn ausgeschaltet, zeigt es sich nur dort, wo es deine Geräte schon getroffen hat, oder während du eines hinzufügst. Anderswo lauscht es nur, und deine Geräte finden es trotzdem.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'dieser Computer',
      },
    );
    return 'Dieses Wi-Fi trennt Geräte voneinander, deshalb kann $_temp0 $device nicht erreichen. Café-, Hotel- und Gast-Wi-Fi tun das oft. Verbinde beide mit deinem Wi-Fi zu Hause oder dem Hotspot deines Telefons.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret hat in diesem Netzwerk noch kein anderes Gerät gehört. Wenn das andere Gerät im selben Wi-Fi ist, trennt dieses Netzwerk vielleicht Geräte voneinander, wie es Café-, Hotel- und Gast-Wi-Fi oft tun. Verbinde beide mit dem Hotspot deines Telefons oder einem Netzwerk zu Hause.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Auf $_temp0 sieht alles richtig aus. Öffne Ferret auf $device.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Das Netzwerk auf $_temp0 wird geprüft.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Auf $_temp0 sieht alles richtig aus. Öffne Ferret auf deinem anderen Gerät, im selben Wi-Fi.';
  }

  @override
  String get connectAction => 'Diese Adresse versuchen';

  @override
  String get settingsGroupClipboard => 'Zwischenablage';

  @override
  String get settingsGroupFiles => 'Dateien';

  @override
  String get settingsGroupContinue => 'Fortsetzen & Medien';

  @override
  String get settingsGroupFromPhone => 'Von deinem Telefon';

  @override
  String get settingsGroupToComputer => 'Für deinen Computer';

  @override
  String get settingsGroupControl => 'Steuerung';

  @override
  String get settingsGroupOtherApps => 'Andere Apps';

  @override
  String get settingsOn => 'An';

  @override
  String get settingsOff => 'Aus';

  @override
  String settingsCountOn(int on, int total) {
    return '$on von $total an';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names an';
  }

  @override
  String get settingsNeedsAttention => 'Braucht Aufmerksamkeit';

  @override
  String get settingsAdvanced => 'Erweitert';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'Wie das System';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Menüs, das Symbol in der Menüleiste und Benachrichtigungen wechseln beim nächsten Start von Ferret.',
        'other': 'Menüs, das Symbol im Infobereich und Benachrichtigungen wechseln beim nächsten Start von Ferret.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Info · Datenschutz';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Freie Software unter GPL-3.0. Das Protokoll ist ebenfalls offen, unter MIT.';

  @override
  String get settingsSponsor => 'Ferret sponsern';

  @override
  String get settingsSponsorDetail =>
      'Ferret ist kostenlos. Wenn es dir Zeit spart, kannst du die Arbeit daran auf GitHub sponsern.';

  @override
  String get settingsDeviceIdLabel => 'Geräte-ID';

  @override
  String get settingsAddressLabel => 'Adresse';

  @override
  String get settingsCheckNetwork => 'Mein Netzwerk prüfen';

  @override
  String get settingsNothingHere =>
      'Hier gibt es noch nichts einzustellen. Kopple zuerst ein Gerät.';

  @override
  String get settingsShortcutTitle => 'Ferret von überall öffnen';

  @override
  String get settingsClipsShortcutTitle => 'Zuletzt kopiert, von überall';

  @override
  String get settingsClipsShortcutBody =>
      'Drücke diese Tasten in einer beliebigen App, um zu sehen, was du zuletzt kopiert hast, auf jedem Gerät.';

  @override
  String get settingsShortcutBody =>
      'Drücke diese Tasten in einer beliebigen App, um das Menü von Ferret zu öffnen oder zu schließen.';

  @override
  String get settingsShortcutOff => 'Aus';

  @override
  String get settingsShortcutChange => 'Ändern';

  @override
  String get settingsShortcutTurnOff => 'Ausschalten';

  @override
  String get settingsShortcutTurnOn => 'Einschalten';

  @override
  String get settingsShortcutRecording =>
      'Drücke die neuen Tasten. Mit Esc brichst du ab.';

  @override
  String get settingsShortcutTaken =>
      'macOS hat diese Tasten nicht übernommen. Probiere andere.';

  @override
  String deviceMay(String device) {
    return '$device darf';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Was $device darf';
  }

  @override
  String get deviceMayChange => 'Ändern';

  @override
  String get deviceHow => 'Wie?';

  @override
  String get deviceFix => 'Beheben';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Gekoppelt am $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Noch nichts anzuzeigen. Lass Ferret auf $device geöffnet.';
  }

  @override
  String get addDontSee => 'Nicht dabei?';

  @override
  String addShowsAs(String name) {
    return 'Erscheint als $name';
  }

  @override
  String get qrScanEnough =>
      'Scannen genügt, mit Ferret oder der Kamera des Telefons. Kein Code zum Vergleichen.';

  @override
  String get qrWaiting => 'Warte auf dein Telefon …';

  @override
  String get otherShowQr => 'QR-Code anzeigen';

  @override
  String get otherLinkTitle => 'Mit einem Link';

  @override
  String get otherLinkBody =>
      'Kopiere den Link dieses Geräts und öffne ihn auf dem anderen, oder füge hier den Link des anderen ein.';

  @override
  String get otherAddressTitle => 'Mit einer Adresse';

  @override
  String get otherAddressBody =>
      'Für Netzwerke, die Geräte voneinander trennen. Die Adresse steht in den Einstellungen von Ferret unter „Erweitert“, auf dem anderen Gerät.';

  @override
  String get otherPairLink => 'Mit Link koppeln';

  @override
  String get otherPairAddress => 'Mit Adresse koppeln';

  @override
  String get homeMore => 'Mehr';

  @override
  String get homeStatusPaused => 'Pausiert';

  @override
  String deviceAttention(String feature) {
    return 'Verbunden · $feature: braucht Aufmerksamkeit';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Anzeigen';

  @override
  String get devicesPin => 'Oben anheften';

  @override
  String get devicesUnpin => 'Nicht mehr anheften';

  @override
  String get devicePinned => 'Angeheftet';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seit 30 Tagen nicht gesehen',
      one: '1 seit 30 Tagen nicht gesehen',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Entfernen…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return '$names von $_temp0 entfernen?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Seit 30 Tagen nicht gesehen. Deine anderen Geräte behalten sie, und du kannst sie jederzeit wieder koppeln.';

  @override
  String get devicesStaleRemove => 'Entfernen';

  @override
  String get deviceRename => 'Umbenennen…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Name auf $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'dieser Computer',
      },
    );
    return 'Nur $_temp0 verwendet diesen Namen. $device behält seinen eigenen.';
  }

  @override
  String get deviceRenameSave => 'Speichern';

  @override
  String get deviceRenameReset => 'Eigenen Namen verwenden';

  @override
  String deviceSameName(String name) {
    return 'Ein anderes deiner Geräte heißt auch $name. Gib diesem einen Namen, den du wiedererkennst.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Nennt sich selbst $name';
  }

  @override
  String get activityFilterAll => 'Alle';

  @override
  String get sidebarFind => 'Gerät suchen';

  @override
  String sidebarNoMatch(String query) {
    return 'Kein Gerät namens „$query“';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
      one: '1 offline',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Installiere Ferret auch auf deinem anderen Gerät und öffne es. Es erscheint hier, sobald beide im selben Wi-Fi sind.';

  @override
  String get emptyBodyIphone =>
      'Installiere Ferret auch auf deinem Computer und öffne es. Es erscheint hier, sobald beide im selben Wi-Fi sind.';

  @override
  String get emptyCantSee => 'Wird nicht angezeigt?';

  @override
  String get emptyGetForComputer => 'Ferret für deinen Computer laden';

  @override
  String get welcomeNearbyBody =>
      'Tippe neben deinem anderen Gerät auf „Koppeln“. Das machst du nur einmal.';

  @override
  String get nearbyNotTheOne =>
      'Nicht das richtige? Öffne Ferret auf deinem anderen Gerät.';

  @override
  String get activityTitle => 'Aktivität';

  @override
  String get activitySeeAll => 'Alle anzeigen';

  @override
  String get activityDismiss => 'Ausblenden';

  @override
  String get activityQuickLook => 'Schnellansicht';

  @override
  String get needsYouTitle => 'Wartet auf dich';

  @override
  String get activityEmpty =>
      'Noch nichts. Kopiere etwas oder sende eine Datei.';

  @override
  String get activityNow => 'jetzt';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Min.',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Std.',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count T.',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Ziehe Dateien auf ein Gerät, um sie zu senden';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Lass Ferret geöffnet, damit es synchronisiert. $_temp0 pausiert es sonst.';
  }

  @override
  String get footerNobody =>
      'Gerade nicht verbunden. Öffne Ferret auf deinem anderen Gerät, im selben Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'Pausiert bis $time';
  }

  @override
  String get footerPaused => 'Pausiert, bis du fortsetzt';

  @override
  String tipCopyHere(String device) {
    return 'Probiere es aus: Kopiere hier etwas und füge es auf $device ein.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Probiere es aus: Kopiere etwas auf $device und füge es hier ein.';
  }

  @override
  String get tipDone => 'Das war\'s.';

  @override
  String get tipDrag =>
      'Ziehe Dateien auf das Ferret-Symbol in der Menüleiste, um sie zu senden.';

  @override
  String get tipDismiss => 'Verstanden';

  @override
  String get tipPaste =>
      'Genug von der Frage „Einsetzen erlauben“? Einstellungen → Ferret → Aus anderen Apps einsetzen → Erlauben';

  @override
  String get tipPasteOpen => 'Einstellungen öffnen';

  @override
  String get doctorFirewall =>
      'Die Windows-Firewall blockiert Ferret möglicherweise.\n1. Klicke auf „Durch Firewall zulassen“ und dann auf „Ja“, wenn Windows fragt.\n2. Versuche es erneut.\nOder klicke auf „Windows-Firewall öffnen“, dann auf „Einstellungen ändern“ und setze ein Häkchen bei Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Windows-Firewall öffnen';

  @override
  String get sidebarHide => 'Seitenleiste ausblenden';

  @override
  String get sidebarShow => 'Seitenleiste einblenden';

  @override
  String get activityPaneHide => 'Aktivität ausblenden';

  @override
  String get activityPaneShow => 'Aktivität einblenden';

  @override
  String get sectionOverview => 'Übersicht';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Ablage';

  @override
  String get menuView => 'Darstellung';

  @override
  String get menuDevice => 'Gerät';

  @override
  String get menuWindow => 'Fenster';

  @override
  String get menuSendFiles => 'Dateien senden…';

  @override
  String get menuSendClipboard => 'Zwischenablage senden';

  @override
  String get menuTakePhoto => 'Foto aufnehmen';

  @override
  String menuTakePhotoWith(String device) {
    return 'Foto mit $device aufnehmen';
  }

  @override
  String get menuCloseWindow => 'Fenster schließen';

  @override
  String get menuShowSidebar => 'Seitenleiste einblenden';

  @override
  String get menuHideSidebar => 'Seitenleiste ausblenden';

  @override
  String get menuBack => 'Zurück';

  @override
  String get menuNextDevice => 'Nächstes Gerät';

  @override
  String get menuPreviousDevice => 'Voriges Gerät';

  @override
  String get menuFixConnection => 'Verbindung reparieren…';

  @override
  String get activityPaneNow => 'Jetzt';

  @override
  String activityPaneRecent(String device) {
    return 'Zuletzt mit $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Was du mit $device sendest und empfängst, erscheint hier.';
  }

  @override
  String get menuShowActivityPane => 'Aktivitätsbereich einblenden';

  @override
  String get menuHideActivityPane => 'Aktivitätsbereich ausblenden';

  @override
  String get menuForgetDevice => 'Kopplung mit diesem Gerät aufheben…';

  @override
  String get activityOpen => 'Öffnen';

  @override
  String sectionOffline(String device, String time) {
    return '$device ist offline. Zuletzt aktualisiert: $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device ist offline. So sah es zuletzt aus.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall ist aktiv und blockiert Ferret, bis du es durchlässt.\n1. Klicke auf „Befehl kopieren“.\n2. Füge ihn in einem Terminal ein und gib dein Passwort ein.\n3. Versuche es erneut.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Befehl kopieren';

  @override
  String get doctorFirewallAllowed =>
      'Die Windows-Firewall lässt Ferret in privaten Netzwerken zu. Immer noch verborgen? Stelle sicher, dass dieses Netzwerk auf „Privat“ steht: Einstellungen → Netzwerk & Internet → dein Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Durch Firewall zulassen';

  @override
  String get traySendClipboard => 'Zwischenablage an meine Geräte senden';

  @override
  String get trayStillRunningTitle => 'Ferret läuft noch';

  @override
  String get trayStillRunningBody =>
      'Du findest es im Infobereich neben der Uhr. Beende es über sein Menü.';

  @override
  String get noticeChannelTransfers => 'Übertragungen';

  @override
  String get noticeChannelIncoming => 'Von deinen Geräten';

  @override
  String get noticeChannelSuggestions => 'Vorschläge zum Fortsetzen';

  @override
  String get noticeChannelFind => 'Finden';

  @override
  String get noticeChannelProblems => 'Verbindungsprobleme';

  @override
  String get settingsStartAtLoginDenied =>
      'Dein Desktop hat abgelehnt. Erlaube Ferret in den Systemeinstellungen, im Hintergrund zu laufen, und schalte das dann wieder ein.';

  @override
  String get settingsStartAtLogin => 'Ferret bei der Anmeldung starten';

  @override
  String get settingsStartAtLoginNoTray =>
      'Das Fenster öffnet sich bei der Anmeldung, weil dieser Desktop keinen Infobereich hat. Deine Geräte verbinden sich, bevor du sie brauchst.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Es startet in der Menüleiste, damit sich deine Geräte verbinden, bevor du sie brauchst.',
        'other': 'Es startet im Infobereich, damit sich deine Geräte verbinden, bevor du sie brauchst.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Hilfe';

  @override
  String get menuKeyboardShortcuts => 'Tastaturkurzbefehle';

  @override
  String get menuCheckNetwork => 'Mein Netzwerk prüfen…';

  @override
  String get menuSponsor => 'Ferret sponsern…';

  @override
  String get shortcutsTitle => 'Tastaturkurzbefehle';

  @override
  String get shortcutSections => 'Bereiche des ausgewählten Geräts';

  @override
  String get shortcutSidebar => 'Geräteliste ein- oder ausblenden';

  @override
  String get shortcutActivityPane => 'Aktivitätsbereich ein- oder ausblenden';

  @override
  String get shortcutsInWindow => 'Im Fenster';

  @override
  String get shortcutsAnyApp => 'Aus jeder App';

  @override
  String get shortcutRecentClips => 'Zuletzt kopiert';

  @override
  String accessTitle(String device) {
    return 'Was $device nutzen kann';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'diesen Computer',
      },
    );
    return '$device erreicht $_temp0 nur über das, was hier eingeschaltet ist, direkt in deinem Netzwerk. Schaltest du etwas aus, stoppt es sofort, auf beiden Geräten.';
  }

  @override
  String accessOffline(String device) {
    return '$device ist offline. Was du änderst, gilt, bevor es wieder etwas nutzen kann.';
  }

  @override
  String get accessSummaryAll => 'Alles an';

  @override
  String get accessSummaryNone => 'Alles aus';

  @override
  String accessSummarySome(int off, int total) {
    return '$off von $total aus';
  }

  @override
  String get accessTurnAllOff => 'Alles ausschalten';

  @override
  String get accessTurnAllOn => 'Alles wieder einschalten';

  @override
  String accessForgetHint(String device) {
    return 'Wenn du alles ausschaltest, bleibt $device gekoppelt. Damit es sich gar nicht mehr verbindet, hebe unten auf seiner Seite die Kopplung auf.';
  }

  @override
  String get accessClipboard => 'Was du kopierst, in beide Richtungen';

  @override
  String get accessDrop =>
      'Dateien und Links, die du sendest, in beide Richtungen';

  @override
  String get accessNotifications =>
      'Benachrichtigungen eines Telefons sowie Antworten und Aktionen, die du zurückschickst';

  @override
  String get accessMessages =>
      'SMS und Kontaktnamen eines Telefons sowie SMS, die du von einem Computer aus sendest';

  @override
  String get accessCalls =>
      'Wer anruft, letzte Anrufe, Anrufe annehmen und tätigen';

  @override
  String get accessHandoff =>
      'Die Seite oder Sache, bei der du warst, um sie auf dem anderen Gerät fortzusetzen';

  @override
  String get accessMedia =>
      'Was gerade läuft, sowie Wiedergabe, Pause und Überspringen vom anderen Gerät aus';

  @override
  String get accessMirroring =>
      'Den Bildschirm eines Telefons anzeigen, jedes Mal erst nachdem das Telefon zugestimmt hat';

  @override
  String get accessRemoteInput =>
      'Den Zeiger bewegen und Text eingeben, erst nachdem du es erlaubst';

  @override
  String get accessFind => 'Ein Gerät klingeln lassen, um es zu finden';

  @override
  String get accessActions =>
      'Ruhezustand, Neustart, Ausschalten, Lautstärke und deine eigenen Aktionen, jeweils erst nachdem du es erlaubst';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'other': 'diesen Computer',
      },
    );
    return '$device steuert $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device kann diesen Bildschirm sehen';
  }

  @override
  String get deviceUpdateThere => 'Braucht eine neuere Ferret-Version';

  @override
  String get deviceUpdateHere =>
      'Aktualisiere Ferret hier, um dich zu verbinden';

  @override
  String updateThereTitle(String name) {
    return 'Ferret auf $name aktualisieren';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'dieser Computer',
      },
    );
    return 'Auf $name läuft eine ältere Ferret-Version ($version), mit der $_temp0 nicht mehr sprechen kann. Aktualisiere sie dort, wo du sie installiert hast, und öffne sie einmal. Danach verbinden sich beide von selbst wieder.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Ferret auf $_temp0 aktualisieren';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'dieser Mac',
        'windows': 'dieser PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'dieser Computer',
      },
    );
    return 'Auf $name läuft eine neuere Ferret-Version, mit der $_temp0 noch nicht sprechen kann. Aktualisiere Ferret hier, dann verbinden sich beide von selbst wieder.';
  }

  @override
  String get updateGet => 'Update laden';

  @override
  String replaceTitle(String name) {
    return 'Ist das dein neues Gerät „$name“?';
  }

  @override
  String replaceBody(String old) {
    return '$old wurde seitdem nicht gesehen. Ersetzt du es, verschwindet es von allen deinen Geräten, während dieses hier Namen, Anheftung und Berechtigungen behält.';
  }

  @override
  String get replaceAction => 'Altes ersetzen';

  @override
  String get replaceKeepBoth => 'Beide behalten';

  @override
  String whatsNewLine(String version) {
    return 'Auf Ferret $version aktualisiert';
  }

  @override
  String get whatsNewAction => 'Neuerungen';

  @override
  String get settingsTipsAgain => 'Tipps wieder anzeigen';

  @override
  String get settingsTipsAgainDetail =>
      'Die kurzen Hinweise oben in Ferret, etwa wie man etwas auf ein anderes Gerät kopiert.';

  @override
  String get settingsTipsAgainDone =>
      'Die Tipps sind zurück, einer nach dem anderen.';

  @override
  String get settingsPrivacyPerDevice =>
      'Um zu wählen, was ein Gerät nutzen kann, öffne das Gerät und sieh unter „Was es nutzen kann“ nach.';

  @override
  String get deviceAway => 'Verbunden · gesperrt';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Kein gemeinsames Wi-Fi? Schalte den Hotspot von $phone ein und verbinde dich von $_temp0 aus damit. Ferret funktioniert darüber, und was zwischen deinen Geräten läuft, verbraucht keine mobilen Daten.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'deinem anderen Gerät',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Kein gemeinsames Wi-Fi? Schalte den Hotspot deines Telefons ein und verbinde dich von $_temp0 aus damit. Ferret funktioniert darüber, und was zwischen deinen Geräten läuft, verbraucht keine mobilen Daten.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Kein gemeinsames Wi-Fi? Schalte den Hotspot dieses Telefons ein und verbinde dich von $device aus damit. Ferret funktioniert darüber, und was zwischen deinen Geräten läuft, verbraucht keine mobilen Daten.';
  }

  @override
  String webcamRow(String device) {
    return '$device als Webcam nutzen';
  }

  @override
  String webcamTitle(String device) {
    return '$device als Webcam';
  }

  @override
  String get webcamIntro =>
      'Viele Android-Telefone mit Android 14 oder neuer können ganz allein eine USB-Webcam sein. Keine App, kein Treiber.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesen Mac',
        'windows': 'diesen PC',
        'phone': 'dieses Telefon',
        'tablet': 'dieses Tablet',
        'other': 'diesen Computer',
      },
    );
    return '1. Schließe $device per USB-Kabel an $_temp0 an.\n2. Ziehe auf $device vom oberen Rand nach unten und tippe auf die USB-Benachrichtigung.\n3. Wähle „Webcam“.\n4. Wähle in deiner Video-App das Telefon als Kamera.';
  }

  @override
  String webcamMissing(String device) {
    return 'Keine Webcam in der Liste? $device hat sie noch nicht. Pixel-Telefone ab dem Pixel 6 schon.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Kein Kabel? „Kamera von $device verwenden“ sendet das Bild über Wi-Fi in ein Ferret-Fenster. Video-Apps können es dort noch nicht auswählen.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Akku $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Akku $percent, wird geladen';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device hat noch $percent %';
  }

  @override
  String get lowBatteryBody =>
      'Schließe es bald an, damit es verbunden bleibt.';

  @override
  String get settingsLowBattery => 'Hinweis bei niedrigem Akkustand';

  @override
  String get settingsLowBatteryBody =>
      'Meldet sich einmal, wenn eines deiner Geräte auf 15 % fällt.';

  @override
  String get vpnRow => 'Auch unterwegs erreichbar';

  @override
  String vpnTitle(String device) {
    return '$device auch unterwegs erreichen';
  }

  @override
  String vpnIntro(String device) {
    return 'Nicht im selben Wi-Fi? Wenn $device und dieses Gerät beide in deinem eigenen VPN sind, zum Beispiel Tailscale, ZeroTier oder WireGuard, kann Ferret es dort erreichen. Kein Ferret-Konto, kein Ferret-Server: Das VPN gehört dir.';
  }

  @override
  String vpnSwitch(String device) {
    return '$device auch über dein VPN erreichen';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret versucht es jedes Mal zuerst in deinem lokalen Netzwerk. Wenn ausgeschaltet, verlässt es das nie.';

  @override
  String get vpnReachAt => 'Erreichbar unter';

  @override
  String get vpnReachAtHint => '100.101.102.103 oder pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Adresse speichern';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device hat seine VPN-Adressen geteilt: $addresses. Die Adresse oben ist optional.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device hat seine VPN-Adressen noch nicht geteilt. Das passiert beim nächsten Verbinden, wenn es in einem VPN ist. Oder gib oben seine Adresse ein.';
  }

  @override
  String get vpnData =>
      'Außerhalb des Wi-Fi verbraucht alles, was über dein VPN läuft, mobile Daten auf jedem Ende, das mobil ist. Das Anzeigen eines Bildschirms braucht am meisten. Sind beide mobil, leitet das VPN es eventuell weiter: weiterhin verschlüsselt, nur langsamer. Zurück im selben Wi-Fi wechselt Ferret von selbst dorthin.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Seit der Verbindung über dein VPN genutzt: $megabytes MB';
  }

  @override
  String get vpnSlow => 'Große Dateien dauern vielleicht länger als zu Hause.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'diesem Mac',
        'windows': 'diesem PC',
        'phone': 'diesem Telefon',
        'tablet': 'diesem Tablet',
        'other': 'diesem Computer',
      },
    );
    return 'Dabei wird $device nach seinen VPN-Adressen gefragt. Die eigenen VPN-Adressen von $_temp0 gehen nur an Geräte, bei denen dieser Schalter dafür eingeschaltet ist.';
  }

  @override
  String get deviceReachedOverVpn => 'Über dein VPN erreicht';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret versucht $device auch über dein VPN. Stelle sicher, dass das VPN auf beiden Geräten an ist.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Unterwegs? Wenn $device auch in deinem VPN ist, kann Ferret es dort erreichen.';
  }

  @override
  String get doctorFixReachOverVpn => 'Über dein VPN erreichen';

  @override
  String get iconDropChoose => 'Gerät wählen';

  @override
  String get iconDropShelf => 'Ins Ablagefach legen';

  @override
  String get iconDropKept => 'Im Ablagefach';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sendet $count Dateien an $name',
      one: 'Sendet an $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Widerrufen';

  @override
  String get localNetworkTitle => 'Deine Geräte finden';

  @override
  String get localNetworkBody =>
      'Ferret findet deine eigenen Geräte in diesem Wi-Fi und spricht mit ihnen. Android fragt, bevor eine App das darf, deshalb braucht Ferret dein Okay. Nichts verlässt dein Netzwerk.';

  @override
  String get localNetworkAllow => 'Zulassen';

  @override
  String get localNetworkAllowTooltip =>
      'Ferret den Zugriff auf deine Geräte in diesem Wi-Fi erlauben';

  @override
  String get localNetworkBlocked =>
      'Android fragt nicht noch einmal. Öffne in den Einstellungen „Berechtigungen“, dann „Geräte in der Nähe“, und wähle „Zulassen“.';

  @override
  String get localNetworkOpenSettings => 'Einstellungen öffnen';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Die Seite von Ferret in den Android-Einstellungen öffnen';

  @override
  String get doctorLocalNetwork =>
      'Ferret ist in diesem Wi-Fi noch nicht erlaubt und kann deine Geräte deshalb nicht finden oder erreichen. Android fragt, bevor eine App das darf.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret ist in diesem Wi-Fi nicht erlaubt, und Android fragt nicht noch einmal. Öffne in den Einstellungen „Berechtigungen“, dann „Geräte in der Nähe“, und wähle „Zulassen“.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS blockiert Ferret im lokalen Netzwerk, deshalb kann es deine Geräte nicht finden oder erreichen. Öffne die Systemeinstellungen, dann „Datenschutz & Sicherheit“, dann „Lokales Netzwerk“, und schalte Ferret ein.';

  @override
  String get doctorFixAllowLocalNetwork => 'In diesem Wi-Fi erlauben';

  @override
  String get localNetworkAskTitle => 'Deine Geräte in diesem Wi-Fi finden';

  @override
  String get localNetworkAskBody =>
      'Ferret sucht in diesem Wi-Fi nach deinen Geräten. iOS fragt einmal nach.';

  @override
  String get localNetworkAskDetail =>
      'Nichts verlässt dein Netzwerk, und Ferret sucht nur, solange es geöffnet ist.';

  @override
  String get localNetworkAskContinue => 'Fortfahren';

  @override
  String get localNetworkAskNotNow => 'Nicht jetzt';

  @override
  String get localNetworkDeniedTitle =>
      '„Lokales Netzwerk“ ist für Ferret ausgeschaltet';

  @override
  String get localNetworkDeniedBody =>
      'Deshalb kann Ferret deine Geräte nicht finden oder erreichen. Öffne in den Einstellungen Ferret und schalte „Lokales Netzwerk“ ein.';

  @override
  String get doctorLocalNetworkIphone =>
      '„Lokales Netzwerk“ ist für Ferret ausgeschaltet, deshalb kann es deine Geräte nicht finden oder erreichen. Öffne in den Einstellungen Ferret und schalte „Lokales Netzwerk“ ein.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Dein VPN ($name) leitet alles um, auch das, was direkt hier für $device bestimmt ist, deshalb kann Ferret es nicht erreichen. Erlaube in der VPN-App den Zugriff auf das lokale Netzwerk (oft „Zugriff auf lokales LAN erlauben“ genannt). Frag auf einem Arbeitscomputer deine IT-Abteilung danach.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows hat die Firewall-Regeln nicht hinzugefügt. Dafür braucht es Administratorrechte. Bitte auf einem Arbeits-PC deine IT-Abteilung, Ferret in privaten Netzwerken zuzulassen: TCP 47640 und 47642–47649, UDP 47641 und 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows nennt dieses Netzwerk „Öffentlich“ und verbirgt deshalb diesen PC vor deinen anderen Geräten. Im Café ist das gut. Zu Hause oder bei der Arbeit:\n1. Klicke auf „Netzwerkeinstellungen öffnen“ und dann auf „Eigenschaften“.\n2. Wähle „Privates Netzwerk“.\n3. Versuche es erneut.';

  @override
  String get doctorFirewallBlocked =>
      'Eine Regel der Windows-Firewall blockiert Ferret. Windows legt sie an, wenn jemand bei der Frage zum Netzwerkzugriff auf „Abbrechen“ klickt.\n1. Klicke auf „Durch Firewall zulassen“ und dann auf „Ja“, wenn Windows fragt.\n2. Versuche es erneut.';

  @override
  String get doctorFixOpenNetworkSettings => 'Netzwerkeinstellungen öffnen';

  @override
  String get bootStarting => 'Ferret wird gestartet …';

  @override
  String get bootFailedTitle => 'Ferret konnte nicht gestartet werden';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesen Mac',
        'windows': 'diesen PC',
        'linux': 'diesen Computer',
        'other': 'dieses Gerät',
      },
    );
    return 'Beim Vorbereiten ist etwas schiefgegangen. Versuche es erneut. Wenn es weiter passiert, starte $_temp0 neu.';
  }

  @override
  String get bootRetry => 'Erneut versuchen';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Dieser Mac',
        'windows': 'Dieser PC',
        'phone': 'Dieses Telefon',
        'tablet': 'Dieses Tablet',
        'other': 'Dieser Computer',
      },
    );
    return '$_temp0 ist jetzt ein neues Gerät';
  }

  @override
  String movedBody(String names) {
    return 'Ferret ist von einem anderen Computer mitgekommen. Damit deine Geräte die beiden nicht verwechseln, kopple sie erneut: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Ist das alte weg? Dann bietet jedes Gerät „Altes ersetzen“ an und behält seine Einstellungen.';

  @override
  String get movedDismiss => 'Verstanden';

  @override
  String get doctorWsl =>
      'Ferret läuft hier in WSL. Das Netzwerk von WSL verhindert, dass deine Geräte einander finden, auch wenn sonst alles richtig aussieht. Kopple vom anderen Gerät aus oder schalte in WSL das gespiegelte Netzwerk („Mirrored“) ein.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Verbunden · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Dieser Mac',
        'windows': 'Dieser PC',
        'phone': 'Dieses Telefon',
        'tablet': 'Dieses Tablet',
        'other': 'Dieser Computer',
      },
    );
    return '$_temp0 heißt auch $name. Wähle einen anderen Namen, damit du die beiden auseinanderhältst.';
  }

  @override
  String get activityClear => 'Leeren';

  @override
  String get activityUndo => 'Widerrufen';

  @override
  String get activityClearHint =>
      'Entfernt alles, was vorbei ist. Laufende Anrufe und Übertragungen bleiben.';

  @override
  String get settingsActivityShow => 'Aktivität zeigen';

  @override
  String get settingsActivityShowBody =>
      'Was zuletzt mit deinen Geräten passiert ist, unter ihnen. Aus zeigt nur, was gerade läuft, etwa eine Übertragung.';

  @override
  String get lockTitle => 'Ferret ist gesperrt';

  @override
  String get lockBody => 'Gib deine Ferret-PIN ein.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Öffne Ferret in der Menüleiste, um zu entsperren.',
        'other': 'Öffne Ferret im Infobereich, um zu entsperren.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'Löschen';

  @override
  String get lockUnlock => 'Entsperren';

  @override
  String get lockUnlocking => 'Wird entsperrt …';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Falsche PIN. Noch $count Versuche, dann musst du warten.',
      one: 'Falsche PIN. Noch 1 Versuch, dann musst du warten.',
      zero: 'Falsche PIN.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Zu viele Versuche. Versuche es in $time erneut.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Zu viele Versuche. Versuche es in $seconds Sekunden erneut.',
      one: 'Zu viele Versuche. Versuche es in 1 Sekunde erneut.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Zu viele Versuche. Versuche es in $minutes Minuten erneut.',
      one: 'Zu viele Versuche. Versuche es in 1 Minute erneut.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Jetzt sperren';

  @override
  String get menuUnlock => 'Ferret entsperren';

  @override
  String get lockedNoticeTitle => 'Etwas Neues';

  @override
  String get lockedNoticeBody => 'Entsperre Ferret, um es zu sehen.';

  @override
  String get appLockSection => 'Datenschutz';

  @override
  String get appLockTitle => 'Ferret mit PIN sperren';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'Telefon',
        'iOS': 'Gerät',
        'other': 'Schreibtisch',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Nur das Senden der Zwischenablage des Telefons funktioniert weiter.',
        'iOS': ' Nur das Senden der Zwischenablage des Geräts funktioniert weiter.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'der Displaysperre deines Telefons',
        'iOS': 'deinem Code',
        'macOS': 'deinem Mac-Passwort',
        'windows': 'deiner Windows-Anmeldung',
        'other': 'deinem Computerpasswort',
      },
    );
    return 'Ferret fragt beim Start und bei jedem Sperren nach seiner eigenen PIN, damit niemand an deinem $_temp0 etwas lesen oder senden kann.$_temp1 Sie ist unabhängig von $_temp2.';
  }

  @override
  String get appLockChange => 'PIN ändern';

  @override
  String get appLockPinSaved => 'PIN gespeichert';

  @override
  String get appLockPinChanged => 'PIN geändert';

  @override
  String get appLockHidden => 'Sperren, wenn ausgeblendet';

  @override
  String get appLockHiddenTooltip =>
      'Wie lange Ferret ausgeblendet bleiben darf, bevor es sich sperrt';

  @override
  String get appLockNever => 'Nie';

  @override
  String get appLockRightAway => 'Sofort';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'PIN wählen';

  @override
  String get pinChooseBody => '4 bis 6 Ziffern, nur für Ferret.';

  @override
  String get pinAgainTitle => 'PIN noch einmal eingeben';

  @override
  String get pinMismatch =>
      'Die PINs stimmen nicht überein. Wähle noch einmal eine.';

  @override
  String get pinFormat => 'Verwende 4 bis 6 Ziffern.';

  @override
  String get pinCurrentTitle => 'Aktuelle PIN eingeben';

  @override
  String get pinNewTitle => 'Neue PIN wählen';

  @override
  String get pinOffTitle => 'PIN eingeben, um die Sperre auszuschalten';

  @override
  String get pinNext => 'Weiter';

  @override
  String get pinSave => 'Speichern';

  @override
  String get pinSaveFailed =>
      'Die PIN konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get lockForgot => 'PIN vergessen?';

  @override
  String get lockBroken =>
      'Die PIN von Ferret kann nicht gelesen werden. Wähle „PIN vergessen?“, um neu anzufangen.';

  @override
  String get lockStoreUnavailable =>
      'Ferret kann deine PIN gerade nicht lesen.';

  @override
  String get lockTryAgain => 'Erneut versuchen';

  @override
  String get lockStoreError =>
      'Die PIN konnte nicht geprüft werden. Versuche es erneut.';

  @override
  String get forgotStartOverFailed =>
      'Neu anfangen hat nicht geklappt. Versuche es erneut.';

  @override
  String get forgotTitle =>
      'Kopplung mit allen Geräten aufheben und neu anfangen';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'diesem Telefon',
        'iOS': 'diesem Gerät',
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Kein Telefon oder Tablet in der Nähe? Fang neu an. Ferret hebt die Kopplung mit allen Geräten auf und löscht SMS, Benachrichtigungen, den Zwischenablageverlauf, die Aktivität und das Ablagefach auf $_temp0. Name und Einstellungen bleiben erhalten. Kopple danach deine Geräte erneut.';
  }

  @override
  String get forgotAction => 'Neu anfangen';

  @override
  String get forgotStarting => 'Neuer Anfang …';

  @override
  String get forgotConfirmTitle => 'Kopplung mit allen Geräten aufheben?';

  @override
  String get forgotConfirmBody =>
      'Hebt die Kopplung mit allen Geräten auf und löscht SMS, Benachrichtigungen, den Zwischenablageverlauf, die Aktivität und das Ablagefach hier. Das lässt sich nicht rückgängig machen.';

  @override
  String get forgotPageTitle => 'PIN vergessen?';

  @override
  String get resetApproveBody =>
      'Bestätige auf deinem Telefon oder Tablet, dann wird die PIN hier entfernt. Deine Geräte und alles, was Ferret gespeichert hat, bleiben erhalten.';

  @override
  String get forgotNoApprover =>
      'Öffne Ferret auf einem gekoppelten Telefon oder Tablet und bestätige dort.';

  @override
  String resetApproveOn(String device) {
    return 'Auf $device bestätigen';
  }

  @override
  String resetWaiting(String device) {
    return 'Prüfe $device und tippe auf „Bestätigen“.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Läuft ab in $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device hat abgelehnt.';
  }

  @override
  String resetExpired(String device) {
    return '$device hat nicht rechtzeitig geantwortet.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device ist nicht verbunden.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Versuche es in $time erneut.';
  }

  @override
  String get resetChooseBody =>
      'Ferret ist entsperrt. Wähle eine neue PIN oder brich ab, dann bleibt die Sperre aus.';

  @override
  String get resetLockOff =>
      'Die Sperre ist aus, seit deine PIN zurückgesetzt wurde. Schalte sie in den Einstellungen wieder ein.';

  @override
  String resetAskTitle(String device) {
    return 'Ferret-PIN auf $device zurücksetzen?';
  }

  @override
  String get resetAskBody =>
      'Dort gibt jemand an, die Ferret-PIN vergessen zu haben. Bestätige nur, wenn du das bist.';

  @override
  String get resetApprove => 'Bestätigen';

  @override
  String get resetDecline => 'Ablehnen';

  @override
  String resetNoticeTitle(String device) {
    return '$device bittet darum, die Ferret-PIN zurückzusetzen';
  }

  @override
  String get resetNoticeBody => 'Öffne Ferret, um zu antworten.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret auf $device entsperrt';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'Gesicht oder Fingerabdruck',
      },
    );
    return 'Mit $_temp0 entsperren';
  }

  @override
  String get appLockBiometricsBody =>
      'Deine PIN funktioniert weiterhin immer. Nach dem Start fragt Ferret zuerst einmal nach der PIN.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'Gesicht oder Fingerabdruck',
      },
    );
    return '$_temp0 verwenden';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'dein Gesicht oder deinen Fingerabdruck',
      },
    );
    return 'Gib einmal deine PIN ein, dann kannst du $_temp0 wieder nutzen.';
  }

  @override
  String get biometricReason => 'Ferret entsperren';

  @override
  String resetAuthReason(String device) {
    return 'Entsperren von Ferret auf $device bestätigen';
  }

  @override
  String get resetPinTitle =>
      'Gib die Ferret-PIN dieses Geräts ein, um zu bestätigen';

  @override
  String get resetCannotTitle => 'Richte zuerst eine Sperre ein';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Tablet',
        'other': 'Telefon',
      },
    );
    return 'Zum Bestätigen braucht dieses $_temp0 eine Ferret-PIN oder eine eigene Displaysperre, damit nur du zustimmen kannst.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$device hat zu oft darum gebeten, die Ferret-PIN zurückzusetzen. Weitere Anfragen warten eine Weile.';
  }

  @override
  String get appLockHelloPin => 'Deine Windows-Hello-PIN funktioniert auch.';
}
