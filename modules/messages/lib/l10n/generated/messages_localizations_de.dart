// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class MessagesLocalizationsDe extends MessagesLocalizations {
  MessagesLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Nachrichten';

  @override
  String cardTitle(String phone) {
    return 'Nachrichten · $phone';
  }

  @override
  String get back => 'Zurück';

  @override
  String get explainer => 'Lies und beantworte deine SMS an deinem Computer.';

  @override
  String get explainerDetail =>
      'Ferret liest die SMS auf diesem Telefon und zeigt sie nur auf deinen eigenen Computern. Nichts verlässt dein Netzwerk. Mit Kontakten bekommen Unterhaltungen Namen und Fotos.';

  @override
  String get rcsNote =>
      'Chats in Google Messages (RCS, die mit den Tipp-Punkten) können andere Apps nicht lesen. Sie erreichen deinen Computer aber als Benachrichtigungen, und du kannst dort antworten.';

  @override
  String get turnOn => 'Einschalten';

  @override
  String get turnOff => 'Ausschalten';

  @override
  String get noTelephony =>
      'Dieses Gerät kann keine SMS senden oder empfangen, also gibt es nichts zu teilen.';

  @override
  String get accessOff => 'Der SMS-Zugriff ist aus';

  @override
  String get accessStillOff =>
      'Immer noch aus. Erlaube SMS, damit Ferret deine SMS lesen kann.';

  @override
  String get accessHowTo =>
      'Ferret braucht „SMS“, um SMS zu lesen und zu senden, und „Kontakte“, um Namen anzuzeigen.';

  @override
  String get allowAccess => 'Zugriff erlauben';

  @override
  String get accessBlocked =>
      'Android fragt nicht noch einmal. Öffne die Einstellungen von Ferret, tippe auf „Berechtigungen“ und erlaube dann „SMS“ und „Kontakte“.';

  @override
  String get openAppSettings => 'Einstellungen öffnen';

  @override
  String get openSettingsFailed =>
      'Die Einstellungen konnten nicht geöffnet werden. Öffne selbst die Android-Einstellungen → Apps → Ferret → Berechtigungen.';

  @override
  String get accessOn =>
      'Deine Computer können deine SMS lesen und beantworten';

  @override
  String get contactsOff =>
      'Kontakte sind aus, deshalb zeigen Unterhaltungen Nummern statt Namen.';

  @override
  String get sendOff =>
      'Das Senden ist aus, deshalb werden Antworten von deinem Computer nicht verschickt.';

  @override
  String get offerDescription => 'Lies und beantworte SMS an deinem Computer.';

  @override
  String get phoneCardNeedsAccess =>
      'Nachrichten sind eingeschaltet, aber Ferret kann die SMS dieses Telefons noch nicht lesen.';

  @override
  String get fix => 'Beheben';

  @override
  String get setUp => 'Einrichten';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungelesene SMS',
      one: '1 ungelesene SMS',
      zero: 'Keine ungelesenen SMS',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Öffnen';

  @override
  String get conversationsEmpty => 'Noch keine Unterhaltungen.';

  @override
  String statusOffline(String name) {
    return '$name ist offline. Du kannst gespeicherte SMS lesen und antworten, sobald es wieder da ist.';
  }

  @override
  String statusChecking(String name) {
    return 'Verbindung mit $name wird hergestellt …';
  }

  @override
  String statusOff(String name) {
    return 'Nachrichten sind auf $name ausgeschaltet. Auf $name: Ferret → Mehr nutzen → Nachrichten.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret auf $name kann noch keine SMS lesen. Öffne auf $name Ferret und erlaube „SMS“.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name hat nicht geantwortet. Öffne auf $name Ferret und versuche es dann erneut.';
  }

  @override
  String get healthOk => 'SMS und Antworten';

  @override
  String healthOff(String name) {
    return 'Aus auf $name';
  }

  @override
  String get healthNoAccess => 'Android hat Ferrets Zugriff ausgeschaltet';

  @override
  String get healthChecking => 'Wird geprüft …';

  @override
  String healthOffHelp(String name) {
    return 'Auf $name: Ferret → Mehr nutzen → Nachrichten.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'Öffne auf $name Ferret und erlaube „SMS“.';
  }

  @override
  String get healthOffThisPhone => 'Aus auf diesem Telefon';

  @override
  String get healthOffThisPhoneHelp =>
      'Auf diesem Telefon: Einstellungen → Für deinen Computer → Nachrichten.';

  @override
  String get settingsNeedsAccess => 'Zugriff nötig';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Zugriff nötig auf $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name hat nicht geantwortet';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get syncing => 'Letzte Unterhaltungen werden synchronisiert …';

  @override
  String get loadingOlder => 'Ältere SMS werden geladen …';

  @override
  String loadFailed(String name) {
    return 'SMS von $name konnten nicht geladen werden.';
  }

  @override
  String get pickConversation => 'Wähle eine Unterhaltung aus';

  @override
  String get composerHint => 'SMS';

  @override
  String get send => 'Senden';

  @override
  String composerOffline(String name) {
    return 'Antworte, sobald $name wieder da ist.';
  }

  @override
  String composerGroup(String name) {
    return 'Gruppen-SMS brauchen MMS, das nur die Nachrichten-App von $name senden kann. Antworte auf $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'Das Senden ist auf $name ausgeschaltet. Öffne auf $name Ferret und erlaube „SMS“, um von hier aus zu antworten.';
  }

  @override
  String get sending => 'Wird gesendet …';

  @override
  String notSentBecause(String reason) {
    return 'Nicht gesendet. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name ist nicht verbunden.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret darf auf $name keine SMS senden. Öffne auf $name Ferret und erlaube „SMS“.';
  }

  @override
  String get outcomeNoRecipient =>
      'In dieser Unterhaltung gibt es niemanden, an den gesendet werden kann.';

  @override
  String outcomeGroup(String name) {
    return 'Gruppen-SMS können nur von $name aus gesendet werden.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name hat keinen Empfang.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name hat nicht rechtzeitig bestätigt. Prüfe die Unterhaltung auf $name, bevor du erneut sendest.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name konnte sie nicht senden. Sende erneut oder sende sie von $name aus.';
  }

  @override
  String get retrySend => 'Erneut senden';

  @override
  String get discard => 'Verwerfen';

  @override
  String get kindFailed => 'Nicht zugestellt';

  @override
  String get kindQueued => 'Wartet auf das Senden';

  @override
  String get kindOutbox => 'Wird gesendet …';

  @override
  String get photo => 'Foto';

  @override
  String get video => 'Video';

  @override
  String get audio => 'Audio';

  @override
  String get contactCard => 'Kontakt';

  @override
  String get attachment => 'Anhang';

  @override
  String attachmentFrom(String name) {
    return '$name: Anhang';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get you => 'Du';

  @override
  String imageFailed(String name) {
    return 'Das Bild von $name konnte nicht geladen werden.';
  }

  @override
  String get rcsComputerNote =>
      'RCS-Chats erscheinen hier nicht. Sie kommen mit den Benachrichtigungen deines Telefons an, wo du sie beantworten kannst.';

  @override
  String get replyAction => 'Antworten';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Neue SMS auf $device';
  }

  @override
  String get markReadAction => 'Als gelesen markieren';

  @override
  String get replyFailedTitle => 'Antwort nicht gesendet';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Neue SMS als Benachrichtigung anzeigen';

  @override
  String get notifyDetail =>
      'Mit „Antworten“, außer die Unterhaltung ist hier schon geöffnet.';

  @override
  String get forgetHistory => 'Gespeicherte SMS vergessen';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Ferret behält die letzten SMS auf $_temp0, damit sie auch angezeigt werden, wenn das Telefon offline ist.';
  }

  @override
  String get forgetConfirmTitle => 'Gespeicherte SMS vergessen?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Dadurch werden die auf $_temp0 gespeicherten SMS gelöscht. Dein Telefon behält alle.';
  }

  @override
  String get forgetConfirm => 'Vergessen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get searchHint => 'Namen, Nummern und SMS durchsuchen';

  @override
  String get searchNoMatch => 'Keine passenden Unterhaltungen.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Unterhaltungen auf diesem Computer durchsucht.',
      one: '1 Unterhaltung auf diesem Computer durchsucht.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Weiter zurückschauen';

  @override
  String get copyCode => 'Code kopieren';

  @override
  String get codeCopied => 'Kopiert';
}
