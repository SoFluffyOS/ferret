// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class MirroringLocalizationsNl extends MirroringLocalizations {
  MirroringLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Scherm';

  @override
  String get showScreen => 'Scherm tonen';

  @override
  String windowTitle(String device) {
    return '$device — Scherm';
  }

  @override
  String inWindowTitle(String device) {
    return 'Het scherm van $device heeft een eigen venster';
  }

  @override
  String get bringToFront => 'Naar voren halen';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Bekijk het scherm van $device op $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device vraagt het je elke keer, behalve via een kabel die je hebt toegestaan.';
  }

  @override
  String get stop => 'Stoppen';

  @override
  String get cancel => 'Annuleren';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get back => 'Terug';

  @override
  String get dismiss => 'Sluiten';

  @override
  String get fullScreen => 'Volledig scherm';

  @override
  String get exitFullScreen => 'Volledig scherm verlaten';

  @override
  String requestingTitle(String device) {
    return '$device vragen…';
  }

  @override
  String waitingTitle(String device) {
    return 'Antwoord op $device';
  }

  @override
  String waitingBody(String device) {
    return 'Kies op $device om het hele scherm te delen en tik dan op Starten.';
  }

  @override
  String startingTitle(String device) {
    return '$device zei ja';
  }

  @override
  String get startingBody => 'Wachten op het eerste beeld…';

  @override
  String screenOffTitle(String device) {
    return 'Het scherm van $device is uit';
  }

  @override
  String screenOffBody(String device) {
    return 'Maak $device wakker om het weer te zien.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device zei nee';
  }

  @override
  String endDeniedBody(String device) {
    return 'Iemand tikte op $device op Annuleren.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Niemand antwoordde op $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'De vraag blijft een minuut op $device staan. Maak $device wakker en vraag het opnieuw.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device deelt zijn scherm al';
  }

  @override
  String get endBusyBody =>
      'Een telefoon deelt zijn scherm met één apparaat tegelijk. Stop eerst het andere.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device kan zijn scherm niet delen';
  }

  @override
  String get endUnsupportedBody =>
      'Een scherm tonen kan alleen met een Android-telefoon met Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Scherm delen staat uit op $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Op $device: open Ferret → Instellingen → Naar je computer en zet Laat mijn computers vragen om dit scherm te zien aan. Open daarna daar $_temp0 en controleer of die mag vragen.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device kon de vraag niet tonen';
  }

  @override
  String endCannotAskBody(String device) {
    return 'Op $device: open Ferret of sta de meldingen toe. Vraag het daarna opnieuw.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device heeft een nieuwere Ferret nodig';
  }

  @override
  String endVersionBody(String device) {
    return 'Werk Ferret bij op $device en probeer het opnieuw.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device kan geen beeld sturen dat $_temp0 kan tonen';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Werk Ferret bij op $device en op $_temp0 en probeer het opnieuw.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device is niet verbonden';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Op $device: open Ferret. Zit het op hetzelfde wifinetwerk als $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device antwoordde niet';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'Op $device: open Ferret. Probeer het daarna opnieuw.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Gestopt op $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Iemand tikte op $device op Stoppen.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device is gestopt met delen';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android stopt met delen als $device vergrendelt, of als iemand het stopt via de statusbalk. Ontgrendel $device en toon het opnieuw.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Verbinding met $device verbroken';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Controleer of $device aanstaat en op hetzelfde wifinetwerk zit als $_temp0.';
  }

  @override
  String get endFailedTitle => 'Het beeld is gestopt';

  @override
  String endFailedBody(String device) {
    return '$device kon zijn scherm niet vastleggen.';
  }

  @override
  String get endDecoderFailedTitle => 'Deze computer kon het beeld niet tonen';

  @override
  String endDecoderFailedBody(String device) {
    return 'De video van $device is hier niet afgespeeld.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Deze computer kan de video nog niet afspelen';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Installeer $package om $device hier te tonen en probeer het dan opnieuw.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Om $device hier te tonen, heeft Windows het Media Feature Pack nodig. Windows 11: Instellingen → Systeem → Optionele onderdelen → Onderdelen weergeven. Windows 10: Instellingen → Apps → Apps en onderdelen → Optionele onderdelen → Een onderdeel toevoegen. Installeer het, start de pc opnieuw op en probeer het dan opnieuw.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count overgeslagen',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Het scherm van $device wordt getoond';
  }

  @override
  String sharingTitle(String device) {
    return 'Scherm delen met $device';
  }

  @override
  String sharingBody(String time) {
    return 'Alles op dit scherm is daar te zien. Sinds $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device wil dit scherm zien';
  }

  @override
  String get askingBody =>
      'Beantwoord de vraag van Android. Zie je die niet, tik dan op de melding van Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'het scherm van deze tablet',
        'other': 'het scherm van deze telefoon',
      },
    );
    return '$device zag $_temp0 gedurende $duration om $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Je bekeek het scherm van $device gedurende $duration om $time';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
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
  String get noticeAskBody => 'Tik om te antwoorden';

  @override
  String get noticeAskChannel => 'Verzoeken om het scherm te delen';

  @override
  String get noticeSharingBody => 'Alles op dit scherm is daar te zien';

  @override
  String get noticeSharingChannel => 'Scherm delen';

  @override
  String get settingsAllow =>
      'Laat mijn computers vragen om dit scherm te zien';

  @override
  String get settingsAllowBody =>
      'Android vraagt het je elke keer. Er wordt niets gedeeld voordat je ja zegt.';

  @override
  String sharingTitleSound(String device) {
    return 'Scherm en geluid delen met $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Alles op dit scherm is daar te zien, met geluid. Sinds $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Alles op dit scherm is daar te zien, met geluid';

  @override
  String get settingsSendSound => 'Ook geluid sturen';

  @override
  String get settingsSendSoundBody =>
      'Computers die dit scherm tonen, horen ook wat het afspeelt: muziek, video\'s, games. Alleen zolang het scherm gedeeld wordt, en nooit de microfoon. Sommige apps blokkeren dit en blijven stil.';

  @override
  String get settingsSendSoundPermission =>
      'Android noemt dit recht “audio opnemen” en zet het onder Microfoon. Ferret legt alleen vast wat de telefoon afspeelt.';

  @override
  String get settingsSendSoundDenied =>
      'Android heeft het niet toegestaan. Wil je dat wijzigen, open dan Ferret in de app-instellingen van Android en ga naar Rechten → Microfoon.';

  @override
  String get settingsSendSoundUnsupported =>
      'Geluid sturen vereist Android 10 of nieuwer.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Deze tablet',
        'other': 'Deze telefoon',
      },
    );
    return '$_temp0 kan zijn scherm niet vastleggen';
  }

  @override
  String get settingsHistoryTitle => 'Geschiedenis';

  @override
  String get settingsHistoryEmptyShared =>
      'Nog niemand heeft dit scherm gezien.';

  @override
  String get clearHistory => 'Geschiedenis wissen';

  @override
  String get settingsPerDevice =>
      'Wil je voorkomen dat één computer vraagt, open die dan via Home.';

  @override
  String get summaryOff => 'Uit';

  @override
  String get summaryAsks => 'Vraagt elke keer';

  @override
  String get summaryCantCapture => 'Kan niet vastleggen';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'het scherm van deze tablet',
        'other': 'het scherm van deze telefoon',
      },
    );
    return 'Vragen om $_temp0 te zien';
  }

  @override
  String get permissionAskOff =>
      'Scherm is uit voor elke computer. Zet het aan in Instellingen → Naar je computer.';

  @override
  String healthAsks(String device) {
    return 'Vraagt elke keer op $device';
  }

  @override
  String get healthTryAgainHelp =>
      'Kies Scherm tonen om het opnieuw te proberen.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Uit op $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Open Instellingen → Naar je computer en zet Laat mijn computers vragen om dit scherm te zien aan.';

  @override
  String healthShareBlocked(String device) {
    return 'Uit voor $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'het scherm van deze tablet',
        'other': 'het scherm van deze telefoon',
      },
    );
    return 'Zet verderop op deze pagina Vragen om $_temp0 te zien aan voor $device.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'het scherm van deze tablet',
        'other': 'het scherm van deze telefoon',
      },
    );
    return 'Ziet nu $_temp0';
  }

  @override
  String get healthShareAsks => 'Vraagt het je elke keer';

  @override
  String get healthViewing => 'Toont zijn scherm hier';

  @override
  String healthTurnedOff(String device) {
    return 'Uit op $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device kan zijn scherm niet delen';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device kon de vraag niet tonen';
  }

  @override
  String healthFailed(String device) {
    return '$device kon zijn scherm niet vastleggen';
  }

  @override
  String get healthDecoderFailed => 'Deze computer kon het beeld niet tonen';

  @override
  String get healthDecoderMissing =>
      'Deze computer heeft eerst een videodecoder nodig';

  @override
  String get targetCable => 'Kabel';

  @override
  String get targetWireless => 'Draadloze foutopsporing';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Installeer de platform-tools van Android (daar zit adb in) op $_temp0. Deze pagina gaat vanzelf verder.';
  }

  @override
  String get setupDownloadToolTitle => 'Het hulpprogramma van Android ophalen';

  @override
  String get setupDownloadToolBody =>
      'Ferret downloadt de platform-tools van Android van Google, ongeveer 16 MB, één keer.';

  @override
  String get download => 'Downloaden';

  @override
  String get downloading => 'Downloaden…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'De download is niet afgemaakt. Controleer de internetverbinding van $_temp0 en probeer het opnieuw.';
  }

  @override
  String get setupStartToolTitle => 'Het hulpprogramma van Android starten';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Ferret mag adb niet starten op $_temp0. Open Android Studio, of voer adb start-server uit in Terminal. Deze pagina gaat vanzelf verder.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Ferret heeft je toestemming nodig op $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Sta Ferret toe onder Lokaal netwerk in de privacy-instellingen van $_temp0.';
  }

  @override
  String get buttonBack => 'Terug';

  @override
  String get buttonHome => 'Home';

  @override
  String get buttonRecents => 'Recent';

  @override
  String get receiverAirplayTitle => 'Toon schermen van iPhone en iPad hier';

  @override
  String get receiverAirplayBody =>
      'Deze computer verschijnt onder Schermspiegeling in het bedieningspaneel van de iPhone. Er wordt eerst aan je gevraagd of het mag.';

  @override
  String get receiverOtherTitle =>
      'Laat andere apparaten hun scherm hierheen sturen';

  @override
  String get receiverOtherBody => 'Er wordt eerst aan je gevraagd of het mag.';

  @override
  String allowTitle(String device) {
    return '$device wil zijn scherm hier tonen';
  }

  @override
  String get allow => 'Tonen';

  @override
  String get dontAllow => 'Niet toestaan';

  @override
  String get close => 'Sluiten';

  @override
  String get showAgain => 'Opnieuw tonen';

  @override
  String get askAgain => 'Opnieuw vragen';

  @override
  String askAgainIn(String time) {
    return 'Je kunt het over $time opnieuw vragen.';
  }

  @override
  String get how => 'Hoe';

  @override
  String get why => 'Waarom?';

  @override
  String get wake => 'Wekken';

  @override
  String get notMine => 'Niet van mij';

  @override
  String get showIt => 'Tonen';

  @override
  String startingCableTitle(String device) {
    return '$device tonen…';
  }

  @override
  String waitingNothing(String device) {
    return 'Niets te zien op $device? Open de melding van Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android vraagt het elke keer. Ferret kan dat niet overslaan, en zou dat ook niet doen.';

  @override
  String timeLeft(String time) {
    return 'nog $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Opnieuw verbinden met $device…';
  }

  @override
  String lostTitle(String device) {
    return '$device kwijt';
  }

  @override
  String lostBody(String device) {
    return 'Dit gaat weer verder zodra $device terug is.';
  }

  @override
  String lostCableBody(String device) {
    return 'Steek $device er weer in. Het beeld gaat vanzelf weer verder.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Dit start vanzelf zodra $device verbindt.';
  }

  @override
  String get orDivider => 'of';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Sluit $device aan op $_temp0';
  }

  @override
  String get plugInBody => 'Je kunt er ook op klikken en typen.';

  @override
  String get buttonRotate => 'Draaien';

  @override
  String get buttonKeyboard => 'Toetsenbord';

  @override
  String get buttonScreenshot => 'Screenshot';

  @override
  String screenshotSaved(String folder) {
    return 'Bewaard in $folder';
  }

  @override
  String get screenshotFailed => 'De screenshot kon niet worden bewaard.';

  @override
  String get showInFinder => 'Toon in Finder';

  @override
  String get showInFolder => 'Toon in map';

  @override
  String get buttonNotifications => 'Meldingenpaneel';

  @override
  String get buttonVolumeUp => 'Volume omhoog';

  @override
  String get buttonVolumeDown => 'Volume omlaag';

  @override
  String get buttonPower => 'Aan/uit';

  @override
  String get more => 'Meer';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'rechtsklik';

  @override
  String get keyMiddleClick => 'middelklik';

  @override
  String get viewOnly => 'Alleen kijken';

  @override
  String viewOnlyBody(String device) {
    return '$device deelt zijn beeld, niet zijn bediening. Sluit het aan om te klikken en te typen.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'Een iPhone of iPad deelt zijn beeld, niet zijn bediening.';

  @override
  String get controlWithCable => 'Bedienen met de kabel';

  @override
  String get viewOnlyToast => 'Alleen kijken.';

  @override
  String get keepToolbar => 'Werkbalk zichtbaar houden';

  @override
  String get phoneScreenOff => 'Telefoonscherm uit';

  @override
  String get soundTitle => 'Geluid';

  @override
  String get soundDetailHere => 'Hier';

  @override
  String get soundDetailThere => 'Op de telefoon';

  @override
  String get soundDetailNone => 'Geen';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Op $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'Op $device';
  }

  @override
  String get soundVolume => 'Volume';

  @override
  String soundMovesNote(String device) {
    return '$device wordt stil zolang het geluid hier speelt.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device blijft ook spelen: zet het volume daar zachter om het alleen hier te horen. Apps die vastleggen blokkeren, zoals sommige video-apps, blijven stil.';
  }

  @override
  String soundNextTime(String device) {
    return '$device moet opnieuw ja zeggen, dus het geluid start de volgende keer.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device stuurt zijn geluid niet. Open op de telefoon Ferret, ga naar Instellingen → Scherm en zet Ook geluid sturen aan.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device kan zijn geluid niet sturen. Daarvoor is Android 11 of nieuwer nodig, en een ontgrendeld scherm als het beeld start.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device kan zijn geluid niet sturen. Daarvoor is Android 10 of nieuwer nodig, en de nieuwste Ferret erop.';
  }

  @override
  String soundFailed(String device) {
    return '$device kon zijn geluid niet vastleggen. Stop en toon het scherm opnieuw.';
  }

  @override
  String get soundNoOutput =>
      'Deze computer kon het geluid niet afspelen. Controleer de geluidsuitvoer.';

  @override
  String get soundAirplay =>
      'Geluid via AirPlay is er hier nog niet. Het blijft op de iPhone.';

  @override
  String get soundWaiting => 'Wachten op geluid…';

  @override
  String get qualityGood => 'Goed';

  @override
  String get qualitySlow => 'Traag';

  @override
  String get qualityPoor => 'Slecht';

  @override
  String get pictureTitle => 'Beeld';

  @override
  String pictureTooltip(String quality) {
    return 'Beeld: $quality';
  }

  @override
  String get presetAuto => 'Auto';

  @override
  String get presetAutoBody => 'Ferret past zich aan';

  @override
  String get presetSharp => 'Scherp';

  @override
  String get presetSharpBody => 'Volledige grootte';

  @override
  String get presetFast => 'Snel';

  @override
  String get presetFastBody => 'Kleiner, vloeiend';

  @override
  String get presetRestarts => 'Als je dit wijzigt, start het beeld opnieuw.';

  @override
  String presetNextTime(String device) {
    return '$device moet voor een wijziging opnieuw ja zeggen, dus die geldt de volgende keer.';
  }

  @override
  String get presetAirplay => 'De iPhone kiest de kwaliteit.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Voorlopig een eenvoudig beeld op $_temp0 (ongeveer 10 per seconde).';
  }

  @override
  String get details => 'Details';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Kabel';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'In plaats daarvan via de kabel getoond.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Via een kabel vraagt $device het niet elke keer. Doe dit alleen met je eigen telefoon.';
  }

  @override
  String noticeSlow(String device) {
    return 'Trage verbinding met $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Trage verbinding met $device. Ga dichter bij de wifi staan, of sluit het aan met een kabel.';
  }

  @override
  String get useFast => 'Snel gebruiken';

  @override
  String get textFieldHint => 'Typ of plak en druk op Enter';

  @override
  String get send => 'Versturen';

  @override
  String replaceTitle(String current, String next) {
    return 'Stoppen met $current tonen en $next tonen?';
  }

  @override
  String replaceConfirm(String device) {
    return '$device tonen';
  }

  @override
  String leaveTitle(String device) {
    return 'Stoppen met $device tonen?';
  }

  @override
  String get leaveBody =>
      'Als je deze pagina verlaat, stopt het delen op beide apparaten.';

  @override
  String get keepShowing => 'Blijven tonen';

  @override
  String setupTitle(String device) {
    return '$device tonen met een kabel';
  }

  @override
  String get setupSubtitle => 'Je hebt geen app nodig op de telefoon.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Sluit de telefoon aan op $_temp0';
  }

  @override
  String get stepDebugging => 'Zet usb-foutopsporing aan';

  @override
  String get stepDebuggingOn => 'Op de telefoon:';

  @override
  String get stepDebugging1 => 'Instellingen → Over de telefoon';

  @override
  String get stepDebugging2 => 'Tik 7 keer op Buildnummer';

  @override
  String get stepDebugging3 =>
      'Instellingen → Systeem → Ontwikkelopties → Usb-foutopsporing';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, andere';

  @override
  String get brandsBody =>
      'Samsung: Buildnummer staat onder Over de telefoon → Software-informatie.\nXiaomi: tik op de OS-versie in plaats van op Buildnummer, en zet ook usb-foutopsporing aan (Beveiligingsinstellingen), anders werkt klikken niet.\nElke andere telefoon: zoek in de Instellingen naar Buildnummer.';

  @override
  String get stepAllow => 'Tik op de telefoon op Toestaan';

  @override
  String stepAllowNamed(String device) {
    return 'Op $device: tik op Toestaan. Vink Altijd toestaan vanaf deze computer aan.';
  }

  @override
  String get setupWaiting => 'Wachten op de telefoon…';

  @override
  String get setupCables => 'Veel kabels laden alleen op. Probeer een andere.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Zodra je het toestaat, kan $_temp0 de telefoon zien en bedienen zonder het te vragen. Doe dit alleen met je eigen telefoon.';
  }

  @override
  String get setupUnsupported =>
      'Deze computer kan een telefoon niet via een kabel tonen.';

  @override
  String airplayOn(String device) {
    return 'Op $device:';
  }

  @override
  String get airplayStep1 =>
      'Open het bedieningspaneel (veeg omlaag vanaf rechtsboven)';

  @override
  String get airplayStep2 => 'Tik op Schermspiegeling';

  @override
  String airplayStep3(String computer) {
    return 'Kies “$computer”';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Luisteren… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Alleen kijken. Geen geluid. Beta: een iOS-update kan het breken.';

  @override
  String get airplayMacTitle => 'Een Mac kan dit al';

  @override
  String airplayMacBody(String device) {
    return 'Kies op $device deze Mac onder Schermspiegeling, of gebruik iPhone-synchronisatie.';
  }

  @override
  String get useFerretAnyway => 'Toch Ferret gebruiken';

  @override
  String airplayConnecting(String device) {
    return '$device maakt verbinding';
  }

  @override
  String get airplayConnectingBody =>
      'De naam is hoe het apparaat zichzelf noemt. Zeg alleen ja als het van jou is.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Niemand koos $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret luisterde twee minuten en stopte toen.';

  @override
  String get listenAgain => 'Opnieuw luisteren';

  @override
  String viewingDetail(String time, String way) {
    return 'Sinds $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return '$device vragen…';
  }

  @override
  String get lookForCableTitle => 'Zoeken naar telefoons op een kabel';

  @override
  String get lookForCableBody =>
      'Toont elke Android-telefoon die is aangesloten met usb-foutopsporing aan.';

  @override
  String get summaryCable => 'Zoekt naar een kabel';

  @override
  String sharingReconnecting(String device) {
    return '$device viel weg. Even wachten tot het terug is.';
  }

  @override
  String get endStoppedHereTitle => 'Gestopt';

  @override
  String endStoppedHereBody(String device) {
    return '$device deelt zijn scherm niet meer.';
  }

  @override
  String get allowNoticeBody => 'Zeg alleen ja als het van jou is.';

  @override
  String get controlAsk => 'Bedienen';

  @override
  String get controlAsking => 'Vragen…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Tik op $device op Eén keer of Altijd om $_temp0 daar te laten klikken en typen.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Je kunt nu klikken en typen op $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device zei nee tegen bediening. Je kunt nog wel meekijken.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Niemand antwoordde op $device. Klik op Bedienen om het opnieuw te vragen.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device heeft de bediening gestopt. Je kunt nog wel meekijken.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Wil je via wifi klikken en typen, zet dan Ferret-bediening aan op $device: open daar Ferret en ga naar Instellingen → Naar je computer.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Toestaan dat $computer $phone bedient terwijl het scherm getoond wordt?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Toestaan dat $computer $phone bedient?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Terwijl het dit scherm toont, kan $computer hier tikken, vegen en typen, tot je het stopt.';
  }

  @override
  String get controlAlways => 'Altijd';

  @override
  String get controlOnce => 'Eén keer';

  @override
  String get controlNo => 'Nee';

  @override
  String controlledTitle(String computer) {
    return 'Wordt bediend door $computer';
  }

  @override
  String get controlledBody =>
      'Het kan hier tikken en typen terwijl het dit scherm toont.';

  @override
  String get controlStop => 'Bediening stoppen';

  @override
  String get controlStopSharing => 'Delen stoppen';

  @override
  String get noticeControlChannel => 'Bediening vanaf een computer';

  @override
  String get settingsControlTitle => 'Bediening vanaf een computer';

  @override
  String get settingsControlPowerUps =>
      'Een computer die dit scherm toont, kan hier tikken en typen via Power-ups. Hij vraagt het je eerst.';

  @override
  String get settingsControlService =>
      'Ferret-bediening staat aan. Een computer die dit scherm toont, kan hier tikken en typen nadat hij het je gevraagd heeft.';

  @override
  String get settingsControlOff =>
      'Wil je een computer die dit scherm toont hier laten tikken en typen, zet dan Ferret-bediening aan in de Toegankelijkheid-instellingen van Android.';

  @override
  String get settingsControlTurnOn => 'Ferret-bediening aanzetten…';

  @override
  String get settingsControlTurnOnShort => 'Bediening aanzetten…';

  @override
  String get settingsControlOpen => 'Toegankelijkheid-instellingen';

  @override
  String get settingsControlOpenShort => 'Instellingen openen';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count computers bedienen',
      one: '1 computer bedient',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return '$_temp0 $_temp1 zonder te vragen.';
  }

  @override
  String get settingsControlAskAgain => 'Elke keer vragen';

  @override
  String get controlDisclosureTitle => 'Ferret-bediening aanzetten?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Ferret-bediening is een toegankelijkheidsservice van Android. Daarmee kan een computer die je hebt gekoppeld tikken, vegen, op Terug en Home drukken en typen op $_temp0.\n\nHij doet dat alleen terwijl je dit scherm aan die computer toont en ja hebt gezegd tegen bediening. Een melding laat dat de hele tijd zien, met Stoppen.\n\nOm te typen leest hij het tekstveld waarin je typt. Hij leest niets anders, bewaart niets en stuurt niets door.';
  }

  @override
  String get controlDisclosureSteps =>
      'Tik vervolgens bij Toegankelijkheid op Ferret-bediening en zet het aan.';

  @override
  String get controlDisclosureOpen => 'Instellingen openen';

  @override
  String get notNow => 'Niet nu';

  @override
  String useCamera(String device) {
    return 'Camera van $device gebruiken';
  }

  @override
  String get useCameraShort => 'Camera gebruiken';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Camera';
  }

  @override
  String get cameraSavePicture => 'Foto bewaren';

  @override
  String get cameraSwitch => 'Camera wisselen';

  @override
  String get cameraUseAgain => 'Opnieuw gebruiken';

  @override
  String get cameraPictureNote =>
      '720p met 30 beelden per seconde, zoals een webcam.';

  @override
  String cameraWaitingBody(String device) {
    return 'Tik op $device op Eén keer of Altijd om de camera aan te zetten.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Niets te zien op $device? Open daar Ferret.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Iemand tikte op $device op Nee.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device is bezet';
  }

  @override
  String get cameraBusyBody =>
      'Het scherm of de camera staat al aan voor een apparaat. Stop dat eerst.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device kan zijn camera niet delen';
  }

  @override
  String get cameraUnsupportedBody =>
      'De camera van een telefoon gebruiken kan alleen met een Android-telefoon met de nieuwste Ferret.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'Camera staat uit op $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Op $device: open Ferret → Instellingen → Naar je computer en zet Laat mijn computers vragen om deze camera te gebruiken aan. Open daarna daar $_temp0 en controleer of die mag vragen.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device kon zijn camera niet aanzetten';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'Op $device: open Ferret en sta de camera toe. Vraag het daarna opnieuw.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'De camera van $device is uit.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device heeft zijn camera uitgezet';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android sloot de camera, of een andere app nam hem over. Gebruik hem opnieuw zodra $device klaar is.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device kon zijn camera niet starten.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Camera van $device in gebruik';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Je gebruikte de camera van $device gedurende $duration om $time';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de camera van deze tablet',
        'other': 'de camera van deze telefoon',
      },
    );
    return '$device gebruikte $_temp0 gedurende $duration om $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Stoppen met de camera van $device?';
  }

  @override
  String get cameraLeaveBody =>
      'Als je deze pagina verlaat, gaat de camera uit.';

  @override
  String get cameraKeep => 'Aan laten';

  @override
  String cameraAskTitle(String computer) {
    return '$computer wil je camera gebruiken';
  }

  @override
  String get cameraAskBody =>
      'Hij kijkt mee door de camera en luistert mee via de microfoon, tot je het stopt.';

  @override
  String cameraOnTitle(String computer) {
    return 'Camera staat aan voor $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Hij kijkt en luistert mee via $_temp0. Sinds $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de camera van deze tablet',
        'other': 'de camera van deze telefoon',
      },
    );
    return 'Hij kijkt mee door $_temp0. De microfoon staat uit. Sinds $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Hij kijkt en luistert mee via $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de camera van deze tablet',
        'other': 'de camera van deze telefoon',
      },
    );
    return 'Hij kijkt mee door $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Camera voor een computer';

  @override
  String get settingsCameraTitle => 'Camera voor een computer';

  @override
  String get settingsCameraAllow =>
      'Laat mijn computers vragen om deze camera te gebruiken';

  @override
  String get settingsCameraAllowBody =>
      'Je antwoordt Eén keer, Altijd of Nee. Een melding met Stoppen blijft staan zolang de camera aan is.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count computers gebruiken deze camera zonder te vragen.',
      one: '1 computer gebruikt deze camera zonder te vragen.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'de camera van deze tablet',
        'other': 'de camera van deze telefoon',
      },
    );
    return 'Vragen om $_temp0 te gebruiken';
  }

  @override
  String get permissionCameraAskOff =>
      'Camera is uit voor elke computer. Zet hem aan in Instellingen → Naar je computer.';

  @override
  String get cameraTitle => 'Camera';

  @override
  String displayUse(String device) {
    return '$device als beeldscherm gebruiken';
  }

  @override
  String displayStopUsing(String device) {
    return '$device niet meer als beeldscherm gebruiken';
  }

  @override
  String get displayUseShort => 'Als beeldscherm';

  @override
  String get displayStopShort => 'Beeldscherm stoppen';

  @override
  String displayAskingTitle(String device) {
    return '$device vragen om een beeldscherm te zijn…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Iemand op $device moet daar ja zeggen.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Beeldscherm maken voor $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device is een beeldscherm voor $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Sinds $time · Rangschik het in Systeeminstellingen → Beeldschermen';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device zei nee tegen een beeldscherm zijn',
        'timedOut': 'Niemand antwoordde op $device',
        'busy': '$device is al het beeldscherm van een andere computer',
        'unsupported':
            '$device kan nog geen beeldscherm zijn. Werk daar Ferret bij.',
        'notConnected': '$device is niet verbonden',
        'noAnswer': '$device antwoordde niet',
        'cannotExtend': 'Deze Mac kan geen extra beeldscherm maken. Daarvoor is macOS 12.3 of nieuwer nodig.',
        'needsScreenRecording':
            'Sta Ferret toe bij Schermopname om $device als beeldscherm te gebruiken',
        'stoppedHere': 'Gestopt met $device als beeldscherm gebruiken',
        'stoppedThere': '$device is gestopt als beeldscherm',
        'lostConnection': '$device kwijt, dus het beeldscherm is verdwenen',
        'systemEnded': 'macOS heeft het beeldscherm op $device beëindigd',
        'other': 'Het beeldscherm op $device werkt niet meer',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Systeeminstellingen → Privacy en beveiliging → Schermopname. Zet Ferret aan, stop het en open het opnieuw. Staat de schakelaar grijs? Op een Mac van het werk bepaalt je IT-afdeling dat.';

  @override
  String get displayOpenSettings => 'Instellingen openen';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'android': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    return '$device wil $_temp0 als beeldscherm gebruiken';
  }

  @override
  String get displayAllowBody =>
      'Je muis en toetsenbord werken op het bureaublad ervan. Sta het alleen toe als het van jou is.';

  @override
  String get displayAllow => 'Toestaan';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Deze Mac',
        'windows': 'Deze pc',
        'android': 'Deze telefoon',
        'tablet': 'Deze tablet',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 is het beeldscherm van $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Sinds $time · Esc verlaat volledig scherm';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Beeldscherm';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Verbinden met $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device maakt een beeldscherm ter grootte van dit scherm.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Beeldscherm van $device';
  }

  @override
  String get displayEscHint => 'Esc verlaat volledig scherm';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'android': 'deze telefoon',
        'tablet': 'deze tablet',
        'other': 'deze computer',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device gebruikt $_temp0 niet meer als beeldscherm',
        'stoppedHere': 'Gestopt als beeldscherm van $device',
        'lostConnection': '$device kwijt',
        'noAnswer': '$device stuurde zijn beeldscherm niet',
        'denied': '$device trok zijn aanbod in',
        'other': 'Het beeldscherm van $device werkt niet meer',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device kan je klikken nog niet aannemen: sta daar Ferret toe bij Toegankelijkheid.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Je vingers werken als zijn muis. Sta het alleen toe als het van jou is.';

  @override
  String displayShowingSince(String time) {
    return 'Sinds $time';
  }

  @override
  String get displayTouchHint =>
      'Tik om te klikken · Houd vast om rechts te klikken · Twee vingers om te scrollen';

  @override
  String displayHandleLabel(String device) {
    return 'De balk voor het beeldscherm van $device tonen';
  }

  @override
  String displayStopTitle(String device) {
    return 'Stoppen als beeldscherm van $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'De vensters ervan op dit scherm gaan terug naar $device.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Werkt in onze tests, nog niet op genoeg echte apparaten';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Deze tablet',
        'other': 'Deze telefoon',
      },
    );
    return '$_temp0 is het beeldscherm van $device';
  }

  @override
  String get displayingBody =>
      'Tik om het weer te zien. Het stopt vanzelf na 10 minuten op de achtergrond.';

  @override
  String get desktop => 'Bureaublad';

  @override
  String get openAppShort => 'App openen';

  @override
  String openAppOn(String device) {
    return 'Een app van $device in een venster openen';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Bureaublad';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key verlaat volledig scherm';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Zoek in de apps van $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Open op $device';
  }

  @override
  String get appKeepOnTop => 'Altijd bovenop';

  @override
  String appMoveToPhone(String device) {
    return 'Naar $device verplaatsen';
  }

  @override
  String get appOpenOwnWindow => 'In eigen venster openen';

  @override
  String get appMoveToDesktop => 'Naar Bureaublad verplaatsen';

  @override
  String get desktopFavourites => 'Favorieten';

  @override
  String get desktopRecent => 'Recent';

  @override
  String get desktopAllApps => 'Alle apps';

  @override
  String desktopNoResults(String query) {
    return 'Geen app past bij ‘$query’';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Instellingen';

  @override
  String get desktopSettingsApp => 'Bureaubladinstellingen';

  @override
  String get desktopWallpaperTracks => 'Sporen';

  @override
  String get desktopWallpaperPaws => 'Pootjes';

  @override
  String get desktopWallpaperRelay => 'Estafette';

  @override
  String get desktopWallpaperOled => 'Zwart (OLED)';

  @override
  String get desktopPhoneApps => 'Telefoonapps';

  @override
  String get desktopAppSize => 'App-grootte';

  @override
  String get desktopAppSizeKeywords => 'schaal zoom groter kleiner tekst';

  @override
  String get desktopAppSizeNote =>
      'Apps die je vanaf nu opent, krijgen de nieuwe grootte.';

  @override
  String get desktopPictures => 'Afbeeldingen';

  @override
  String get desktopAddFavourite => 'Aan favorieten toevoegen';

  @override
  String get desktopRemoveFavourite => 'Uit favorieten verwijderen';

  @override
  String desktopLoading(String device) {
    return 'Apps van $device bekijken…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Verbind $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Bureaublad opent de apps van de telefoon via adb: een USB-kabel met USB-foutopsporing, of draadloze foutopsporing op hetzelfde wifi.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Bureaublad heeft Android 10 of nieuwer nodig';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device heeft Android $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Geen apps gevonden';

  @override
  String desktopNoAppsBody(String device) {
    return 'Ontgrendel $device en probeer het opnieuw.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device kan niet meer apps tegelijk sturen';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Sluit een van zijn vensters om $app te openen.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app staat weer op $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret kon de app niet naar voren halen. Open hem via de recente apps van de telefoon.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'De apps van $device staan in het Dock';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Klik op een app om hem in een venster te openen, of druk op $keys om ze allemaal te doorzoeken.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Klik op een app om hem in een venster te openen, of doorzoek ze allemaal met het vergrootglas.';

  @override
  String appOpening(String app) {
    return '$app openen…';
  }

  @override
  String appMoving(String app, String device) {
    return '$app van $device halen…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app is op $device gebleven';
  }

  @override
  String get appStayedBody =>
      'Sommige apps openen alleen op het eigen scherm van de telefoon. In gesplitst scherm? Sluit dat en probeer het opnieuw.';

  @override
  String appLockedTitle(String device) {
    return 'Ontgrendel $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app opent hier zodra het ontgrendeld is.';
  }

  @override
  String get endPhoneLockedBody => 'Ontgrendel het en probeer het opnieuw.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device kon $app niet sturen';
  }

  @override
  String get appFailedBody => 'Probeer het opnieuw, of herstart de telefoon.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device is niet meer verbonden';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Verbind hem opnieuw en open $app nog een keer.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Kon de apps van $device niet bekijken';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Loslaten om naar $device te sturen';
  }

  @override
  String get dropHoverAdb =>
      'Apps (.apk) worden geïnstalleerd. Andere bestanden gaan naar Downloads.';

  @override
  String get dropHoverFerret =>
      'Bestanden komen waar Ferret ontvangen bestanden bewaart. Om apps te installeren, sluit je een kabel aan of zet je Draadloze foutopsporing aan.';

  @override
  String filesCopying(String file, String device, int percent) {
    return '$file kopiëren naar $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden kopiëren naar $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return '$file sturen naar $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden sturen naar $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return '$app kopiëren naar $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return '$app installeren…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return '$app installeren, $index van $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return '$app installeren… Kijk op $device, misschien wordt je iets gevraagd.';
  }

  @override
  String appInstalled(String app) {
    return '$app geïnstalleerd.';
  }

  @override
  String appUpdated(String app) {
    return '$app bijgewerkt.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps geïnstalleerd.',
      one: '1 app geïnstalleerd.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed apps geïnstalleerd',
      one: '1 app geïnstalleerd',
    );
    return '$_temp0, $failed niet.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device heeft een nieuwere $app. De gegevens werken misschien niet met deze oudere versie.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device houdt de nieuwere $app. Android laat alleen testversies terugzetten naar een oudere versie.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app op $device komt van iemand anders. Verwijder hem daar eerst om deze te installeren. Daarmee verdwijnen ook zijn gegevens, dus maak eerst een back-up.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Niet genoeg ruimte op $device voor $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app is niet gemaakt voor $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app heeft een nieuwere Android nodig.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device blokkeert installaties vanaf een computer.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Kan $app niet installeren.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android zei: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file staat in Downloads op $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden staan in Downloads op $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret kan .$extension-bestanden nog niet installeren. Het staat in Downloads op $device.';
  }

  @override
  String get foldersNotYet => 'Mappen kunnen nog niet worden verstuurd.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Kan $file niet naar $device sturen.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kan $count bestanden niet naar $device sturen.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file staat op $device. Om het vanaf hier te installeren, sluit je een kabel aan of zet je Draadloze foutopsporing aan.';
  }

  @override
  String filesSent(String file, String device) {
    return '$file naar $device gestuurd.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden naar $device gestuurd.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Toch proberen';

  @override
  String get openApp => 'Openen';

  @override
  String get showDetails => 'Details';

  @override
  String get showFailed => 'Tonen';

  @override
  String get sendFile => 'Bestand sturen…';

  @override
  String closeAppTitle(String app) {
    return '$app sluiten?';
  }

  @override
  String closeAppBody(String device) {
    return 'De app sluit ook op $device.';
  }

  @override
  String closeAppNamed(String app) {
    return '$app sluiten';
  }

  @override
  String get dontAskAgain => 'Niet meer vragen';

  @override
  String get forceStop => 'Gedwongen stoppen';

  @override
  String forceStopTitle(String app) {
    return '$app gedwongen stoppen?';
  }

  @override
  String forceStopBody(String device) {
    return 'Alles wat de app op $device doet stopt, ook op de achtergrond. Wat niet is opgeslagen, kan verloren gaan.';
  }

  @override
  String get desktopAskBeforeClosing => 'Vragen voor het sluiten van een app';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'sluiten afsluiten stoppen bevestigen venster';

  @override
  String get desktopOpenInWindow => 'Openen in een venster';
}
