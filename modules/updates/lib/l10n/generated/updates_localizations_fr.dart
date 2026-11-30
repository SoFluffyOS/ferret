// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class UpdatesLocalizationsFr extends UpdatesLocalizations {
  UpdatesLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Mises à jour';

  @override
  String get checkSwitch => 'Rechercher des mises à jour';

  @override
  String get checkSwitchBody =>
      'Une fois par jour, Ferret demande à GitHub sa version la plus récente. Il n’envoie rien sur vous ni sur vos appareils.';

  @override
  String get betaSwitch => 'Inclure les versions bêta';

  @override
  String get betaSwitchBody =>
      'Essayez la suite avant tout le monde. Les versions bêta peuvent avoir des défauts.';

  @override
  String get checkNow => 'Rechercher';

  @override
  String get checkNowTooltip =>
      'Demander maintenant à GitHub la version la plus récente de Ferret';

  @override
  String get checking => 'Recherche…';

  @override
  String upToDate(String version) {
    return 'Ferret $version est la version la plus récente.';
  }

  @override
  String get checkFailed =>
      'Impossible de joindre GitHub. Réessayez plus tard. Sur un réseau professionnel, un proxy ou un pare-feu peut le bloquer.';

  @override
  String statusOff(String version) {
    return 'Ferret ne recherche pas de mises à jour. Vous avez la version $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version est prêt';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version est disponible';
  }

  @override
  String youHave(String version) {
    return 'Vous avez la version $version';
  }

  @override
  String get packageManager =>
      'Mettez-le à jour avec votre gestionnaire de paquets ou votre logithèque.';

  @override
  String get manualInstall => 'Téléchargez-le depuis le site pour l’installer.';

  @override
  String get install => 'Installer';

  @override
  String installTooltip(String version) {
    return 'Télécharger, vérifier et installer Ferret $version, puis redémarrer';
  }

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String whatsNewTitle(String version) {
    return 'Nouveautés de Ferret $version';
  }

  @override
  String get noNotes => 'Cette version n’a pas de notes.';

  @override
  String get later => 'Plus tard';

  @override
  String get close => 'Fermer';

  @override
  String get downloadPage => 'Page de téléchargement';

  @override
  String get downloadPageTooltip =>
      'Ouvrir la page de téléchargement de Ferret dans votre navigateur';

  @override
  String downloading(int percent) {
    return 'Téléchargement… $percent %';
  }

  @override
  String get downloadingNoSize => 'Téléchargement…';

  @override
  String get verifying => 'Vérification du téléchargement…';

  @override
  String get installing => 'Installation…';

  @override
  String get restarting => 'Ferret redémarre dans un instant.';

  @override
  String get cancel => 'Annuler';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get notInstalled => 'Mise à jour non installée';

  @override
  String get downloadFailed =>
      'Le téléchargement n’a pas abouti. Vérifiez votre connexion et réessayez.';

  @override
  String get noFile =>
      'Cette version n’a pas encore de fichier pour ce système.';

  @override
  String get checksumMissing =>
      'Cette version n’indique aucune somme de contrôle pour le fichier, Ferret ne peut donc pas le vérifier. Rien n’a été installé.';

  @override
  String get checksumMismatch =>
      'Le téléchargement ne correspond pas à la somme de contrôle sur GitHub, il est peut-être endommagé ou modifié. Rien n’a été installé.';

  @override
  String get notSigned =>
      'Le téléchargement n’est pas correctement signé. Rien n’a été installé.';

  @override
  String get wrongPublisher =>
      'Le téléchargement n’est pas signé par le développeur de Ferret. Rien n’a été installé.';

  @override
  String get notNotarized =>
      'Apple n’a pas vérifié ce téléchargement (il n’est pas notarisé). Rien n’a été installé.';

  @override
  String get unsignedHere =>
      'Cette copie de Ferret n’est pas signée, elle ne peut donc pas savoir qui a créé la mise à jour. Installez-la depuis la page de téléchargement.';

  @override
  String get installFailed =>
      'Ferret n’a pas pu installer la mise à jour. Installez-la depuis la page de téléchargement.';

  @override
  String get permissionTitle => 'Autoriser Ferret à installer sa mise à jour';

  @override
  String get permissionBody =>
      'Android le demande une seule fois. Ferret n’installe que ses propres mises à jour, vérifiées d’abord.';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get openSettingsTooltip =>
      'Ouvrir le réglage Installer des applications inconnues d’Android pour Ferret';

  @override
  String get confirmOnPhone =>
      'Confirmez la mise à jour dans la fenêtre d’Android.';

  @override
  String get showPrompt => 'Afficher la fenêtre';

  @override
  String get showPromptTooltip =>
      'Afficher à nouveau la fenêtre d’installation d’Android';

  @override
  String get dragTitle => 'Faites glisser Ferret dans Applications';

  @override
  String get dragBody =>
      'Ferret ne peut pas se remplacer dans ce dossier sans administrateur, la mise à jour vérifiée est donc ouverte dans le Finder.';

  @override
  String get openPlayStore => 'Ouvrir le Play Store';

  @override
  String get openPlayStoreTooltip => 'Mettre à jour Ferret dans le Play Store';

  @override
  String get playStoreInstall =>
      'Mettez-le à jour depuis Google Play. Il peut y arriver un jour plus tard.';
}
