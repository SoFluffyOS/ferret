// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class RemoteInputLocalizationsNl extends RemoteInputLocalizations {
  RemoteInputLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Bediening';

  @override
  String get useAsTouchpad => 'Bedienen';

  @override
  String get back => 'Terug';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device $_temp0 bedient?';
  }

  @override
  String consentBody(String device) {
    return '$device kan hier de aanwijzer bewegen, klikken en typen, tot je het stopt. Je ziet het de hele tijd.';
  }

  @override
  String get allowOnce => 'Eén keer toestaan';

  @override
  String get allowAlways => 'Altijd toestaan';

  @override
  String get dontAllow => 'Niet toestaan';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'Sinds $time. Het kan de aanwijzer bewegen en typen.';
  }

  @override
  String get stop => 'Bediening stoppen';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device bedient $_temp0';
  }

  @override
  String get activityStop => 'Stoppen';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device bediende $_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min lang',
      one: '1 min lang',
      zero: 'Minder dan een minuut',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Tik op Bediening stoppen om $_temp0 terug te nemen.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device kan $_temp0 nog niet bedienen';
  }

  @override
  String permissionBody(String device) {
    return 'Sta Ferret toe in de instellingen voor Toegankelijkheid en probeer het daarna opnieuw op $device.';
  }

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get dismiss => 'Sluiten';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
      zero: 'minder dan een minuut',
    );
    return '$device bediende $_temp0 gedurende $_temp1 om $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Laat mijn apparaten $_temp0 bedienen';
  }

  @override
  String get settingsEnabledBody =>
      'Een telefoon wordt het touchpad en toetsenbord ervan, of een andere computer leent zijn eigen. Elk apparaat vraagt het je eerst.';

  @override
  String get statusReadyQuartz => 'Aan. Gebruikt toegang via Toegankelijkheid.';

  @override
  String get statusReadySendInput =>
      'Aan. Apps die als beheerder draaien, kunnen niet worden bediend.';

  @override
  String get statusReadyUinput => 'Aan. Gebruikt een virtueel invoerapparaat.';

  @override
  String get statusReadyXdotool =>
      'Aan. Gebruikt xdotool, dat alleen op X11 werkt.';

  @override
  String get statusReadyYdotool => 'Aan. Gebruikt ydotool.';

  @override
  String get statusNeedsPermission => 'Toegang via Toegankelijkheid staat uit';

  @override
  String get statusNeedsPermissionBody =>
      'macOS vraagt het eerst voordat een app de aanwijzer mag bewegen of mag typen. Zet Ferret in de lijst aan en kom dan terug. Staat de schakelaar grijs? Op een Mac van het werk bepaalt je IT-afdeling dat.';

  @override
  String get allowAccess => 'Toegang toestaan';

  @override
  String get statusNoLinuxBackend =>
      'Deze computer kan nog niet worden bediend';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret heeft schrijftoegang tot /dev/uinput nodig, of xdotool (X11) of ydotool (Wayland). Installeer er een met je pakketbeheerder en controleer het daarna opnieuw.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool is geïnstalleerd, maar de service draait niet';

  @override
  String get statusYdotoolNotRunningBody =>
      'Start de ydotoold-service en controleer het daarna opnieuw.';

  @override
  String get statusFailed => 'Nog niet gecontroleerd';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Ferret weet nog niet of het $_temp0 mag bedienen. Controleer het opnieuw.';
  }

  @override
  String get checkAgain => 'Opnieuw controleren';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Wil je één telefoon of computer $_temp0 laten bedienen zonder te vragen, open die dan via Home.';
  }

  @override
  String get settingsHostTitle => 'Aanwijzer en toetsenbord';

  @override
  String get settingsTouchpadTitle => 'Touchpad';

  @override
  String get summaryOn => 'Aan';

  @override
  String get summaryOff => 'Uit';

  @override
  String get summaryNeedsAccess => 'Toegang nodig';

  @override
  String get summaryUnavailable => 'Nog niet beschikbaar';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 bedienen zonder te vragen';
  }

  @override
  String get permissionAlwaysDetail =>
      'Je ziet het nog steeds de hele tijd, met Bediening stoppen.';

  @override
  String get permissionAlwaysOff =>
      'Bediening staat uit. Zet het aan in Instellingen → Bediening.';

  @override
  String get settingsHistoryTitle => 'Wie het bediende';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Nog geen apparaat heeft $_temp0 bediend.';
  }

  @override
  String get clearHistory => 'Geschiedenis wissen';

  @override
  String get settingsSpeed => 'Snelheid van het touchpad';

  @override
  String get settingsSpeedBody =>
      'Hoe ver de aanwijzer beweegt bij dezelfde beweging van je vinger.';

  @override
  String get settingsNaturalScroll => 'Natuurlijk scrollen';

  @override
  String get settingsNaturalScrollBody =>
      'Beweeg twee vingers omhoog om omlaag te scrollen, zoals op het scherm van je telefoon.';

  @override
  String requesting(String device) {
    return '$device vragen…';
  }

  @override
  String waitingTitle(String device) {
    return 'Wachten op $device';
  }

  @override
  String waitingBody(String device) {
    return 'Op $device: klik op Eén keer toestaan. Kies Altijd toestaan, dan vraagt het niet opnieuw.';
  }

  @override
  String get cancel => 'Annuleren';

  @override
  String get touchpadHint =>
      'Eén vinger beweegt. Tik om te klikken, houd vast om rechts te klikken. Twee vingers scrollen. Tik en schuif dan om te slepen.';

  @override
  String get leftButton => 'Linksklik';

  @override
  String get rightButton => 'Rechtsklik';

  @override
  String get keyboardHint => 'Typ hier';

  @override
  String get showKeyboard => 'Toetsenbord';

  @override
  String get hideKeyboard => 'Toetsenbord verbergen';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Links';

  @override
  String get keyRight => 'Rechts';

  @override
  String get keyUp => 'Omhoog';

  @override
  String get keyDown => 'Omlaag';

  @override
  String get mediaPrevious => 'Vorige';

  @override
  String get mediaPlayPause => 'Afspelen of pauzeren';

  @override
  String get mediaNext => 'Volgende';

  @override
  String get volumeDown => 'Volume omlaag';

  @override
  String get volumeMute => 'Dempen';

  @override
  String get volumeUp => 'Volume omhoog';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device zei nee.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Niemand antwoordde op $device.';
  }

  @override
  String deniedBusy(String device) {
    return 'Een ander apparaat bedient $device op dit moment.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device heeft eerst toegang via Toegankelijkheid nodig. Op $device: open Ferret en sta het toe.',
        'linux':
            '$device heeft eerst schrijftoegang tot /dev/uinput nodig, of xdotool of ydotool. Op $device: open Ferret → Instellingen → Bediening om te zien wat er nodig is.',
        'other':
            '$device heeft eerst toestemming nodig om de aanwijzer te bewegen en te typen. Op $device: open Ferret → Instellingen → Bediening en klik op Toegang toestaan.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device kan nog niet worden bediend. Er is schrijftoegang tot /dev/uinput nodig, of xdotool of ydotool. Op $device: open Ferret → Instellingen → Bediening om te zien welke.',
        'other':
            '$device kan nog niet worden bediend. Op $device: open Ferret → Instellingen → Bediening om te zien waarom.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'Bediening staat uit op $device. Op $device: open Ferret → Instellingen → Bediening en zet het aan.';
  }

  @override
  String deniedVersion(String device) {
    return '$device draait een oudere Ferret. Werk Ferret bij op $device en probeer het opnieuw.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Iemand heeft het gestopt op $device.';
  }

  @override
  String get stoppedIdle => 'Gestopt na lange tijd zonder invoer.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return '$device laat $_temp0 het niet meer bedienen.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device kan de aanwijzer niet meer bewegen of typen. Op $device: controleer de toegang via Toegankelijkheid.',
        'linux':
            '$device kan de aanwijzer niet meer bewegen of typen. Op $device: open Ferret → Instellingen → Bediening en controleer /dev/uinput, xdotool of ydotool.',
        'other':
            '$device kan de aanwijzer niet meer bewegen of typen. Op $device: open Ferret → Instellingen → Bediening om te zien waarom.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Verbinding met $device verbroken.';
  }

  @override
  String unreachable(String device) {
    return '$device antwoordde niet. Op $device: open Ferret.';
  }

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String healthAsksFirst(String device) {
    return 'Vraagt eerst op $device';
  }

  @override
  String healthAlways(String device) {
    return 'Toegestaan op $device zonder te vragen';
  }

  @override
  String healthControlling(String device) {
    return 'Bedient nu $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Op $device: open Ferret → Instellingen → Bediening en klik op Toegang toestaan.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'Op $device: open Ferret → Instellingen → Bediening om te zien wat er nodig is.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Op $device: open Ferret → Instellingen → Bediening en zet Laat mijn apparaten $_temp0 bedienen aan.';
  }

  @override
  String healthVersion(String device) {
    return 'Ferret moet worden bijgewerkt op $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'Op $device: werk Ferret bij.';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device antwoordde de vorige keer niet';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'Op $device: open Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Vraagt eerst voordat het $_temp0 bedient';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Mag $_temp0 bedienen zonder te vragen';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Bedient nu $_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Uit op $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Open Instellingen → Bediening en zet Laat mijn apparaten $_temp0 bedienen aan.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Heeft toegang via Toegankelijkheid nodig op deze Mac',
        'windows': 'Heeft toestemming nodig op deze pc',
        'other': 'Heeft toestemming nodig op deze computer',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Open Instellingen → Bediening en klik op Toegang toestaan.';

  @override
  String get healthHostUnavailable => 'Kan nog niet worden bediend';

  @override
  String get healthHostUnavailableHelp =>
      'Open Instellingen → Bediening om te zien wat er nodig is.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Heeft toegang via Toegankelijkheid nodig op $device',
        'linux': 'Heeft uinput, xdotool of ydotool nodig op $device',
        'other': 'Heeft toestemming nodig op $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device kan niet worden bediend';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Uit op $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device $_temp0 vergrendelt?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device vraagt om het scherm nu te vergrendelen. Kies Altijd toestaan, dan vergrendelt het de volgende keer meteen.';
  }

  @override
  String lockDevice(String device) {
    return '$device vergrendelen';
  }

  @override
  String get lockShort => 'Vergrendelen';

  @override
  String lockAsking(String device) {
    return '$device vergrendelen…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Als het iets vraagt, antwoord dan op $device.';
  }

  @override
  String lockLocked(String device) {
    return '$device vergrendeld';
  }

  @override
  String lockDenied(String device) {
    return '$device zei nee tegen vergrendelen';
  }

  @override
  String lockTimedOut(String device) {
    return '$device antwoordde niet';
  }

  @override
  String get lockTimedOutDetail =>
      'Niemand zei op tijd ja, of het is offline gegaan.';

  @override
  String lockBusy(String device) {
    return '$device vraagt iets over een ander apparaat';
  }

  @override
  String lockTurnedOff(String device) {
    return 'Bediening staat uit op $device';
  }

  @override
  String get lockTurnedOffDetail =>
      'Zet het daar aan in Instellingen → Bediening.';

  @override
  String lockFailed(String device) {
    return '$device kon niet vergrendelen';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Deze Mac',
        'windows': 'Deze pc',
        'other': 'Deze computer',
      },
    );
    return '$_temp0 vergrendelen zonder te vragen';
  }

  @override
  String get permissionLockDetail =>
      'Vergrendel vanaf de telefoon, zonder vraag hier.';

  @override
  String presentOn(String device) {
    return 'Presenteren op $device';
  }

  @override
  String get presentShort => 'Presenteren';

  @override
  String get presentTitle => 'Presentatie';

  @override
  String get presentNext => 'Volgende';

  @override
  String get presentPrevious => 'Vorige';

  @override
  String get presentBlackScreen => 'Zwart scherm';

  @override
  String get presentShowSlides => 'Dia\'s tonen';

  @override
  String get presentTimerHint => 'De timer start met de eerste dia';

  @override
  String get presentRestartTimer => 'Tik op de tijd om opnieuw te beginnen';

  @override
  String get presentWorksWith =>
      'Werkt met PowerPoint, Keynote, Google Presentaties en pdf\'s op volledig scherm, zoals een presenter.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toestaan dat $device $_temp0 gebruikt met zijn toetsenbord en muis?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Als je op $device overschakelt, bewegen zijn toetsenbord en muis hier de aanwijzer, klikken en typen ze, tot je het stopt. Je ziet het de hele tijd.';
  }

  @override
  String get settingsScreenTitle => 'Eén toetsenbord en muis';

  @override
  String get shortcutScreenNext =>
      'Toetsenbord en muis naar de volgende computer';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Toetsenbord en muis terug naar $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Het toetsenbord en de muis van $_temp0 gebruiken op mijn andere computers';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next stuurt ze naar de volgende verbonden computer, $home haalt ze terug. Elke computer vraagt het de eerste keer.';
  }

  @override
  String get settingsScreenSwapMac => '⌘ is Ctrl op een pc of Linux-computer';

  @override
  String get settingsScreenSwapPc => 'Ctrl is ⌘ op een Mac';

  @override
  String get settingsScreenSwapBody =>
      'Kopiëren en plakken werken op beide hetzelfde. Heb je Ctrl en ⌘ al omgewisseld in de macOS-instellingen? Zet dit dan uit.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Aan. $next gaat naar $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Aan. Nog geen computer om naartoe te schakelen: open Ferret op je andere computer.';

  @override
  String get settingsScreenAccess =>
      'Heeft Invoercontrole en Toegankelijkheid nodig';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Zodat Ferret de toetsen en aanwijzer van $_temp0 kan vasthouden terwijl ze op een andere computer zijn. Blijft dit staan nadat je beide hebt toegestaan, stop Ferret dan en open het opnieuw.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Een andere app gebruikt $next of $home, dus ze bereiken Ferret niet.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next naar de volgende computer, $home terug hierheen';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$next op $_temp0 stuurt het toetsenbord en de muis naar de volgende verbonden computer, op volgorde van naam. Druk er opnieuw op tot je bij $device bent. $home haalt ze terug. $device vraagt het de eerste keer.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Open Instellingen → Bediening en zet Het toetsenbord en de muis van $_temp0 gebruiken op mijn andere computers aan.';
  }

  @override
  String activityScreenAway(String device) {
    return 'Toetsenbord en muis op $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home haalt ze terug';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Wachten tot $device je toetsenbord en muis toestaat';
  }

  @override
  String get screenBringBack => 'Terughalen';

  @override
  String get screenNoComputer => 'Geen computer om naartoe te schakelen';

  @override
  String get screenNoComputerBody =>
      'Verbind eerst een Mac, pc of Linux-computer met Ferret.';

  @override
  String get screenNeedsAccess => 'Ferret heeft twee rechten nodig';

  @override
  String get screenNeedsAccessBody =>
      'Sta Invoercontrole en Toegankelijkheid toe in Systeeminstellingen → Privacy en beveiliging en druk daarna opnieuw op ⌃⌥→. Staat de schakelaar grijs? Op een Mac van het werk bepaalt je IT-afdeling dat.';

  @override
  String get settingsScreenAccessLinux =>
      'Moet het toetsenbord en de muis kunnen lezen';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret leest ze uit /dev/input, en daarvoor is de groep input nodig. Voer sudo usermod -aG input \$USER uit in een terminal en meld je daarna af en weer aan.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret kan het toetsenbord en de muis niet lezen';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Voer sudo usermod -aG input \$USER uit in een terminal, meld je af en weer aan en druk dan opnieuw op $next.';
  }

  @override
  String get screenSecureInput => 'Een wachtwoordveld is open';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Rond het af of sluit het en druk daarna opnieuw op ⌃⌥→. Zolang het open is, verbergt macOS je typwerk voor Ferret, dus je toetsen blijven op $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app houdt je toetsen vast';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Stop $app of sluit het wachtwoordveld en druk daarna opnieuw op ⌃⌥→. Het heeft de beveiligde invoer van macOS aangezet, die je typwerk voor Ferret verbergt.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Kon het toetsenbord en de muis van $_temp0 niet vasthouden';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Je toetsenbord en muis zijn terug op $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return '$device nam je toetsenbord en muis niet aan';
  }

  @override
  String screenLost(String device) {
    return '$device kwijt';
  }

  @override
  String screenStopped(String device) {
    return '$device heeft het gestopt';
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
  String controlWithTouchpad(String device) {
    return '$device bedienen met een touchpad en toetsenbord';
  }
}
