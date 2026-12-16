// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class ScriptingLocalizationsFr extends ScriptingLocalizations {
  ScriptingLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Scripts';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Notification d’un script sur $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Laisser les scripts de $device afficher des notifications ici';
  }

  @override
  String get permissionDetail =>
      'Pour ferret-cli notify. Désactivé tant que vous ne l’activez pas.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ce Mac',
        'windows': 'cet ordinateur',
        'other': 'cet ordinateur',
      },
    );
    return 'Les scripts sur $_temp0 peuvent suivre ce que fait Ferret avec ferret-cli watch, et y réagir avec des hooks : un exécutable portant le nom d’un événement, comme device.connected, dans le dossier ci-dessous.';
  }

  @override
  String get hooksFolder => 'Dossier des hooks';

  @override
  String get hooksNone => 'Aucun hook pour l’instant.';

  @override
  String hooksActive(String events) {
    return 'Hooks actifs : $events';
  }

  @override
  String get hooksPrivacy =>
      'Les hooks ne reçoivent jamais le texte copié ni le texte des notifications, et aucun nom tant que les aperçus de cet appareil sont désactivés.';

  @override
  String get copyPath => 'Copier le chemin';

  @override
  String get checkAgain => 'Vérifier à nouveau';

  @override
  String failureTitle(String source) {
    return '$source n’a pas pu le faire';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret n’a pas pu joindre $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device n’est pas connecté pour le moment.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Aucun appareil associé ne s’appelle $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Plusieurs appareils correspondent à $device. Utilisez davantage de son nom.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device n’accepte pas encore les notifications des scripts d’ici.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device n’a aucune action de ce nom.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'Rien n’est en lecture sur $device.';
  }

  @override
  String failureLockOff(String device) {
    return '$device ne permet pas à ce téléphone de le verrouiller.';
  }

  @override
  String get failurePaused => 'Ferret est en pause.';

  @override
  String failureBusy(String device) {
    return '$device est occupé. Réessayez dans un instant.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device ne peut pas le faire.';
  }

  @override
  String get failureOther =>
      'Cela n’a pas fonctionné. Vérifiez les réglages de l’action.';
}
