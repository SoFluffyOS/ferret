// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class NotificationsLocalizationsFr extends NotificationsLocalizations {
  NotificationsLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Notifications';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Affiche les notifications de $_temp0 sur votre ordinateur. Toutes les applis passent, et vous pouvez mettre en sourdine celles dont vous ne voulez pas.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Voyez les notifications de $_temp0 sur votre ordinateur.';
  }

  @override
  String get explainerDetail =>
      'Seulement les nouvelles notifications. Elles vont directement à votre ordinateur, jamais par Internet.';

  @override
  String get turnOn => 'Activer';

  @override
  String get turnOff => 'Désactiver';

  @override
  String get accessOn => 'L’accès aux notifications est activé';

  @override
  String get accessOff => 'L’accès aux notifications est désactivé';

  @override
  String get accessStillOff =>
      'Toujours désactivé. Activez Ferret sur l’écran Accès aux notifications, puis revenez.';

  @override
  String get accessHowTo =>
      'Sur l’écran suivant, activez Ferret, puis revenez ici.';

  @override
  String get openAccessSettings => 'Ouvrir l’accès aux notifications';

  @override
  String get openAccessShort => 'Ouvrir les paramètres';

  @override
  String get openSettingsFailed =>
      'Impossible d’ouvrir les paramètres. Ouvrez vous-même Paramètres → Notifications → Accès aux notifications.';

  @override
  String get restrictedTitle => 'Android a bloqué ce réglage';

  @override
  String get restrictedBody =>
      'Android le bloque pour les applis installées hors d’une boutique d’applications. Autorisez-le une seule fois :';

  @override
  String get restrictedStepOne => 'Ouvrez Infos sur l’appli.';

  @override
  String get restrictedStepTwo =>
      'Appuyez sur ⋮ dans le coin supérieur, puis sur Autoriser les paramètres restreints.';

  @override
  String get restrictedStepThree =>
      'Revenez et ouvrez à nouveau l’accès aux notifications.';

  @override
  String get openAppInfo => 'Ouvrir Infos sur l’appli';

  @override
  String get skipWhileUsing => 'Suspendre pendant que j’utilise le téléphone';

  @override
  String get skipWhileUsingDetail =>
      'Quand l’écran est allumé et déverrouillé, vous les voyez déjà dessus.';

  @override
  String get chooseApps => 'Choisir les applis';

  @override
  String get appsAll => 'Toutes les applis';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les applis sauf $count',
      one: 'Toutes les applis sauf $count',
      zero: 'Toutes les applis',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applis',
      one: '$count appli',
      zero: 'Aucune appli choisie',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Toutes les applis';

  @override
  String get filterAllDetail =>
      'Les notifications de toutes les applis arrivent sur votre ordinateur.';

  @override
  String get filterAllExcept => 'Toutes sauf…';

  @override
  String get filterAllExceptDetail =>
      'Mettez en sourdine quelques applis bruyantes.';

  @override
  String get filterOnly => 'Seulement celles-ci…';

  @override
  String get filterOnlyDetail =>
      'Choisissez les quelques applis que vous voulez.';

  @override
  String get filterBuiltIn =>
      'Les notifications de Ferret, les commandes de musique et les notifications silencieuses ou persistantes restent toujours sur le téléphone.';

  @override
  String get appPickerMuteHint =>
      'Désactivez les applis que vous ne voulez pas sur votre ordinateur.';

  @override
  String get appPickerOnlyHint =>
      'Activez les applis que vous voulez sur votre ordinateur.';

  @override
  String get appPickerApps => 'Applis, les plus récentes d’abord';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get selectNone => 'Tout désélectionner';

  @override
  String get appPickerTitle => 'Choisir les applis';

  @override
  String get appPickerSearch => 'Rechercher des applis';

  @override
  String get appPickerLoading => 'Récupération des applis…';

  @override
  String get appPickerEmpty => 'Aucune appli ne correspond.';

  @override
  String appPickerFailed(String device) {
    return 'Impossible de récupérer les applis de $device. Vérifiez qu’il est connecté.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Impossible d’enregistrer cette modification sur $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get back => 'Retour';

  @override
  String get noPhone =>
      'Connectez votre téléphone Android pour voir ses notifications ici.';

  @override
  String phoneMirroring(String apps) {
    return 'Activé · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Désactivé sur $device';
  }

  @override
  String get phoneAccessOff => 'Android a coupé l’accès de Ferret';

  @override
  String get phoneChecking => 'Vérification…';

  @override
  String phoneUnreachable(String device) {
    return '$device n’a pas répondu';
  }

  @override
  String get homeEmpty =>
      'Aucune notification pour l’instant. Les nouvelles de votre téléphone apparaissent ici.';

  @override
  String homeEmptyFrom(String device) {
    return 'Aucune notification pour l’instant. Les nouvelles de $device apparaissent ici.';
  }

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get reply => 'Répondre';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get offline => 'hors connexion';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifications pendant votre absence',
      one: '$count notification pendant votre absence',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifications pendant votre absence',
      one: '$count notification pendant votre absence',
    );
    return '$_temp0, de $apps';
  }

  @override
  String get replyFailedTitle => 'Réponse non envoyée';

  @override
  String replyFailedBody(String device) {
    return '$device est hors connexion ou la notification a disparu. Répondez sur $device.';
  }

  @override
  String get setUp => 'Configurer';

  @override
  String get fix => 'Réparer';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'L’accès aux notifications est désactivé sur $_temp0, votre ordinateur ne reçoit donc aucune notification.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Activez Notifications sur $device pour voir ses notifications ici.';
  }

  @override
  String homeOffline(String device) {
    return '$device est hors connexion. Les notifications apparaîtront ici à son retour.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android a coupé l’accès de Ferret sur $device. Sur $device : ouvrez Ferret et appuyez sur Réparer.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device n’a pas répondu. Sur $device : ouvrez Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Activer Notifications sur $device';
  }

  @override
  String howBody(String device) {
    return 'Sur $device : Ferret → Aller plus loin → Notifications. Ferret demande l’accès aux notifications, puis les notifications de toutes les applis apparaissent ici.';
  }

  @override
  String get how => 'Comment ?';

  @override
  String get ok => 'Compris';

  @override
  String get settingsNeedsAccess => 'Accès requis';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Accès requis sur $device';
  }

  @override
  String get settingsPerPhone =>
      'Toutes les applis passent, sauf si vous changez cela. Pour mettre des applis en sourdine ou arrêter d’afficher un téléphone ici, ouvrez le téléphone depuis l’accueil.';

  @override
  String get permissionShow => 'Afficher ses notifications ici';

  @override
  String get permissionHold => 'Les retenir pendant qu’il est utilisé';

  @override
  String get actionChooseApps => 'Choisir les applis de notification';

  @override
  String get actionChooseAppsShort => 'Choisir les applis';

  @override
  String get healthHiddenHere => 'Désactivé ici';

  @override
  String get healthHiddenHelp =>
      'Activez « Afficher ses notifications ici » ci-dessous.';

  @override
  String healthAccessHelp(String device) {
    return 'Sur $device : ouvrez Ferret et appuyez sur Réparer.';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Désactivé sur $_temp0';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Sur $_temp0 : Réglages → Vers votre ordinateur → Notifications.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app : $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifications de $device',
      one: '$count notification de $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Nouvelle notification de $device';
  }

  @override
  String get hideCodes => 'Masquer les codes à usage unique';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cette tablette',
        'other': 'ce téléphone',
      },
    );
    return 'Les codes de connexion, de banque et de livraison restent sur $_temp0. Les ordinateurs affichent l’appli et « Code masqué ».';
  }

  @override
  String get codeHidden => 'Code masqué. Ouvrez-le sur le téléphone.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Autres notifications de $apps et de $others autres applis.',
      one: 'Autres notifications de $apps et d’une autre appli.',
      zero: 'Autres notifications de $apps.',
    );
    return '$_temp0 Mises en sourdine dans Ferret.';
  }

  @override
  String get replyHint => 'Votre réponse';

  @override
  String get replySent => 'Envoyé';
}
