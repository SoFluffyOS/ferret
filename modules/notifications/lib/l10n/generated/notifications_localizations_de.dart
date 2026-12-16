// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class NotificationsLocalizationsDe extends NotificationsLocalizations {
  NotificationsLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Benachrichtigungen';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Zeigt die Benachrichtigungen $_temp0 auf deinem Computer. Jede App kommt durch, und du kannst die stummschalten, die du nicht willst.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablets',
        'other': 'dieses Telefons',
      },
    );
    return 'Sieh die Benachrichtigungen $_temp0 auf deinem Computer.';
  }

  @override
  String get explainerDetail =>
      'Nur neue Benachrichtigungen. Sie gehen direkt an deinen Computer, nie über das Internet.';

  @override
  String get turnOn => 'Einschalten';

  @override
  String get turnOff => 'Ausschalten';

  @override
  String get accessOn => 'Benachrichtigungszugriff ist an';

  @override
  String get accessOff => 'Benachrichtigungszugriff ist aus';

  @override
  String get accessStillOff =>
      'Immer noch aus. Schalte Ferret auf dem Bildschirm „Benachrichtigungszugriff“ ein und komm dann zurück.';

  @override
  String get accessHowTo =>
      'Schalte auf dem nächsten Bildschirm Ferret ein und komm dann hierher zurück.';

  @override
  String get openAccessSettings => 'Benachrichtigungszugriff öffnen';

  @override
  String get openAccessShort => 'Einstellungen öffnen';

  @override
  String get openSettingsFailed =>
      'Die Einstellungen konnten nicht geöffnet werden. Öffne selbst Einstellungen → Benachrichtigungen → Benachrichtigungszugriff.';

  @override
  String get restrictedTitle => 'Android hat diese Einstellung blockiert';

  @override
  String get restrictedBody =>
      'Android blockiert sie für Apps, die nicht aus einem App-Store installiert wurden. Erlaube sie einmalig:';

  @override
  String get restrictedStepOne => 'Öffne die App-Info.';

  @override
  String get restrictedStepTwo =>
      'Tippe oben in der Ecke auf ⋮ und dann auf „Eingeschränkte Einstellungen zulassen“.';

  @override
  String get restrictedStepThree =>
      'Komm zurück und öffne den Benachrichtigungszugriff erneut.';

  @override
  String get openAppInfo => 'App-Info öffnen';

  @override
  String get skipWhileUsing => 'Pausieren, während ich das Telefon benutze';

  @override
  String get skipWhileUsingDetail =>
      'Wenn der Bildschirm an und entsperrt ist, siehst du sie dort ohnehin.';

  @override
  String get chooseApps => 'Apps auswählen';

  @override
  String get appsAll => 'Alle Apps';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle Apps außer $count',
      one: 'Alle Apps außer 1',
      zero: 'Alle Apps',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Apps',
      one: '1 App',
      zero: 'Keine App ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Alle Apps';

  @override
  String get filterAllDetail =>
      'Die Benachrichtigungen jeder App kommen auf deinen Computer.';

  @override
  String get filterAllExcept => 'Alle Apps außer …';

  @override
  String get filterAllExceptDetail => 'Schalte ein paar nervige Apps stumm.';

  @override
  String get filterOnly => 'Nur diese Apps …';

  @override
  String get filterOnlyDetail => 'Wähle die wenigen Apps aus, die du willst.';

  @override
  String get filterBuiltIn =>
      'Ferrets eigene Benachrichtigungen, Musiksteuerung sowie lautlose oder laufende Benachrichtigungen bleiben immer auf dem Telefon.';

  @override
  String get appPickerMuteHint =>
      'Schalte die Apps aus, die du nicht auf deinem Computer willst.';

  @override
  String get appPickerOnlyHint =>
      'Schalte die Apps ein, die du auf deinem Computer willst.';

  @override
  String get appPickerApps => 'Apps, zuletzt genutzte zuerst';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get selectNone => 'Keine auswählen';

  @override
  String get appPickerTitle => 'Apps auswählen';

  @override
  String get appPickerSearch => 'Apps suchen';

  @override
  String get appPickerLoading => 'Apps werden abgerufen …';

  @override
  String get appPickerEmpty => 'Keine passenden Apps.';

  @override
  String appPickerFailed(String device) {
    return 'Die Apps von $device konnten nicht abgerufen werden. Prüfe, ob es verbunden ist.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Diese Änderung konnte auf $device nicht gespeichert werden.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'dieses Tablet',
        'other': 'dieses Telefon',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get back => 'Zurück';

  @override
  String get noPhone =>
      'Verbinde dein Android-Telefon, um seine Benachrichtigungen hier zu sehen.';

  @override
  String phoneMirroring(String apps) {
    return 'An · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Aus auf $device';
  }

  @override
  String get phoneAccessOff => 'Android hat Ferrets Zugriff ausgeschaltet';

  @override
  String get phoneChecking => 'Wird geprüft …';

  @override
  String phoneUnreachable(String device) {
    return '$device hat nicht geantwortet';
  }

  @override
  String get homeEmpty =>
      'Noch keine Benachrichtigungen. Neue von deinem Telefon erscheinen hier.';

  @override
  String homeEmptyFrom(String device) {
    return 'Noch keine Benachrichtigungen. Neue von $device erscheinen hier.';
  }

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get reply => 'Antworten';

  @override
  String get dismiss => 'Ausblenden';

  @override
  String get offline => 'offline';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benachrichtigungen in deiner Abwesenheit',
      one: '1 Benachrichtigung in deiner Abwesenheit',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benachrichtigungen in deiner Abwesenheit',
      one: '1 Benachrichtigung in deiner Abwesenheit',
    );
    return '$_temp0, von $apps';
  }

  @override
  String get replyFailedTitle => 'Antwort nicht gesendet';

  @override
  String replyFailedBody(String device) {
    return '$device ist offline oder die Benachrichtigung ist weg. Antworte auf $device.';
  }

  @override
  String get setUp => 'Einrichten';

  @override
  String get fix => 'Beheben';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Der Benachrichtigungszugriff ist auf $_temp0 aus, deshalb bekommt dein Computer keine Benachrichtigungen.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Schalte Benachrichtigungen auf $device ein, um seine Benachrichtigungen hier zu sehen.';
  }

  @override
  String homeOffline(String device) {
    return '$device ist offline. Benachrichtigungen erscheinen hier, sobald es wieder da ist.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android hat Ferrets Zugriff auf $device ausgeschaltet. Öffne auf $device Ferret und tippe auf „Beheben“.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device hat nicht geantwortet. Öffne auf $device Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Benachrichtigungen auf $device einschalten';
  }

  @override
  String howBody(String device) {
    return 'Auf $device: Ferret → Mehr nutzen → Benachrichtigungen. Ferret fragt nach dem Benachrichtigungszugriff, danach erscheinen die Benachrichtigungen jeder App hier.';
  }

  @override
  String get how => 'Wie?';

  @override
  String get ok => 'Verstanden';

  @override
  String get settingsNeedsAccess => 'Zugriff nötig';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Zugriff nötig auf $device';
  }

  @override
  String get settingsPerPhone =>
      'Jede App kommt durch, solange du es nicht änderst. Um Apps stummzuschalten oder ein Telefon hier nicht mehr anzuzeigen, öffne das Telefon auf der Startseite.';

  @override
  String get permissionShow => 'Seine Benachrichtigungen hier anzeigen';

  @override
  String get permissionHold => 'Zurückhalten, solange es benutzt wird';

  @override
  String get actionChooseApps => 'Apps für Benachrichtigungen auswählen';

  @override
  String get actionChooseAppsShort => 'Apps auswählen';

  @override
  String get healthHiddenHere => 'Hier ausgeschaltet';

  @override
  String get healthHiddenHelp =>
      'Schalte unten „Seine Benachrichtigungen hier anzeigen“ ein.';

  @override
  String healthAccessHelp(String device) {
    return 'Öffne auf $device Ferret und tippe auf „Beheben“.';
  }

  @override
  String healthOffThisPhone(String here) {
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
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Auf $_temp0: Einstellungen → Für deinen Computer → Benachrichtigungen.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benachrichtigungen von $device',
      one: '1 Benachrichtigung von $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Neue Benachrichtigung von $device';
  }

  @override
  String get hideCodes => 'Einmalcodes ausblenden';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'diesem Tablet',
        'other': 'diesem Telefon',
      },
    );
    return 'Codes für Anmeldung, Bank und Lieferung bleiben auf $_temp0. Computer zeigen die App und „Code ausgeblendet“.';
  }

  @override
  String get codeHidden => 'Code ausgeblendet. Öffne ihn auf dem Telefon.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Mehr von $apps und $others weiteren Apps.',
      one: 'Mehr von $apps und 1 weiterer App.',
      zero: 'Mehr von $apps.',
    );
    return '$_temp0 In Ferret stumm gehalten.';
  }

  @override
  String get replyHint => 'Deine Antwort';

  @override
  String get replySent => 'Gesendet';
}
