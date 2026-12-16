// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class PowerLocalizationsNl extends PowerLocalizations {
  PowerLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Power-ups';

  @override
  String get back => 'Terug';

  @override
  String get settingsUnsupported =>
      'Power-ups zijn extra mogelijkheden voor Android-telefoons. Hier valt niets in te stellen.';

  @override
  String get settingsSummaryStandard =>
      'Ferret draait als een gewone app. Met Shizuku of root kan het je klembord ook op de achtergrond versturen.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku staat aan. Ferret kan je klembord op de achtergrond versturen.';

  @override
  String get settingsSummaryRoot =>
      'Root staat aan. Ferret kan je klembord op de achtergrond versturen, ook na een herstart.';

  @override
  String get settingsOpen => 'Power-ups openen';

  @override
  String get settingsShortStandard => 'Uit';

  @override
  String get settingsShortShizuku => 'Shizuku aan';

  @override
  String get settingsShortRoot => 'Root aan';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Wat $_temp0 Ferret laat doen';
  }

  @override
  String get rungBasic => 'Basis';

  @override
  String get rungNotifications => '+ Meldingen';

  @override
  String get rungMessagesAndCalls => '+ Berichten en gesprekken';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Aan';

  @override
  String get rungOff => 'Nog niet aan';

  @override
  String get perkFiles => 'Bestanden sturen en ontvangen';

  @override
  String get perkClipboardTap => 'Je klembord met een tik versturen';

  @override
  String get perkHandoff => 'Verdergaan met een pagina op een ander apparaat';

  @override
  String get perkMedia => 'Bedienen wat er speelt';

  @override
  String get perkFind => 'Een kwijt apparaat laten rinkelen';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'De meldingen van $_temp0 op je andere apparaten zien';
  }

  @override
  String get perkReplies => 'Ze daar beantwoorden en sluiten';

  @override
  String get perkMessages =>
      'Sms-berichten lezen en beantwoorden vanaf je computer';

  @override
  String get perkCalls => 'Zien wie er belt, en opnemen of weigeren';

  @override
  String get perkClipboardBackground =>
      'Wat je kopieert automatisch versturen, ook op de achtergrond';

  @override
  String get perkOneTapSetup =>
      'Toegang tot meldingen en draaien op de achtergrond met één tik aanzetten';

  @override
  String get perkSameAsShizuku => 'Alles wat Shizuku toevoegt';

  @override
  String get perkSurvivesRestart =>
      'Blijft werken nadat de telefoon opnieuw is opgestart';

  @override
  String get notificationsOpenSettings => 'Toegang tot meldingen openen';

  @override
  String get notificationsOpenShort => 'Instellingen openen';

  @override
  String get notificationsTurnOnNow => 'Nu aanzetten';

  @override
  String get notificationsRestricted =>
      'Als Android zegt dat de instelling beperkt is, open dan App-info, tik op de drie puntjes en kies Beperkte instellingen toestaan. Probeer het daarna opnieuw.';

  @override
  String get appInfo => 'App-info';

  @override
  String get messagesHint =>
      'Ferret vraagt hierom als je Berichten of Gesprekken aanzet. Per ongeluk nee gezegd? Wijzig het in App-info.';

  @override
  String get shizukuTitle => 'Shizuku instellen';

  @override
  String get shizukuIntro =>
      'Shizuku is een gratis open-sourceapp. Hiermee kan Ferret een paar dingen doen die Android voor het systeem bewaart, zonder je telefoon te rooten.';

  @override
  String get stepInstallTitle => '1. Shizuku installeren';

  @override
  String get stepInstallBody =>
      'Haal het op de website. Het staat ook op F-Droid.';

  @override
  String get stepInstallButton => 'Shizuku downloaden';

  @override
  String get stepStartTitle => '2. Shizuku starten';

  @override
  String get stepStartBody =>
      'Open Shizuku en volg de stappen om te starten. Kom daarna hier terug. Ferret controleert opnieuw als je terugkomt.';

  @override
  String get stepStartButton => 'Shizuku openen';

  @override
  String get stepAllowTitle => '3. Ferret toestaan';

  @override
  String get stepAllowBody =>
      'Shizuku vraagt of Ferret het mag gebruiken. Kies Altijd toestaan.';

  @override
  String get stepAllowButton => 'Ferret toestaan';

  @override
  String get shizukuOn => 'Shizuku staat aan.';

  @override
  String get shizukuOnBody =>
      'Volgende stap: zet Automatisch versturen op de achtergrond aan in Instellingen → Klembord. Shizuku stopt als de telefoon opnieuw opstart. Start het dan opnieuw vanuit de app.';

  @override
  String get stopUsingShizuku => 'Shizuku niet meer gebruiken';

  @override
  String get noticeShizukuRefused =>
      'Shizuku zei nee. Open Shizuku, sta Ferret toe in de lijst met apps en probeer het opnieuw.';

  @override
  String get noticeShizukuNotOpened =>
      'Kon Shizuku niet openen. Controleer of het is geïnstalleerd.';

  @override
  String get noticeLinkFailed =>
      'Kon de browser niet openen. Zoek naar Shizuku op F-Droid of GitHub.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Android nam de wijziging niet aan. Probeer het opnieuw, of zet het aan in de instellingen van $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'Rootrechten zijn geweigerd. Sta Ferret toe in je rootbeheer en probeer het opnieuw.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Kon de instellingen van $_temp0 niet openen. Open Instellingen, dan Apps, dan Ferret.';
  }

  @override
  String get batteryTitle => 'Ferret op de achtergrond laten draaien';

  @override
  String get batteryBody =>
      'Voorkomt dat Android Ferret in slaap brengt, zodat je apparaten verbonden blijven.';

  @override
  String get batteryOn => 'Ferret mag op de achtergrond draaien.';

  @override
  String get turnOn => 'Aanzetten';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Deze tablet',
        'other': 'Deze telefoon',
      },
    );
    return '$_temp0 is niet geroot, en dat hoeft ook niet: Shizuku voegt dezelfde functies toe.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Root gevonden op $_temp0.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'deze tablet',
        'other': 'deze telefoon',
      },
    );
    return 'Root gevonden op $_temp0 ($manager).';
  }

  @override
  String get rootWarning =>
      'Root geeft een app volledige controle over je telefoon. Zet dit alleen aan als je de telefoon zelf hebt geroot. Ferret gebruikt root alleen voor wat hierboven staat en voor niets anders, en alleen zolang dit aan staat.';

  @override
  String get useRoot => 'Root gebruiken';

  @override
  String get rootPromptHint => 'Je rootbeheer vraagt je om te bevestigen.';

  @override
  String get rootOn => 'Root staat aan.';

  @override
  String get stopUsingRoot => 'Root niet meer gebruiken';

  @override
  String get cardStartShizuku =>
      'Start Shizuku en Ferret verstuurt wat je kopieert automatisch.';

  @override
  String get cardAllowShizuku =>
      'Sta Shizuku toe en Ferret verstuurt wat je kopieert automatisch.';

  @override
  String get cardShizukuStopped =>
      'Shizuku is gestopt, dus het klembord op de achtergrond is gepauzeerd. Het stopt elke keer dat de telefoon opnieuw opstart. Start het opnieuw.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku staat Ferret niet meer toe, dus het klembord op de achtergrond is gepauzeerd.';

  @override
  String get cardUseRoot =>
      'Gebruik root en Ferret verstuurt wat je kopieert automatisch.';

  @override
  String get cardRootLost =>
      'Rootrechten zijn ingetrokken, dus het klembord op de achtergrond is gepauzeerd.';

  @override
  String get cardSetUp => 'Power-ups openen';

  @override
  String get cardAskAgain => 'Opnieuw vragen';
}
