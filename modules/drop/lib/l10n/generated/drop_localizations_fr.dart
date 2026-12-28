// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class DropLocalizationsFr extends DropLocalizations {
  DropLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get title => 'Fichiers';

  @override
  String get cardEmpty =>
      'Déposez des fichiers ici pour les envoyer à vos appareils.';

  @override
  String get cardEmptyPhone =>
      'Envoyez des photos et des fichiers à vos autres appareils.';

  @override
  String get otherApps =>
      'Laisser d’autres téléphones vous envoyer des fichiers';

  @override
  String get sendFiles => 'Envoyer des fichiers';

  @override
  String activityFrom(String what, String device) {
    return '$what de $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what pour $device';
  }

  @override
  String get activityText => 'Texte';

  @override
  String activitySavedTo(String folder) {
    return 'Enregistré dans $folder';
  }

  @override
  String get activitySaved => 'Enregistré';

  @override
  String get activitySent => 'Envoyé';

  @override
  String activityProgress(String done, String total) {
    return '$done sur $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done sur $total · $eta restantes';
  }

  @override
  String get activityWaiting => 'En attente d’une réponse…';

  @override
  String activityOffer(String device) {
    return '$device veut envoyer';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Afficher dans le Finder';

  @override
  String get guestTitle => 'Recevoir un fichier avec Quick Share ou LocalSend';

  @override
  String get guestTitleLocalSend => 'Recevoir un fichier avec LocalSend';

  @override
  String get guestBody =>
      'Quelqu’un de non associé peut envoyer un fichier ici avec Quick Share, LocalSend ou Ferret. Il ne voit rien d’autre ici. Se ferme après 10 minutes ou dès que le fichier arrive.';

  @override
  String get guestBodyLocalSend =>
      'Quelqu’un de non associé peut envoyer un fichier ici avec LocalSend ou Ferret. Il ne voit rien d’autre ici. Se ferme après 10 minutes ou dès que le fichier arrive.';

  @override
  String get guestBodyFerret =>
      'Quelqu’un de non associé peut envoyer un fichier ici avec Ferret. Il ne voit rien d’autre ici. Se ferme après 10 minutes ou dès que le fichier arrive.';

  @override
  String get guestBodyQuickShare =>
      'Quelqu’un de non associé peut envoyer un fichier ici avec Quick Share ou Ferret. Il ne voit rien d’autre ici. Se ferme après 10 minutes ou dès que le fichier arrive.';

  @override
  String get guestTitleQuickShare => 'Recevoir un fichier avec Quick Share';

  @override
  String get guestTitleFerret => 'Recevoir un fichier avec Ferret';

  @override
  String get guestAction => 'Autoriser une fois';

  @override
  String get guestWaiting =>
      'Ouvert pour un fichier d’un invité. Sur son appareil, il choisit le nom ci-dessous, et vous acceptez d’abord. Se ferme dès que le fichier arrive.';

  @override
  String get guestUnseen =>
      'Vous n’apparaissez pas chez lui ? Le Wi-Fi d’un hôtel ou d’invités sépare souvent les appareils. Essayez le partage de connexion d’un téléphone.';

  @override
  String get clearFinished => 'Effacer les terminés';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Texte';

  @override
  String statusWaitingOutgoing(String device) {
    return 'En attente de l’acceptation de $device…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device veut envoyer ceci';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'Vers $device · $done sur $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'De $device · $done sur $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/s · $eta restantes';
  }

  @override
  String get statusVerifying => 'Vérification du fichier…';

  @override
  String statusSent(String device) {
    return 'Envoyé à $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Enregistré ✓ · de $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'De $device';
  }

  @override
  String get statusCancelled => 'Annulé';

  @override
  String get statusDeclined => 'Refusé';

  @override
  String failureDeclined(String device) {
    return '$device a refusé.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device n’a pas répondu à temps.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device est hors connexion. La réception reprendra dès que $device sera de retour.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device est hors connexion. L’envoi reprendra dès que $device sera de retour.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'En pause à $done sur $total. Reprend dès que $device est de retour.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'En attente de $device. L’envoi partira dès que $device sera de retour.';
  }

  @override
  String noticePaused(String device) {
    return 'En pause avec $device';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file : $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device n’est pas connecté. Sur $device : ouvrez Ferret, puis réessayez ici.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device a besoin d’une version plus récente de Ferret pour recevoir des fichiers.';
  }

  @override
  String get failureStorage =>
      'Impossible d’enregistrer le fichier. Vérifiez l’espace libre et le dossier de réception.';

  @override
  String failureStorageSending(String device) {
    return '$device n’a pas pu enregistrer le fichier. Il manque peut-être de l’espace.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Pas assez d’espace pour $name : $needed nécessaires, $free libres';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device manque d’espace : $needed nécessaires, $free libres';
  }

  @override
  String get actionStorageSettings => 'Ouvrir les paramètres';

  @override
  String get failureChecksum => 'Le fichier est arrivé endommagé.';

  @override
  String get failureSourceChanged =>
      'Le fichier a été modifié ou déplacé pendant l’envoi.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device a annulé.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device a perdu la trace de ce transfert. Envoyez-le à nouveau.';
  }

  @override
  String failureProtocol(String device) {
    return 'Un problème est survenu avec $device.';
  }

  @override
  String get actionOpen => 'Ouvrir';

  @override
  String get actionReveal => 'Afficher dans le dossier';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionResume => 'Reprendre';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionAccept => 'Accepter';

  @override
  String get actionDecline => 'Refuser';

  @override
  String get actionCopy => 'Copier';

  @override
  String get actionDismiss => 'Ignorer';

  @override
  String noticeSending(String device) {
    return 'Envoi à $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Réception de $device';
  }

  @override
  String noticeSent(String device) {
    return 'Envoyé à $device';
  }

  @override
  String noticeText(String device) {
    return 'Texte de $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Le transfert avec $device s’est arrêté';
  }

  @override
  String noticeOffer(String device) {
    return '$device veut vous envoyer quelque chose';
  }

  @override
  String get noticeNoDevice => 'Aucun appareil pour l’envoi';

  @override
  String get noticeNoDeviceBody =>
      'Ouvrez Ferret sur l’un de vos appareils, puis réessayez.';

  @override
  String get noticeNothing => 'Rien à envoyer';

  @override
  String get noticeNothingBody =>
      'Les dossiers ne peuvent pas encore être envoyés. Choisissez plutôt les fichiers qu’ils contiennent.';

  @override
  String get pickerTitle => 'Envoyer à quel appareil ?';

  @override
  String get settingsReceiveFolder => 'Dossier de réception';

  @override
  String get settingsChange => 'Modifier…';

  @override
  String get settingsUseDefault => 'Utiliser celui par défaut';

  @override
  String get settingsFolderName => 'Nom du dossier dans Téléchargements';

  @override
  String get settingsSave => 'Enregistrer';

  @override
  String get settingsAutoAccept => 'Accepter depuis mes appareils';

  @override
  String get settingsAutoAcceptBody =>
      'Les fichiers de vos appareils associés vont directement dans le dossier de réception. Désactivez cette option pour valider chacun d’eux.';

  @override
  String failurePinRequired(String device) {
    return '$device demande un code PIN. Demandez-le à son propriétaire, puis saisissez-le.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Trop de codes PIN erronés pour $device. Patientez un instant, puis réessayez.';
  }

  @override
  String failureBusy(String device) {
    return '$device est occupé avec un autre transfert. Réessayez quand il sera terminé.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Impossible de joindre $device. Sur $device : gardez LocalSend ouvert, sur le même Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device n’est pas l’appareil qu’il prétendait être. Rien n’a été envoyé.';
  }

  @override
  String get actionEnterPin => 'Saisir le code PIN';

  @override
  String pinTitle(String device) {
    return 'Code PIN de $device';
  }

  @override
  String get pinLabel => 'Code PIN';

  @override
  String get pinSend => 'Envoyer';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Empreinte $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres',
      one: '$count autre',
    );
    return '$names et $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device n’est pas associé à Ferret. N’acceptez que si vous l’attendiez.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Recherche d’appareils LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'Aucun appareil LocalSend trouvé. Sur l’autre appareil : ouvrez LocalSend, sur le même Wi-Fi.';

  @override
  String get pickerNoDevices => 'Aucun de vos appareils n’est connecté.';

  @override
  String get pickerSearchAgain => 'Chercher à nouveau';

  @override
  String get pickerLinkTitle => 'Envoyer le lien à quel appareil ?';

  @override
  String get pickerOpenTitle => 'Ou l’ouvrir là-bas';

  @override
  String pickerOpenOn(String device) {
    return 'Ouvrir sur $device';
  }

  @override
  String noticeGone(String device) {
    return 'Impossible de trouver $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'Sur $device : ouvrez LocalSend, puis envoyez à nouveau.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Laisser les appareils avec l’appli LocalSend envoyer ici.';

  @override
  String get receiveStarting => 'Activation…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Visible sous le nom $alias · $time restantes';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Visible sous le nom $alias · reste activé';
  }

  @override
  String get receiveCannotListen =>
      'Impossible de démarrer. Un pare-feu ou une autre appli le bloque peut-être.';

  @override
  String get receiveNoIdentity =>
      'Impossible de préparer cet appareil pour LocalSend.';

  @override
  String get receiveTurnOn => 'Autoriser 10 min';

  @override
  String get receiveTryAgain => 'Réessayer';

  @override
  String get receiveStop => 'Arrêter';

  @override
  String get settingsLocalSend => 'Fonctionner avec LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Envoyez des fichiers aux appareils avec l’appli LocalSend, et recevez-en d’eux quand vous l’activez. Chaque fichier de LocalSend demande d’abord votre accord.';

  @override
  String get settingsReceiveAlways => 'Toujours recevoir depuis LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Garde cet appareil visible pour les appareils LocalSend de votre réseau, même après un redémarrage. Désactivé, il est visible 10 minutes quand vous le demandez.';

  @override
  String failureConnectionLost(String device) {
    return 'La connexion avec $device a été perdue. Sur $device : envoyez à nouveau.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Un problème est survenu avec $device. Sur $device : envoyez à nouveau.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'Code PIN $pin. Il doit correspondre à celui de $device.';
  }

  @override
  String noticePin(String pin) {
    return 'Code PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Code $code. Il doit correspondre à celui de $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Code $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Vérifiez que $device affiche le code $code.';
  }

  @override
  String get pickerGuest => 'Ferret, non associé';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Laisser les téléphones Android sans Ferret envoyer ici.';

  @override
  String get quickShareFinishing => 'N’est plus visible. Fin d’un transfert…';

  @override
  String get quickShareCannotAdvertise =>
      'Impossible de devenir visible. Un pare-feu ou un VPN le bloque peut-être.';

  @override
  String get quickShareTurnOn => 'Afficher 10 min';

  @override
  String get settingsQuickShare => 'Fonctionner avec Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Les téléphones Android peuvent envoyer des fichiers à cet appareil avec Quick Share tant que vous le rendez visible. Chaque fichier demande d’abord votre accord.';

  @override
  String get healthOk => 'Rien d’envoyé pour l’instant';

  @override
  String healthArrive(String folder) {
    return 'Arrivent dans $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name a reçu le dernier envoi';
  }

  @override
  String healthLastReceived(String name) {
    return 'Le dernier envoi de $name est arrivé';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name a refusé votre dernier envoi';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Vous avez refusé le dernier envoi de $name';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name a annulé le dernier transfert';
  }

  @override
  String get healthCancelledHere => 'Vous avez annulé le dernier transfert';

  @override
  String healthNoAnswerThere(String name) {
    return '$name n’a pas répondu à votre dernier envoi';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Le dernier envoi de $name n’a pas été accepté à temps';
  }

  @override
  String get healthSendAgain => 'Envoyez à nouveau les fichiers d’ici.';

  @override
  String healthSendAgainThere(String name) {
    return 'Sur $name : envoyez à nouveau les fichiers.';
  }

  @override
  String summaryFolder(String folder) {
    return 'Vers $folder';
  }

  @override
  String get summaryOff => 'Désactivé';

  @override
  String get summaryAlwaysReceives => 'Reçoit toujours';

  @override
  String get summaryReceivingNow => 'Réception en cours';

  @override
  String get summaryReceivesOnAsk => 'Reçoit quand vous l’autorisez';

  @override
  String get summaryCannotReceive => 'Ne peut pas recevoir pour l’instant';

  @override
  String sizeBytes(String value) {
    return '$value o';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value Ko';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value Mo';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value Go';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return 'Déposez des fichiers ici pour les envoyer à $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Choisissez des photos et des fichiers à envoyer à $device.';
  }

  @override
  String get filesChoose => 'Choisir des fichiers…';

  @override
  String filesOffline(String device) {
    return '$device n’est pas connecté. Envoyez-lui des fichiers dès qu’il le sera.';
  }

  @override
  String get filesRecent => 'Envoyés et reçus';

  @override
  String filesNone(String device) {
    return 'Les fichiers que vous envoyez à $device, et ceux qu’il vous envoie, apparaissent ici.';
  }

  @override
  String get back => 'Retour';

  @override
  String progressWeak(String progress) {
    return 'Connexion faible · $progress';
  }

  @override
  String get actionTryAll => 'Tout réessayer';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret sur $device est trop ancien pour les dossiers. Mettez-le à jour, ou envoyez les fichiers.';
  }

  @override
  String get actionSendLoose => 'Envoyer les fichiers';

  @override
  String get filesChooseFolder => 'Choisir un dossier…';

  @override
  String get sendFolder => 'Envoyer un dossier';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total fichiers',
      one: '1 fichier',
    );
    return '$done sur $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liens ou fichiers spéciaux ignorés',
      one: '1 lien ou fichier spécial ignoré',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'Fichiers › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'cet iPad',
        'other': 'cet iPhone',
      },
    );
    return 'Gardez Ferret ouvert sur $_temp0 pendant l’envoi.';
  }

  @override
  String get heldTitle =>
      'Envoyer ce qui est arrivé pendant que Ferret était verrouillé ?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments ont été partagés avec Ferret pendant qu’il était verrouillé.',
      one:
          '1 élément a été partagé avec Ferret pendant qu’il était verrouillé.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Envoyer';

  @override
  String get heldDiscard => 'Ignorer';
}
