// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class ShellLocalizationsPl extends ShellLocalizations {
  ShellLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => 'Twoje urządzenia';

  @override
  String get homeNearby => 'W pobliżu';

  @override
  String get homePairDevice => 'Dodaj urządzenie';

  @override
  String get deviceConnected => 'Połączono';

  @override
  String get deviceOffline => 'Brak połączenia';

  @override
  String get deviceReconnecting => 'Ponowne łączenie…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => 'Połączono · słabe połączenie';

  @override
  String get deviceNeedsAttention => 'Połączono, wymaga uwagi';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'Wyłączone';

  @override
  String get spokenWarning => 'Wymaga uwagi';

  @override
  String get spokenProblem => 'Problem';

  @override
  String get spokenChecking => 'Sprawdzanie';

  @override
  String get deviceConnectsWhenOpen =>
      'Łączy się, gdy Ferret jest na nim otwarty';

  @override
  String get pairTitle => 'Dodaj urządzenie';

  @override
  String get pairShowCode => 'Sparuj kodem QR';

  @override
  String get pairShowCodeShort => 'Użyj kodu QR';

  @override
  String get pairEnterCode => 'Inne sposoby';

  @override
  String get pairIphoneBody =>
      'Twój komputer pojawi się w sekcji W pobliżu, gdy Ferret jest otwarty na obu urządzeniach. Nie ma go? Na komputerze otwórz Ferret, kliknij + i wybierz Sparuj kodem QR. Zeskanuj kod tutaj lub aplikacją Aparat.';

  @override
  String get pairShowCodeBody =>
      'Na telefonie otwórz Ferret, stuknij + i wybierz Sparuj kodem QR.';

  @override
  String get pairCopyLink => 'Skopiuj link';

  @override
  String get pairLinkCopied => 'Skopiowano';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      many: '$minutes min',
      few: '$minutes min',
      one: '$minutes min',
    );
    return 'Wygasa za $_temp0';
  }

  @override
  String get pairNewCode => 'Nowy kod';

  @override
  String get pairLinkLabel => 'Wklej link';

  @override
  String get pairLinkHint => 'Wklej link ferret://pair';

  @override
  String get pairLinkInvalid => 'To nie jest link parowania Ferret.';

  @override
  String get pairAddressLabel => 'Adres drugiego urządzenia';

  @override
  String get pairAddressHint => 'np. 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'Sprawdź, czy drugie urządzenie pokazuje ten sam kod, a potem stuknij tam Sparuj.';

  @override
  String get pairWaiting => 'Czekanie na drugie urządzenie…';

  @override
  String pairSuccess(String device) {
    return 'Sparowano z $device';
  }

  @override
  String get pairFailedUnreachable =>
      'Nie udało się połączyć z tym urządzeniem. Podłącz oba do tej samej sieci Wi-Fi i spróbuj ponownie.';

  @override
  String get pairFailedUnreachableIphone =>
      'Nie udało się połączyć z tym komputerem. Sprawdź, czy oba urządzenia są w tej samej sieci Wi-Fi i czy Ferret ma dostęp do sieci lokalnej w Ustawieniach.';

  @override
  String get pairFailedRejected =>
      'Drugie urządzenie odpowiedziało: nie teraz.';

  @override
  String get pairFailedExpired =>
      'Ten kod wygasł. Kliknij Nowy kod na komputerze i zeskanuj ponownie.';

  @override
  String get pairFailedBadProof =>
      'Kody się nie zgadzały, więc nic nie zostało sparowane. Spróbuj jeszcze raz, blisko drugiego urządzenia.';

  @override
  String get pairFailedWrongDevice =>
      'Odpowiedziało inne urządzenie. Parowanie przerwano dla Twojego bezpieczeństwa.';

  @override
  String get pairFailedTimedOut => 'Drugie urządzenie nie odpowiedziało.';

  @override
  String pairFailedUpdateHere(String name) {
    return 'Urządzenie $name ma nowszą wersję Ferret. Zaktualizuj Ferret tutaj i zeskanuj kod ponownie.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return 'Urządzenie $name wymaga nowszej wersji Ferret. Zaktualizuj go tam i pokaż kod jeszcze raz.';
  }

  @override
  String get pairFailedProtocol =>
      'Parowanie przerwano, zanim się skończyło. Spróbuj ponownie.';

  @override
  String pairCodeSpoken(String digits) {
    return 'Kod: $digits';
  }

  @override
  String promptTitle(String device) {
    return 'Sparować z $device?';
  }

  @override
  String promptBody(String device) {
    return 'Paruj tylko wtedy, gdy $device pokazuje ten sam kod.';
  }

  @override
  String get promptAccept => 'Sparuj';

  @override
  String get promptReject => 'Nie teraz';

  @override
  String deviceIdLine(String id) {
    return 'ID urządzenia $id';
  }

  @override
  String get deviceActions => 'Akcje';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsThisDevice => 'To urządzenie';

  @override
  String get settingsPrivacy => 'Prywatność';

  @override
  String get settingsPrivacyBody =>
      'To, co udostępniasz, trafia tylko do sparowanych urządzeń, bezpośrednio w Twojej sieci i z szyfrowaniem end-to-end. Bez konta, bez chmury, bez telemetrii.';

  @override
  String get settingsQuit => 'Zakończ Ferret';

  @override
  String get settingsClose => 'Zamknij Ferret';

  @override
  String get settingsCloseTip =>
      'Zamyka ten ekran. Ferret działa dalej w tle, więc urządzenia pozostają połączone.';

  @override
  String get back => 'Wstecz';

  @override
  String get cancel => 'Anuluj';

  @override
  String get menuOpen => 'Otwórz Ferret';

  @override
  String get menuOpenWindow => 'Otwórz okno Ferret';

  @override
  String get homeOpenWindow => 'Otwórz okno Ferret';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => 'Zawsze pokazuj w Docku';

  @override
  String get settingsAlwaysInDockBody =>
      'Gdy wyłączone, Ferret jest w Docku tylko wtedy, gdy jego okno jest otwarte.';

  @override
  String get menuPair => 'Dodaj urządzenie…';

  @override
  String get menuSettings => 'Ustawienia…';

  @override
  String get menuQuit => 'Zakończ Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · Połączono z $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count urządzenia połączone',
      many: '$count urządzeń połączonych',
      few: '$count urządzenia połączone',
      one: '$count urządzenie połączone',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · Brak połączonych urządzeń';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · Wysyłanie do $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · Odbieranie z $device';
  }

  @override
  String get menubarTipSending => 'Ferret · Wysyłanie';

  @override
  String get menubarTipReceiving => 'Ferret · Odbieranie';

  @override
  String get menubarTipDone => 'Ferret · Gotowe';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device chce się sparować';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device chce Ci coś wysłać';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prośby czekają na Ciebie',
      many: '$count próśb czeka na Ciebie',
      few: '$count prośby czekają na Ciebie',
      one: '$count prośba czeka na Ciebie',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · Wstrzymano';

  @override
  String get welcomeTitle => 'Twoje urządzenia działają razem';

  @override
  String get welcomePrivacy => 'Bez konta. Bez chmury. Tylko w Twojej sieci.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => 'Ostatnio widziano przed chwilą';

  @override
  String deviceLastSeenMinutes(int minutes) {
    return 'Ostatnio widziano $minutes min temu';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzinę',
    );
    return 'Ostatnio widziano $_temp0 temu';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia',
      many: '$days dni',
      few: '$days dni',
      one: '$days dzień',
    );
    return 'Ostatnio widziano $_temp0 temu';
  }

  @override
  String get resume => 'Wznów';

  @override
  String get pause => 'Wstrzymaj';

  @override
  String get pauseOneHour => 'Wstrzymaj synchronizację na 1 godzinę';

  @override
  String get pauseUntilTomorrow => 'Wstrzymaj synchronizację do jutra';

  @override
  String get pauseUntilResume =>
      'Wstrzymaj synchronizację, dopóki jej nie wznowię';

  @override
  String get doctorTitle => 'Napraw połączenie';

  @override
  String doctorIntro(String device) {
    return 'Sprawdzanie, dlaczego $device nie ma połączenia.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ten Mac jest w sieci Wi-Fi lub połączony kablem',
        'windows': 'Ten komputer jest w sieci Wi-Fi lub połączony kablem',
        'phone': 'Ten telefon jest w sieci Wi-Fi',
        'tablet': 'Ten tablet jest w sieci Wi-Fi',
        'other': 'Ten komputer jest w sieci Wi-Fi lub połączony kablem',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ten Mac',
        'windows': 'Ten komputer',
        'phone': 'Ten telefon',
        'tablet': 'Ten tablet',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 nie jest podłączony do sieci. Połącz się z Wi-Fi lub Ethernetem.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ten Mac',
        'windows': 'Ten komputer',
        'phone': 'Ten telefon',
        'tablet': 'Ten tablet',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 korzysta z danych komórkowych, a Ferret potrzebuje Wi-Fi, żeby znaleźć Twoje urządzenia. Połącz się z tą samą siecią Wi-Fi co one.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ten Mac',
        'windows': 'Ten komputer',
        'phone': 'Ten telefon',
        'tablet': 'Ten tablet',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 korzysta z danych komórkowych, a Ferret potrzebuje Wi-Fi, żeby znaleźć $device. Połącz się z tą samą siecią Wi-Fi albo użyj własnego VPN, aby dotrzeć do $device.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ten Mac',
        'windows': 'Ten komputer',
        'phone': 'Ten telefon',
        'tablet': 'Ten tablet',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 korzysta z danych komórkowych. Ferret spróbuje połączyć się z $device przez Twój VPN.';
  }

  @override
  String doctorVpn(String name) {
    return 'Włączony jest VPN ($name). Może ukrywać urządzenia w Twojej sieci Wi-Fi. Zezwól na dostęp do sieci lokalnej w aplikacji VPN albo go wyłącz. Na komputerze służbowym zapytaj dział IT.';
  }

  @override
  String doctorPort(String port) {
    return 'Ferret używa portu $port, bo zwykły port był zajęty. To w porządku.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return 'Ostatnio $device i $_temp0 były w tej samej sieci Wi-Fi';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return '$device widziano ostatnio w innej sieci ($address). Połącz $device i $_temp0 z tą samą siecią Wi-Fi.';
  }

  @override
  String doctorReachableRunning(String device) {
    return 'Pukanie do $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return 'Odpowiedź od $device';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device nie odpowiada.';
  }

  @override
  String get doctorAcceptedRunning => 'Łączenie…';

  @override
  String get doctorAcceptedOk => 'Połączono. Wszystko w porządku.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return '$device odpowiada, ale nie zna już $_temp0. Urządzenie mogło zostać zresetowane lub zainstalowane od nowa. Sparuj je ponownie.';
  }

  @override
  String get doctorFixTryAgain => 'Spróbuj ponownie';

  @override
  String get doctorFixConnectByAddress => 'Połącz przez adres';

  @override
  String get doctorFixPairAgain => 'Sparuj ponownie';

  @override
  String get doctorFixCopy => 'Skopiuj szczegóły dla pomocnika';

  @override
  String get connectTitle => 'Połącz przez adres';

  @override
  String get connectBody =>
      'Na drugim urządzeniu otwórz Ferret, potem Ustawienia i Zaawansowane. Wpisz adres, który tam zobaczysz.';

  @override
  String get stayTitle => 'Zachowaj połączenie';

  @override
  String get stayBody =>
      'Android zatrzymuje aplikacje w tle, żeby oszczędzać baterię. Te kroki utrzymają połączenie Ferret. Zużywa około 1% baterii dziennie.';

  @override
  String get stayNotifications =>
      'Zezwól na powiadomienie Ferret, żeby Android pozwolił mu działać w tle.';

  @override
  String get stayNotificationsFix => 'Zezwól';

  @override
  String get stayBattery =>
      'Android może zatrzymywać Ferret w tle. Pozwól mu działać.';

  @override
  String get stayBatteryFix => 'Napraw';

  @override
  String get stayRestricted =>
      'Użycie baterii przez Ferret jest ustawione na Ograniczone, więc Android zatrzymuje Ferret za każdym razem, gdy wychodzisz z aplikacji.';

  @override
  String get stayRestrictedSteps =>
      'Otwórz Użycie baterii przez aplikację i wybierz Bez ograniczeń.';

  @override
  String get stayRestrictedFix => 'Napraw';

  @override
  String get stayStepsXiaomi =>
      'Ustawienia → Aplikacje → Zarządzaj aplikacjami → Ferret: włącz Autostart i ustaw Oszczędzanie baterii na Bez ograniczeń.';

  @override
  String get stayStepsSamsung =>
      'Ustawienia → Bateria → Limity użycia w tle → Aplikacje nigdy nieusypiane: dodaj Ferret.';

  @override
  String get stayStepsOneplus =>
      'Ustawienia → Aplikacje → Ferret → Użycie baterii: włącz Zezwalaj na aktywność w tle. Potem zablokuj Ferret w widoku ostatnich aplikacji.';

  @override
  String get stayStepsHuawei =>
      'Ustawienia → Bateria → Uruchamianie aplikacji → Ferret: wyłącz Zarządzaj automatycznie i zostaw włączone wszystkie trzy przełączniki.';

  @override
  String get stayStepsOppo =>
      'Ustawienia → Aplikacje → Ferret → Użycie baterii: włącz Zezwalaj na aktywność w tle i Zezwalaj na automatyczne uruchamianie.';

  @override
  String get stayStepsVivo =>
      'Ustawienia → Bateria → Zarządzanie zużyciem energii w tle → Ferret: zezwól. Włącz też Autostart dla Ferret.';

  @override
  String stayMaker(String maker) {
    return 'Twój telefon $maker ma też własny oszczędzacz baterii. Zezwól tam na działanie Ferret.';
  }

  @override
  String get stayMakerFix => 'Otwórz ustawienia';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razu',
      many: '$count razy',
      few: '$count razy',
      one: '$count raz',
    );
    return 'Android zatrzymał dziś Ferret $_temp0';
  }

  @override
  String stayBootAsk(String device) {
    return 'Uruchamiać Ferret po ponownym uruchomieniu tego urządzenia ($device)? W przeciwnym razie połączy się dopiero po otwarciu.';
  }

  @override
  String get stayBootYes => 'Tak';

  @override
  String get stayBootNotNow => 'Nie teraz';

  @override
  String get settingsBackground => 'W tle';

  @override
  String get settingsKeepRunning => 'Działaj w tle';

  @override
  String get settingsKeepRunningBody =>
      'Zachowuje połączenie, gdy Ferret jest zamknięty. Pokazuje dyskretne powiadomienie.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tabletu',
        'other': 'telefonu',
      },
    );
    return 'Uruchamiaj po starcie $_temp0';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyślij $count pliku do…',
      many: 'Wyślij $count plików do…',
      few: 'Wyślij $count pliki do…',
      one: 'Wyślij plik do…',
      zero: 'Wyślij pliki do…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'Upuść, aby wysłać';

  @override
  String get dropTilePick => 'Wyślij tutaj';

  @override
  String get dropTileOffline => 'Offline';

  @override
  String get dropAllDevices => 'Wszystkie moje urządzenia';

  @override
  String get dropNobody => 'Brak urządzeń do wysłania';

  @override
  String get dropNobodyDetail => 'Najpierw otwórz Ferret na drugim urządzeniu.';

  @override
  String dropSendingTo(String name) {
    return 'Wysyłanie do $name';
  }

  @override
  String dropSentTo(String name) {
    return 'Wysłano do $name';
  }

  @override
  String dropFailedTo(String name) {
    return 'Nie udało się wysłać do $name';
  }

  @override
  String get dropFailedDetail =>
      'Pliki nie zostały wysłane. Spróbuj ponownie za chwilę.';

  @override
  String get dropAllDevicesName => 'wszystkich moich urządzeń';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folderu',
      many: '$count folderów',
      few: '$count foldery',
      one: '$count folder',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files i $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'Wyślij tekst do…';

  @override
  String get dropTitleLink => 'Otwórz link na…';

  @override
  String get dropKindText => 'Tekst, do schowka na urządzeniu';

  @override
  String get dropKindLink => 'Link, otwiera się tam';

  @override
  String get dropTryAgain => 'Spróbuj ponownie';

  @override
  String get dropResume => 'Wznów';

  @override
  String get dropClose => 'Zamknij';

  @override
  String get dropCancel => 'Anuluj';

  @override
  String get dropHide => 'Ukryj';

  @override
  String dropSendTo(String name) {
    return 'Wyślij do $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count urządzenia',
      many: '$count urządzeń',
      few: '$count urządzenia',
      one: '$count urządzenie',
    );
    return 'Wyślij do wszystkich: $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return 'Upuść, aby wysłać do $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name jest offline';
  }

  @override
  String get scanTitle => 'Zeskanuj kod';

  @override
  String get scanBody =>
      'Na komputerze otwórz Ferret i wybierz Sparuj kodem QR. Potem skieruj na niego aparat.';

  @override
  String get scanButton => 'Zeskanuj kod z komputera';

  @override
  String get scanButtonShort => 'Zeskanuj kod';

  @override
  String get scanNotFerret =>
      'To nie jest kod Ferret. Na komputerze otwórz Ferret, kliknij + i wybierz Sparuj kodem QR.';

  @override
  String get scanCameraOff =>
      'Ferret nie może używać aparatu. Zezwól na to w Ustawieniach, a potem wróć tutaj.';

  @override
  String get offersTitle => 'Więcej możliwości';

  @override
  String get offersSubtitle =>
      'Funkcje, które możesz włączyć. Wszystkie opcjonalne.';

  @override
  String get offersNotNow => 'Nie teraz';

  @override
  String get offersNotNowTooltip =>
      'Nie teraz. Więcej możliwości zostaje w Ustawieniach.';

  @override
  String get offersAllOn =>
      'Wszystko tutaj jest włączone. Nowe funkcje pojawią się w tym miejscu.';

  @override
  String get onboardNameLabel => 'Nazwa urządzenia';

  @override
  String get settingsRename => 'Zmień nazwę';

  @override
  String get settingsRenameTitle => 'Nazwij to urządzenie';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Inne konta na $_temp0 też używają Ferret. Każde ma własne urządzenia.';
  }

  @override
  String get thisDeviceOnlyMe => 'Tylko ja';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Tylko ja używam $_temp0. Podglądy znów się pokażą, chyba że wyłączono je dla urządzenia, a z nazwy znika konto. Jeśli Ferret wykryje tu inne konto, ponownie zostanie to uznane za współdzielone.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'Nasłuch na porcie $port: inne konto ma $usual.';
  }

  @override
  String get privateCoverBody => 'Otwórz Ferret, aby to zobaczyć.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Ukryte na $_temp0';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Pokazuj podglądy na $_temp0';
  }

  @override
  String previewsBody(String device) {
    return 'Powiadomienia, wiadomości, dzwoniący i skopiowany tekst z $device pojawiają się na tym ekranie. Po wyłączeniu Ferret tylko informuje, że coś nadeszło. Zawsze są ukryte, gdy ekran jest zablokowany albo na wierzchu jest inne konto.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Domyślnie wyłączone, bo inne konta na $_temp0 też używają Ferret.';
  }

  @override
  String settingsAddress(String address) {
    return 'Adres: $address';
  }

  @override
  String get settingsAddressHint =>
      'Jeśli inne urządzenie nie może znaleźć tego: otwórz na nim Dodaj urządzenie, potem Inne sposoby i wpisz ten adres.';

  @override
  String get deviceWhyLong => 'Dlaczego się nie łączy?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'Włącz hotspot na tym telefonie i połącz się z nim z drugiego urządzenia.',
        'other': 'Spróbuj użyć hotspotu w telefonie.',
      },
    );
    return 'Ta sieć Wi-Fi chyba oddziela urządzenia od siebie. $_temp0';
  }

  @override
  String get deviceWhyShort => 'Napraw połączenie';

  @override
  String deviceWhatWorks(String device) {
    return 'Co działa z $device';
  }

  @override
  String get deviceDetails => 'Szczegóły';

  @override
  String deviceForget(String device) {
    return 'Zapomnij $device';
  }

  @override
  String get deviceForgetShort => 'Zapomnij';

  @override
  String deviceForgetConfirmTitle(String device) {
    return 'Zapomnieć $device?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return '$device i $_temp0 zapomną o sobie nawzajem. W każdej chwili możesz je sparować ponownie.';
  }

  @override
  String get doctorTryAgainPrimary => 'Spróbuj ponownie';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return 'Spróbuj tak:\n1. Na $device otwórz Ferret.\n2. Połącz $device i $_temp0 z tą samą siecią Wi-Fi.\n3. Sieci Wi-Fi dla gości i w biurach często oddzielają urządzenia od siebie. Spróbuj domowej sieci Wi-Fi albo hotspotu w telefonie.';
  }

  @override
  String get nearbyLooking => 'Szukanie drugiego urządzenia…';

  @override
  String get nearbyNone => 'Nie znaleziono jeszcze żadnych urządzeń.';

  @override
  String get nearbyLookAgain => 'Szukaj ponownie';

  @override
  String get nearbyPair => 'Sparuj';

  @override
  String nearbyPairWith(String name) {
    return 'Sparuj z $name';
  }

  @override
  String nearbyConnecting(String device) {
    return 'Łączenie z $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return 'Sprawdź, czy $device pokazuje ten kod.';
  }

  @override
  String get nearbyTheyMatch => 'Zgadza się';

  @override
  String nearbyTapThere(String device) {
    return 'Na $device stuknij Sparuj.';
  }

  @override
  String nearbyWaiting(String device) {
    return 'Czekanie na $device…';
  }

  @override
  String get nearbyTryAgain => 'Spróbuj ponownie';

  @override
  String nearbyNoAnswer(String device) {
    return 'Brak odpowiedzi od $device.';
  }

  @override
  String nearbyNotNow(String device) {
    return 'Odpowiedź od $device: nie teraz.';
  }

  @override
  String nearbyUnreachable(String device) {
    return 'Nie udało się połączyć z $device. Czy oba są w tej samej sieci Wi-Fi?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret nie może szukać Twoich urządzeń';

  @override
  String get nearbyBlockedBody =>
      'System potrzebuje Twojej zgody. Zezwól Ferret w sekcji Prywatność i ochrona, Sieć lokalna.';

  @override
  String get nearbyOpenSettings => 'Otwórz Ustawienia';

  @override
  String get pairCantSeeSteps =>
      '1. Otwórz Ferret na drugim urządzeniu.\n2. Połącz oba z tą samą siecią Wi-Fi.\n3. Nadal nic? Sprawdź moją sieć powie Ci dlaczego.';

  @override
  String promptAlsoOne(String first) {
    return 'Połączysz się też z $first.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return 'Połączysz się też z $first i $second.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count innymi',
      many: '$count innymi',
      few: '$count innymi',
      one: '$count innym',
    );
    return 'Połączysz się też z $first, $second oraz $_temp0';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Zostało $seconds sekundy',
      many: 'Zostało $seconds sekund',
      few: 'Zostały $seconds sekundy',
      one: 'Została $seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device chce się sparować';
  }

  @override
  String get promptNoticeBody => 'Otwórz Ferret, aby porównać kod.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker chce dodać $device do Twoich urządzeń';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Dostanie to, z czego $asker może tu korzystać. Nie teraz: nie zostanie dodane do $_temp0.';
  }

  @override
  String get groupJoinAdd => 'Dodaj';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Dodaj $device do $_temp0';
  }

  @override
  String get groupJoinNotNow => 'Nie teraz';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Nie dodawaj $device do $_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return '$asker chce usunąć $device z $_temp0';
  }

  @override
  String get groupRemoveAskDetail =>
      'Tam zostało usunięte ze wszystkich Twoich urządzeń. Zachowaj pozostawia je sparowane tutaj.';

  @override
  String get groupRemove => 'Usuń';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Usuń $device z $_temp0';
  }

  @override
  String get groupKeep => 'Zachowaj';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tym Makiem',
        'windows': 'tym komputerem',
        'phone': 'tym telefonem',
        'tablet': 'tym tabletem',
        'other': 'tym komputerem',
      },
    );
    return 'Zachowaj parowanie $device z $_temp0';
  }

  @override
  String get groupRequestNoticeBody => 'Otwórz Ferret, aby odpowiedzieć.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zmiany w Twoich urządzeniach czekają na Twoją decyzję',
      many: '$count zmian w Twoich urządzeniach czeka na Twoją decyzję',
      few: '$count zmiany w Twoich urządzeniach czekają na Twoją decyzję',
      one: '$count zmiana w Twoich urządzeniach czeka na Twoją decyzję',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return 'Sparowano przez $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return 'Urządzenie $device jest połączone też z Twoimi innymi urządzeniami.';
  }

  @override
  String get deviceForgetEverywhere => 'Usuń ze wszystkich moich urządzeń';

  @override
  String get deviceForgetEverywhereShort => 'Usuń wszędzie';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'phone': 'tym telefonie',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Zapomnij tylko na $_temp0';
  }

  @override
  String get deviceForgetHereShort => 'Zapomnij tylko tutaj';

  @override
  String get settingsSharePairings =>
      'Sparuj raz dla wszystkich moich urządzeń';

  @override
  String get settingsSharePairingsBody =>
      'Urządzenie sparowane tutaj dołącza też do Twoich pozostałych urządzeń. Gdy któreś z nich doda lub usunie urządzenie, Ferret najpierw zapyta Cię o zgodę tutaj.';

  @override
  String get settingsAlwaysVisible => 'Zawsze widoczne';

  @override
  String get settingsAlwaysVisibleBody =>
      'Pokazuj to urządzenie w każdej sieci Wi-Fi. Po wyłączeniu pokazuje się tylko tam, gdzie wcześniej spotkało Twoje urządzenia, albo gdy któreś dodajesz. Gdzie indziej tylko nasłuchuje, a Twoje urządzenia nadal mogą je znaleźć.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return 'Ta sieć Wi-Fi oddziela urządzenia od siebie, więc $_temp0 nie może połączyć się z $device. Tak często działają sieci w kawiarniach, hotelach i dla gości. Połącz oba urządzenia z domową siecią Wi-Fi albo hotspotem w telefonie.';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret nie słyszy żadnego innego urządzenia w tej sieci. Jeśli drugie urządzenie jest w tej samej sieci Wi-Fi, ta sieć może oddzielać urządzenia od siebie, jak często robią to sieci w kawiarniach, hotelach i dla gości. Połącz oba z hotspotem w telefonie albo z siecią domową.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'phone': 'tym telefonie',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Wszystko wygląda dobrze na $_temp0. Na $device otwórz Ferret.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'phone': 'tym telefonie',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Sprawdzanie sieci na $_temp0.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'phone': 'tym telefonie',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Wszystko wygląda dobrze na $_temp0. Otwórz Ferret na drugim urządzeniu, w tej samej sieci Wi-Fi.';
  }

  @override
  String get connectAction => 'Spróbuj tego adresu';

  @override
  String get settingsGroupClipboard => 'Schowek';

  @override
  String get settingsGroupFiles => 'Pliki';

  @override
  String get settingsGroupContinue => 'Kontynuuj i multimedia';

  @override
  String get settingsGroupFromPhone => 'Z telefonu';

  @override
  String get settingsGroupToComputer => 'Na komputer';

  @override
  String get settingsGroupControl => 'Sterowanie';

  @override
  String get settingsGroupOtherApps => 'Inne aplikacje';

  @override
  String get settingsOn => 'Włączone';

  @override
  String get settingsOff => 'Wyłączone';

  @override
  String settingsCountOn(int on, int total) {
    return 'Włączono $on z $total';
  }

  @override
  String settingsNamedOn(String names) {
    return 'Włączone: $names';
  }

  @override
  String get settingsNeedsAttention => 'Wymaga uwagi';

  @override
  String get settingsAdvanced => 'Zaawansowane';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageSystem => 'Taki jak w systemie';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Menu, ikona na pasku menu i powiadomienia zmienią język przy następnym uruchomieniu Ferret.',
        'other': 'Menu, ikona w zasobniku i powiadomienia zmienią język przy następnym uruchomieniu Ferret.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => 'Informacje · Prywatność';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'Wolne oprogramowanie na licencji GPL-3.0. Protokół też jest otwarty, na licencji MIT.';

  @override
  String get settingsSponsor => 'Wesprzyj Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret jest darmowy. Jeśli oszczędza Ci czas, możesz wesprzeć jego rozwój na GitHub.';

  @override
  String get settingsDeviceIdLabel => 'ID urządzenia';

  @override
  String get settingsAddressLabel => 'Adres';

  @override
  String get settingsCheckNetwork => 'Sprawdź moją sieć';

  @override
  String get settingsNothingHere =>
      'Nie ma tu jeszcze nic do ustawienia. Najpierw sparuj urządzenie.';

  @override
  String get settingsShortcutTitle => 'Otwieraj Ferret z dowolnego miejsca';

  @override
  String get settingsClipsShortcutTitle =>
      'Ostatnio skopiowane z dowolnego miejsca';

  @override
  String get settingsClipsShortcutBody =>
      'Naciśnij te klawisze w dowolnej aplikacji, aby zobaczyć ostatnie rzeczy skopiowane na dowolnym urządzeniu.';

  @override
  String get settingsShortcutBody =>
      'Naciśnij te klawisze w dowolnej aplikacji, aby otworzyć lub zamknąć menu Ferret.';

  @override
  String get settingsShortcutOff => 'Wyłączone';

  @override
  String get settingsShortcutChange => 'Zmień';

  @override
  String get settingsShortcutTurnOff => 'Wyłącz';

  @override
  String get settingsShortcutTurnOn => 'Włącz';

  @override
  String get settingsShortcutRecording =>
      'Naciśnij nowe klawisze. Esc anuluje.';

  @override
  String get settingsShortcutTaken =>
      'macOS nie przyjął tych klawiszy. Spróbuj innych.';

  @override
  String deviceMay(String device) {
    return '$device może:';
  }

  @override
  String deviceMayFolded(String device) {
    return 'Co może robić $device';
  }

  @override
  String get deviceMayChange => 'Zmień';

  @override
  String get deviceHow => 'Jak?';

  @override
  String get deviceFix => 'Napraw';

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
    return 'Sparowano $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'Na razie nic do pokazania. Zostaw otwarty Ferret na $device.';
  }

  @override
  String get addDontSee => 'Nie widzisz go?';

  @override
  String addShowsAs(String name) {
    return 'Pokazuje się jako $name';
  }

  @override
  String get qrScanEnough =>
      'Wystarczy zeskanować kod w Ferret albo aparatem telefonu. Nie trzeba porównywać kodów.';

  @override
  String get qrWaiting => 'Czekanie na telefon…';

  @override
  String get otherShowQr => 'Pokaż kod QR';

  @override
  String get otherLinkTitle => 'Przez link';

  @override
  String get otherLinkBody =>
      'Skopiuj link tego urządzenia i otwórz go na drugim albo wklej tutaj link z drugiego.';

  @override
  String get otherAddressTitle => 'Przez adres';

  @override
  String get otherAddressBody =>
      'Dla sieci, które ukrywają urządzenia przed sobą. Adres znajdziesz w Ustawieniach Ferret, w sekcji Zaawansowane, na drugim urządzeniu.';

  @override
  String get otherPairLink => 'Sparuj przez link';

  @override
  String get otherPairAddress => 'Sparuj przez adres';

  @override
  String get homeMore => 'Więcej';

  @override
  String get homeStatusPaused => 'Wstrzymano';

  @override
  String deviceAttention(String feature) {
    return 'Połączono · $feature: wymaga uwagi';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
      many: '$count offline',
      few: '$count offline',
      one: '$count offline',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => 'Pokaż';

  @override
  String get devicesPin => 'Przypnij na górze';

  @override
  String get devicesUnpin => 'Odepnij';

  @override
  String get devicePinned => 'Przypięte';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count urządzenia niewidziane od 30 dni',
      many: '$count urządzeń niewidzianych od 30 dni',
      few: '$count urządzenia niewidziane od 30 dni',
      one: '$count urządzenie niewidziane od 30 dni',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => 'Usuń…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Usunąć $names z $_temp0?';
  }

  @override
  String get devicesStaleConfirmBody =>
      'Niewidziane od 30 dni. Pozostałe urządzenia je zachowają, a w każdej chwili możesz je sparować ponownie.';

  @override
  String get devicesStaleRemove => 'Usuń';

  @override
  String get deviceRename => 'Zmień nazwę…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'phone': 'tym telefonie',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Nazwa na $_temp0';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return 'Tej nazwy używa tylko $_temp0. $device zachowuje własną.';
  }

  @override
  String get deviceRenameSave => 'Zapisz';

  @override
  String get deviceRenameReset => 'Użyj jego własnej nazwy';

  @override
  String deviceSameName(String name) {
    return 'Inne z Twoich urządzeń też nazywa się $name. Nadaj temu nazwę, którą łatwo rozpoznasz.';
  }

  @override
  String deviceOwnName(String name) {
    return 'Nazywa siebie $name';
  }

  @override
  String get activityFilterAll => 'Wszystko';

  @override
  String get sidebarFind => 'Znajdź urządzenie';

  @override
  String sidebarNoMatch(String query) {
    return 'Brak urządzenia o nazwie „$query”';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline',
      many: '$count offline',
      few: '$count offline',
      one: '$count offline',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'Zainstaluj Ferret także na drugim urządzeniu i otwórz go. Pojawi się tutaj, gdy oba będą w tej samej sieci Wi-Fi.';

  @override
  String get emptyBodyIphone =>
      'Zainstaluj Ferret także na komputerze i otwórz go. Pojawi się tutaj, gdy oba będą w tej samej sieci Wi-Fi.';

  @override
  String get emptyCantSee => 'Nie widzisz go?';

  @override
  String get emptyGetForComputer => 'Pobierz Ferret na komputer';

  @override
  String get welcomeNearbyBody =>
      'Stuknij Sparuj obok drugiego urządzenia. Robisz to tylko raz.';

  @override
  String get nearbyNotTheOne =>
      'To nie to urządzenie? Otwórz Ferret na drugim urządzeniu.';

  @override
  String get activityTitle => 'Aktywność';

  @override
  String get activitySeeAll => 'Pokaż wszystko';

  @override
  String get activityDismiss => 'Odrzuć';

  @override
  String get activityQuickLook => 'Szybki podgląd';

  @override
  String get needsYouTitle => 'Wymaga uwagi';

  @override
  String get activityEmpty => 'Na razie nic. Skopiuj coś albo wyślij plik.';

  @override
  String get activityNow => 'teraz';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      many: '$count min',
      few: '$count min',
      one: '$count min',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godz.',
      many: '$count godz.',
      few: '$count godz.',
      one: '$count godz.',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dn.',
      many: '$count dn.',
      few: '$count dn.',
      one: '$count dn.',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'Przeciągnij pliki na urządzenie, aby je wysłać';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return 'Zostaw Ferret otwarty, aby synchronizacja działała. W przeciwnym razie $_temp0 ją wstrzyma.';
  }

  @override
  String get footerNobody =>
      'Brak połączenia. Otwórz Ferret na drugim urządzeniu, w tej samej sieci Wi-Fi.';

  @override
  String footerPausedUntil(String time) {
    return 'Wstrzymano do $time';
  }

  @override
  String get footerPaused => 'Wstrzymano do wznowienia';

  @override
  String tipCopyHere(String device) {
    return 'Wypróbuj: skopiuj coś tutaj, a potem wklej na $device.';
  }

  @override
  String tipCopyThere(String device) {
    return 'Wypróbuj: skopiuj coś na $device, a potem wklej tutaj.';
  }

  @override
  String get tipDone => 'To wszystko.';

  @override
  String get tipDrag =>
      'Przeciągnij pliki na ikonę Ferret na pasku menu, aby je wysłać.';

  @override
  String get tipDismiss => 'Jasne';

  @override
  String get tipPaste =>
      'Masz dość pytania o zezwolenie na wklejanie? Ustawienia → Ferret → Wklejanie z innych aplikacji → Zezwól';

  @override
  String get tipPasteOpen => 'Otwórz Ustawienia';

  @override
  String get doctorFirewall =>
      'Zapora Windows może blokować Ferret.\n1. Kliknij Zezwól przez zaporę, a potem Tak, gdy Windows zapyta.\n2. Spróbuj ponownie.\nAlbo kliknij Otwórz Zaporę Windows, potem Zmień ustawienia i zaznacz Ferret.';

  @override
  String get doctorFixOpenFirewall => 'Otwórz Zaporę Windows';

  @override
  String get sidebarHide => 'Ukryj pasek boczny';

  @override
  String get sidebarShow => 'Pokaż pasek boczny';

  @override
  String get activityPaneHide => 'Ukryj aktywność';

  @override
  String get activityPaneShow => 'Pokaż aktywność';

  @override
  String get sectionOverview => 'Przegląd';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'Plik';

  @override
  String get menuView => 'Widok';

  @override
  String get menuDevice => 'Urządzenie';

  @override
  String get menuWindow => 'Okno';

  @override
  String get menuSendFiles => 'Wyślij pliki…';

  @override
  String get menuSendClipboard => 'Wyślij schowek';

  @override
  String get menuTakePhoto => 'Zrób zdjęcie';

  @override
  String menuTakePhotoWith(String device) {
    return 'Zrób zdjęcie przez $device';
  }

  @override
  String get menuCloseWindow => 'Zamknij okno';

  @override
  String get menuShowSidebar => 'Pokaż pasek boczny';

  @override
  String get menuHideSidebar => 'Ukryj pasek boczny';

  @override
  String get menuBack => 'Wstecz';

  @override
  String get menuNextDevice => 'Następne urządzenie';

  @override
  String get menuPreviousDevice => 'Poprzednie urządzenie';

  @override
  String get menuFixConnection => 'Napraw połączenie…';

  @override
  String get activityPaneNow => 'Teraz';

  @override
  String activityPaneRecent(String device) {
    return 'Ostatnie z $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return 'Rzeczy, które wysyłasz i odbierasz z $device, pokażą się tutaj.';
  }

  @override
  String get menuShowActivityPane => 'Pokaż panel aktywności';

  @override
  String get menuHideActivityPane => 'Ukryj panel aktywności';

  @override
  String get menuForgetDevice => 'Zapomnij to urządzenie…';

  @override
  String get activityOpen => 'Otwórz';

  @override
  String sectionOffline(String device, String time) {
    return '$device jest offline. Ostatnia aktualizacja: $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device jest offline. To jest to, co tu było ostatnio.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return 'Zapora $firewall jest włączona i blokuje Ferret, dopóki go nie przepuścisz.\n1. Kliknij Skopiuj polecenie.\n2. Wklej je w terminalu i wpisz hasło.\n3. Spróbuj ponownie.';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'Skopiuj polecenie';

  @override
  String get doctorFirewallAllowed =>
      'Zapora Windows przepuszcza Ferret w sieciach prywatnych. Nadal ukryte? Upewnij się, że ta sieć jest ustawiona jako prywatna: Ustawienia → Sieć i Internet → Twoja sieć Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => 'Zezwól przez zaporę';

  @override
  String get traySendClipboard => 'Wyślij schowek na moje urządzenia';

  @override
  String get trayStillRunningTitle => 'Ferret nadal działa';

  @override
  String get trayStillRunningBody =>
      'Znajdziesz go w zasobniku, obok zegara. Zakończ go z jego menu.';

  @override
  String get noticeChannelTransfers => 'Przesyłanie';

  @override
  String get noticeChannelIncoming => 'Z Twoich urządzeń';

  @override
  String get noticeChannelSuggestions => 'Sugestie kontynuacji';

  @override
  String get noticeChannelFind => 'Znajdowanie';

  @override
  String get noticeChannelProblems => 'Problemy z połączeniem';

  @override
  String get settingsStartAtLoginDenied =>
      'Pulpit odmówił. Zezwól Ferret na działanie w tle w ustawieniach systemu, a potem włącz to ponownie.';

  @override
  String get settingsStartAtLogin => 'Uruchamiaj Ferret po zalogowaniu';

  @override
  String get settingsStartAtLoginNoTray =>
      'Jego okno otworzy się po zalogowaniu, bo ten pulpit nie ma zasobnika. Twoje urządzenia połączą się, zanim będą potrzebne.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Uruchamia się na pasku menu, więc urządzenia łączą się, zanim będą potrzebne.',
        'other': 'Uruchamia się w zasobniku, więc urządzenia łączą się, zanim będą potrzebne.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'Pomoc';

  @override
  String get menuKeyboardShortcuts => 'Skróty klawiszowe';

  @override
  String get menuCheckNetwork => 'Sprawdź moją sieć…';

  @override
  String get menuSponsor => 'Wesprzyj Ferret…';

  @override
  String get shortcutsTitle => 'Skróty klawiszowe';

  @override
  String get shortcutSections => 'Sekcje wybranego urządzenia';

  @override
  String get shortcutSidebar => 'Pokaż lub ukryj listę urządzeń';

  @override
  String get shortcutActivityPane => 'Pokaż lub ukryj panel aktywności';

  @override
  String get shortcutsInWindow => 'W oknie';

  @override
  String get shortcutsAnyApp => 'Z dowolnej aplikacji';

  @override
  String get shortcutRecentClips => 'Ostatnio skopiowane';

  @override
  String accessTitle(String device) {
    return 'Z czego może korzystać $device';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return '$device ma dostęp do $_temp0 tylko przez to, co tu jest włączone, bezpośrednio w Twojej sieci. Wyłącz coś, a przestanie działać od razu, na obu urządzeniach.';
  }

  @override
  String accessOffline(String device) {
    return '$device jest offline. Zmiany zaczną obowiązywać, zanim urządzenie znów będzie mogło z czegokolwiek korzystać.';
  }

  @override
  String get accessSummaryAll => 'Wszystko włączone';

  @override
  String get accessSummaryNone => 'Wszystko wyłączone';

  @override
  String accessSummarySome(int off, int total) {
    return 'Wyłączono $off z $total';
  }

  @override
  String get accessTurnAllOff => 'Wyłącz wszystko';

  @override
  String get accessTurnAllOn => 'Włącz wszystko z powrotem';

  @override
  String accessForgetHint(String device) {
    return 'Wyłączenie wszystkiego nie rozłącza parowania z $device. Aby całkiem zablokować połączenie, zapomnij je na dole jego strony.';
  }

  @override
  String get accessClipboard => 'To, co kopiujesz, w obie strony';

  @override
  String get accessDrop => 'Pliki i linki, które wysyłasz, w obie strony';

  @override
  String get accessNotifications =>
      'Powiadomienia z telefonu oraz odpowiedzi i akcje, które odsyłasz';

  @override
  String get accessMessages =>
      'Wiadomości SMS z telefonu, nazwy kontaktów i wiadomości wysyłane z komputera';

  @override
  String get accessCalls =>
      'Kto dzwoni, ostatnie połączenia, odbieranie i wykonywanie połączeń';

  @override
  String get accessHandoff =>
      'Strona lub rzecz, na której jesteś, aby kontynuować na drugim urządzeniu';

  @override
  String get accessMedia =>
      'Co jest odtwarzane oraz odtwarzanie, wstrzymywanie i pomijanie z drugiego urządzenia';

  @override
  String get accessMirroring =>
      'Pokazywanie ekranu telefonu, za każdym razem dopiero po zgodzie telefonu';

  @override
  String get accessRemoteInput =>
      'Ruch wskaźnika i pisanie, dopiero po Twojej zgodzie';

  @override
  String get accessFind => 'Odtwarzanie dźwięku, aby znaleźć urządzenie';

  @override
  String get accessActions =>
      'Uśpienie, restart, wyłączenie, głośność i Twoje własne akcje, każda dopiero po Twojej zgodzie';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return '$device steruje $_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device widzi ten ekran';
  }

  @override
  String get deviceUpdateThere => 'Wymaga nowszej wersji Ferret';

  @override
  String get deviceUpdateHere => 'Zaktualizuj Ferret tutaj, aby się połączyć';

  @override
  String updateThereTitle(String name) {
    return 'Zaktualizuj Ferret na $name';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return '$name ma starszą wersję Ferret ($version), z którą $_temp0 nie może się już komunikować. Zaktualizuj ją tam, gdzie ją zainstalowano, i otwórz raz. Połączą się znowu same.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'phone': 'tym telefonie',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Zaktualizuj Ferret na $_temp0';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'phone': 'ten telefon',
        'tablet': 'ten tablet',
        'other': 'ten komputer',
      },
    );
    return '$name ma nowszą wersję Ferret, z którą $_temp0 nie umie jeszcze się komunikować. Zaktualizuj tutaj Ferret, a połączą się znowu same.';
  }

  @override
  String get updateGet => 'Pobierz aktualizację';

  @override
  String replaceTitle(String name) {
    return 'Czy to Twoje nowe urządzenie: $name?';
  }

  @override
  String replaceBody(String old) {
    return 'Urządzenia $old nie widziano od tego czasu. Jeśli je zastąpisz, zniknie ze wszystkich Twoich urządzeń, a to zachowa swoją nazwę, przypięcie i uprawnienia.';
  }

  @override
  String get replaceAction => 'Zastąp stare';

  @override
  String get replaceKeepBoth => 'Zachowaj oba';

  @override
  String whatsNewLine(String version) {
    return 'Zaktualizowano do Ferret $version';
  }

  @override
  String get whatsNewAction => 'Co nowego';

  @override
  String get settingsTipsAgain => 'Pokaż wskazówki ponownie';

  @override
  String get settingsTipsAgainDetail =>
      'Krótkie wskazówki na górze Ferret, na przykład jak kopiować między urządzeniami.';

  @override
  String get settingsTipsAgainDone => 'Wskazówki wróciły, po jednej naraz.';

  @override
  String get settingsPrivacyPerDevice =>
      'Aby wybrać, z czego może korzystać jedno urządzenie, otwórz je i zajrzyj do sekcji Z czego może korzystać.';

  @override
  String get deviceAway => 'Połączono · zablokowano';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Brak wspólnej sieci Wi-Fi? Włącz hotspot na $phone i połącz się z nim z $_temp0. Ferret działa przez niego, a to, co przesyłasz między urządzeniami, nie zużywa danych komórkowych.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'drugiego urządzenia',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Brak wspólnej sieci Wi-Fi? Włącz hotspot w telefonie i połącz się z nim z $_temp0. Ferret działa przez niego, a to, co przesyłasz między urządzeniami, nie zużywa danych komórkowych.';
  }

  @override
  String doctorHotspotHere(String device) {
    return 'Brak wspólnej sieci Wi-Fi? Włącz hotspot na tym telefonie i połącz się z nim z $device. Ferret działa przez niego, a to, co przesyłasz między urządzeniami, nie zużywa danych komórkowych.';
  }

  @override
  String webcamRow(String device) {
    return 'Użyj $device jako kamery internetowej';
  }

  @override
  String webcamTitle(String device) {
    return '$device jako kamera internetowa';
  }

  @override
  String get webcamIntro =>
      'Wiele telefonów z Androidem 14 lub nowszym może samodzielnie działać jako kamera internetowa USB. Bez aplikacji, bez sterownika.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return '1. Podłącz $device do $_temp0 kablem USB.\n2. Na $device przeciągnij w dół od góry ekranu i stuknij powiadomienie USB.\n3. Wybierz Kamera internetowa.\n4. W aplikacji do wideorozmów wybierz telefon jako kamerę.';
  }

  @override
  String webcamMissing(String device) {
    return 'Nie ma opcji Kamera internetowa na liście? $device jeszcze jej nie ma. Telefony Pixel od modelu Pixel 6 wzwyż ją mają.';
  }

  @override
  String webcamOverWifi(String device) {
    return 'Nie masz kabla? Opcja Użyj aparatu $device wysyła obraz przez Wi-Fi do okna Ferret. Aplikacje do wideorozmów nie mogą go stamtąd jeszcze wybrać.';
  }

  @override
  String batteryLevel(String percent) {
    return 'Bateria $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'Bateria $percent, ładowanie';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device ma $percent%';
  }

  @override
  String get lowBatteryBody =>
      'Wkrótce podłącz je do ładowarki, aby nie straciło połączenia.';

  @override
  String get settingsLowBattery => 'Powiadomienie o niskim poziomie baterii';

  @override
  String get settingsLowBatteryBody =>
      'Informuje raz, gdy któreś z Twoich urządzeń spadnie do 15%.';

  @override
  String get vpnRow => 'Dostęp spoza domu';

  @override
  String vpnTitle(String device) {
    return 'Dostęp do $device spoza domu';
  }

  @override
  String vpnIntro(String device) {
    return 'Nie jesteś w tej samej sieci Wi-Fi? Jeśli $device i to urządzenie są w Twoim własnym VPN, takim jak Tailscale, ZeroTier czy WireGuard, Ferret może się tam z nim połączyć. Bez konta Ferret i bez serwera Ferret: VPN jest Twój.';
  }

  @override
  String vpnSwitch(String device) {
    return 'Łącz się z $device także przez VPN';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret zawsze najpierw próbuje sieci lokalnej. Po wyłączeniu nigdy jej nie opuszcza.';

  @override
  String get vpnReachAt => 'Dostępny pod adresem';

  @override
  String get vpnReachAtHint => '100.101.102.103 lub pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'Zapisz adres';

  @override
  String vpnAddresses(String device, String addresses) {
    return 'Adresy VPN udostępnione przez $device: $addresses. Adres powyżej jest opcjonalny.';
  }

  @override
  String vpnNoAddresses(String device) {
    return 'Brak adresów VPN od $device. Zostaną udostępnione przy następnym połączeniu, jeśli urządzenie jest w VPN. Możesz też wpisać jego adres powyżej.';
  }

  @override
  String get vpnData =>
      'Poza Wi-Fi to, co przechodzi przez VPN, zużywa dane komórkowe na każdym urządzeniu, które z nich korzysta. Najwięcej zużywa pokazywanie ekranu. Gdy oba urządzenia używają danych komórkowych, VPN może przekazywać ruch przez przekaźnik: nadal szyfrowany, tylko wolniej. Po powrocie do tej samej sieci Wi-Fi Ferret przełączy się na nią sam.';

  @override
  String vpnDataUsed(String megabytes) {
    return 'Zużyto przez VPN od połączenia: $megabytes MB';
  }

  @override
  String get vpnSlow => 'Duże pliki mogą iść dłużej niż w domu.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'phone': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Ta opcja prosi $device o jego adresy VPN. Adresy $_temp0 trafiają tylko do urządzeń, które mają dla niego włączony ten przełącznik.';
  }

  @override
  String get deviceReachedOverVpn => 'Połączono przez VPN';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret próbuje też łączyć się z $device przez VPN. Upewnij się, że VPN jest włączony na obu urządzeniach.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return 'Jesteś poza domem? Jeśli $device jest też w Twoim VPN, Ferret może się z nim tam połączyć.';
  }

  @override
  String get doctorFixReachOverVpn => 'Połącz przez VPN';

  @override
  String get iconDropChoose => 'Wybierz urządzenie';

  @override
  String get iconDropShelf => 'Połóż na półce';

  @override
  String get iconDropKept => 'Na półce';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysyłanie $count plików do $name',
      many: 'Wysyłanie $count plików do $name',
      few: 'Wysyłanie $count plików do $name',
      one: 'Wysyłanie do $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => 'Cofnij';

  @override
  String get localNetworkTitle => 'Znajdź swoje urządzenia';

  @override
  String get localNetworkBody =>
      'Ferret znajduje Twoje urządzenia w tej sieci Wi-Fi i się z nimi łączy. Android pyta, zanim jakakolwiek aplikacja może to robić, więc Ferret potrzebuje Twojej zgody. Nic nie opuszcza Twojej sieci.';

  @override
  String get localNetworkAllow => 'Zezwól';

  @override
  String get localNetworkAllowTooltip =>
      'Pozwól Ferret łączyć się z Twoimi urządzeniami w tej sieci Wi-Fi';

  @override
  String get localNetworkBlocked =>
      'Android nie zapyta ponownie. W Ustawieniach otwórz Uprawnienia, potem Urządzenia w pobliżu i wybierz Zezwól.';

  @override
  String get localNetworkOpenSettings => 'Otwórz ustawienia';

  @override
  String get localNetworkOpenSettingsTooltip =>
      'Otwórz stronę Ferret w Ustawieniach Androida';

  @override
  String get doctorLocalNetwork =>
      'Ferret nie ma jeszcze zgody na dostęp do tej sieci Wi-Fi, więc nie może znaleźć Twoich urządzeń ani się z nimi połączyć. Android pyta, zanim jakakolwiek aplikacja może to zrobić.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret nie ma zgody na dostęp do tej sieci Wi-Fi, a Android nie zapyta ponownie. W Ustawieniach otwórz Uprawnienia, potem Urządzenia w pobliżu i wybierz Zezwól.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS blokuje Ferret w sieci lokalnej, więc nie może znaleźć Twoich urządzeń ani się z nimi połączyć. Otwórz Ustawienia systemowe, potem Prywatność i ochrona, potem Sieć lokalna i włącz Ferret.';

  @override
  String get doctorFixAllowLocalNetwork => 'Zezwól w tej sieci Wi-Fi';

  @override
  String get localNetworkAskTitle =>
      'Znajdź swoje urządzenia w tej sieci Wi-Fi';

  @override
  String get localNetworkAskBody =>
      'Ferret szuka Twoich urządzeń w tej sieci Wi-Fi. iOS zapyta o to raz.';

  @override
  String get localNetworkAskDetail =>
      'Nic nie opuszcza Twojej sieci, a Ferret szuka tylko wtedy, gdy jest otwarty.';

  @override
  String get localNetworkAskContinue => 'Dalej';

  @override
  String get localNetworkAskNotNow => 'Nie teraz';

  @override
  String get localNetworkDeniedTitle =>
      'Sieć lokalna jest wyłączona dla Ferret';

  @override
  String get localNetworkDeniedBody =>
      'Dlatego Ferret nie może znaleźć Twoich urządzeń ani się z nimi połączyć. W Ustawieniach otwórz Ferret i włącz Sieć lokalna.';

  @override
  String get doctorLocalNetworkIphone =>
      'Sieć lokalna jest wyłączona dla Ferret, więc nie może znaleźć Twoich urządzeń ani się z nimi połączyć. W Ustawieniach otwórz Ferret i włącz Sieć lokalna.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'Twój VPN ($name) przesyła cały ruch, nawet ten przeznaczony dla $device tuż obok, więc Ferret nie może się z nim połączyć. W aplikacji VPN zezwól na dostęp do sieci lokalnej (często nazywa się to Zezwalaj na dostęp do lokalnej sieci LAN). Na komputerze służbowym poproś o to dział IT.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows nie dodał reguł zapory. Potrzebny jest do tego administrator. Na komputerze służbowym poproś dział IT o zezwolenie dla Ferret w sieciach prywatnych: TCP 47640 i 47642–47649, UDP 47641 i 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows uznaje tę sieć za publiczną, więc ukrywa ten komputer przed Twoimi innymi urządzeniami. W kawiarni to dobrze. W domu lub w pracy:\n1. Kliknij Otwórz ustawienia sieci, potem Właściwości.\n2. Wybierz Sieć prywatna.\n3. Spróbuj ponownie.';

  @override
  String get doctorFirewallBlocked =>
      'Reguła Zapory Windows blokuje Ferret. Windows dodaje ją, gdy ktoś kliknie Anuluj w pytaniu o dostęp do sieci.\n1. Kliknij Zezwól przez zaporę, a potem Tak, gdy Windows zapyta.\n2. Spróbuj ponownie.';

  @override
  String get doctorFixOpenNetworkSettings => 'Otwórz ustawienia sieci';

  @override
  String get bootStarting => 'Uruchamianie Ferret…';

  @override
  String get bootFailedTitle => 'Nie udało się uruchomić Ferret';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'linux': 'ten komputer',
        'other': 'to urządzenie',
      },
    );
    return 'Coś poszło nie tak podczas przygotowań. Spróbuj ponownie. Jeśli to się powtarza, uruchom ponownie $_temp0.';
  }

  @override
  String get bootRetry => 'Spróbuj ponownie';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'Ten Mac',
        'windows': 'Ten komputer',
        'phone': 'Ten telefon',
        'tablet': 'Ten tablet',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 to teraz nowe urządzenie';
  }

  @override
  String movedBody(String names) {
    return 'Ferret przeniósł się z innego komputera. Aby Twoje urządzenia ich nie pomyliły, sparuj je ponownie: $names.';
  }

  @override
  String get movedReplaceHint =>
      'Starego już nie ma? Każde urządzenie zaproponuje wtedy Zastąp stare i zachowa swoje ustawienia.';

  @override
  String get movedDismiss => 'Jasne';

  @override
  String get doctorWsl =>
      'Ferret działa tu w WSL. Sieć WSL uniemożliwia urządzeniom znalezienie się nawzajem, nawet gdy wszystko inne wygląda dobrze. Sparuj z drugiego urządzenia albo włącz w WSL sieć w trybie dublowanym (mirrored).';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return 'Połączono · $feature: $reason';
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
        'mac': 'Ten Mac',
        'windows': 'Ten komputer',
        'phone': 'Ten telefon',
        'tablet': 'Ten tablet',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 też nazywa się $name. Zmień nazwę, aby je odróżnić.';
  }

  @override
  String get activityClear => 'Wyczyść';

  @override
  String get activityUndo => 'Cofnij';

  @override
  String get activityClearHint =>
      'Usuwa wszystko, co się skończyło. Trwające połączenia i przesyłania zostają.';

  @override
  String get settingsActivityShow => 'Pokazuj aktywność';

  @override
  String get settingsActivityShowBody =>
      'Co ostatnio działo się z Twoimi urządzeniami, pod nimi. Po wyłączeniu widać tylko to, co trwa, na przykład przesyłanie.';

  @override
  String get lockTitle => 'Ferret jest zablokowany';

  @override
  String get lockBody => 'Wpisz PIN do Ferret.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Aby odblokować, otwórz Ferret z paska menu.',
        'other': 'Aby odblokować, otwórz Ferret z zasobnika systemowego.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => 'Usuń';

  @override
  String get lockUnlock => 'Odblokuj';

  @override
  String get lockUnlocking => 'Odblokowywanie…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nieprawidłowy PIN. Jeszcze $count próby, potem trzeba będzie poczekać.',
      many:
          'Nieprawidłowy PIN. Jeszcze $count prób, potem trzeba będzie poczekać.',
      few:
          'Nieprawidłowy PIN. Jeszcze $count próby, potem trzeba będzie poczekać.',
      one:
          'Nieprawidłowy PIN. Jeszcze $count próba, potem trzeba będzie poczekać.',
      zero: 'Nieprawidłowy PIN.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return 'Za dużo prób. Spróbuj ponownie za $time.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Za dużo prób. Spróbuj ponownie za $seconds sekundy.',
      many: 'Za dużo prób. Spróbuj ponownie za $seconds sekund.',
      few: 'Za dużo prób. Spróbuj ponownie za $seconds sekundy.',
      one: 'Za dużo prób. Spróbuj ponownie za $seconds sekundę.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Za dużo prób. Spróbuj ponownie za $minutes minuty.',
      many: 'Za dużo prób. Spróbuj ponownie za $minutes minut.',
      few: 'Za dużo prób. Spróbuj ponownie za $minutes minuty.',
      one: 'Za dużo prób. Spróbuj ponownie za $minutes minutę.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => 'Zablokuj teraz';

  @override
  String get menuUnlock => 'Odblokuj Ferret';

  @override
  String get lockedNoticeTitle => 'Coś nowego';

  @override
  String get lockedNoticeBody => 'Odblokuj Ferret, aby to zobaczyć.';

  @override
  String get appLockSection => 'Prywatność';

  @override
  String get appLockTitle => 'Blokuj Ferret kodem PIN';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'z dostępem do telefonu',
        'iOS': 'z dostępem do urządzenia',
        'other': 'przy biurku',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' Nadal można wysłać tylko schowek samego telefonu.',
        'iOS': ' Nadal można wysłać tylko schowek samego urządzenia.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'blokady ekranu telefonu',
        'iOS': 'kodu',
        'macOS': 'hasła do Maca',
        'windows': 'logowania do Windows',
        'other': 'hasła do komputera',
      },
    );
    return 'Ferret prosi o własny PIN przy uruchomieniu i za każdym razem, gdy się zablokuje, więc nikt $_temp0 niczego nie przeczyta ani nie wyśle.$_temp1 Jest niezależny od $_temp2.';
  }

  @override
  String get appLockChange => 'Zmień PIN';

  @override
  String get appLockPinSaved => 'PIN zapisany';

  @override
  String get appLockPinChanged => 'PIN zmieniony';

  @override
  String get appLockHidden => 'Blokada po ukryciu';

  @override
  String get appLockHiddenTooltip =>
      'Jak długo Ferret może pozostać ukryty, zanim się zablokuje';

  @override
  String get appLockNever => 'Nigdy';

  @override
  String get appLockRightAway => 'Natychmiast';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'Wybierz PIN';

  @override
  String get pinChooseBody => 'Od 4 do 6 cyfr, tylko dla Ferret.';

  @override
  String get pinAgainTitle => 'Wpisz PIN jeszcze raz';

  @override
  String get pinMismatch =>
      'Kody PIN się nie zgadzają. Wybierz PIN jeszcze raz.';

  @override
  String get pinFormat => 'Użyj od 4 do 6 cyfr.';

  @override
  String get pinCurrentTitle => 'Wpisz obecny PIN';

  @override
  String get pinNewTitle => 'Wybierz nowy PIN';

  @override
  String get pinOffTitle => 'Wpisz PIN, aby wyłączyć blokadę';

  @override
  String get pinNext => 'Dalej';

  @override
  String get pinSave => 'Zapisz';

  @override
  String get pinSaveFailed =>
      'Nie udało się zapisać kodu PIN. Spróbuj ponownie.';

  @override
  String get lockForgot => 'Nie pamiętasz kodu PIN?';

  @override
  String get lockBroken =>
      'Nie można odczytać kodu PIN Ferret. Użyj opcji „Nie pamiętasz kodu PIN?”, aby zacząć od nowa.';

  @override
  String get lockStoreUnavailable =>
      'Ferret nie może teraz odczytać twojego kodu PIN.';

  @override
  String get lockTryAgain => 'Spróbuj ponownie';

  @override
  String get lockStoreError =>
      'Nie udało się sprawdzić kodu PIN. Spróbuj ponownie.';

  @override
  String get forgotStartOverFailed =>
      'Nie udało się zacząć od nowa. Spróbuj ponownie.';

  @override
  String get forgotTitle => 'Zapomnij wszystkie urządzenia i zacznij od nowa';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'tym telefonie',
        'iOS': 'tym urządzeniu',
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Nie masz w pobliżu telefonu ani tabletu? Zacznij od nowa. Ferret zapomina wszystkie urządzenia i czyści wiadomości SMS, powiadomienia, historię schowka, Aktywność i półkę na $_temp0. Nazwa i ustawienia zostają. Potem sparuj swoje urządzenia ponownie.';
  }

  @override
  String get forgotAction => 'Zacznij od nowa';

  @override
  String get forgotStarting => 'Zaczynanie od nowa…';

  @override
  String get forgotConfirmTitle => 'Zapomnieć wszystkie urządzenia?';

  @override
  String get forgotConfirmBody =>
      'Zapomina wszystkie urządzenia i czyści tutaj wiadomości SMS, powiadomienia, historię schowka, Aktywność i półkę. Tego nie można cofnąć.';

  @override
  String get forgotPageTitle => 'Nie pamiętasz kodu PIN?';

  @override
  String get resetApproveBody =>
      'Zatwierdź na telefonie lub tablecie, a PIN zostanie tu usunięty. Twoje urządzenia i wszystko, co zachował Ferret, zostają.';

  @override
  String get forgotNoApprover =>
      'Otwórz Ferret na sparowanym telefonie lub tablecie i zatwierdź tam.';

  @override
  String resetApproveOn(String device) {
    return 'Zatwierdź na $device';
  }

  @override
  String resetWaiting(String device) {
    return 'Sprawdź $device i dotknij Zatwierdź.';
  }

  @override
  String resetExpiresIn(String time) {
    return 'Wygasa za $time';
  }

  @override
  String resetDeclined(String device) {
    return '$device odpowiada: nie.';
  }

  @override
  String resetExpired(String device) {
    return 'Brak odpowiedzi od $device w wyznaczonym czasie.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device nie ma połączenia.';
  }

  @override
  String resetCoolingDown(String time) {
    return 'Spróbuj ponownie za $time.';
  }

  @override
  String get resetChooseBody =>
      'Ferret jest odblokowany. Wybierz nowy PIN lub anuluj, aby zostawić blokadę wyłączoną.';

  @override
  String get resetLockOff =>
      'Blokada jest wyłączona od zresetowania kodu PIN. Włącz ją ponownie w Ustawieniach.';

  @override
  String resetAskTitle(String device) {
    return 'Zresetować PIN Ferret na urządzeniu $device?';
  }

  @override
  String get resetAskBody =>
      'Ktoś tam twierdzi, że zapomniał kodu PIN Ferret. Zatwierdź tylko, jeśli to twoja prośba.';

  @override
  String get resetApprove => 'Zatwierdź';

  @override
  String get resetDecline => 'Odrzuć';

  @override
  String resetNoticeTitle(String device) {
    return '$device prosi o zresetowanie kodu PIN Ferret';
  }

  @override
  String get resetNoticeBody => 'Otwórz Ferret, aby odpowiedzieć.';

  @override
  String resetDoneNotice(String device) {
    return 'Odblokowano Ferret na urządzeniu $device';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'twarzy lub odcisku palca',
      },
    );
    return 'Odblokowuj za pomocą $_temp0';
  }

  @override
  String get appLockBiometricsBody =>
      'Kod PIN też zawsze działa. Po uruchomieniu Ferret najpierw raz poprosi o kod PIN.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'twarzy lub odcisku palca',
      },
    );
    return 'Użyj $_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': 'twarzy lub odcisku palca',
      },
    );
    return 'Wpisz PIN raz, a potem znów możesz używać $_temp0.';
  }

  @override
  String get biometricReason => 'Odblokuj Ferret';

  @override
  String resetAuthReason(String device) {
    return 'Zatwierdź odblokowanie Ferret na urządzeniu $device';
  }

  @override
  String get resetPinTitle =>
      'Wpisz kod PIN Ferret tego urządzenia, aby zatwierdzić';

  @override
  String get resetCannotTitle => 'Najpierw ustaw blokadę';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'ten tablet',
        'other': 'ten telefon',
      },
    );
    return 'Aby zatwierdzić, $_temp0 musi mieć PIN Ferret albo własną blokadę ekranu, żeby decyzja należała tylko do ciebie.';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return 'Urządzenie $device zbyt często prosiło o zresetowanie kodu PIN Ferret. Kolejne prośby muszą chwilę poczekać.';
  }

  @override
  String get appLockHelloPin => 'Kod PIN Windows Hello też działa.';
}
