// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class UpdatesLocalizationsDe extends UpdatesLocalizations {
  UpdatesLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Updates';

  @override
  String get checkSwitch => 'Nach Updates suchen';

  @override
  String get checkSwitchBody =>
      'Einmal am Tag fragt Ferret GitHub nach der neuesten Version. Dabei wird nichts über dich oder deine Geräte gesendet.';

  @override
  String get betaSwitch => 'Beta-Versionen einbeziehen';

  @override
  String get betaSwitchBody =>
      'Probiere aus, was als Nächstes kommt, noch vor allen anderen. Betas können Ecken und Kanten haben.';

  @override
  String get checkNow => 'Jetzt suchen';

  @override
  String get checkNowTooltip =>
      'GitHub jetzt nach der neuesten Version von Ferret fragen';

  @override
  String get checking => 'Suche läuft …';

  @override
  String upToDate(String version) {
    return 'Ferret $version ist die neueste Version.';
  }

  @override
  String get checkFailed =>
      'GitHub war nicht erreichbar. Versuche es später erneut. In einem Firmennetzwerk kann ein Proxy oder eine Firewall es blockieren.';

  @override
  String statusOff(String version) {
    return 'Ferret sucht nicht nach Updates. Du hast $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version ist bereit';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version ist da';
  }

  @override
  String youHave(String version) {
    return 'Du hast $version';
  }

  @override
  String get packageManager =>
      'Aktualisiere es mit deiner Paketverwaltung oder dem Software-Center.';

  @override
  String get manualInstall =>
      'Lade es von der Website herunter, um es zu installieren.';

  @override
  String get install => 'Installieren';

  @override
  String installTooltip(String version) {
    return 'Ferret $version laden, prüfen und installieren, dann neu starten';
  }

  @override
  String get whatsNew => 'Neuerungen';

  @override
  String whatsNewTitle(String version) {
    return 'Neuerungen in Ferret $version';
  }

  @override
  String get noNotes => 'Diese Version hat keine Hinweise.';

  @override
  String get later => 'Später';

  @override
  String get close => 'Schließen';

  @override
  String get downloadPage => 'Download-Seite';

  @override
  String get downloadPageTooltip =>
      'Die Download-Seite von Ferret im Browser öffnen';

  @override
  String downloading(int percent) {
    return 'Wird geladen … $percent %';
  }

  @override
  String get downloadingNoSize => 'Wird geladen …';

  @override
  String get verifying => 'Download wird geprüft …';

  @override
  String get installing => 'Wird installiert …';

  @override
  String get restarting => 'Ferret startet gleich neu.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get notInstalled => 'Update nicht installiert';

  @override
  String get downloadFailed =>
      'Der Download wurde nicht abgeschlossen. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get noFile => 'Diese Version hat noch keine Datei für dieses System.';

  @override
  String get checksumMissing =>
      'Diese Version nennt keine Prüfsumme für die Datei, deshalb kann Ferret sie nicht prüfen. Es wurde nichts installiert.';

  @override
  String get checksumMismatch =>
      'Der Download stimmt nicht mit der Prüfsumme auf GitHub überein, er ist also vielleicht beschädigt oder verändert. Es wurde nichts installiert.';

  @override
  String get notSigned =>
      'Der Download ist nicht korrekt signiert. Es wurde nichts installiert.';

  @override
  String get wrongPublisher =>
      'Der Download ist nicht vom Entwickler von Ferret signiert. Es wurde nichts installiert.';

  @override
  String get notNotarized =>
      'Apple hat diesen Download nicht geprüft (er ist nicht notarisiert). Es wurde nichts installiert.';

  @override
  String get unsignedHere =>
      'Diese Kopie von Ferret ist nicht signiert, deshalb kann sie nicht erkennen, wer das Update erstellt hat. Installiere es über die Download-Seite.';

  @override
  String get installFailed =>
      'Ferret konnte das Update nicht installieren. Installiere es über die Download-Seite.';

  @override
  String get permissionTitle => 'Ferret erlauben, sein Update zu installieren';

  @override
  String get permissionBody =>
      'Android fragt einmal. Ferret installiert nur seine eigenen Updates, die vorher geprüft werden.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get openSettingsTooltip =>
      'Den Schalter „Unbekannte Apps installieren“ von Android für Ferret öffnen';

  @override
  String get confirmOnPhone => 'Bestätige das Update in der Android-Abfrage.';

  @override
  String get showPrompt => 'Abfrage zeigen';

  @override
  String get showPromptTooltip =>
      'Die Installationsabfrage von Android erneut zeigen';

  @override
  String get dragTitle => 'Ziehe Ferret in den Ordner „Programme“';

  @override
  String get dragBody =>
      'Ferret kann sich in diesem Ordner ohne Administrator nicht ersetzen, deshalb ist das geprüfte Update im Finder geöffnet.';

  @override
  String get openPlayStore => 'Play Store öffnen';

  @override
  String get openPlayStoreTooltip => 'Ferret im Play Store aktualisieren';

  @override
  String get playStoreInstall =>
      'Aktualisiere es über Google Play. Dort kann es einen Tag später erscheinen.';
}
