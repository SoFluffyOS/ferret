// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class NotificationsLocalizationsIt extends NotificationsLocalizations {
  NotificationsLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Notifiche';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'di questo tablet',
        'other': 'di questo telefono',
      },
    );
    return 'Mostra sul computer le notifiche $_temp0. Arrivano tutte le app, e puoi silenziare quelle che non vuoi.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'di questo tablet',
        'other': 'di questo telefono',
      },
    );
    return 'Vedi sul computer le notifiche $_temp0.';
  }

  @override
  String get explainerDetail =>
      'Solo le nuove notifiche. Vanno direttamente al computer, mai da internet.';

  @override
  String get turnOn => 'Attiva';

  @override
  String get turnOff => 'Disattiva';

  @override
  String get accessOn => 'L’accesso alle notifiche è attivo';

  @override
  String get accessOff => 'L’accesso alle notifiche è disattivato';

  @override
  String get accessStillOff =>
      'Ancora disattivato. Attiva Ferret nella schermata Accesso alle notifiche, poi torna qui.';

  @override
  String get accessHowTo =>
      'Nella schermata successiva, attiva Ferret, poi torna qui.';

  @override
  String get openAccessSettings => 'Apri Accesso alle notifiche';

  @override
  String get openAccessShort => 'Apri impostazioni';

  @override
  String get openSettingsFailed =>
      'Impossibile aprire le Impostazioni. Apri tu Impostazioni → Notifiche → Accesso alle notifiche.';

  @override
  String get restrictedTitle => 'Android ha bloccato questa impostazione';

  @override
  String get restrictedBody =>
      'Android la blocca per le app installate fuori da uno store. Consentila una volta:';

  @override
  String get restrictedStepOne => 'Apri Info app.';

  @override
  String get restrictedStepTwo =>
      'Tocca ⋮ nell’angolo in alto, poi Consenti impostazioni con restrizioni.';

  @override
  String get restrictedStepThree =>
      'Torna qui e apri di nuovo l’accesso alle notifiche.';

  @override
  String get openAppInfo => 'Apri Info app';

  @override
  String get skipWhileUsing => 'Pausa mentre uso il telefono';

  @override
  String get skipWhileUsingDetail =>
      'Quando lo schermo è acceso e sbloccato, le vedi già lì.';

  @override
  String get chooseApps => 'Scegli le app';

  @override
  String get appsAll => 'Tutte le app';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutte le app tranne $count',
      one: 'Tutte le app tranne 1',
      zero: 'Tutte le app',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count app',
      one: '1 app',
      zero: 'Nessuna app scelta',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Tutte le app';

  @override
  String get filterAllDetail =>
      'Le notifiche di ogni app arrivano al computer.';

  @override
  String get filterAllExcept => 'Tutte le app tranne…';

  @override
  String get filterAllExceptDetail => 'Silenzia qualche app troppo rumorosa.';

  @override
  String get filterOnly => 'Solo queste app…';

  @override
  String get filterOnlyDetail => 'Scegli le poche app che vuoi.';

  @override
  String get filterBuiltIn =>
      'Le notifiche di Ferret, i controlli musicali e quelle silenziose o in corso restano sempre sul telefono.';

  @override
  String get appPickerMuteHint => 'Disattiva le app che non vuoi sul computer.';

  @override
  String get appPickerOnlyHint => 'Attiva le app che vuoi sul computer.';

  @override
  String get appPickerApps => 'App, le più recenti per prime';

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String get selectNone => 'Deseleziona tutto';

  @override
  String get appPickerTitle => 'Scegli le app';

  @override
  String get appPickerSearch => 'Cerca app';

  @override
  String get appPickerLoading => 'Recupero delle app…';

  @override
  String get appPickerEmpty => 'Nessuna app corrisponde.';

  @override
  String appPickerFailed(String device) {
    return 'Impossibile recuperare le app da $device. Controlla che sia connesso.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Impossibile salvare la modifica su $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Riprova';

  @override
  String get back => 'Indietro';

  @override
  String get noPhone =>
      'Collega il tuo telefono Android per vedere qui le sue notifiche.';

  @override
  String phoneMirroring(String apps) {
    return 'Attivo · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Disattivato su $device';
  }

  @override
  String get phoneAccessOff => 'Android ha disattivato l’accesso di Ferret';

  @override
  String get phoneChecking => 'Controllo in corso…';

  @override
  String phoneUnreachable(String device) {
    return '$device non ha risposto';
  }

  @override
  String get homeEmpty =>
      'Ancora nessuna notifica. Le nuove dal telefono compaiono qui.';

  @override
  String homeEmptyFrom(String device) {
    return 'Ancora nessuna notifica. Le nuove da $device compaiono qui.';
  }

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String get reply => 'Rispondi';

  @override
  String get dismiss => 'Ignora';

  @override
  String get offline => 'offline';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifiche durante la tua assenza',
      one: '1 notifica durante la tua assenza',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifiche durante la tua assenza',
      one: '1 notifica durante la tua assenza',
    );
    return '$_temp0, da $apps';
  }

  @override
  String get replyFailedTitle => 'Risposta non inviata';

  @override
  String replyFailedBody(String device) {
    return '$device è offline o la notifica non c’è più. Rispondi su $device.';
  }

  @override
  String get setUp => 'Configura';

  @override
  String get fix => 'Ripara';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'L’accesso alle notifiche è disattivato su $_temp0, quindi il computer non riceve notifiche.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Attiva Notifiche su $device per vedere qui le sue notifiche.';
  }

  @override
  String homeOffline(String device) {
    return '$device è offline. Le notifiche compaiono qui quando torna.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android ha disattivato l’accesso di Ferret su $device. Su $device: apri Ferret e tocca Ripara.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device non ha risposto. Su $device: apri Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Attiva Notifiche su $device';
  }

  @override
  String howBody(String device) {
    return 'Su $device: Ferret → Fai di più → Notifiche. Ferret chiede l’accesso alle notifiche, poi qui compaiono le notifiche di ogni app.';
  }

  @override
  String get how => 'Come?';

  @override
  String get ok => 'Ho capito';

  @override
  String get settingsNeedsAccess => 'Serve l’accesso';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Serve l’accesso su $device';
  }

  @override
  String get settingsPerPhone =>
      'Arrivano tutte le app finché non cambi qualcosa. Per silenziare delle app o smettere di mostrare un telefono qui, aprilo dalla Home.';

  @override
  String get permissionShow => 'Mostra qui le sue notifiche';

  @override
  String get permissionHold => 'Trattienile mentre lo usi';

  @override
  String get actionChooseApps => 'Scegli le app delle notifiche';

  @override
  String get actionChooseAppsShort => 'Scegli le app';

  @override
  String get healthHiddenHere => 'Disattivato qui';

  @override
  String get healthHiddenHelp =>
      'Attiva «Mostra qui le sue notifiche» qui sotto.';

  @override
  String healthAccessHelp(String device) {
    return 'Su $device: apri Ferret e tocca Ripara.';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Disattivato su $_temp0';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Su $_temp0: Impostazioni → Verso il computer → Notifiche.';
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
      other: '$count notifiche da $device',
      one: '1 notifica da $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Nuova notifica da $device';
  }

  @override
  String get hideCodes => 'Nascondi i codici monouso';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'I codici di accesso, della banca e delle consegne restano su $_temp0. I computer mostrano l’app e «Codice nascosto».';
  }

  @override
  String get codeHidden => 'Codice nascosto. Aprilo sul telefono.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Altre da $apps e da altre $others app.',
      one: 'Altre da $apps e da 1 altra app.',
      zero: 'Altre da $apps.',
    );
    return '$_temp0 Tenute in silenzio in Ferret.';
  }

  @override
  String get replyHint => 'La tua risposta';

  @override
  String get replySent => 'Inviata';
}
