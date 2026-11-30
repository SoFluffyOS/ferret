// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class UpdatesLocalizationsNl extends UpdatesLocalizations {
  UpdatesLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Updates';

  @override
  String get checkSwitch => 'Zoeken naar updates';

  @override
  String get checkSwitchBody =>
      'Eén keer per dag vraagt Ferret aan GitHub wat de nieuwste versie is. Er wordt niets over jou of je apparaten verstuurd.';

  @override
  String get betaSwitch => 'Bètaversies meenemen';

  @override
  String get betaSwitchBody =>
      'Probeer wat er aankomt vóór iedereen. Bèta’s kunnen nog haperen.';

  @override
  String get checkNow => 'Nu zoeken';

  @override
  String get checkNowTooltip =>
      'Vraag GitHub nu om de nieuwste versie van Ferret';

  @override
  String get checking => 'Zoeken…';

  @override
  String upToDate(String version) {
    return 'Ferret $version is de nieuwste versie.';
  }

  @override
  String get checkFailed =>
      'Kon GitHub niet bereiken. Probeer het later opnieuw. Op een werknetwerk kan een proxy of firewall het blokkeren.';

  @override
  String statusOff(String version) {
    return 'Ferret zoekt niet naar updates. Je hebt $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version staat klaar';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version is uit';
  }

  @override
  String youHave(String version) {
    return 'Je hebt $version';
  }

  @override
  String get packageManager =>
      'Werk het bij met je pakketbeheerder of softwarecentrum.';

  @override
  String get manualInstall =>
      'Download het van de website om het te installeren.';

  @override
  String get install => 'Installeren';

  @override
  String installTooltip(String version) {
    return 'Download, controleer en installeer Ferret $version en start daarna opnieuw op';
  }

  @override
  String get whatsNew => 'Wat is er nieuw';

  @override
  String whatsNewTitle(String version) {
    return 'Wat is er nieuw in Ferret $version';
  }

  @override
  String get noNotes => 'Deze versie heeft geen notities.';

  @override
  String get later => 'Later';

  @override
  String get close => 'Sluiten';

  @override
  String get downloadPage => 'Downloadpagina';

  @override
  String get downloadPageTooltip =>
      'Open de downloadpagina van Ferret in je browser';

  @override
  String downloading(int percent) {
    return 'Downloaden… $percent%';
  }

  @override
  String get downloadingNoSize => 'Downloaden…';

  @override
  String get verifying => 'Download controleren…';

  @override
  String get installing => 'Installeren…';

  @override
  String get restarting => 'Ferret start zo opnieuw op.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get notInstalled => 'Update niet geïnstalleerd';

  @override
  String get downloadFailed =>
      'De download is niet voltooid. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get noFile => 'Deze versie heeft nog geen bestand voor dit systeem.';

  @override
  String get checksumMissing =>
      'Deze versie vermeldt geen controlesom voor het bestand, dus Ferret kan het niet controleren. Er is niets geïnstalleerd.';

  @override
  String get checksumMismatch =>
      'De download komt niet overeen met de controlesom op GitHub, dus hij is misschien beschadigd of gewijzigd. Er is niets geïnstalleerd.';

  @override
  String get notSigned =>
      'De download is niet goed ondertekend. Er is niets geïnstalleerd.';

  @override
  String get wrongPublisher =>
      'De download is niet ondertekend door de ontwikkelaar van Ferret. Er is niets geïnstalleerd.';

  @override
  String get notNotarized =>
      'Apple heeft deze download niet gecontroleerd (hij is niet genotariseerd). Er is niets geïnstalleerd.';

  @override
  String get unsignedHere =>
      'Deze kopie van Ferret is niet ondertekend, dus ze kan niet zien wie de update heeft gemaakt. Installeer hem via de downloadpagina.';

  @override
  String get installFailed =>
      'Ferret kon de update niet installeren. Installeer hem via de downloadpagina.';

  @override
  String get permissionTitle => 'Sta Ferret toe zijn update te installeren';

  @override
  String get permissionBody =>
      'Android vraagt het één keer. Ferret installeert alleen zijn eigen updates, die eerst worden gecontroleerd.';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get openSettingsTooltip =>
      'Open de schakelaar Onbekende apps installeren van Android voor Ferret';

  @override
  String get confirmOnPhone => 'Bevestig de update in het venster van Android.';

  @override
  String get showPrompt => 'Venster tonen';

  @override
  String get showPromptTooltip =>
      'Toon het installatievenster van Android opnieuw';

  @override
  String get dragTitle => 'Sleep Ferret naar Apps';

  @override
  String get dragBody =>
      'Ferret kan zichzelf in die map niet vervangen zonder beheerder, dus de gecontroleerde update staat open in Finder.';

  @override
  String get openPlayStore => 'Play Store openen';

  @override
  String get openPlayStoreTooltip => 'Werk Ferret bij in de Play Store';

  @override
  String get playStoreInstall =>
      'Werk het bij via Google Play. Het kan een dag duren voordat het daar staat.';
}
