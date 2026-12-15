// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class PowerLocalizationsFr extends PowerLocalizations {
  PowerLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Options avancées';

  @override
  String get back => 'Retour';

  @override
  String get settingsUnsupported =>
      'Les options avancées sont des capacités en plus pour les téléphones Android. Il n’y a rien à configurer ici.';

  @override
  String get settingsSummaryStandard =>
      'Ferret fonctionne comme une appli normale. Avec Shizuku ou root, il peut aussi envoyer votre presse-papiers en arrière-plan.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku est activé. Ferret peut envoyer votre presse-papiers en arrière-plan.';

  @override
  String get settingsSummaryRoot =>
      'Root est activé. Ferret peut envoyer votre presse-papiers en arrière-plan, même après un redémarrage.';

  @override
  String get settingsOpen => 'Ouvrir les options avancées';

  @override
  String get settingsShortStandard => 'Désactivé';

  @override
  String get settingsShortShizuku => 'Shizuku activé';

  @override
  String get settingsShortRoot => 'Root activé';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Ce que $_temp0 laisse faire à Ferret';
  }

  @override
  String get rungBasic => 'De base';

  @override
  String get rungNotifications => '+ Notifications';

  @override
  String get rungMessagesAndCalls => '+ Messages et appels';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Activé';

  @override
  String get rungOff => 'Pas encore activé';

  @override
  String get perkFiles => 'Envoyer et recevoir des fichiers';

  @override
  String get perkClipboardTap => 'Envoyer votre presse-papiers d’un geste';

  @override
  String get perkHandoff => 'Continuer une page sur un autre appareil';

  @override
  String get perkMedia => 'Contrôler ce qui est lu';

  @override
  String get perkFind => 'Faire sonner un appareil perdu';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Voir les notifications de $_temp0 sur vos autres appareils';
  }

  @override
  String get perkReplies => 'Y répondre et les ignorer depuis là-bas';

  @override
  String get perkMessages => 'Lire et répondre aux SMS depuis votre ordinateur';

  @override
  String get perkCalls => 'Voir qui appelle, puis répondre ou refuser';

  @override
  String get perkClipboardBackground =>
      'Envoyer ce que vous copiez automatiquement, même en arrière-plan';

  @override
  String get perkOneTapSetup =>
      'Activer l’accès aux notifications et l’exécution en arrière-plan d’un seul geste';

  @override
  String get perkSameAsShizuku => 'Tout ce qu’ajoute Shizuku';

  @override
  String get perkSurvivesRestart =>
      'Continue de fonctionner après un redémarrage du téléphone';

  @override
  String get notificationsOpenSettings => 'Ouvrir l’accès aux notifications';

  @override
  String get notificationsOpenShort => 'Ouvrir les paramètres';

  @override
  String get notificationsTurnOnNow => 'Activer maintenant';

  @override
  String get notificationsRestricted =>
      'Si Android indique que le réglage est restreint, ouvrez Infos sur l’appli, appuyez sur les trois points et choisissez Autoriser les paramètres restreints. Puis réessayez.';

  @override
  String get appInfo => 'Infos sur l’appli';

  @override
  String get messagesHint =>
      'Ferret les demande quand vous activez Messages ou Appels. Refusé par erreur ? Modifiez cela dans Infos sur l’appli.';

  @override
  String get shizukuTitle => 'Configurer Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku est une appli libre et gratuite. Elle permet à Ferret de faire quelques choses qu’Android réserve au système, sans rooter votre téléphone.';

  @override
  String get stepInstallTitle => '1. Installer Shizuku';

  @override
  String get stepInstallBody =>
      'Téléchargez-le depuis son site. Il est aussi sur F-Droid.';

  @override
  String get stepInstallButton => 'Obtenir Shizuku';

  @override
  String get stepStartTitle => '2. Démarrer Shizuku';

  @override
  String get stepStartBody =>
      'Ouvrez Shizuku et suivez ses étapes de démarrage, puis revenez ici. Ferret vérifie à nouveau à votre retour.';

  @override
  String get stepStartButton => 'Ouvrir Shizuku';

  @override
  String get stepAllowTitle => '3. Autoriser Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku demande si Ferret peut l’utiliser. Choisissez Toujours autoriser.';

  @override
  String get stepAllowButton => 'Autoriser Ferret';

  @override
  String get shizukuOn => 'Shizuku est activé.';

  @override
  String get shizukuOnBody =>
      'Ensuite : activez Envoyer automatiquement en arrière-plan dans Réglages → Presse-papiers. Shizuku s’arrête au redémarrage du téléphone ; relancez-le depuis son appli.';

  @override
  String get stopUsingShizuku => 'Ne plus utiliser Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku a refusé. Ouvrez Shizuku, autorisez Ferret dans sa liste d’applis, puis réessayez.';

  @override
  String get noticeShizukuNotOpened =>
      'Impossible d’ouvrir Shizuku. Vérifiez qu’il est installé.';

  @override
  String get noticeLinkFailed =>
      'Impossible d’ouvrir le navigateur. Cherchez Shizuku sur F-Droid ou GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Android n’a pas pris en compte la modification. Réessayez, ou activez-la dans les paramètres de $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'L’accès root a été refusé. Autorisez Ferret dans votre gestionnaire root, puis réessayez.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Impossible d’ouvrir les paramètres de $_temp0. Ouvrez Paramètres, puis Applications, puis Ferret.';
  }

  @override
  String get batteryTitle => 'Garder Ferret actif en arrière-plan';

  @override
  String get batteryBody =>
      'Empêche Android de mettre Ferret en veille, pour que vos appareils restent connectés.';

  @override
  String get batteryOn => 'Ferret peut s’exécuter en arrière-plan.';

  @override
  String get turnOn => 'Activer';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Cette tablette n’est pas rootée',
        'other': 'Ce téléphone n’est pas rooté',
      },
    );
    return '$_temp0, et il n’en a pas besoin : Shizuku ajoute les mêmes fonctions.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Root détecté sur $_temp0.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Root détecté sur $_temp0 ($manager).';
  }

  @override
  String get rootWarning =>
      'Root donne à une appli le contrôle total de votre téléphone. N’activez cette option que si vous avez rooté le téléphone vous-même. Ferret n’utilise root que pour ce qui est indiqué ci-dessus, et seulement tant que cette option est activée.';

  @override
  String get useRoot => 'Utiliser root';

  @override
  String get rootPromptHint =>
      'Votre gestionnaire root vous demandera de confirmer.';

  @override
  String get rootOn => 'Root est activé.';

  @override
  String get stopUsingRoot => 'Ne plus utiliser root';

  @override
  String get cardStartShizuku =>
      'Démarrez Shizuku et Ferret envoie ce que vous copiez automatiquement.';

  @override
  String get cardAllowShizuku =>
      'Autorisez Shizuku et Ferret envoie ce que vous copiez automatiquement.';

  @override
  String get cardShizukuStopped =>
      'Shizuku s’est arrêté, le presse-papiers en arrière-plan est donc en pause. Il s’arrête à chaque redémarrage du téléphone. Relancez-le.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku n’autorise plus Ferret, le presse-papiers en arrière-plan est donc en pause.';

  @override
  String get cardUseRoot =>
      'Utilisez root et Ferret envoie ce que vous copiez automatiquement.';

  @override
  String get cardRootLost =>
      'L’accès root a été retiré, le presse-papiers en arrière-plan est donc en pause.';

  @override
  String get cardSetUp => 'Ouvrir les options avancées';

  @override
  String get cardAskAgain => 'Redemander';
}
