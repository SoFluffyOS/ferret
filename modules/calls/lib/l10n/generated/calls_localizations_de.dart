// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CallsLocalizationsDe extends CallsLocalizations {
  CallsLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Anrufe';

  @override
  String get back => 'Zurück';

  @override
  String get unknownCaller => 'Unbekannter Anrufer';

  @override
  String incomingOn(String device) {
    return 'Eingehender Anruf auf $device';
  }

  @override
  String callingOn(String device) {
    return 'Anruf von $device';
  }

  @override
  String onCallOn(String device) {
    return 'Im Gespräch auf $device';
  }

  @override
  String onHoldOn(String device) {
    return 'Gehalten auf $device';
  }

  @override
  String get answer => 'Annehmen';

  @override
  String get decline => 'Ablehnen';

  @override
  String get hangUp => 'Auflegen';

  @override
  String activityRinging(String caller, String device) {
    return '$caller ruft $device an';
  }

  @override
  String activityOnCall(String caller) {
    return 'Im Gespräch mit $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Anruf bei $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'Gehalten mit $caller';
  }

  @override
  String get silence => 'Stumm';

  @override
  String get silenced => 'Klingelton stummgeschaltet';

  @override
  String audioStays(String device) {
    return 'Der Ton bleibt vorerst auf $device. Sprich auf $device oder mit dem Headset.';
  }

  @override
  String get outcomeNoCall => 'Dieser Anruf ist schon beendet.';

  @override
  String outcomeDisabled(String device) {
    return 'Anrufe sind auf $device ausgeschaltet. Auf $device: Ferret → Mehr nutzen → Anrufe.';
  }

  @override
  String outcomePermission(String device) {
    return '$device hat das noch nicht erlaubt. Auf $device: Ferret → Einstellungen → Für deinen Computer, dann erlaube es unter „Anrufe“.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'Die Android-Version von $device kann das nicht.';
  }

  @override
  String get outcomeInvalidNumber =>
      'Das sieht nicht nach einer Telefonnummer aus.';

  @override
  String outcomeFailed(String device) {
    return '$device konnte das nicht ausführen. Versuche es direkt auf $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device hat nicht geantwortet. Prüfe, ob es verbunden ist.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Eingehender Anruf · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Anruf auf $device';
  }

  @override
  String get noticeMissedTitle => 'Verpasster Anruf';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Anrufen …';

  @override
  String dialerTitle(String device) {
    return 'Anruf von $device';
  }

  @override
  String get numberLabel => 'Telefonnummer';

  @override
  String get numberHint => 'Gib die Nummer ein, die du anrufen willst';

  @override
  String get call => 'Anrufen';

  @override
  String callStarted(String device) {
    return '$device ruft an. Der Ton bleibt vorerst auf $device.';
  }

  @override
  String get dialSection => 'Neuer Anruf';

  @override
  String get recentCalls => 'Letzte Anrufe';

  @override
  String get recentEmpty => 'Keine letzten Anrufe.';

  @override
  String get recentLoading => 'Letzte Anrufe werden geladen …';

  @override
  String logUnreachable(String device) {
    return '$device hat nicht geantwortet. Prüfe, ob es verbunden ist.';
  }

  @override
  String logPermission(String device) {
    return '$device erlaubt Ferret nicht, die letzten Anrufe zu lesen. Auf $device: Ferret → Einstellungen → Für deinen Computer, dann erlaube unter „Anrufe“ die Anrufliste.';
  }

  @override
  String logDisabled(String device) {
    return 'Anrufe sind auf $device ausgeschaltet. Auf $device: Ferret → Mehr nutzen → Anrufe.';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get typeIncoming => 'Eingehend';

  @override
  String get typeOutgoing => 'Ausgehend';

  @override
  String get typeMissed => 'Verpasst';

  @override
  String get typeRejected => 'Abgelehnt';

  @override
  String get privateNumber => 'Unterdrückte Nummer';

  @override
  String get explainer =>
      'Sieh, wer anruft, und nimm Anrufe an deinem Computer an.';

  @override
  String get explainerDetail =>
      'Android fragt nach Telefon, Anrufliste und Kontakten. Anrufe gehen nur an deine eigenen gekoppelten Geräte. Der Ton bleibt vorerst auf diesem Telefon.';

  @override
  String get turnOn => 'Einschalten';

  @override
  String get turnOff => 'Ausschalten';

  @override
  String get setUp => 'Einrichten';

  @override
  String get fix => 'Beheben';

  @override
  String get phoneHomePaused =>
      'Anrufe sind eingeschaltet, aber Ferret sieht die Anrufe dieses Telefons noch nicht.';

  @override
  String get permissionOff => 'Ferret sieht noch keine Anrufe';

  @override
  String get permissionStillOff =>
      'Immer noch aus. Android fragt nicht noch einmal, also erlaube es in den Einstellungen der App.';

  @override
  String get permissionHowTo =>
      'Erlaube „Telefon“, damit Ferret deinem Computer melden kann, wenn ein Anruf eingeht.';

  @override
  String get permissionHowToSettings =>
      'Öffne in den Einstellungen der App „Berechtigungen“, dann „Telefon“, dann „Erlauben“. Mache dasselbe für „Anrufliste“ und „Kontakte“.';

  @override
  String get allow => 'Zugriff erlauben';

  @override
  String get allowRest => 'Den Rest erlauben';

  @override
  String get openSettings => 'App-Einstellungen öffnen';

  @override
  String get openSettingsFailed =>
      'Die Einstellungen konnten nicht geöffnet werden. Öffne die Android-Einstellungen, dann „Apps“, „Ferret“ und „Berechtigungen“.';

  @override
  String get ready => 'Deine Computer sehen die Anrufe dieses Telefons';

  @override
  String get capNumbers => 'Wer anruft, und letzte Anrufe';

  @override
  String get capContacts => 'Namen und Fotos';

  @override
  String get capAnswer => 'Annehmen, ablehnen und auflegen';

  @override
  String get capDial => 'Anrufe vom Computer aus starten';

  @override
  String get audioOnPhone => 'Der Anrufton bleibt vorerst auf diesem Telefon.';

  @override
  String get showIncoming => 'Eingehende Anrufe anzeigen';

  @override
  String get showIncomingDetail =>
      'Eine Benachrichtigung mit „Annehmen“ und „Ablehnen“, wenn dein Telefon klingelt.';

  @override
  String get settingsAudio =>
      'Der Anrufton bleibt vorerst auf dem Telefon. Ferret nimmt den Anruf an, gesprochen wird am Telefon oder mit dem Headset.';

  @override
  String healthNoAnswer(String device) {
    return '$device hat nicht geantwortet';
  }

  @override
  String healthOff(String device) {
    return 'Aus auf $device';
  }

  @override
  String get healthNeedsPermission =>
      'Android hat Ferrets Zugriff ausgeschaltet';

  @override
  String healthLimited(String device) {
    return 'Zeigt Anrufe. Nimm sie auf $device an';
  }

  @override
  String get healthOk => 'Annehmen und ablehnen';

  @override
  String get healthChecking => 'Wird geprüft …';

  @override
  String healthOffHelp(String device) {
    return 'Auf $device: Ferret → Mehr nutzen → Anrufe.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Öffne auf $device Ferret und tippe auf „Beheben“.';
  }

  @override
  String get healthLocalOffHelp =>
      'Auf diesem Telefon: Einstellungen → Für deinen Computer → Anrufe.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'Öffne auf $device Ferret. Der nächste Anruf erscheint dort.';
  }

  @override
  String get settingsNeedsAccess => 'Zugriff nötig';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Zugriff nötig auf $device';
  }

  @override
  String get healthLocalOff => 'Aus auf diesem Telefon';

  @override
  String get healthLocalNeedsPermission =>
      'Android hat Ferrets Zugriff ausgeschaltet';

  @override
  String healthLocalPushFailed(String device) {
    return 'Der letzte Anruf ist nicht bei $device angekommen';
  }

  @override
  String healthLocalOk(String device) {
    return '$device sieht die Anrufe dieses Telefons';
  }

  @override
  String get callBack => 'Zurückrufen';
}
