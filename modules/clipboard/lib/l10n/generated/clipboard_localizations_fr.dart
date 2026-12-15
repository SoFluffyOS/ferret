// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class ClipboardLocalizationsFr extends ClipboardLocalizations {
  ClipboardLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Presse-papiers';

  @override
  String sentTo(String devices) {
    return 'Envoyé à $devices';
  }

  @override
  String get sentNowhere => 'Copié ici, aucun appareil connecté';

  @override
  String get sentWaiting => 'En attente de connexion d’un appareil';

  @override
  String sentWhenBack(String devices) {
    return 'Envoyé à $devices à son retour';
  }

  @override
  String get skippedSensitive => 'Non synchronisé : marqué comme privé';

  @override
  String get skippedImagesOff =>
      'Non synchronisé : les images sont désactivées';

  @override
  String get skippedTooLarge => 'Non synchronisé : trop volumineux';

  @override
  String writeFailed(String device) {
    return 'Reçu de $device, pas encore dans ce presse-papiers. Appuyez sur Copier.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Copié sur $device';
  }

  @override
  String get activityNotSent => 'Presse-papiers non envoyé';

  @override
  String activityQuote(String text) {
    return '« $text »';
  }

  @override
  String get imageLabel => 'Image';

  @override
  String get privateCleared => 'Élément privé, effacé de la mémoire';

  @override
  String get privateHidden => 'Élément privé';

  @override
  String get copy => 'Copier';

  @override
  String get copied => 'Copié';

  @override
  String get sendClipboard => 'Envoyer le presse-papiers';

  @override
  String get offerBackgroundSend =>
      'Envoyez ce que vous copiez automatiquement, même en arrière-plan.';

  @override
  String get offerTurnOn => 'Activer';

  @override
  String get offerTile =>
      'Envoyez votre presse-papiers d’un geste avec le bloc Ferret des Réglages rapides.';

  @override
  String get offerAddTile => 'Ajouter le bloc';

  @override
  String get resultSent => 'Envoyé.';

  @override
  String get resultNothingToSend =>
      'Le presse-papiers est vide, ou contient autre chose que du texte ou une image.';

  @override
  String get resultDuplicate => 'Déjà envoyé.';

  @override
  String get resultSensitive =>
      'Non envoyé : l’appli d’où vous avez copié l’a marqué comme privé. Activez Inclure les mots de passe dans Réglages → Presse-papiers pour les envoyer.';

  @override
  String get resultImagesOff =>
      'Non envoyé : les images sont désactivées. Activez Images dans Réglages → Presse-papiers pour les envoyer.';

  @override
  String get resultTooLarge =>
      'Non envoyé : c’est plus gros que la limite de taille.';

  @override
  String get resultNoDevices =>
      'Aucun appareil n’est connecté. Ouvrez Ferret sur votre autre appareil, sur le même Wi-Fi.';

  @override
  String get resultFailed =>
      'Impossible de joindre vos appareils. Vérifiez qu’ils sont sur le même Wi-Fi, puis réessayez.';

  @override
  String get summarySyncs => 'Se synchronise tout seul';

  @override
  String get summarySends => 'Envoie tout seul';

  @override
  String get summaryByHand => 'Envoi manuel';

  @override
  String get healthSyncs => 'Se synchronise tout seul';

  @override
  String get healthByHand => 'Envoi manuel';

  @override
  String healthOnlyHereSends(String name) {
    return 'Envoie tout seul. $name envoie manuellement.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name envoie tout seul. Envoyez manuellement d’ici.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Une mise à jour de Ferret est nécessaire sur $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'L’envoi en arrière-plan s’est arrêté : Shizuku ou root n’est plus activé. Configurez-le à nouveau dans Réglages → Contrôle → Options avancées.';

  @override
  String get settingsAutoSend => 'Envoyer automatiquement';

  @override
  String get settingsAutoSendBody =>
      'Envoie ce que vous copiez ici à vos appareils connectés.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Cette tablette ne l’autorise',
        'other': 'Ce téléphone ne l’autorise',
      },
    );
    return '$_temp0 que pour les copies faites dans Ferret. Utilisez Envoyer le presse-papiers pour le reste.';
  }

  @override
  String get settingsBackgroundSend =>
      'Envoyer automatiquement en arrière-plan';

  @override
  String get settingsBackgroundSendBody =>
      'Envoie le texte copié dans n’importe quelle appli, même quand Ferret est fermé. Utilise votre option avancée (Shizuku ou root). Les images demandent toujours Envoyer le presse-papiers.';

  @override
  String get settingsWhyManual => 'Pourquoi Envoyer le presse-papiers ?';

  @override
  String get settingsWhyManualAndroid =>
      'Android ne laisse pas les applis lire votre presse-papiers en arrière-plan. Copiez, puis appuyez sur Envoyer le presse-papiers dans Ferret, dans sa notification ou dans le bloc des Réglages rapides.';

  @override
  String get settingsWhyManualIos =>
      'L’iPhone ne laisse les applis lire votre presse-papiers que lorsque vous le demandez. Copiez, puis appuyez sur Envoyer le presse-papiers.';

  @override
  String get settingsBackgroundSendLocked =>
      'Demande Shizuku ou root. Configurez-en un dans Réglages → Contrôle → Options avancées.';

  @override
  String get settingsAutoReceive => 'Recevoir automatiquement';

  @override
  String get settingsAutoReceiveBody =>
      'Place directement ce que vos appareils envoient dans ce presse-papiers. Si c’est désactivé, appuyez sur Copier à côté de ce qui est arrivé.';

  @override
  String get settingsImages => 'Images';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Synchronise les images copiées jusqu’à $megabytes Mo.';
  }

  @override
  String get settingsSensitive => 'Inclure les mots de passe';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Désactivé par défaut : les mots de passe copiés sont ignorés. Activé, ils sont synchronisés puis effacés au bout de $_temp0.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments dans l’historique, en mémoire uniquement.',
      one: '$count élément dans l’historique, en mémoire uniquement.',
      zero: 'L’historique est vide. Il reste en mémoire, jamais sur le disque.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Effacer l’historique';

  @override
  String get settingsWhyManualWayland =>
      'Sous Wayland, seule la fenêtre au premier plan est prévenue d’une nouvelle copie. GNOME n’offre aucun moyen de contourner cela, donc Ferret envoie ce que vous avez copié dès que sa fenêtre repasse au premier plan, ou quand vous choisissez Envoyer le presse-papiers sur un appareil ou dans la barre d’état. Sous KDE Plasma et Sway, installez wl-clipboard (2.3 ou plus récent sur Plasma 6.5 et suivants) et Ferret surveille tout seul.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Sur ce bureau, les copies partent tant que la fenêtre de Ferret est au premier plan. Utilisez Envoyer le presse-papiers pour le reste.';

  @override
  String get recentClips => 'Éléments récents';

  @override
  String get recentClipsMenu => 'Éléments récents…';

  @override
  String get recentClipsEmpty =>
      'Rien n’a encore été copié. Ce que vous copiez ici ou sur vos appareils apparaît ici.';

  @override
  String get recentClipsNote =>
      'Les 20 derniers, gardés en mémoire jusqu’à ce que Ferret se ferme. Les éléments privés n’apparaissent jamais ici.';

  @override
  String recentClipsKeys(String keys) {
    return 'Ouvrez-le depuis n’importe quelle appli avec $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'De $device';
  }

  @override
  String get recentCopiedHere => 'Copié ici';

  @override
  String get recentHidden =>
      'Les aperçus de cet appareil sont masqués ici. Copier fonctionne toujours.';

  @override
  String get recentClipsDrag =>
      'Faites-en glisser un dans n’importe quelle appli pour l’y déposer.';
}
