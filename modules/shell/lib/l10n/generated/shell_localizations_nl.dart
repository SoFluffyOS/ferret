// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class ShellLocalizationsNl extends ShellLocalizations {
  ShellLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Je apparaten';

  @override
  String get homeNearby => 'In de buurt';

  @override
  String get homePairDevice => 'Apparaat toevoegen';

  @override
  String get deviceConnected => 'Verbonden';

  @override
  String get deviceOffline => 'Niet verbonden';

  @override
  String get deviceReconnecting => 'Opnieuw verbinden…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Verbonden · zwakke verbinding';

  @override
  String get deviceNeedsAttention => 'Verbonden, aandacht nodig';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Uit';

  @override
  String get spokenWarning => 'Aandacht nodig';

  @override
  String get spokenProblem => 'Probleem';

  @override
  String get spokenChecking => 'Controleren';

  @override
  String get deviceConnectsWhenOpen => 'Verbindt zodra Ferret erop open is';

  @override
  String get pairTitle => 'Apparaat toevoegen';

  @override
  String get pairShowCode => 'Koppelen met een QR-code';

  @override
  String get pairShowCodeShort => 'QR-code gebruiken';

  @override
  String get pairEnterCode => 'Andere manieren';

  @override
  String get pairIphoneBody =>
      'Je computer verschijnt onder In de buurt zolang Ferret op beide open is. Niet te zien? Open Ferret op je computer, klik op + en daarna op Koppelen met een QR-code. Scan de code hier of met de Camera-app.';

  @override
  String get pairShowCodeBody =>
      'Open Ferret op je telefoon, tik op + en daarna op Koppelen met een QR-code.';

  @override
  String get pairCopyLink => 'Link kopiëren';

  @override
  String get pairLinkCopied => 'Gekopieerd';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return 'Verloopt over $_temp0';
  }

  @override
  String get pairNewCode => 'Nieuwe code';

  @override
  String get pairLinkLabel => 'Plak een link';

  @override
  String get pairLinkHint => 'Plak een ferret://pair-link';

  @override
  String get pairLinkInvalid => 'Dat is geen Ferret-koppellink.';

  @override
  String get pairAddressLabel => 'Adres van het andere apparaat';

  @override
  String get pairAddressHint => 'bijv. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Controleer of je andere apparaat deze code toont en tik daar op Koppelen.';

  @override
  String get pairWaiting => 'Wachten op je andere apparaat…';

  @override
  String pairSuccess(String device) {
    return 'Gekoppeld met $device';
  }

  @override
  String get pairFailedUnreachable =>
      'Geen verbinding met dat apparaat. Zet beide op hetzelfde wifinetwerk en probeer het opnieuw.';

  @override
  String get pairFailedUnreachableIphone =>
      'Geen verbinding met die computer. Controleer of beide op hetzelfde wifinetwerk zitten en of Ferret in Instellingen het lokale netwerk mag gebruiken.';

  @override
  String get pairFailedRejected => 'Je andere apparaat zei: niet nu.';

  @override
  String get pairFailedExpired =>
      'Die code is verlopen. Klik op je computer op Nieuwe code en scan opnieuw.';

  @override
  String get pairFailedBadProof =>
      'De codes kwamen niet overeen, dus er is niets gekoppeld. Probeer het nog eens, dicht bij het andere apparaat.';

  @override
  String get pairFailedWrongDevice =>
      'Een ander apparaat gaf antwoord. Het koppelen is gestopt om je te beschermen.';

  @override
  String get pairFailedTimedOut => 'Je andere apparaat reageerde niet.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name heeft een nieuwere Ferret. Werk Ferret hier bij en scan opnieuw.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name heeft een nieuwere Ferret nodig. Werk die daar bij en toon de code opnieuw.';
  }

  @override
  String get pairFailedProtocol =>
      'Het koppelen is gestopt voordat het klaar was. Probeer het opnieuw.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Code: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Koppelen met $device?';
  }

  @override
  String promptBody(String device) {
    return 'Koppel alleen als $device dezelfde code toont.';
  }

  @override
  String get promptAccept => 'Koppelen';

  @override
  String get promptReject => 'Niet nu';

  @override
  String deviceIdLine(String id) {
    return 'Apparaat-ID $id';
  }

  @override
  String get deviceActions => 'Acties';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsThisDevice => 'Dit apparaat';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsPrivacyBody =>
      'Wat je deelt, gaat alleen naar apparaten die je hebt gekoppeld, rechtstreeks over je netwerk en end-to-end versleuteld. Geen account, geen cloud, geen telemetrie.';

  @override
  String get settingsQuit => 'Ferret stoppen';

  @override
  String get settingsClose => 'Ferret sluiten';

  @override
  String get settingsCloseTip =>
      'Sluit dit scherm. Ferret blijft op de achtergrond actief, zodat je apparaten verbonden blijven.';

  @override
  String get back => 'Terug';

  @override
  String get cancel => 'Annuleren';

  @override
  String get menuOpen => 'Open Ferret';

  @override
  String get menuOpenWindow => 'Open Ferret-venster';

  @override
  String get homeOpenWindow => 'Open Ferret-venster';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Altijd tonen in het Dock';

  @override
  String get settingsAlwaysInDockBody =>
      'Uit: Ferret staat alleen in het Dock zolang het venster open is.';

  @override
  String get menuPair => 'Apparaat toevoegen…';

  @override
  String get menuSettings => 'Instellingen…';

  @override
  String get menuQuit => 'Ferret stoppen';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Verbonden met $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apparaten verbonden',
      one: '1 apparaat verbonden',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Geen apparaat verbonden';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Versturen naar $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Ontvangen van $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Versturen';

  @override
  String get menubarTipReceiving => 'Ferret · Ontvangen';

  @override
  String get menubarTipDone => 'Ferret · Klaar';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device wil koppelen';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device wil je iets sturen';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verzoeken wachten op je',
      one: '1 verzoek wacht op je',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Gepauzeerd';

  @override
  String get welcomeTitle => 'Je apparaten, samen aan het werk';

  @override
  String get welcomePrivacy =>
      'Geen account. Geen cloud. Blijft op je netwerk.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Zojuist gezien';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
    );
    return '$_temp0 geleden gezien';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '1 uur',
    );
    return '$_temp0 geleden gezien';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '1 dag',
    );
    return '$_temp0 geleden gezien';
  }

  @override
  String get resume => 'Hervatten';

  @override
  String get pause => 'Pauzeren';

  @override
  String get pauseOneHour => 'Synchroniseren 1 uur pauzeren';

  @override
  String get pauseUntilTomorrow => 'Synchroniseren pauzeren tot morgen';

  @override
  String get pauseUntilResume => 'Synchroniseren pauzeren tot ik hervat';

  @override
  String get doctorTitle => 'Verbinding herstellen';

  @override
  String doctorIntro(String device) {
    return 'Uitzoeken waarom $device niet verbonden is.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Deze Mac zit op wifi of kabel',
        'windows': 'Deze pc zit op wifi of kabel',
        'phone': 'Deze telefoon zit op wifi',
        'tablet': 'Deze tablet zit op wifi',
        'other': 'Deze computer zit op wifi of kabel',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'phone': 'Deze telefoon',
        'tablet': 'Deze tablet',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 zit niet op een netwerk. Maak verbinding met wifi of ethernet.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'phone': 'Deze telefoon',
        'tablet': 'Deze tablet',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 gebruikt mobiele data en Ferret heeft wifi nodig om je apparaten te vinden. Maak verbinding met hetzelfde wifinetwerk als je apparaten.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'phone': 'Deze telefoon',
        'tablet': 'Deze tablet',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 gebruikt mobiele data en Ferret heeft wifi nodig om $device te vinden. Maak verbinding met hetzelfde wifinetwerk, of bereik $device via je eigen VPN.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'phone': 'Deze telefoon',
        'tablet': 'Deze tablet',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 gebruikt mobiele data. Ferret probeert $device via je VPN te bereiken.';
  }

  @override
  String doctorVpn(String name) {
    return 'Er staat een VPN aan ($name). Die kan apparaten op je wifinetwerk verbergen. Sta toegang tot het lokale netwerk toe in de VPN-app, of zet de VPN uit. Vraag het op een werkcomputer aan je IT-afdeling.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret gebruikt poort $port, omdat de gebruikelijke poort bezet was. Dat is prima.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device en $_temp0 zaten de vorige keer op hetzelfde wifinetwerk';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device is voor het laatst gezien op een ander netwerk ($address). Zet $device en $_temp0 op hetzelfde wifinetwerk.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Aankloppen bij $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device antwoordde';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device antwoordt niet.';
  }

  @override
  String get doctorAcceptedRunning => 'Verbinden…';

  @override
  String get doctorAcceptedOk => 'Verbonden. Alles in orde.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device antwoordde, maar kent $_temp0 niet meer. Misschien is het gereset of opnieuw geïnstalleerd. Koppel ze opnieuw.';
  }

  @override
  String get doctorFixTryAgain => 'Opnieuw proberen';

  @override
  String get doctorFixConnectByAddress => 'Verbinden via adres';

  @override
  String get doctorFixPairAgain => 'Opnieuw koppelen';

  @override
  String get doctorFixCopy => 'Gegevens kopiëren voor een helper';

  @override
  String get connectTitle => 'Verbinden via adres';

  @override
  String get connectBody =>
      'Open Ferret op het andere apparaat en ga naar Instellingen en Geavanceerd. Typ het adres dat daar staat.';

  @override
  String get stayTitle => 'Verbonden blijven';

  @override
  String get stayBody =>
      'Android stopt apps op de achtergrond om de batterij te sparen. Met deze stappen blijft Ferret verbonden. Het kost ongeveer 1% batterij per dag.';

  @override
  String get stayNotifications =>
      'Sta de melding van Ferret toe, zodat Android Ferret laat draaien.';

  @override
  String get stayNotificationsFix => 'Toestaan';

  @override
  String get stayBattery =>
      'Android kan Ferret op de achtergrond stoppen. Laat het gewoon doorlopen.';

  @override
  String get stayBatteryFix => 'Oplossen';

  @override
  String get stayRestricted =>
      'Het batterijgebruik van Ferret staat op Beperkt, dus Android stopt Ferret zodra je de app verlaat.';

  @override
  String get stayRestrictedSteps =>
      'Open Batterijgebruik van de app en kies Onbeperkt.';

  @override
  String get stayRestrictedFix => 'Oplossen';

  @override
  String get stayStepsXiaomi =>
      'Instellingen → Apps → Apps beheren → Ferret: zet Automatisch starten aan en stel Batterijbesparing in op Geen beperkingen.';

  @override
  String get stayStepsSamsung =>
      'Instellingen → Batterij → Limieten voor achtergrondgebruik → Apps die nooit slapen: voeg Ferret toe.';

  @override
  String get stayStepsOneplus =>
      'Instellingen → Apps → Ferret → Batterijgebruik: zet Achtergrondactiviteit toestaan aan. Vergrendel Ferret daarna in het overzicht van recente apps.';

  @override
  String get stayStepsHuawei =>
      'Instellingen → Batterij → App starten → Ferret: zet Automatisch beheren uit en laat alle drie de schakelaars aan staan.';

  @override
  String get stayStepsOppo =>
      'Instellingen → Apps → Ferret → Batterijgebruik: zet Achtergrondactiviteit toestaan en Automatisch starten toestaan aan.';

  @override
  String get stayStepsVivo =>
      'Instellingen → Batterij → Beheer van achtergrondverbruik → Ferret: sta het toe. Zet ook Automatisch starten voor Ferret aan.';

  @override
  String stayMaker(String maker) {
    return 'Je $maker-telefoon heeft ook een eigen batterijbesparing. Sta Ferret daar toe.';
  }

  @override
  String get stayMakerFix => 'Instellingen openen';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: 'één keer',
    );
    return 'Android heeft Ferret vandaag $_temp0 gestopt.';
  }

  @override
  String stayBootAsk(String device) {
    return 'Ferret starten als $device opnieuw opstart? Anders verbindt het pas als je het opent.';
  }

  @override
  String get stayBootYes => 'Ja';

  @override
  String get stayBootNotNow => 'Niet nu';

  @override
  String get settingsBackground => 'Op de achtergrond';

  @override
  String get settingsKeepRunning => 'Op de achtergrond blijven draaien';

  @override
  String get settingsKeepRunningBody =>
      'Blijft verbonden als Ferret gesloten is. Toont een rustige melding.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet',
        'other': 'telefoon',
      },
    );
    return 'Starten als de $_temp0 opstart';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden sturen naar…',
      one: 'Een bestand sturen naar…',
      zero: 'Bestanden sturen naar…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Zet neer om te sturen';

  @override
  String get dropTilePick => 'Stuur hierheen';

  @override
  String get dropTileOffline => 'Offline';

  @override
  String get dropAllDevices => 'Al mijn apparaten';

  @override
  String get dropNobody => 'Geen apparaat om naar te sturen';

  @override
  String get dropNobodyDetail => 'Open eerst Ferret op je andere apparaat.';

  @override
  String dropSendingTo(String name) {
    return 'Sturen naar $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Gestuurd naar $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Sturen naar $name is mislukt';
  }

  @override
  String get dropFailedDetail =>
      'De bestanden zijn niet verstuurd. Probeer het zo meteen opnieuw.';

  @override
  String get dropAllDevicesName => 'al mijn apparaten';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mappen',
      one: '1 map',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files en $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Tekst sturen naar…';

  @override
  String get dropTitleLink => 'Link openen op…';

  @override
  String get dropKindText => 'Tekst, naar het klembord';

  @override
  String get dropKindLink => 'Link, opent daar';

  @override
  String get dropTryAgain => 'Opnieuw proberen';

  @override
  String get dropResume => 'Hervatten';

  @override
  String get dropClose => 'Sluiten';

  @override
  String get dropCancel => 'Annuleren';

  @override
  String get dropHide => 'Verbergen';

  @override
  String dropSendTo(String name) {
    return 'Sturen naar $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apparaten',
    );
    return 'Sturen naar alle $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Zet neer om te sturen naar $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name is offline';
  }

  @override
  String get scanTitle => 'Scan de code';

  @override
  String get scanBody =>
      'Open Ferret op je computer en kies Koppelen met een QR-code. Richt daarna je camera erop.';

  @override
  String get scanButton => 'Scan de code op je computer';

  @override
  String get scanButtonShort => 'Code scannen';

  @override
  String get scanNotFerret =>
      'Dat is geen Ferret-code. Open Ferret op je computer, klik op + en daarna op Koppelen met een QR-code.';

  @override
  String get scanCameraOff =>
      'Ferret kan de camera niet gebruiken. Sta het toe in Instellingen en kom dan terug.';

  @override
  String get offersTitle => 'Meer doen';

  @override
  String get offersSubtitle =>
      'Extra\'s die je kunt aanzetten. Allemaal optioneel.';

  @override
  String get offersNotNow => 'Niet nu';

  @override
  String get offersNotNowTooltip =>
      'Niet nu. Meer doen blijft in Instellingen staan.';

  @override
  String get offersAllOn =>
      'Alles hier staat aan. Nieuwe extra\'s verschijnen hier.';

  @override
  String get onboardNameLabel => 'Apparaatnaam';

  @override
  String get settingsRename => 'Hernoemen';

  @override
  String get settingsRenameTitle => 'Geef dit apparaat een naam';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Andere accounts op $_temp0 gebruiken ook Ferret. Elk account heeft zijn eigen apparaten.';
  }

  @override
  String get thisDeviceOnlyMe => 'Alleen ik';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Alleen ik gebruik $_temp0. Voorvertoningen verschijnen weer, tenzij je ze voor een apparaat hebt uitgezet, en de naam laat het account weg. Als Ferret hier een ander account hoort, telt het weer als gedeeld.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Luistert op poort $port: een ander account heeft $usual.';
  }

  @override
  String get privateCoverBody => 'Open Ferret om het te zien.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Verborgen op $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Voorvertoningen tonen op $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Meldingen, sms-berichten, bellers en gekopieerde tekst van $device verschijnen op dit scherm. Uit: Ferret meldt alleen dat er iets is binnengekomen. Ze blijven altijd verborgen zolang het scherm vergrendeld is of een ander account voorop staat.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Hier eerst uit, omdat andere accounts op $_temp0 ook Ferret gebruiken.';
  }

  @override
  String settingsAddress(String address) {
    return 'Adres: $address';
  }

  @override
  String get settingsAddressHint =>
      'Kan een ander apparaat dit apparaat niet vinden? Open daarop Apparaat toevoegen, dan Andere manieren, en typ dit adres.';

  @override
  String get deviceWhyLong => 'Waarom verbindt het niet?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Zet de hotspot van deze telefoon aan en maak er verbinding mee vanaf het andere apparaat.',
        'other': 'Probeer de hotspot van je telefoon.',
      },
    );
    return 'Dit wifinetwerk lijkt apparaten van elkaar af te schermen. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Verbinding herstellen';

  @override
  String deviceWhatWorks(String device) {
    return 'Wat werkt met $device';
  }

  @override
  String get deviceDetails => 'Details';

  @override
  String deviceForget(String device) {
    return '$device vergeten';
  }

  @override
  String get deviceForgetShort => 'Vergeten';

  @override
  String deviceForgetConfirmTitle(String device) {
    return '$device vergeten?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device en $_temp0 vergeten elkaar. Je kunt ze altijd weer koppelen.';
  }

  @override
  String get doctorTryAgainPrimary => 'Opnieuw proberen';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Probeer dit:\n1. Open Ferret op $device.\n2. Zet $device en $_temp0 op hetzelfde wifinetwerk.\n3. Gast- en kantoorwifi houden apparaten vaak van elkaar gescheiden. Probeer je wifi thuis of een hotspot van je telefoon.';
  }

  @override
  String get nearbyLooking => 'Zoeken naar je andere apparaat…';

  @override
  String get nearbyNone => 'Nog geen apparaten gevonden.';

  @override
  String get nearbyLookAgain => 'Opnieuw zoeken';

  @override
  String get nearbyPair => 'Koppelen';

  @override
  String nearbyPairWith(String name) {
    return 'Koppelen met $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Verbinden met $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Controleer of $device deze code toont.';
  }

  @override
  String get nearbyTheyMatch => 'Ze komen overeen';

  @override
  String nearbyTapThere(String device) {
    return 'Tik op $device op Koppelen.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Wachten op $device…';
  }

  @override
  String get nearbyTryAgain => 'Opnieuw proberen';

  @override
  String nearbyNoAnswer(String device) {
    return '$device reageerde niet.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device zei: niet nu.';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Geen verbinding met $device. Zitten beide op hetzelfde wifinetwerk?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret kan niet naar je apparaten zoeken';

  @override
  String get nearbyBlockedBody =>
      'Je systeem heeft je toestemming nodig. Sta Ferret toe onder Privacy en beveiliging, Lokaal netwerk.';

  @override
  String get nearbyOpenSettings => 'Instellingen openen';

  @override
  String get pairCantSeeSteps =>
      '1. Open Ferret op het andere apparaat.\n2. Zet beide op hetzelfde wifinetwerk.\n3. Nog steeds niets? Mijn netwerk controleren vertelt je waarom.';

  @override
  String promptAlsoOne(String first) {
    return 'Je wordt ook verbonden met $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Je wordt ook verbonden met $first en $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog $count',
    );
    return 'Je wordt ook verbonden met $first, $second en $_temp0.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'nog $seconds seconden',
      one: 'nog 1 seconde',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device wil koppelen';
  }

  @override
  String get promptNoticeBody => 'Open Ferret om de code te vergelijken.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker wil $device toevoegen aan je apparaten';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Het krijgt wat $asker hier mag gebruiken. Met Niet nu blijft het buiten $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Toevoegen';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device toevoegen aan $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Niet nu';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device buiten $_temp0 houden';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$asker wil $device verwijderen van $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Het is daar van al je apparaten verwijderd. Met Behouden blijft het hier gekoppeld.';

  @override
  String get groupRemove => 'Verwijderen';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device verwijderen van $_temp0';
  }

  @override
  String get groupKeep => 'Behouden';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device gekoppeld houden met $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Open Ferret om te antwoorden.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wijzigingen aan je apparaten wachten op je',
      one: '1 wijziging aan je apparaten wacht op je',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Gekoppeld via $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device is ook verbonden met je andere apparaten.';
  }

  @override
  String get deviceForgetEverywhere => 'Van al mijn apparaten verwijderen';

  @override
  String get deviceForgetEverywhereShort => 'Overal verwijderen';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Alleen op $_temp0 vergeten';
  }

  @override
  String get deviceForgetHereShort => 'Alleen hier vergeten';

  @override
  String get settingsSharePairings =>
      'Eén keer koppelen voor al mijn apparaten';

  @override
  String get settingsSharePairingsBody =>
      'Een apparaat dat je hier koppelt, wordt ook aan je andere apparaten toegevoegd. Als een van die apparaten er een toevoegt of verwijdert, vraagt Ferret hier eerst om jouw akkoord.';

  @override
  String get settingsAlwaysVisible => 'Altijd zichtbaar';

  @override
  String get settingsAlwaysVisibleBody =>
      'Toon dit apparaat op elk wifinetwerk. Uit: het verschijnt alleen waar het je apparaten eerder heeft ontmoet, of terwijl je er een toevoegt. Elders luistert het alleen, en je apparaten vinden het nog steeds.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Dit wifinetwerk houdt apparaten van elkaar gescheiden, dus $_temp0 kan $device niet bereiken. Wifi in cafés, hotels en voor gasten doet dit vaak. Zet beide op je wifi thuis of op de hotspot van je telefoon.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret heeft geen enkel ander apparaat op dit netwerk gehoord. Als het andere apparaat op hetzelfde wifinetwerk zit, houdt dit netwerk apparaten misschien van elkaar gescheiden, zoals wifi in cafés, hotels en voor gasten vaak doet. Zet beide op de hotspot van je telefoon of op een thuisnetwerk.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Op $_temp0 lijkt alles in orde. Open Ferret op $device.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Het netwerk van $_temp0 controleren.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Op $_temp0 lijkt alles in orde. Open Ferret op je andere apparaat, op hetzelfde wifinetwerk.';
  }

  @override
  String get connectAction => 'Dit adres proberen';

  @override
  String get settingsGroupClipboard => 'Klembord';

  @override
  String get settingsGroupFiles => 'Bestanden';

  @override
  String get settingsGroupContinue => 'Verdergaan en media';

  @override
  String get settingsGroupFromPhone => 'Van je telefoon';

  @override
  String get settingsGroupToComputer => 'Naar je computer';

  @override
  String get settingsGroupControl => 'Bediening';

  @override
  String get settingsGroupOtherApps => 'Andere apps';

  @override
  String get settingsOn => 'Aan';

  @override
  String get settingsOff => 'Uit';

  @override
  String settingsCountOn(int on, int total) {
    return '$on van $total aan';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names aan';
  }

  @override
  String get settingsNeedsAttention => 'Aandacht nodig';

  @override
  String get settingsAdvanced => 'Geavanceerd';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageSystem => 'Zelfde als het systeem';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Menu\'s, het icoon in de menubalk en meldingen wisselen van taal de volgende keer dat Ferret start.',
        'other': 'Menu\'s, het icoon in het systeemvak en meldingen wisselen van taal de volgende keer dat Ferret start.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Over · Privacy';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Vrije software onder GPL-3.0. Het protocol is ook open, onder MIT.';

  @override
  String get settingsSponsor => 'Ferret sponsoren';

  @override
  String get settingsSponsorDetail =>
      'Ferret is gratis. Bespaart het je tijd, dan kun je het werk eraan sponsoren op GitHub.';

  @override
  String get settingsDeviceIdLabel => 'Apparaat-ID';

  @override
  String get settingsAddressLabel => 'Adres';

  @override
  String get settingsCheckNetwork => 'Mijn netwerk controleren';

  @override
  String get settingsNothingHere =>
      'Hier valt nog niets in te stellen. Koppel eerst een apparaat.';

  @override
  String get settingsShortcutTitle => 'Open Ferret vanuit elke app';

  @override
  String get settingsClipsShortcutTitle => 'Recent gekopieerd, vanuit elke app';

  @override
  String get settingsClipsShortcutBody =>
      'Druk op deze toetsen in een willekeurige app om te zien wat je het laatst hebt gekopieerd, op welk apparaat ook.';

  @override
  String get settingsShortcutBody =>
      'Druk op deze toetsen in een willekeurige app om het menu van Ferret te openen of te sluiten.';

  @override
  String get settingsShortcutOff => 'Uit';

  @override
  String get settingsShortcutChange => 'Wijzigen';

  @override
  String get settingsShortcutTurnOff => 'Uitzetten';

  @override
  String get settingsShortcutTurnOn => 'Aanzetten';

  @override
  String get settingsShortcutRecording =>
      'Druk op de nieuwe toetsen. Esc annuleert.';

  @override
  String get settingsShortcutTaken =>
      'macOS nam deze toetsen niet over. Probeer andere.';

  @override
  String deviceMay(String device) {
    return '$device mag';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Wat $device mag doen';
  }

  @override
  String get deviceMayChange => 'Wijzigen';

  @override
  String get deviceHow => 'Hoe?';

  @override
  String get deviceFix => 'Oplossen';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return 'Gekoppeld op $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Nog niets te tonen. Laat Ferret open op $device.';
  }

  @override
  String get addDontSee => 'Zie je het niet?';

  @override
  String addShowsAs(String name) {
    return 'Verschijnt als $name';
  }

  @override
  String get qrScanEnough =>
      'Scannen is genoeg, met Ferret of de camera van de telefoon. Je hoeft geen code te vergelijken.';

  @override
  String get qrWaiting => 'Wachten op je telefoon…';

  @override
  String get otherShowQr => 'QR-code tonen';

  @override
  String get otherLinkTitle => 'Met een link';

  @override
  String get otherLinkBody =>
      'Kopieer de link van dit apparaat en open die op het andere, of plak hier de link van het andere apparaat.';

  @override
  String get otherAddressTitle => 'Met een adres';

  @override
  String get otherAddressBody =>
      'Voor netwerken die apparaten van elkaar verbergen. Het adres staat in de Instellingen van Ferret, onder Geavanceerd, op het andere apparaat.';

  @override
  String get otherPairLink => 'Koppelen met link';

  @override
  String get otherPairAddress => 'Koppelen met adres';

  @override
  String get homeMore => 'Meer';

  @override
  String get homeStatusPaused => 'Gepauzeerd';

  @override
  String deviceAttention(String feature) {
    return 'Verbonden · $feature: aandacht nodig';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Tonen';

  @override
  String get devicesPin => 'Bovenaan zetten';

  @override
  String get devicesUnpin => 'Losmaken';

  @override
  String get devicePinned => 'Vastgezet';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count al 30 dagen niet gezien',
      one: '1 al 30 dagen niet gezien',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Verwijderen…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$names verwijderen van $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Al 30 dagen niet gezien. Je andere apparaten houden ze, en je kunt ze altijd weer koppelen.';

  @override
  String get devicesStaleRemove => 'Verwijderen';

  @override
  String get deviceRename => 'Hernoemen…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Naam op $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Alleen $_temp0 gebruikt deze naam. $device houdt zijn eigen naam.';
  }

  @override
  String get deviceRenameSave => 'Bewaren';

  @override
  String get deviceRenameReset => 'Eigen naam gebruiken';

  @override
  String deviceSameName(String name) {
    return 'Een ander apparaat van jou heet ook $name. Geef dit apparaat een naam die je herkent.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Noemt zichzelf $name';
  }

  @override
  String get activityFilterAll => 'Alles';

  @override
  String get sidebarFind => 'Apparaat zoeken';

  @override
  String sidebarNoMatch(String query) {
    return 'Geen apparaat met de naam “$query”';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
      one: '1 offline',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Installeer Ferret ook op je andere apparaat en open het. Het verschijnt hier zodra beide op hetzelfde wifinetwerk zitten.';

  @override
  String get emptyBodyIphone =>
      'Installeer Ferret ook op je computer en open het. Het verschijnt hier zodra beide op hetzelfde wifinetwerk zitten.';

  @override
  String get emptyCantSee => 'Zie je het niet?';

  @override
  String get emptyGetForComputer => 'Ferret voor je computer downloaden';

  @override
  String get welcomeNearbyBody =>
      'Tik op Koppelen naast je andere apparaat. Dat doe je maar één keer.';

  @override
  String get nearbyNotTheOne =>
      'Niet het juiste apparaat? Open Ferret op je andere apparaat.';

  @override
  String get activityTitle => 'Activiteit';

  @override
  String get activitySeeAll => 'Alles tonen';

  @override
  String get activityDismiss => 'Sluiten';

  @override
  String get activityQuickLook => 'Quick Look';

  @override
  String get needsYouTitle => 'Jij bent aan zet';

  @override
  String get activityEmpty => 'Nog niets. Kopieer iets of stuur een bestand.';

  @override
  String get activityNow => 'nu';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count u',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Sleep bestanden naar een apparaat om ze te sturen';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Laat Ferret open om te synchroniseren. $_temp0 pauzeert het anders.';
  }

  @override
  String get footerNobody =>
      'Nu niet verbonden. Open Ferret op je andere apparaat, op hetzelfde wifinetwerk.';

  @override
  String footerPausedUntil(String time) {
    return 'Gepauzeerd tot $time';
  }

  @override
  String get footerPaused => 'Gepauzeerd tot je hervat';

  @override
  String tipCopyHere(String device) {
    return 'Probeer het: kopieer hier iets en plak het op $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Probeer het: kopieer iets op $device en plak het hier.';
  }

  @override
  String get tipDone => 'Dat was het.';

  @override
  String get tipDrag =>
      'Sleep bestanden naar het Ferret-icoon in de menubalk om ze te sturen.';

  @override
  String get tipDismiss => 'Begrepen';

  @override
  String get tipPaste =>
      'Zat van de vraag om te mogen plakken? Instellingen → Ferret → Plakken vanuit andere apps → Toestaan';

  @override
  String get tipPasteOpen => 'Instellingen openen';

  @override
  String get doctorFirewall =>
      'De Windows-firewall blokkeert Ferret misschien.\n1. Klik op Toestaan via firewall en daarna op Ja als Windows het vraagt.\n2. Probeer het opnieuw.\nOf klik op Windows Firewall openen, dan op Instellingen wijzigen, en vink Ferret aan.';

  @override
  String get doctorFixOpenFirewall => 'Windows Firewall openen';

  @override
  String get sidebarHide => 'Zijbalk verbergen';

  @override
  String get sidebarShow => 'Zijbalk tonen';

  @override
  String get activityPaneHide => 'Activiteit verbergen';

  @override
  String get activityPaneShow => 'Activiteit tonen';

  @override
  String get sectionOverview => 'Overzicht';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Bestand';

  @override
  String get menuView => 'Weergave';

  @override
  String get menuDevice => 'Apparaat';

  @override
  String get menuWindow => 'Venster';

  @override
  String get menuSendFiles => 'Bestanden sturen…';

  @override
  String get menuSendClipboard => 'Klembord versturen';

  @override
  String get menuTakePhoto => 'Foto maken';

  @override
  String menuTakePhotoWith(String device) {
    return 'Foto maken met $device';
  }

  @override
  String get menuCloseWindow => 'Sluit venster';

  @override
  String get menuShowSidebar => 'Toon zijbalk';

  @override
  String get menuHideSidebar => 'Verberg zijbalk';

  @override
  String get menuBack => 'Terug';

  @override
  String get menuNextDevice => 'Volgend apparaat';

  @override
  String get menuPreviousDevice => 'Vorig apparaat';

  @override
  String get menuFixConnection => 'Verbinding herstellen…';

  @override
  String get activityPaneNow => 'Nu';

  @override
  String activityPaneRecent(String device) {
    return 'Recent met $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Wat je met $device stuurt en ontvangt, verschijnt hier.';
  }

  @override
  String get menuShowActivityPane => 'Toon activiteitenpaneel';

  @override
  String get menuHideActivityPane => 'Verberg activiteitenpaneel';

  @override
  String get menuForgetDevice => 'Vergeet dit apparaat…';

  @override
  String get activityOpen => 'Open';

  @override
  String sectionOffline(String device, String time) {
    return '$device is offline. Laatst bijgewerkt $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device is offline. Dit stond hier de vorige keer.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall staat aan en blokkeert Ferret totdat je het doorlaat.\n1. Klik op Opdracht kopiëren.\n2. Plak die in een terminal en voer je wachtwoord in.\n3. Probeer het opnieuw.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Opdracht kopiëren';

  @override
  String get doctorFirewallAllowed =>
      'De Windows-firewall laat Ferret toe op privénetwerken. Nog steeds verborgen? Controleer of dit netwerk op Privé staat: Instellingen → Netwerk en internet → je wifinetwerk.';

  @override
  String get doctorFixAllowFirewall => 'Toestaan via firewall';

  @override
  String get traySendClipboard => 'Klembord naar mijn apparaten sturen';

  @override
  String get trayStillRunningTitle => 'Ferret draait nog';

  @override
  String get trayStillRunningBody =>
      'Je vindt het in het systeemvak, naast de klok. Stop het via het menu.';

  @override
  String get noticeChannelTransfers => 'Overdrachten';

  @override
  String get noticeChannelIncoming => 'Van je apparaten';

  @override
  String get noticeChannelSuggestions => 'Suggesties om verder te gaan';

  @override
  String get noticeChannelFind => 'Zoeken';

  @override
  String get noticeChannelProblems => 'Verbindingsproblemen';

  @override
  String get settingsStartAtLoginDenied =>
      'Je bureaublad weigerde het. Laat Ferret op de achtergrond draaien in je systeeminstellingen en zet dit daarna opnieuw aan.';

  @override
  String get settingsStartAtLogin => 'Ferret starten als ik inlog';

  @override
  String get settingsStartAtLoginNoTray =>
      'Het venster opent als je inlogt, omdat dit bureaublad geen systeemvak heeft. Je apparaten zijn verbonden voordat je ze nodig hebt.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Het opent in de menubalk, zodat je apparaten verbonden zijn voordat je ze nodig hebt.',
        'other': 'Het start in het systeemvak, zodat je apparaten verbonden zijn voordat je ze nodig hebt.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Help';

  @override
  String get menuKeyboardShortcuts => 'Toetsencombinaties';

  @override
  String get menuCheckNetwork => 'Mijn netwerk controleren…';

  @override
  String get menuSponsor => 'Ferret sponsoren…';

  @override
  String get shortcutsTitle => 'Toetsencombinaties';

  @override
  String get shortcutSections => 'Onderdelen van het geselecteerde apparaat';

  @override
  String get shortcutSidebar => 'De apparatenlijst tonen of verbergen';

  @override
  String get shortcutActivityPane =>
      'Het activiteitenpaneel tonen of verbergen';

  @override
  String get shortcutsInWindow => 'In het venster';

  @override
  String get shortcutsAnyApp => 'Vanuit elke app';

  @override
  String get shortcutRecentClips => 'Recent gekopieerd';

  @override
  String accessTitle(String device) {
    return 'Wat $device mag gebruiken';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device bereikt $_temp0 alleen via wat hier aanstaat, rechtstreeks over je netwerk. Zet je er een uit, dan stopt het meteen, op beide apparaten.';
  }

  @override
  String accessOffline(String device) {
    return '$device is offline. Wat je wijzigt, geldt voordat het weer iets kan gebruiken.';
  }

  @override
  String get accessSummaryAll => 'Alles aan';

  @override
  String get accessSummaryNone => 'Alles uit';

  @override
  String accessSummarySome(int off, int total) {
    return '$off van $total uit';
  }

  @override
  String get accessTurnAllOff => 'Alles uitzetten';

  @override
  String get accessTurnAllOn => 'Alles weer aanzetten';

  @override
  String accessForgetHint(String device) {
    return 'Als je alles uitzet, blijft $device gekoppeld. Wil je helemaal niet meer verbinden, vergeet het dan onderaan zijn pagina.';
  }

  @override
  String get accessClipboard => 'Wat je kopieert, in beide richtingen';

  @override
  String get accessDrop =>
      'Bestanden en links die je stuurt, in beide richtingen';

  @override
  String get accessNotifications =>
      'De meldingen van een telefoon, en de antwoorden en acties die je terugstuurt';

  @override
  String get accessMessages =>
      'De sms-berichten van een telefoon en de namen van contacten, en berichten die je vanaf een computer stuurt';

  @override
  String get accessCalls =>
      'Wie er belt, recente gesprekken, gesprekken aannemen en bellen';

  @override
  String get accessHandoff =>
      'De pagina of het ding waar je mee bezig was, om op het andere apparaat verder te gaan';

  @override
  String get accessMedia =>
      'Wat er speelt, en afspelen, pauzeren en overslaan vanaf het andere apparaat';

  @override
  String get accessMirroring =>
      'Het scherm van een telefoon tonen, telkens pas nadat de telefoon ja zegt';

  @override
  String get accessRemoteInput =>
      'De aanwijzer bewegen en typen, pas nadat je het toestaat';

  @override
  String get accessFind => 'Een apparaat laten rinkelen om het te vinden';

  @override
  String get accessActions =>
      'Slaapstand, opnieuw opstarten, uitzetten, volume en je eigen acties, elk pas nadat je het toestaat';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device bedient $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device kan dit scherm zien';
  }

  @override
  String get deviceUpdateThere => 'Heeft een nieuwere Ferret nodig';

  @override
  String get deviceUpdateHere => 'Werk Ferret hier bij om te verbinden';

  @override
  String updateThereTitle(String name) {
    return 'Werk Ferret bij op $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$name heeft een oudere Ferret ($version) waar $_temp0 niet meer mee kan praten. Werk die bij waar je hem hebt geïnstalleerd en open hem één keer. Daarna verbinden ze vanzelf weer.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Werk Ferret bij op $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$name heeft een nieuwere Ferret waar $_temp0 nog niet mee kan praten. Werk Ferret hier bij, dan verbinden ze vanzelf weer.';
  }

  @override
  String get updateGet => 'Update ophalen';

  @override
  String replaceTitle(String name) {
    return 'Is dit je nieuwe $name?';
  }

  @override
  String replaceBody(String old) {
    return '$old is sindsdien niet meer gezien. Vervang het, dan verdwijnt het van al je apparaten, terwijl dit apparaat zijn naam, vastgezette plek en rechten behoudt.';
  }

  @override
  String get replaceAction => 'Oude vervangen';

  @override
  String get replaceKeepBoth => 'Beide houden';

  @override
  String whatsNewLine(String version) {
    return 'Bijgewerkt naar Ferret $version';
  }

  @override
  String get whatsNewAction => 'Wat is er nieuw';

  @override
  String get settingsTipsAgain => 'Tips opnieuw tonen';

  @override
  String get settingsTipsAgainDetail =>
      'De korte tips bovenaan Ferret, zoals hoe je iets naar een ander apparaat kopieert.';

  @override
  String get settingsTipsAgainDone => 'De tips zijn terug, een voor een.';

  @override
  String get settingsPrivacyPerDevice =>
      'Wil je kiezen wat één apparaat mag gebruiken, open dan dat apparaat en kijk onder Wat het mag gebruiken.';

  @override
  String get deviceAway => 'Verbonden · vergrendeld';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Geen gedeeld wifinetwerk? Zet de hotspot van $phone aan en maak er verbinding mee vanaf $_temp0. Ferret werkt erover, en wat er tussen je apparaten gaat, gebruikt geen mobiele data.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'je andere apparaat',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Geen gedeeld wifinetwerk? Zet de hotspot van je telefoon aan en maak er verbinding mee vanaf $_temp0. Ferret werkt erover, en wat er tussen je apparaten gaat, gebruikt geen mobiele data.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Geen gedeeld wifinetwerk? Zet de hotspot van deze telefoon aan en maak er verbinding mee vanaf $device. Ferret werkt erover, en wat er tussen je apparaten gaat, gebruikt geen mobiele data.';
  }

  @override
  String webcamRow(String device) {
    return '$device als webcam gebruiken';
  }

  @override
  String webcamTitle(String device) {
    return '$device als webcam';
  }

  @override
  String get webcamIntro =>
      'Veel Android-telefoons met Android 14 of nieuwer kunnen helemaal zelf een usb-webcam zijn. Geen app, geen stuurprogramma.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '1. Sluit $device met een usb-kabel aan op $_temp0.\n2. Veeg op $device vanaf de bovenkant omlaag en tik op de usb-melding.\n3. Kies Webcam.\n4. Kies in je video-app de telefoon als camera.';
  }

  @override
  String webcamMissing(String device) {
    return 'Staat Webcam niet in die lijst? Dan heeft $device het nog niet. Pixel-telefoons vanaf de Pixel 6 wel.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Geen kabel? Met Camera van $device gebruiken gaat het beeld via wifi naar een Ferret-venster. Video-apps kunnen het daar nog niet kiezen.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Batterij $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Batterij $percent, wordt opgeladen';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device staat op $percent%';
  }

  @override
  String get lowBatteryBody =>
      'Sluit het snel aan op de lader om verbonden te blijven.';

  @override
  String get settingsLowBattery => 'Melding bij lage batterij';

  @override
  String get settingsLowBatteryBody =>
      'Meldt het één keer als een van je apparaten daalt tot 15%.';

  @override
  String get vpnRow => 'Ook onderweg bereikbaar';

  @override
  String vpnTitle(String device) {
    return '$device onderweg bereiken';
  }

  @override
  String vpnIntro(String device) {
    return 'Niet op hetzelfde wifinetwerk? Zitten $device en dit apparaat allebei op je eigen VPN, zoals Tailscale, ZeroTier of WireGuard, dan kan Ferret het daar bereiken. Geen Ferret-account, geen Ferret-server: de VPN is van jou.';
  }

  @override
  String vpnSwitch(String device) {
    return '$device ook via je VPN bereiken';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret probeert altijd eerst je lokale netwerk. Uit: het verlaat dat nooit.';

  @override
  String get vpnReachAt => 'Bereikbaar op';

  @override
  String get vpnReachAtHint => '100.101.102.103 of pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Adres bewaren';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device heeft zijn VPN-adressen gedeeld: $addresses. Het adres hierboven is optioneel.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device heeft zijn VPN-adressen nog niet gedeeld. Dat doet het de volgende keer dat het verbindt, als het op een VPN zit. Of typ hierboven zijn adres.';
  }

  @override
  String get vpnData =>
      'Buiten wifi gebruikt wat er over je VPN gaat mobiele data op elk uiteinde dat erop zit. Een scherm tonen kost het meest. Zitten beide op mobiele data, dan kan de VPN het doorsturen: nog steeds versleuteld, alleen langzamer. Zodra je weer op hetzelfde wifinetwerk zit, schakelt Ferret daar vanzelf naartoe.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Via je VPN gebruikt sinds het verbond: $megabytes MB';
  }

  @override
  String get vpnSlow => 'Grote bestanden kunnen langer duren dan thuis.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'phone': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return 'Dit vraagt $device om zijn VPN-adressen. Die van $_temp0 gaan alleen naar apparaten waarvoor deze schakelaar aanstaat.';
  }

  @override
  String get deviceReachedOverVpn => 'Bereikt via je VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret probeert $device ook via je VPN. Controleer of de VPN op beide apparaten aanstaat.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Onderweg? Zit $device ook op je VPN, dan kan Ferret het daar bereiken.';
  }

  @override
  String get doctorFixReachOverVpn => 'Bereiken via je VPN';

  @override
  String get iconDropChoose => 'Kies een apparaat';

  @override
  String get iconDropShelf => 'Op de plank leggen';

  @override
  String get iconDropKept => 'Op de plank';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden sturen naar $name',
      one: 'Sturen naar $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Ongedaan maken';

  @override
  String get localNetworkTitle => 'Vind je apparaten';

  @override
  String get localNetworkBody =>
      'Ferret vindt je eigen apparaten op dit wifinetwerk en praat ermee. Android vraagt dat eerst aan jou, dus Ferret heeft je toestemming nodig. Er verlaat niets je netwerk.';

  @override
  String get localNetworkAllow => 'Toestaan';

  @override
  String get localNetworkAllowTooltip =>
      'Laat Ferret je apparaten op dit wifinetwerk bereiken';

  @override
  String get localNetworkBlocked =>
      'Android vraagt het niet nog een keer. Open in Instellingen Rechten, dan Apparaten in de buurt, en kies Toestaan.';

  @override
  String get localNetworkOpenSettings => 'Instellingen openen';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Open de pagina van Ferret in Android-instellingen';

  @override
  String get doctorLocalNetwork =>
      'Ferret mag nog niet op dit wifinetwerk, dus het kan je apparaten niet vinden of bereiken. Android vraagt dat eerst aan jou.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret mag niet op dit wifinetwerk en Android vraagt het niet nog een keer. Open in Instellingen Rechten, dan Apparaten in de buurt, en kies Toestaan.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS blokkeert Ferret op het lokale netwerk, dus het kan je apparaten niet vinden of bereiken. Open Systeeminstellingen, dan Privacy en beveiliging, dan Lokaal netwerk, en zet Ferret aan.';

  @override
  String get doctorFixAllowLocalNetwork => 'Toestaan op dit wifinetwerk';

  @override
  String get localNetworkAskTitle => 'Vind je apparaten op dit wifinetwerk';

  @override
  String get localNetworkAskBody =>
      'Ferret zoekt naar je apparaten op dit wifinetwerk. iOS vraagt het één keer.';

  @override
  String get localNetworkAskDetail =>
      'Er verlaat niets je netwerk, en Ferret zoekt alleen zolang het open is.';

  @override
  String get localNetworkAskContinue => 'Doorgaan';

  @override
  String get localNetworkAskNotNow => 'Niet nu';

  @override
  String get localNetworkDeniedTitle => 'Lokaal netwerk staat uit voor Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Daardoor kan Ferret je apparaten niet vinden of bereiken. Open in Instellingen Ferret en zet Lokaal netwerk aan.';

  @override
  String get doctorLocalNetworkIphone =>
      'Lokaal netwerk staat uit voor Ferret, dus het kan je apparaten niet vinden of bereiken. Open in Instellingen Ferret en zet Lokaal netwerk aan.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Je VPN ($name) leidt alles om, zelfs wat voor $device hier vlakbij bedoeld is, dus Ferret kan het niet bereiken. Sta in de VPN-app toegang tot het lokale netwerk toe (vaak Toegang tot lokaal netwerk toestaan genoemd). Vraag het op een werkcomputer aan je IT-afdeling.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows heeft de firewallregels niet toegevoegd. Daarvoor is een beheerder nodig. Vraag op een werk-pc aan je IT-afdeling om Ferret toe te staan op privénetwerken: TCP 47640 en 47642–47649, UDP 47641 en 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows noemt dit netwerk Openbaar, en verbergt deze pc daarom voor je andere apparaten. Goed in een café. Thuis of op het werk:\n1. Klik op Netwerkinstellingen openen en daarna op Eigenschappen.\n2. Kies Privénetwerk.\n3. Probeer het opnieuw.';

  @override
  String get doctorFirewallBlocked =>
      'Een regel in de Windows-firewall blokkeert Ferret. Windows voegt er een toe als iemand op Annuleren klikt bij de vraag over netwerktoegang.\n1. Klik op Toestaan via firewall en daarna op Ja als Windows het vraagt.\n2. Probeer het opnieuw.';

  @override
  String get doctorFixOpenNetworkSettings => 'Netwerkinstellingen openen';

  @override
  String get bootStarting => 'Ferret starten…';

  @override
  String get bootFailedTitle => 'Ferret kon niet starten';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'linux': 'deze computer',
        'other': 'dit apparaat',
      },
    );
    return 'Er ging iets mis tijdens het voorbereiden. Probeer het opnieuw. Gebeurt het steeds, start dan $_temp0 opnieuw op.';
  }

  @override
  String get bootRetry => 'Opnieuw proberen';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'phone': 'Deze telefoon',
        'tablet': 'Deze tablet',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 is nu een nieuw apparaat';
  }

  @override
  String movedBody(String names) {
    return 'Ferret is meeverhuisd van een andere computer. Koppel je apparaten opnieuw, zodat ze de twee niet door elkaar halen: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Is de oude weg? Dan biedt elk apparaat Oude vervangen aan en behoudt het zijn instellingen.';

  @override
  String get movedDismiss => 'Begrepen';

  @override
  String get doctorWsl =>
      'Ferret draait hier in WSL. Het netwerk van WSL zorgt dat je apparaten elkaar niet vinden, ook als verder alles goed lijkt. Koppel vanaf je andere apparaat, of zet gespiegeld netwerken (mirrored networking) in WSL aan.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Verbonden · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'phone': 'Deze telefoon',
        'tablet': 'Deze tablet',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 heet ook $name. Geef het een andere naam om ze uit elkaar te houden.';
  }

  @override
  String get activityClear => 'Wissen';

  @override
  String get activityUndo => 'Ongedaan maken';

  @override
  String get activityClearHint =>
      'Haalt alles weg wat voorbij is. Lopende gesprekken en overdrachten blijven staan.';

  @override
  String get settingsActivityShow => 'Activiteit tonen';

  @override
  String get settingsActivityShowBody =>
      'Wat er onlangs met je apparaten gebeurde, eronder. Uit toont alleen wat nu bezig is, zoals een overdracht.';

  @override
  String get lockTitle => 'Ferret is vergrendeld';

  @override
  String get lockBody => 'Voer je Ferret-pincode in.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Open Ferret via de menubalk om te ontgrendelen.',
        'other': 'Open Ferret via het systeemvak om te ontgrendelen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'Pincode';

  @override
  String get lockKeypadDelete => 'Verwijderen';

  @override
  String get lockUnlock => 'Ontgrendelen';

  @override
  String get lockUnlocking => 'Ontgrendelen…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verkeerde pincode. Nog $count pogingen voordat je moet wachten.',
      one: 'Verkeerde pincode. Nog 1 poging voordat je moet wachten.',
      zero: 'Verkeerde pincode.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Te veel pogingen. Probeer het opnieuw over $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Te veel pogingen. Probeer het opnieuw over $seconds seconden.',
      one: 'Te veel pogingen. Probeer het opnieuw over 1 seconde.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Te veel pogingen. Probeer het opnieuw over $minutes minuten.',
      one: 'Te veel pogingen. Probeer het opnieuw over 1 minuut.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Nu vergrendelen';

  @override
  String get menuUnlock => 'Ferret ontgrendelen';

  @override
  String get lockedNoticeTitle => 'Iets nieuws';

  @override
  String get lockedNoticeBody => 'Ontgrendel Ferret om het te zien.';

  @override
  String get appLockSection => 'Privacy';

  @override
  String get appLockTitle => 'Ferret vergrendelen met een pincode';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'die je telefoon pakt',
        'iOS': 'die je apparaat pakt',
        'other': 'aan je bureau',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Alleen het klembord van de telefoon zelf kan nog worden verstuurd.',
        'iOS': ' Alleen het klembord van het apparaat zelf kan nog worden verstuurd.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'de schermvergrendeling van je telefoon',
        'iOS': 'je toegangscode',
        'macOS': 'je Mac-wachtwoord',
        'windows': 'je Windows-aanmelding',
        'other': 'je computerwachtwoord',
      },
    );
    return 'Ferret vraagt om een eigen pincode bij het starten en telkens als het vergrendelt, zodat iemand $_temp0 niets kan lezen of versturen.$_temp1 Deze pincode staat los van $_temp2.';
  }

  @override
  String get appLockChange => 'Pincode wijzigen';

  @override
  String get appLockPinSaved => 'Pincode opgeslagen';

  @override
  String get appLockPinChanged => 'Pincode gewijzigd';

  @override
  String get appLockHidden => 'Vergrendelen als verborgen';

  @override
  String get appLockHiddenTooltip =>
      'Hoe lang Ferret verborgen mag blijven voordat het vergrendelt';

  @override
  String get appLockNever => 'Nooit';

  @override
  String get appLockRightAway => 'Meteen';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Kies een pincode';

  @override
  String get pinChooseBody => '4 tot 6 cijfers, alleen voor Ferret.';

  @override
  String get pinAgainTitle => 'Voer de pincode opnieuw in';

  @override
  String get pinMismatch =>
      'De pincodes kwamen niet overeen. Kies er opnieuw een.';

  @override
  String get pinFormat => 'Gebruik 4 tot 6 cijfers.';

  @override
  String get pinCurrentTitle => 'Voer je huidige pincode in';

  @override
  String get pinNewTitle => 'Kies een nieuwe pincode';

  @override
  String get pinOffTitle =>
      'Voer je pincode in om de vergrendeling uit te zetten';

  @override
  String get pinNext => 'Volgende';

  @override
  String get pinSave => 'Bewaren';

  @override
  String get pinSaveFailed =>
      'De pincode kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get lockForgot => 'Pincode vergeten?';

  @override
  String get lockBroken =>
      'De pincode van Ferret kan niet worden gelezen. Kies “Pincode vergeten?” om opnieuw te beginnen.';

  @override
  String get lockStoreUnavailable => 'Ferret kan je pincode nu niet lezen.';

  @override
  String get lockTryAgain => 'Opnieuw proberen';

  @override
  String get lockStoreError =>
      'De pincode kon niet worden gecontroleerd. Probeer het opnieuw.';

  @override
  String get forgotStartOverFailed =>
      'Opnieuw beginnen is niet gelukt. Probeer het opnieuw.';

  @override
  String get forgotTitle => 'Alle apparaten vergeten en opnieuw beginnen';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'deze telefoon',
        'iOS': 'dit apparaat',
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Geen telefoon of tablet in de buurt? Begin opnieuw. Ferret ontkoppelt alle apparaten en wist sms-berichten, meldingen, klembordgeschiedenis, Activiteit en de plank op $_temp0. De naam en instellingen blijven. Koppel daarna je apparaten opnieuw.';
  }

  @override
  String get forgotAction => 'Opnieuw beginnen';

  @override
  String get forgotStarting => 'Opnieuw beginnen…';

  @override
  String get forgotConfirmTitle => 'Alle apparaten vergeten?';

  @override
  String get forgotConfirmBody =>
      'Ontkoppelt alle apparaten en wist hier sms-berichten, meldingen, klembordgeschiedenis, Activiteit en de plank. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get forgotPageTitle => 'Pincode vergeten?';

  @override
  String get resetApproveBody =>
      'Keur het goed op je telefoon of tablet en de pincode verdwijnt hier. Je apparaten en alles wat Ferret heeft bewaard, blijven.';

  @override
  String get forgotNoApprover =>
      'Open Ferret op een gekoppelde telefoon of tablet om het daar goed te keuren.';

  @override
  String resetApproveOn(String device) {
    return 'Goedkeuren op $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Kijk op $device en tik op Goedkeuren.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Verloopt over $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device zei nee.';
  }

  @override
  String resetExpired(String device) {
    return '$device reageerde niet op tijd.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device is niet verbonden.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Probeer het opnieuw over $time.';
  }

  @override
  String get resetChooseBody =>
      'Ferret is ontgrendeld. Kies een nieuwe pincode, of annuleer om de vergrendeling uit te laten.';

  @override
  String get resetLockOff =>
      'De vergrendeling staat uit sinds je pincode is gereset. Zet hem weer aan in Instellingen.';

  @override
  String resetAskTitle(String device) {
    return 'Ferret-pincode op $device resetten?';
  }

  @override
  String get resetAskBody =>
      'Iemand daar zegt de pincode van Ferret te zijn vergeten. Keur het alleen goed als jij het bent.';

  @override
  String get resetApprove => 'Goedkeuren';

  @override
  String get resetDecline => 'Weigeren';

  @override
  String resetNoticeTitle(String device) {
    return '$device vraagt om de Ferret-pincode te resetten';
  }

  @override
  String get resetNoticeBody => 'Open Ferret om te antwoorden.';

  @override
  String resetDoneNotice(String device) {
    return 'Ferret op $device ontgrendeld';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'gezicht of vingerafdruk',
      },
    );
    return 'Ontgrendelen met $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'Je pincode werkt ook altijd. Na het starten vraagt Ferret eerst één keer om de pincode.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'Gezicht of vingerafdruk',
      },
    );
    return '$_temp0 gebruiken';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'je gezicht of vingerafdruk',
      },
    );
    return 'Voer je pincode één keer in, dan werkt $_temp0 weer.';
  }

  @override
  String get biometricReason => 'Ferret ontgrendelen';

  @override
  String resetAuthReason(String device) {
    return 'Ontgrendelen van Ferret op $device goedkeuren';
  }

  @override
  String get resetPinTitle =>
      'Voer de Ferret-pincode van dit apparaat in om goed te keuren';

  @override
  String get resetCannotTitle => 'Stel eerst een vergrendeling in';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tablet',
        'other': 'telefoon',
      },
    );
    return 'Om goed te keuren heeft deze $_temp0 een Ferret-pincode of een eigen schermvergrendeling nodig, zodat alleen jij ja kunt zeggen.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$device heeft te vaak gevraagd om de Ferret-pincode te resetten. Nieuwe verzoeken wachten even.';
  }

  @override
  String get appLockHelloPin => 'Je Windows Hello-pincode werkt ook.';
}
