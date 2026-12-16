// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class MediaLocalizationsIt extends MediaLocalizations {
  MediaLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Multimedia';

  @override
  String nowPlayingOn(String device) {
    return 'In riproduzione su $device';
  }

  @override
  String pausedOn(String device) {
    return 'In pausa su $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app su $device';
  }

  @override
  String get settingsPauseOnCall => 'Pausa durante le chiamate';

  @override
  String get settingsPauseOnCallBody =>
      'Mette in pausa ciò che si riproduce su questo dispositivo mentre una chiamata squilla o è in corso, e lo riprende dopo.';

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get next => 'Successivo';

  @override
  String get previous => 'Precedente';

  @override
  String get continueHere => 'Continua qui';

  @override
  String get continueOpening => 'Apertura…';

  @override
  String get continueFromStart => 'Si apre dall’inizio';

  @override
  String continueNoLink(String app) {
    return 'Non si può aprire qui. $app non ha condiviso un link.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Nessuna app qui ha potuto aprirlo. Continua a riprodursi su $device.';
  }

  @override
  String playerGone(String device) {
    return 'Quel lettore è stato chiuso su $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device non ha risposto. Su $device: apri Ferret, poi riprova.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device ha smesso di condividere i suoi contenuti multimediali. Su $device: Impostazioni → Continuità e multimedia → Condividi i miei contenuti multimediali.';
  }

  @override
  String get commandUnsupported => 'Questo lettore non può farlo.';

  @override
  String commandFailed(String device) {
    return 'Il lettore su $device non ha risposto. Riprova.';
  }

  @override
  String get tryAgain => 'Riprova';

  @override
  String get settingsShare => 'Condividi i miei contenuti multimediali';

  @override
  String get settingsShareBody =>
      'Gli altri tuoi dispositivi vedono ciò che si riproduce qui e possono controllarlo.';

  @override
  String get settingsShowRemote => 'Mostra i contenuti degli altri dispositivi';

  @override
  String get settingsShowRemoteBody =>
      'Ciò che si riproduce sugli altri tuoi dispositivi, con i controlli e Continua qui.';

  @override
  String get summaryShowsAndShares => 'Mostra e condivide ciò che si riproduce';

  @override
  String get summaryShows => 'Mostra ciò che riproducono i tuoi dispositivi';

  @override
  String get summaryShares => 'Condivide ciò che si riproduce qui';

  @override
  String get summaryOff => 'Disattivato';

  @override
  String healthUnsupported(String name) {
    return 'Serve un aggiornamento di Ferret su $name';
  }

  @override
  String get healthShowsTheirs => 'Condivide ciò che si riproduce.';

  @override
  String get healthNothingPlaying => 'Nessuna riproduzione al momento';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'questo Mac',
        'android': 'questo telefono',
        'ios': 'questo iPhone',
        'windows': 'questo PC',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return '$name vede ciò che si riproduce su $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'questo Mac',
        'android': 'questo telefono',
        'ios': 'questo iPhone',
        'windows': 'questo PC',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Condivide ciò che si riproduce. $name vede ciò che si riproduce su $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'questo Mac',
        'android': 'questo telefono',
        'ios': 'questo iPhone',
        'windows': 'questo PC',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Ferret non vede ciò che si riproduce su $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'questo Mac',
        'android': 'questo telefono',
        'ios': 'questo iPhone',
        'windows': 'questo PC',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Disattivato su $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'questo Mac',
        'android': 'questo telefono',
        'ios': 'questo iPhone',
        'windows': 'questo PC',
        'tablet': 'questo tablet',
        'other': 'questo computer',
      },
    );
    return 'Non condiviso da $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Impostazioni → Continuità e multimedia → Mostra i contenuti degli altri dispositivi';

  @override
  String get healthShareHelp =>
      'Impostazioni → Continuità e multimedia → Condividi i miei contenuti multimediali';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'questo tablet',
        'other': 'questo telefono',
      },
    );
    return 'Ferret ha bisogno dell’accesso alle notifiche per vedere ciò che si riproduce su $_temp0. Qui legge solo i controlli multimediali.';
  }

  @override
  String get accessMacos =>
      'macOS chiede una volta di consentire a Ferret di controllare Musica e Spotify.';

  @override
  String get accessDenied =>
      'Ferret non può ancora controllare Musica o Spotify. Consentilo in Impostazioni di Sistema, Privacy e sicurezza, Automazione.';

  @override
  String get accessAllow => 'Consenti l’accesso';

  @override
  String get accessOpenSettings => 'Apri impostazioni';

  @override
  String get accessCheckAgain => 'Controlla di nuovo';

  @override
  String get limitMacos =>
      'Su un Mac, Ferret vede Musica e Spotify. macOS non permette alle app di vedere altri lettori.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'L’iPad',
        'other': 'L’iPhone',
      },
    );
    return '$_temp0 non permette alle app di vedere ciò che riproducono le altre app. Puoi comunque vedere e controllare i contenuti multimediali sugli altri tuoi dispositivi.';
  }

  @override
  String get limitWindows =>
      'Ferret vede i lettori che compaiono nei controlli multimediali di Windows. Il volume resta su questo PC.';

  @override
  String get limitLinux =>
      'Ferret vede i lettori che supportano MPRIS, come la maggior parte dei lettori Linux.';

  @override
  String get back => 'Indietro';

  @override
  String get nowPlayingShort => 'In riproduzione';

  @override
  String controlMediaOn(String device) {
    return 'Controlla ciò che si riproduce su $device';
  }
}
