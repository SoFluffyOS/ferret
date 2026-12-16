// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class ActionsLocalizationsFr extends ActionsLocalizations {
  ActionsLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Actions sur l’ordinateur';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get cancel => 'Annuler';

  @override
  String get allowOnce => 'Autoriser cette fois';

  @override
  String get allowAlways => 'Toujours autoriser';

  @override
  String get dontAllow => 'Ne pas autoriser';

  @override
  String get actionLock => 'Verrouiller';

  @override
  String get actionSleep => 'Mettre en veille';

  @override
  String get actionRestart => 'Redémarrer';

  @override
  String get actionShutDown => 'Éteindre';

  @override
  String get actionMute => 'Couper ou rétablir le son';

  @override
  String get actionVolumeUp => 'Volume +';

  @override
  String get actionVolumeDown => 'Volume -';

  @override
  String get actionVolume => 'Volume';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à mettre $_temp0 en veille ?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à redémarrer $_temp0 ?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à éteindre $_temp0 ?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à modifier le volume de $_temp0 ?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser $device à lancer « $name » sur $_temp0 ?';
  }

  @override
  String consentBody(String device) {
    return 'Avec Toujours autoriser, $device le fera sans demander la prochaine fois. Vous pouvez revenir dessus depuis sa page.';
  }

  @override
  String get consentCountsDown =>
      'Vous avez 10 secondes pour annuler avant que cela ne se produise.';

  @override
  String get consentCommandLabel => 'Voici exactement ce qui sera lancé :';

  @override
  String consentCommandNotice(String command) {
    return 'Lance : $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      one: '$seconds seconde',
    );
    return 'Redémarrage de $_temp0 dans $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      one: '$seconds seconde',
    );
    return 'Arrêt de $_temp0 dans $_temp1';
  }

  @override
  String countdownBody(String device) {
    return '$device l’a demandé. Enregistrez votre travail, ou annulez.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device redémarre $_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return '$device éteint $_temp0';
  }

  @override
  String get countdownNoticeBody =>
      'Cela se produira dans 10 secondes. Annulez pour l’empêcher.';

  @override
  String recordTitle(String action, String device) {
    return '$action, demandé par $device';
  }

  @override
  String get recordDone => 'OK';

  @override
  String get recordDenied => 'Vous avez refusé.';

  @override
  String get recordNotAnswered => 'Personne n’a répondu ici.';

  @override
  String get recordCancelled => 'Annulé ici.';

  @override
  String get recordFailed => 'Cela n’a pas fonctionné.';

  @override
  String recordExitCode(int code) {
    return 'Terminé avec le code $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    return 'Arrêté : l’exécution a duré plus de $seconds secondes.';
  }

  @override
  String get recordNotStarted =>
      'Impossible de lancer la commande. Vérifiez-la dans les réglages.';

  @override
  String get groupTitle => 'Alimentation et son';

  @override
  String groupHint(String device) {
    return 'La première fois, $device demande sur son propre écran.';
  }

  @override
  String get groupYourActions => 'Vos actions';

  @override
  String get restartEllipsis => 'Redémarrer…';

  @override
  String get shutDownEllipsis => 'Éteindre…';

  @override
  String confirmRestartTitle(String device) {
    return 'Redémarrer $device ?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Un compte à rebours de 10 secondes démarre d’abord, et toute personne devant $device peut annuler. Ferret se reconnecte dès que l’appareil est de retour.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'Éteindre $device ?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Un compte à rebours de 10 secondes démarre d’abord, et toute personne devant $device peut annuler. Une fois éteint, Ferret ne peut plus l’atteindre tant que quelqu’un ne l’a pas rallumé.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Demande à $device : $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Si une question apparaît, répondez sur $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device lance d’abord un compte à rebours de 10 secondes.';
  }

  @override
  String outSleep(String device) {
    return '$device se met en veille';
  }

  @override
  String outRestart(String device) {
    return '$device redémarre';
  }

  @override
  String outShutDown(String device) {
    return '$device s’éteint';
  }

  @override
  String outCustom(String device, String name) {
    return '$device a lancé « $name »';
  }

  @override
  String outDenied(String device) {
    return '$device a refusé';
  }

  @override
  String outNotAnswered(String device) {
    return 'Personne n’a répondu sur $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'La question reste affichée à l’écran pendant une minute. Réessayez quand quelqu’un sera là.';

  @override
  String outBusy(String device) {
    return '$device est occupé avec une autre demande';
  }

  @override
  String outTurnedOff(String device) {
    return 'Les actions sont désactivées sur $device';
  }

  @override
  String get outTurnedOffDetail => 'Activez-les là-bas : Réglages → Contrôle.';

  @override
  String outUnknown(String device) {
    return '$device n’a plus cette action';
  }

  @override
  String outFailed(String device) {
    return 'Cela n’a pas fonctionné sur $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '« $name » s’est terminé avec le code $code là-bas.';
  }

  @override
  String outCancelled(String device) {
    return 'Annulé sur $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '« $name » a duré trop longtemps sur $device';
  }

  @override
  String get outTimedOutDetail => 'Elle a été arrêtée là-bas.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Autoriser vos appareils à lancer des actions sur $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Mise en veille, redémarrage, arrêt, volume et vos propres actions. Chaque appareil demande ici la première fois.';

  @override
  String get settingsPerDevice =>
      'Ce qu’un appareil peut faire sans demander se règle sur sa page.';

  @override
  String get yourActionsTitle => 'Vos actions';

  @override
  String get yourActionsEmpty =>
      'Une commande, un script ou un raccourci à vous, sous un nom. Vos appareils ne voient que le nom.';

  @override
  String get addAction => 'Ajouter une action';

  @override
  String get editAction => 'Modifier';

  @override
  String get editNewTitle => 'Nouvelle action';

  @override
  String get editTitle => 'Modifier l’action';

  @override
  String get editName => 'Nom';

  @override
  String get editNameHint => 'Bonne nuit';

  @override
  String get editCommand => 'Commande, script ou raccourci';

  @override
  String editCommandHelp(int seconds) {
    return 'Elle est lancée sous votre nom, sans shell : pas de tubes, pas de &&. Mettez-les dans un script et indiquez son chemin. Elle est arrêtée au bout de $seconds secondes.';
  }

  @override
  String get editCommandChanged =>
      'Une nouvelle commande redemande l’accord de chaque appareil.';

  @override
  String get save => 'Enregistrer';

  @override
  String get remove => 'Supprimer';

  @override
  String get historyTitle => 'Actions lancées ici';

  @override
  String get historyEmpty => 'Rien n’a encore été lancé.';

  @override
  String get clearHistory => 'Effacer l’historique';

  @override
  String get summaryOff => 'Désactivé';

  @override
  String get summaryOn => 'Demande d’abord';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions à vous',
      one: '$count action à vous',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Verrouiller $_temp0 d’un seul geste';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Mettre $_temp0 en veille sans demander';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Redémarrer $_temp0 sans demander';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Éteindre $_temp0 sans demander';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Modifier le volume de $_temp0 sans demander';
  }

  @override
  String permissionCustom(String name) {
    return 'Lancer « $name » sans demander';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions',
      one: '$count action',
    );
    return '$_temp0. $device demande la première fois.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Les actions sont désactivées sur $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'Sur $device, ouvrez Réglages → Contrôle et activez Actions sur l’ordinateur.';
  }

  @override
  String get healthHostAsks => 'Vous demande ici la première fois';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Les actions sont désactivées sur $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Activez Actions sur l’ordinateur dans Réglages → Contrôle.';

  @override
  String get leaveTitle => 'Verrouiller quand votre téléphone s’éloigne';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Verrouiller $_temp0 quand $device s’éloigne';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return 'Quand $device quitte le Wi-Fi et reste absent pendant $_temp0.';
  }

  @override
  String get leaveAfter => 'Verrouiller après';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'Ferret attend que plus personne n’ait touché le clavier ni la souris pendant une minute, puis vous laisse 10 secondes pour annuler. Il ne déverrouille jamais. Mettre Ferret en pause sur le téléphone ne compte pas comme une absence.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Associez un téléphone Android pour verrouiller $_temp0 quand il s’éloigne. Ce n’est pas possible avec un iPhone : iOS arrête Ferret en arrière-plan, il aurait l’air absent en permanence.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      one: '$seconds seconde',
    );
    return 'Verrouillage de $_temp0 dans $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device s’est éloigné. Annulez si vous êtes toujours là.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Verrouillage de $_temp0 : $device s’est éloigné';
  }

  @override
  String get leaveNoticeBody => 'Annulez pour le laisser déverrouillé.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'Ce Mac',
        'windows': 'Cet ordinateur',
        'other': 'Cet ordinateur',
      },
    );
    return '$_temp0 a été verrouillé : $device s’est éloigné';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return 'Absent depuis $_temp0, sans personne au clavier';
  }

  @override
  String leaveCancelled(String device) {
    return 'Resté déverrouillé après le départ de $device';
  }

  @override
  String get leaveCancelledDetail => 'Vous avez annulé le verrouillage';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Impossible de verrouiller $_temp0 après le départ de $device';
  }

  @override
  String get leaveFailedDetail =>
      'Le système a refusé. Verrouillez-le vous-même.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return 'Après $_temp0 d’absence, quand personne n’est au clavier';
  }
}
