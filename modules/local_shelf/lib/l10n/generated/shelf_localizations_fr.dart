// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class ShelfLocalizationsFr extends ShelfLocalizations {
  ShelfLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Zone de dépôt';

  @override
  String get barEmpty => 'Déposez ici pour garder de côté';

  @override
  String get barDropOver => 'Déposez pour garder';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments, masqués',
      one: '$count élément, masqué',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Ouvrir la liste';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tout faire glisser dehors ($count)',
      one: 'Le faire glisser dehors',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tout ($count)',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Vider';

  @override
  String get clearTooltip => 'Retirer tout de la zone de dépôt';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vider ($count)',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Retire les $count éléments de la zone de dépôt. Les fichiers restent où ils sont.',
      one: 'Le retire de la zone de dépôt. Le fichier reste où il est.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get remove => 'Retirer';

  @override
  String removeTooltip(String name) {
    return 'Retirer $name de la zone de dépôt';
  }

  @override
  String get quickLook => 'Coup d’œil';

  @override
  String get showInFinder => 'Afficher dans le Finder';

  @override
  String get copy => 'Copier';

  @override
  String get missing => 'Déplacé ou supprimé';

  @override
  String get kindFile => 'Fichier';

  @override
  String get kindFolder => 'Dossier';

  @override
  String get kindImage => 'Image';

  @override
  String get kindText => 'Texte';

  @override
  String get kindLink => 'Lien';

  @override
  String get copiedHere => 'Copié';

  @override
  String get droppedHere => 'Déposé';

  @override
  String fromDevice(String name) {
    return 'De $name';
  }

  @override
  String get hiddenItem => 'Masqué';

  @override
  String get empty => 'Rien dans la zone de dépôt pour l’instant';

  @override
  String get emptyNote =>
      'Déposez des fichiers, des photos, du texte ou des liens sur la zone en bas. Tout reste sur cet ordinateur.';

  @override
  String get hiddenNote =>
      'Masqué tant que les aperçus privés sont désactivés sur cet ordinateur.';

  @override
  String get dragNote =>
      'Faites glisser un élément vers une autre appli, ou sur un appareil pour l’envoyer. La barre d’espace affiche un aperçu.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnés',
      one: '$count sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Conserver les copies';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Ce que vous copiez ici ou sur vos autres appareils va aussi dans la zone de dépôt, jusqu’à ce que vous quittiez Ferret. Jamais les mots de passe.',
        'day': 'Ce que vous copiez ici ou sur vos autres appareils va aussi dans la zone de dépôt, pendant un jour. Jamais les mots de passe.',
        'other': 'Ce que vous copiez ici ou sur vos autres appareils va aussi dans la zone de dépôt, pendant 7 jours. Jamais les mots de passe.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Seul ce que vous déposez reste ici. Ferret ne surveille pas votre presse-papiers pour la zone de dépôt.';

  @override
  String get copiesFor => 'Conserver';

  @override
  String get copiesForTooltip =>
      'Durée de conservation des copies dans la zone de dépôt. Ce que vous déposez reste jusqu’à ce que vous le retiriez.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Jusqu’à la fermeture',
        'day': '1 jour',
        'other': '7 jours',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Jusqu’à ce que vous quittiez Ferret',
        'day': 'Pendant un jour',
        'other': 'Pendant 7 jours',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Conserve les copies';

  @override
  String get summaryDropped => 'Seulement ce que vous déposez';

  @override
  String get back => 'Retour';

  @override
  String get reachTitle => 'Pendant le glissement';

  @override
  String get springOpen => 'Ouvrir au survol';

  @override
  String get springOpenBody =>
      'Maintenez un élément glissé sur l’icône de la barre des menus et Ferret s’ouvre sur la zone de dépôt, après le délai d’ouverture par survol de votre Mac.';

  @override
  String get boxOnDrag => 'Zone flottante';

  @override
  String get boxOnDragBody =>
      'Une petite zone apparaît sur le côté de l’écran pendant que vous faites glisser des fichiers ou des photos. Maintenez fn pour l’éviter une fois.';

  @override
  String get boxShows => 'Apparaît';

  @override
  String get boxShowsTooltip =>
      'Quand la zone apparaît : quand votre glissement approche du bord de l’écran, ou dès que vous commencez à glisser.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Au bord',
        'other': 'Tout de suite',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Quand je glisse vers le bord',
        'other': 'Dès que je glisse',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Secouer pour afficher';

  @override
  String get shakeBody =>
      'Secouez le pointeur pendant un glissement et la zone de dépôt apparaît juste à côté.';

  @override
  String get sensitivity => 'Sensibilité';

  @override
  String get sensitivityTooltip =>
      'Force de secousse nécessaire. Élevée demande le moins.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Faible',
        'normal': 'Normale',
        'other': 'Élevée',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Maintenir ⇧ à la place';

  @override
  String get shiftSummonsBody =>
      'Maintenez ⇧ pendant un glissement pour afficher la zone sans secouer.';

  @override
  String get ignoredTitle => 'Ignorer les glissements depuis';

  @override
  String get ignoredNone =>
      'Aucune appli. Les glissements de toutes les applis peuvent afficher la zone.';

  @override
  String get ignoredAdd => 'Ajouter une appli';

  @override
  String get ignoredAddTooltip =>
      'Choisissez une appli ouverte dont les glissements n’affichent jamais la zone.';

  @override
  String ignoredRemove(String app) {
    return 'Ne plus ignorer $app';
  }

  @override
  String get iconDropTitle => 'Dépôt sur l’icône';

  @override
  String get iconDropTooltip =>
      'Ce qui se passe quand vous relâchez sur l’icône de la barre des menus sans attendre qu’elle s’ouvre.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Dernier appareil',
        'shelf': 'Zone de dépôt',
        'other': 'Demander',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Envoyer à mon dernier appareil',
        'shelf': 'Mettre dans la zone de dépôt',
        'other': 'Demander à chaque fois',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Les fichiers vont à votre seul appareil connecté, ou à celui utilisé en dernier, avec 3 secondes pour annuler. Le texte et les liens vont dans la zone de dépôt.',
        'shelf':
            'Tout ce que vous déposez reste sur ce Mac, dans la zone de dépôt.',
        'other': 'Ferret s’ouvre dès que votre glissement atteint l’icône, pour que vous choisissiez un appareil ou la zone de dépôt.',
      },
    );
    return '$_temp0';
  }
}
