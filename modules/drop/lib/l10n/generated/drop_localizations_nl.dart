// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class DropLocalizationsNl extends DropLocalizations {
  DropLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Bestanden';

  @override
  String get cardEmpty =>
      'Sleep bestanden hierheen om ze naar je apparaten te sturen.';

  @override
  String get cardEmptyPhone =>
      'Stuur foto’s en bestanden naar je andere apparaten.';

  @override
  String get otherApps => 'Laat andere telefoons je bestanden sturen';

  @override
  String get sendFiles => 'Bestanden sturen';

  @override
  String activityFrom(String what, String device) {
    return '$what van $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what naar $device';
  }

  @override
  String get activityText => 'Tekst';

  @override
  String activitySavedTo(String folder) {
    return 'Bewaard in $folder';
  }

  @override
  String get activitySaved => 'Bewaard';

  @override
  String get activitySent => 'Verstuurd';

  @override
  String activityProgress(String done, String total) {
    return '$done van $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done van $total · nog $eta';
  }

  @override
  String get activityWaiting => 'Wachten op antwoord…';

  @override
  String activityOffer(String device) {
    return '$device wil iets sturen';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Toon in Finder';

  @override
  String get guestTitle => 'Een bestand ontvangen met Quick Share of LocalSend';

  @override
  String get guestTitleLocalSend => 'Een bestand ontvangen met LocalSend';

  @override
  String get guestBody =>
      'Iemand die niet gekoppeld is, kan hier één bestand sturen met Quick Share, LocalSend of Ferret. Verder ziet diegene hier niets. Sluit na 10 minuten of zodra het bestand binnen is.';

  @override
  String get guestBodyLocalSend =>
      'Iemand die niet gekoppeld is, kan hier één bestand sturen met LocalSend of Ferret. Verder ziet diegene hier niets. Sluit na 10 minuten of zodra het bestand binnen is.';

  @override
  String get guestBodyFerret =>
      'Iemand die niet gekoppeld is, kan hier één bestand sturen met Ferret. Verder ziet diegene hier niets. Sluit na 10 minuten of zodra het bestand binnen is.';

  @override
  String get guestBodyQuickShare =>
      'Iemand die niet gekoppeld is, kan hier één bestand sturen met Quick Share of Ferret. Verder ziet diegene hier niets. Sluit na 10 minuten of zodra het bestand binnen is.';

  @override
  String get guestTitleQuickShare => 'Een bestand ontvangen met Quick Share';

  @override
  String get guestTitleFerret => 'Een bestand ontvangen met Ferret';

  @override
  String get guestAction => 'Eén keer toestaan';

  @override
  String get guestWaiting =>
      'Open voor één bestand van een gast. Op het apparaat van de gast kiest die de naam hieronder, en jij zegt eerst ja. Sluit zodra het bestand binnen is.';

  @override
  String get guestUnseen =>
      'Zie je het niet verschijnen? Wifi in hotels en voor gasten houdt apparaten vaak gescheiden. Probeer de hotspot van een telefoon.';

  @override
  String get clearFinished => 'Voltooide wissen';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Tekst';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Wachten tot $device accepteert…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device wil dit sturen';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'Naar $device · $done van $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'Van $device · $done van $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/s · nog $eta';
  }

  @override
  String get statusVerifying => 'Bestand controleren…';

  @override
  String statusSent(String device) {
    return 'Verstuurd naar $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Bewaard ✓ · van $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'Van $device';
  }

  @override
  String get statusCancelled => 'Geannuleerd';

  @override
  String get statusDeclined => 'Geweigerd';

  @override
  String failureDeclined(String device) {
    return '$device heeft geweigerd.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device heeft niet op tijd geantwoord.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device is offline gegaan. Het gaat verder zodra $device terug is.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device is offline gegaan. Het gaat verder zodra $device terug is.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'Gepauzeerd bij $done van $total. Het gaat verder zodra $device terug is.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Wachten op $device. Het gaat verder zodra $device terug is.';
  }

  @override
  String noticePaused(String device) {
    return 'Gepauzeerd met $device';
  }

  @override
  String get actionTryNow => 'Nu proberen';

  @override
  String failureNotConnected(String device) {
    return '$device is niet verbonden. Open Ferret op $device en probeer het hier opnieuw.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device heeft een nieuwere versie van Ferret nodig om bestanden te ontvangen.';
  }

  @override
  String get failureStorage =>
      'Kon het bestand niet bewaren. Controleer de vrije ruimte en de ontvangstmap.';

  @override
  String failureStorageSending(String device) {
    return '$device kon het bestand niet bewaren. Misschien is er geen ruimte meer.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Niet genoeg ruimte voor $name: $needed nodig, $free vrij';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device heeft geen ruimte meer: $needed nodig, $free vrij';
  }

  @override
  String get actionStorageSettings => 'Instellingen openen';

  @override
  String get failureChecksum =>
      'Het bestand is beschadigd aangekomen. Probeer het opnieuw te versturen.';

  @override
  String get failureSourceChanged =>
      'Het bestand is gewijzigd of verplaatst tijdens het versturen. Verstuur het opnieuw.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device heeft geannuleerd.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device weet niet meer van deze overdracht. Verstuur het opnieuw.';
  }

  @override
  String failureProtocol(String device) {
    return 'Er ging iets mis met $device. Probeer het opnieuw om verder te gaan.';
  }

  @override
  String get actionOpen => 'Open';

  @override
  String get actionReveal => 'Toon in map';

  @override
  String get actionRetry => 'Opnieuw proberen';

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get actionAccept => 'Accepteren';

  @override
  String get actionDecline => 'Weigeren';

  @override
  String get actionCopy => 'Kopiëren';

  @override
  String get actionDismiss => 'Sluiten';

  @override
  String noticeSending(String device) {
    return 'Versturen naar $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Ontvangen van $device';
  }

  @override
  String noticeSent(String device) {
    return 'Verstuurd naar $device';
  }

  @override
  String noticeText(String device) {
    return 'Tekst van $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Overdracht met $device gestopt';
  }

  @override
  String noticeOffer(String device) {
    return '$device wil je iets sturen';
  }

  @override
  String get noticeNoDevice => 'Geen apparaat om naar te sturen';

  @override
  String get noticeNoDeviceBody =>
      'Open Ferret op een van je apparaten en probeer het opnieuw.';

  @override
  String get noticeNothing => 'Niets om te sturen';

  @override
  String get noticeNothingBody =>
      'Mappen kunnen nog niet worden verstuurd. Kies in plaats daarvan de bestanden erin.';

  @override
  String get pickerTitle => 'Naar welk apparaat sturen?';

  @override
  String get settingsReceiveFolder => 'Ontvangstmap';

  @override
  String get settingsChange => 'Wijzigen…';

  @override
  String get settingsUseDefault => 'Standaard gebruiken';

  @override
  String get settingsFolderName => 'Mapnaam in Downloads';

  @override
  String get settingsSave => 'Bewaren';

  @override
  String get settingsAutoAccept => 'Accepteren van mijn apparaten';

  @override
  String get settingsAutoAcceptBody =>
      'Bestanden van je gekoppelde apparaten gaan direct naar de ontvangstmap. Zet dit uit om elk bestand zelf goed te keuren.';

  @override
  String failurePinRequired(String device) {
    return '$device vraagt om een pincode. Vraag die aan de eigenaar en vul hem in.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Te veel verkeerde pincodes voor $device. Wacht even en probeer het opnieuw.';
  }

  @override
  String failureBusy(String device) {
    return '$device is bezig met een andere overdracht. Probeer het opnieuw als die klaar is.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Kon $device niet bereiken. Houd op $device LocalSend open, op hetzelfde wifinetwerk.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device is niet het apparaat dat het zei te zijn. Er is niets verstuurd.';
  }

  @override
  String get actionEnterPin => 'Pincode invoeren';

  @override
  String pinTitle(String device) {
    return 'Pincode voor $device';
  }

  @override
  String get pinLabel => 'Pincode';

  @override
  String get pinSend => 'Versturen';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Certificaatcode $fingerprint';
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
      other: '$count meer',
    );
    return '$names en $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device is niet met Ferret gekoppeld. Accepteer alleen als je het verwacht.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Zoeken naar LocalSend-apparaten…';

  @override
  String get pickerNoLocalSend =>
      'Geen LocalSend-apparaten gevonden. Open LocalSend op het andere apparaat, op hetzelfde wifinetwerk.';

  @override
  String get pickerNoDevices => 'Geen van je apparaten is verbonden.';

  @override
  String get pickerSearchAgain => 'Opnieuw zoeken';

  @override
  String get pickerLinkTitle => 'Naar welk apparaat de link sturen?';

  @override
  String get pickerOpenTitle => 'Of open hem daar';

  @override
  String pickerOpenOn(String device) {
    return 'Openen op $device';
  }

  @override
  String noticeGone(String device) {
    return 'Kon $device niet vinden';
  }

  @override
  String noticeGoneBody(String device) {
    return 'Open LocalSend op $device en verstuur opnieuw.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Laat apparaten met de LocalSend-app hier naartoe sturen.';

  @override
  String get receiveStarting => 'Aanzetten…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Zichtbaar als $alias · nog $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Zichtbaar als $alias · blijft aan';
  }

  @override
  String get receiveCannotListen =>
      'Kon niet starten. Een firewall of een andere app blokkeert het misschien.';

  @override
  String get receiveNoIdentity =>
      'Kon dit apparaat niet voorbereiden voor LocalSend.';

  @override
  String get receiveTurnOn => '10 min toestaan';

  @override
  String get receiveTryAgain => 'Opnieuw proberen';

  @override
  String get receiveStop => 'Stoppen';

  @override
  String get settingsLocalSend => 'Samenwerken met LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Stuur bestanden naar apparaten met de LocalSend-app, en ontvang van ze als je het aanzet. Elk bestand van LocalSend vraagt eerst toestemming.';

  @override
  String get settingsReceiveAlways => 'Altijd ontvangen van LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Houdt dit apparaat zichtbaar voor LocalSend-apparaten op je netwerk, ook na een herstart. Als het uit staat, is het 10 minuten zichtbaar als je erom vraagt.';

  @override
  String failureConnectionLost(String device) {
    return 'De verbinding met $device is verbroken. Verstuur het opnieuw vanaf $device.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Er ging iets mis met $device. Verstuur het opnieuw vanaf $device.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'Pincode $pin. Die moet overeenkomen met die op $device.';
  }

  @override
  String noticePin(String pin) {
    return 'Pincode $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Code $code. Deze moet overeenkomen met die op $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Code $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Controleer of $device code $code toont.';
  }

  @override
  String get pickerGuest => 'Ferret, niet gekoppeld';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Laat Android-telefoons zonder Ferret hier naartoe sturen.';

  @override
  String get quickShareFinishing =>
      'Niet meer zichtbaar. Overdracht wordt afgerond…';

  @override
  String get quickShareCannotAdvertise =>
      'Kon niet zichtbaar worden. Een firewall of VPN blokkeert het misschien.';

  @override
  String get quickShareTurnOn => '10 min tonen';

  @override
  String get settingsQuickShare => 'Samenwerken met Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Android-telefoons kunnen met Quick Share bestanden naar dit apparaat sturen zolang jij het zichtbaar maakt. Elk bestand vraagt eerst toestemming.';

  @override
  String get healthOk => 'Nog niets verstuurd';

  @override
  String healthArrive(String folder) {
    return 'Komen aan in $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name heeft het laatste ontvangen dat je hebt gestuurd';
  }

  @override
  String healthLastReceived(String name) {
    return 'Het laatste dat $name stuurde, is aangekomen';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name heeft het laatste dat je stuurde geweigerd';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Je hebt het laatste dat $name stuurde geweigerd';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name heeft de laatste overdracht geannuleerd';
  }

  @override
  String get healthCancelledHere => 'Je hebt de laatste overdracht geannuleerd';

  @override
  String healthNoAnswerThere(String name) {
    return '$name heeft de laatste keer niet geantwoord';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Het laatste dat $name stuurde, is niet op tijd geaccepteerd';
  }

  @override
  String get healthSendAgain => 'Verstuur de bestanden opnieuw vanaf hier.';

  @override
  String healthSendAgainThere(String name) {
    return 'Verstuur de bestanden opnieuw vanaf $name.';
  }

  @override
  String summaryFolder(String folder) {
    return 'Naar $folder';
  }

  @override
  String get summaryOff => 'Uit';

  @override
  String get summaryAlwaysReceives => 'Ontvangt altijd';

  @override
  String get summaryReceivingNow => 'Ontvangt nu';

  @override
  String get summaryReceivesOnAsk => 'Ontvangt als je het toestaat';

  @override
  String get summaryCannotReceive => 'Kan nu niet ontvangen';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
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
      other: '$hours u',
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
    return 'Sleep bestanden hierheen om ze naar $device te sturen.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Kies foto’s en bestanden om naar $device te sturen.';
  }

  @override
  String get filesChoose => 'Bestanden kiezen…';

  @override
  String filesOffline(String device) {
    return '$device is niet verbonden. Stuur bestanden zodra het apparaat verbonden is.';
  }

  @override
  String get filesRecent => 'Verstuurd en ontvangen';

  @override
  String filesNone(String device) {
    return 'Bestanden die je naar $device stuurt, en die het naar jou stuurt, verschijnen hier.';
  }

  @override
  String get back => 'Terug';

  @override
  String progressWeak(String progress) {
    return 'Zwakke verbinding · $progress';
  }

  @override
  String get actionTryAll => 'Alles opnieuw proberen';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret op $device is te oud voor mappen. Werk het bij, of stuur de bestanden.';
  }

  @override
  String get actionSendLoose => 'Bestanden sturen';

  @override
  String get filesChooseFolder => 'Map kiezen…';

  @override
  String get sendFolder => 'Map sturen';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total bestanden',
      one: '1 bestand',
    );
    return '$done van $_temp0';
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
      other: '$count links of speciale bestanden overgeslagen',
      one: '1 link of speciaal bestand overgeslagen',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'Bestanden › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze iPad',
        'other': 'deze iPhone',
      },
    );
    return 'Laat Ferret open staan op $_temp0 terwijl ze versturen.';
  }

  @override
  String get heldTitle =>
      'Versturen wat binnenkwam terwijl Ferret vergrendeld was?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Er zijn $count items met Ferret gedeeld terwijl het vergrendeld was.',
      one: 'Er is 1 item met Ferret gedeeld terwijl het vergrendeld was.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Versturen';

  @override
  String get heldDiscard => 'Weggooien';
}
