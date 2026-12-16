// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class PowerLocalizationsPl extends PowerLocalizations {
  PowerLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Dodatki';

  @override
  String get back => 'Wstecz';

  @override
  String get settingsUnsupported =>
      'Dodatki to dodatkowe możliwości dla telefonów z Androidem. Nie ma tu nic do skonfigurowania.';

  @override
  String get settingsSummaryStandard =>
      'Ferret działa jak zwykła aplikacja. Z Shizuku lub rootem może też wysyłać schowek w tle.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku jest włączone. Ferret może wysyłać schowek w tle.';

  @override
  String get settingsSummaryRoot =>
      'Root jest włączony. Ferret może wysyłać schowek w tle, także po ponownym uruchomieniu.';

  @override
  String get settingsOpen => 'Otwórz Dodatki';

  @override
  String get settingsShortStandard => 'Wyłączone';

  @override
  String get settingsShortShizuku => 'Shizuku włączone';

  @override
  String get settingsShortRoot => 'Root włączony';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'ten tablet',
        'other': 'ten telefon',
      },
    );
    return 'Na co $_temp0 pozwala Ferret';
  }

  @override
  String get rungBasic => 'Podstawowe';

  @override
  String get rungNotifications => '+ Powiadomienia';

  @override
  String get rungMessagesAndCalls => '+ Wiadomości i połączenia';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => 'Włączone';

  @override
  String get rungOff => 'Jeszcze nie włączone';

  @override
  String get perkFiles => 'Wysyłanie i odbieranie plików';

  @override
  String get perkClipboardTap => 'Wysyłanie schowka jednym stuknięciem';

  @override
  String get perkHandoff => 'Kontynuowanie strony na innym urządzeniu';

  @override
  String get perkMedia => 'Sterowanie tym, co gra';

  @override
  String get perkFind => 'Dzwonienie na zgubione urządzenie';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Powiadomienia $_temp0 na Twoich pozostałych urządzeniach';
  }

  @override
  String get perkReplies => 'Odpowiadanie na nie i odrzucanie stamtąd';

  @override
  String get perkMessages =>
      'Czytanie SMS-ów i odpowiadanie na nie z komputera';

  @override
  String get perkCalls => 'Podgląd, kto dzwoni, oraz odbieranie i odrzucanie';

  @override
  String get perkClipboardBackground =>
      'Samodzielne wysyłanie tego, co skopiujesz, także w tle';

  @override
  String get perkOneTapSetup =>
      'Włączenie dostępu do powiadomień i działania w tle jednym stuknięciem';

  @override
  String get perkSameAsShizuku => 'Wszystko, co dodaje Shizuku';

  @override
  String get perkSurvivesRestart =>
      'Działa dalej po ponownym uruchomieniu telefonu';

  @override
  String get notificationsOpenSettings => 'Otwórz dostęp do powiadomień';

  @override
  String get notificationsOpenShort => 'Otwórz ustawienia';

  @override
  String get notificationsTurnOnNow => 'Włącz teraz';

  @override
  String get notificationsRestricted =>
      'Jeśli Android pisze, że ustawienie jest ograniczone, otwórz Informacje o aplikacji, stuknij trzy kropki i wybierz Zezwól na ustawienia z ograniczeniami. Potem spróbuj ponownie.';

  @override
  String get appInfo => 'Informacje o aplikacji';

  @override
  String get messagesHint =>
      'Ferret prosi o to, gdy włączasz Wiadomości lub Połączenia. Odmówiono przez pomyłkę? Zmień to w Informacjach o aplikacji.';

  @override
  String get shizukuTitle => 'Skonfiguruj Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku to bezpłatna aplikacja o otwartym kodzie. Pozwala Ferret robić kilka rzeczy, które Android zostawia systemowi, bez rootowania telefonu.';

  @override
  String get stepInstallTitle => '1. Zainstaluj Shizuku';

  @override
  String get stepInstallBody =>
      'Pobierz je ze strony internetowej. Jest też w F-Droid.';

  @override
  String get stepInstallButton => 'Pobierz Shizuku';

  @override
  String get stepStartTitle => '2. Uruchom Shizuku';

  @override
  String get stepStartBody =>
      'Otwórz Shizuku i wykonaj jego kroki uruchamiania, a potem wróć tutaj. Ferret sprawdzi ponownie, gdy wrócisz.';

  @override
  String get stepStartButton => 'Otwórz Shizuku';

  @override
  String get stepAllowTitle => '3. Zezwól Ferret';

  @override
  String get stepAllowBody =>
      'Shizuku zapyta, czy Ferret może z niego korzystać. Wybierz Zezwalaj zawsze.';

  @override
  String get stepAllowButton => 'Zezwól Ferret';

  @override
  String get shizukuOn => 'Shizuku jest włączone.';

  @override
  String get shizukuOnBody =>
      'Dalej: włącz Wysyłaj automatycznie w tle w Ustawienia → Schowek. Shizuku zatrzymuje się po ponownym uruchomieniu telefonu; uruchom je znowu z jego aplikacji.';

  @override
  String get stopUsingShizuku => 'Przestań używać Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku odmówiło. Otwórz Shizuku, zezwól Ferret na jego liście aplikacji i spróbuj ponownie.';

  @override
  String get noticeShizukuNotOpened =>
      'Nie udało się otworzyć Shizuku. Sprawdź, czy jest zainstalowane.';

  @override
  String get noticeLinkFailed =>
      'Nie udało się otworzyć przeglądarki. Wyszukaj Shizuku w F-Droid lub na GitHubie.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Android nie przyjął zmiany. Spróbuj ponownie albo włącz to w Ustawieniach $_temp0.';
  }

  @override
  String get noticeRootRefused =>
      'Odmówiono dostępu root. Zezwól Ferret w swoim menedżerze root i spróbuj ponownie.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Nie udało się otworzyć Ustawień $_temp0. Otwórz Ustawienia, potem Aplikacje, potem Ferret.';
  }

  @override
  String get batteryTitle => 'Utrzymaj Ferret w działaniu w tle';

  @override
  String get batteryBody =>
      'Powstrzymuje Androida przed usypianiem Ferret, dzięki czemu Twoje urządzenia pozostają połączone.';

  @override
  String get batteryOn => 'Ferret może działać w tle.';

  @override
  String get turnOn => 'Włącz';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Ten tablet nie ma',
        'other': 'Ten telefon nie ma',
      },
    );
    return '$_temp0 roota i nie musi go mieć: Shizuku dodaje te same funkcje.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Znaleziono roota na $_temp0.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Znaleziono roota na $_temp0 ($manager).';
  }

  @override
  String get rootWarning =>
      'Root daje aplikacji pełną kontrolę nad telefonem. Włącz to tylko wtedy, gdy telefon zrootowano z Twojej woli. Ferret używa roota do rzeczy wymienionych powyżej i do niczego więcej, i tylko gdy to jest włączone.';

  @override
  String get useRoot => 'Użyj roota';

  @override
  String get rootPromptHint => 'Menedżer root poprosi Cię o potwierdzenie.';

  @override
  String get rootOn => 'Root jest włączony.';

  @override
  String get stopUsingRoot => 'Przestań używać roota';

  @override
  String get cardStartShizuku =>
      'Uruchom Shizuku, a Ferret będzie sam wysyłać to, co skopiujesz.';

  @override
  String get cardAllowShizuku =>
      'Zezwól Shizuku, a Ferret będzie sam wysyłać to, co skopiujesz.';

  @override
  String get cardShizukuStopped =>
      'Shizuku się zatrzymało, więc schowek w tle jest wstrzymany. Zatrzymuje się po każdym ponownym uruchomieniu telefonu. Uruchom je znowu.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku nie pozwala już Ferret, więc schowek w tle jest wstrzymany.';

  @override
  String get cardUseRoot =>
      'Użyj roota, a Ferret będzie sam wysyłać to, co skopiujesz.';

  @override
  String get cardRootLost =>
      'Dostęp root został odebrany, więc schowek w tle jest wstrzymany.';

  @override
  String get cardSetUp => 'Otwórz Dodatki';

  @override
  String get cardAskAgain => 'Zapytaj ponownie';
}
