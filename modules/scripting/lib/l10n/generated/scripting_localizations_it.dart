// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class ScriptingLocalizationsIt extends ScriptingLocalizations {
  ScriptingLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get title => 'Script';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Notifica da uno script su $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Permetti agli script su $device di mostrare notifiche qui';
  }

  @override
  String get permissionDetail =>
      'Per ferret-cli notify. Disattivato finché non lo attivi.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'questo Mac',
        'windows': 'questo PC',
        'other': 'questo computer',
      },
    );
    return 'Gli script su $_temp0 possono seguire ciò che fa Ferret con ferret-cli watch e reagire con gli hook: un eseguibile con il nome di un evento, come device.connected, nella cartella qui sotto.';
  }

  @override
  String get hooksFolder => 'Cartella degli hook';

  @override
  String get hooksNone => 'Ancora nessun hook.';

  @override
  String hooksActive(String events) {
    return 'Hook in esecuzione: $events';
  }

  @override
  String get hooksPrivacy =>
      'Gli hook non ricevono mai il testo copiato né quello delle notifiche, e non ricevono nomi mentre le anteprime di quel dispositivo sono disattivate.';

  @override
  String get copyPath => 'Copia percorso';

  @override
  String get checkAgain => 'Controlla di nuovo';

  @override
  String failureTitle(String source) {
    return '$source non è riuscito a farlo';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret non ha raggiunto $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device non è connesso al momento.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Nessun dispositivo accoppiato si chiama $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Più dispositivi corrispondono a $device. Usa una parte più lunga del nome.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device non accetta ancora notifiche dagli script qui.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device non ha nessuna azione con quel nome.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'Su $device non si sta riproducendo nulla.';
  }

  @override
  String failureLockOff(String device) {
    return '$device non permette a questo telefono di bloccarlo.';
  }

  @override
  String get failurePaused => 'Ferret è in pausa.';

  @override
  String failureBusy(String device) {
    return '$device è occupato. Riprova tra un attimo.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device non può farlo.';
  }

  @override
  String get failureOther =>
      'Non ha funzionato. Controlla le impostazioni dell’azione.';
}
