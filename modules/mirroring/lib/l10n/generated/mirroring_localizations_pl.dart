// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class MirroringLocalizationsPl extends MirroringLocalizations {
  MirroringLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Ekran';

  @override
  String get showScreen => 'Pokaż ekran';

  @override
  String windowTitle(String device) {
    return '$device — Ekran';
  }

  @override
  String inWindowTitle(String device) {
    return 'Ekran $device ma własne okno';
  }

  @override
  String get bringToFront => 'Przenieś na wierzch';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Zobacz ekran $device na $_temp0';
  }

  @override
  String launcherBody(String device) {
    return '$device pyta Cię za każdym razem, chyba że połączenie idzie kablem, na który wcześniej zezwolono.';
  }

  @override
  String get stop => 'Zatrzymaj';

  @override
  String get cancel => 'Anuluj';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get back => 'Wstecz';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String get fullScreen => 'Pełny ekran';

  @override
  String get exitFullScreen => 'Zakończ pełny ekran';

  @override
  String requestingTitle(String device) {
    return 'Wysyłanie prośby do $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Odpowiedz na $device';
  }

  @override
  String waitingBody(String device) {
    return 'Na $device wybierz udostępnianie całego ekranu, potem Rozpocznij.';
  }

  @override
  String startingTitle(String device) {
    return 'Zgoda ze strony $device';
  }

  @override
  String get startingBody => 'Czekanie na pierwszy obraz…';

  @override
  String screenOffTitle(String device) {
    return 'Ekran $device jest wyłączony';
  }

  @override
  String screenOffBody(String device) {
    return 'Obudź $device, aby znów go zobaczyć.';
  }

  @override
  String endDeniedTitle(String device) {
    return 'Odmowa ze strony $device';
  }

  @override
  String endDeniedBody(String device) {
    return 'Ktoś stuknął Anuluj na $device.';
  }

  @override
  String endTimedOutTitle(String device) {
    return 'Nikt nie odpowiedział na $device';
  }

  @override
  String endTimedOutBody(String device) {
    return 'Pytanie zostaje na $device przez minutę. Obudź $device i zapytaj ponownie.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device już udostępnia ekran';
  }

  @override
  String get endBusyBody =>
      'Telefon udostępnia ekran jednemu urządzeniu naraz. Najpierw zatrzymaj drugie.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device nie może udostępniać ekranu';
  }

  @override
  String get endUnsupportedBody =>
      'Pokazywanie ekranu wymaga telefonu z Androidem i aplikacją Ferret.';

  @override
  String endTurnedOffTitle(String device) {
    return 'Udostępnianie ekranu jest wyłączone na $device';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Na $device: otwórz Ferret → Ustawienia → Na komputer i włącz Pozwól moim komputerom prosić o podgląd tego ekranu. Potem otwórz tam $_temp0 i sprawdź, czy może prosić.';
  }

  @override
  String endCannotAskTitle(String device) {
    return 'Pytanie nie pojawiło się na $device';
  }

  @override
  String endCannotAskBody(String device) {
    return 'Na $device: otwórz Ferret albo zezwól na jego powiadomienia. Potem zapytaj ponownie.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device wymaga nowszej wersji Ferret';
  }

  @override
  String endVersionBody(String device) {
    return 'Zaktualizuj Ferret na $device i spróbuj ponownie.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return '$device nie wysyła obrazu, który potrafi pokazać $_temp0';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Zaktualizuj Ferret na $device i na $_temp0, a potem spróbuj ponownie.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return 'Brak połączenia z $device';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Na $device: otwórz Ferret. Ta sama sieć Wi-Fi co na $_temp0?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return 'Brak odpowiedzi od $device';
  }

  @override
  String endNoAnswerBody(String device) {
    return 'Na $device: otwórz Ferret. Potem spróbuj ponownie.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return 'Zatrzymano na $device';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return 'Ktoś stuknął Zatrzymaj na $device.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return 'Udostępnianie z $device zatrzymane';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android zatrzymuje udostępnianie, gdy $device się blokuje albo ktoś zatrzyma je z paska stanu. Odblokuj $device i pokaż ekran ponownie.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return 'Utracono połączenie z $device';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Sprawdź, czy $device działa i jest w tej samej sieci Wi-Fi co $_temp0.';
  }

  @override
  String get endFailedTitle => 'Obraz się zatrzymał';

  @override
  String endFailedBody(String device) {
    return 'Nie udało się przechwycić ekranu $device.';
  }

  @override
  String get endDecoderFailedTitle => 'Ten komputer nie mógł pokazać obrazu';

  @override
  String endDecoderFailedBody(String device) {
    return 'Wideo z $device nie odtworzyło się tutaj.';
  }

  @override
  String get endDecoderMissingTitle =>
      'Ten komputer nie może jeszcze odtworzyć wideo';

  @override
  String endDecoderMissingBody(String device, String package) {
    return 'Aby pokazać tu $device, zainstaluj $package, a potem spróbuj ponownie.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return 'Aby pokazać tu $device, Windows potrzebuje pakietu Media Feature Pack. Windows 11: Ustawienia → System → Funkcje opcjonalne → Wyświetl funkcje. Windows 10: Ustawienia → Aplikacje → Aplikacje i funkcje → Funkcje opcjonalne → Dodaj funkcję. Zainstaluj go, uruchom ponownie komputer, a potem spróbuj ponownie.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps kl./s';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mb/s';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pominięto: $count',
      many: 'pominięto: $count',
      few: 'pominięto: $count',
      one: 'pominięto: $count',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return 'Pokazywanie ekranu $device';
  }

  @override
  String sharingTitle(String device) {
    return 'Udostępnianie ekranu dla $device';
  }

  @override
  String sharingBody(String time) {
    return 'Wszystko na tym ekranie jest tam widoczne. Od $time.';
  }

  @override
  String askingTitle(String device) {
    return '$device chce zobaczyć ten ekran';
  }

  @override
  String get askingBody =>
      'Odpowiedz na pytanie Androida. Jeśli go nie widzisz, stuknij powiadomienie od Ferret.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Na $device był widoczny ekran $_temp0 przez $duration, o $time';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return 'Oglądano ekran $device przez $duration, o $time';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationHours(int hours, int minutes) {
    return '$hours godz. $minutes min';
  }

  @override
  String get noticeAskBody => 'Stuknij, aby odpowiedzieć';

  @override
  String get noticeAskChannel => 'Prośby o udostępnienie ekranu';

  @override
  String get noticeSharingBody => 'Wszystko na tym ekranie jest tam widoczne';

  @override
  String get noticeSharingChannel => 'Udostępnianie ekranu';

  @override
  String get settingsAllow =>
      'Pozwól moim komputerom prosić o podgląd tego ekranu';

  @override
  String get settingsAllowBody =>
      'Android pyta za każdym razem. Nic nie jest udostępniane, zanim się zgodzisz.';

  @override
  String sharingTitleSound(String device) {
    return 'Udostępnianie ekranu i dźwięku dla $device';
  }

  @override
  String sharingBodySound(String time) {
    return 'Wszystko na tym ekranie jest tam widoczne, razem z dźwiękiem. Od $time.';
  }

  @override
  String get noticeSharingBodySound =>
      'Wszystko na tym ekranie jest tam widoczne, razem z dźwiękiem';

  @override
  String get settingsSendSound => 'Wysyłaj też dźwięk';

  @override
  String get settingsSendSoundBody =>
      'Komputery, które pokazują ten ekran, słyszą też to, co on odtwarza: muzykę, filmy, gry. Tylko gdy ekran jest udostępniany i nigdy z mikrofonu. Niektóre aplikacje to blokują i pozostają ciche.';

  @override
  String get settingsSendSoundPermission =>
      'Android nazywa to uprawnienie „nagrywanie dźwięku” i umieszcza je w sekcji Mikrofon. Ferret przechwytuje tylko to, co odtwarza telefon.';

  @override
  String get settingsSendSoundDenied =>
      'Android nie zezwolił. Aby to zmienić, otwórz Ferret w ustawieniach aplikacji Androida, potem Uprawnienia → Mikrofon.';

  @override
  String get settingsSendSoundUnsupported =>
      'Wysyłanie dźwięku wymaga Androida 10 lub nowszego.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Ten tablet',
        'other': 'Ten telefon',
      },
    );
    return '$_temp0 nie może przechwycić swojego ekranu';
  }

  @override
  String get settingsHistoryTitle => 'Historia';

  @override
  String get settingsHistoryEmptyShared =>
      'Nikt jeszcze nie widział tego ekranu.';

  @override
  String get clearHistory => 'Wyczyść historię';

  @override
  String get settingsPerDevice =>
      'Aby komputer przestał prosić, otwórz go na ekranie głównym.';

  @override
  String get summaryOff => 'Wyłączone';

  @override
  String get summaryAsks => 'Pyta za każdym razem';

  @override
  String get summaryCantCapture => 'Nie można przechwycić';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Prośby o podgląd ekranu $_temp0';
  }

  @override
  String get permissionAskOff =>
      'Ekran jest wyłączony dla wszystkich komputerów. Włącz go w Ustawienia → Na komputer.';

  @override
  String healthAsks(String device) {
    return 'Pyta na $device za każdym razem';
  }

  @override
  String get healthTryAgainHelp =>
      'Wybierz Pokaż ekran, aby spróbować ponownie.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Wyłączone na $_temp0';
  }

  @override
  String get healthShareOffHelp =>
      'Otwórz Ustawienia → Na komputer i włącz Pozwól moim komputerom prosić o podgląd tego ekranu.';

  @override
  String healthShareBlocked(String device) {
    return 'Wyłączone dla $device';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Włącz Prośby o podgląd ekranu $_temp0 dla $device, niżej na tej stronie.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Widzi teraz ekran $_temp0';
  }

  @override
  String get healthShareAsks => 'Pyta Cię za każdym razem';

  @override
  String get healthViewing => 'Pokazuje tu swój ekran';

  @override
  String healthTurnedOff(String device) {
    return 'Wyłączone na $device';
  }

  @override
  String healthUnsupported(String device) {
    return '$device nie może udostępniać ekranu';
  }

  @override
  String healthCannotAsk(String device) {
    return 'Pytanie nie pojawiło się na $device';
  }

  @override
  String healthFailed(String device) {
    return 'Nie udało się przechwycić ekranu $device';
  }

  @override
  String get healthDecoderFailed => 'Ten komputer nie mógł pokazać obrazu';

  @override
  String get healthDecoderMissing =>
      'Ten komputer najpierw potrzebuje dekodera wideo';

  @override
  String get targetCable => 'Kabel';

  @override
  String get targetWireless => 'Debugowanie bezprzewodowe';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Zainstaluj narzędzia platformy Androida (zawierają adb) na $_temp0. Ta strona przejdzie dalej sama.';
  }

  @override
  String get setupDownloadToolTitle => 'Pobierz narzędzie pomocnicze Androida';

  @override
  String get setupDownloadToolBody =>
      'Ferret pobiera narzędzia platformy Androida od Google, około 16 MB, jednorazowo.';

  @override
  String get download => 'Pobierz';

  @override
  String get downloading => 'Pobieranie…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Pobieranie się nie zakończyło. Sprawdź połączenie z internetem na $_temp0 i spróbuj ponownie.';
  }

  @override
  String get setupStartToolTitle => 'Uruchom narzędzie pomocnicze Androida';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Ferret nie może uruchomić adb na $_temp0. Otwórz Android Studio albo uruchom w Terminalu adb start-server. Ta strona przejdzie dalej sama.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Ferret potrzebuje Twojej zgody na $_temp0';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Zezwól Ferret w sekcji Sieć lokalna w ustawieniach prywatności $_temp0.';
  }

  @override
  String get buttonBack => 'Wstecz';

  @override
  String get buttonHome => 'Ekran główny';

  @override
  String get buttonRecents => 'Ostatnie';

  @override
  String get receiverAirplayTitle => 'Pokazuj tutaj ekrany iPhone’a i iPada';

  @override
  String get receiverAirplayBody =>
      'Ten komputer pojawia się w sekcji Klonowanie ekranu w Centrum sterowania iPhone’a. Zanim cokolwiek się pokaże, pojawi się pytanie.';

  @override
  String get receiverOtherTitle =>
      'Pozwól innym urządzeniom wysyłać tutaj swój ekran';

  @override
  String get receiverOtherBody =>
      'Zanim cokolwiek się pokaże, pojawi się pytanie.';

  @override
  String allowTitle(String device) {
    return '$device chce pokazać tutaj swój ekran';
  }

  @override
  String get allow => 'Pokaż';

  @override
  String get dontAllow => 'Nie zezwalaj';

  @override
  String get close => 'Zamknij';

  @override
  String get showAgain => 'Pokaż ponownie';

  @override
  String get askAgain => 'Zapytaj ponownie';

  @override
  String askAgainIn(String time) {
    return 'Możesz zapytać ponownie za $time.';
  }

  @override
  String get how => 'Jak';

  @override
  String get why => 'Dlaczego?';

  @override
  String get wake => 'Obudź';

  @override
  String get notMine => 'To nie moje';

  @override
  String get showIt => 'Pokaż';

  @override
  String startingCableTitle(String device) {
    return 'Pokazywanie $device…';
  }

  @override
  String waitingNothing(String device) {
    return 'Nic nie widać na $device? Otwórz powiadomienie od Ferret.';
  }

  @override
  String get waitingWhy =>
      'Android pyta za każdym razem. Ferret nie może tego pominąć i nie chciałby.';

  @override
  String timeLeft(String time) {
    return 'Zostało $time';
  }

  @override
  String reconnectingTitle(String device) {
    return 'Ponowne łączenie z $device…';
  }

  @override
  String lostTitle(String device) {
    return 'Utracono $device';
  }

  @override
  String lostBody(String device) {
    return 'Wznowi się, gdy $device wróci.';
  }

  @override
  String lostCableBody(String device) {
    return 'Podłącz $device z powrotem. Obraz wróci sam.';
  }

  @override
  String notConnectedWaits(String device) {
    return 'Ruszy samo, gdy $device się połączy.';
  }

  @override
  String get orDivider => 'lub';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Podłącz $device do $_temp0';
  }

  @override
  String get plugInBody => 'Możesz też na nim klikać i pisać.';

  @override
  String get buttonRotate => 'Obróć';

  @override
  String get buttonKeyboard => 'Klawiatura';

  @override
  String get buttonScreenshot => 'Zrzut ekranu';

  @override
  String screenshotSaved(String folder) {
    return 'Zapisano w $folder';
  }

  @override
  String get screenshotFailed => 'Nie udało się zapisać zrzutu ekranu.';

  @override
  String get showInFinder => 'Pokaż w Finderze';

  @override
  String get showInFolder => 'Pokaż w folderze';

  @override
  String get buttonNotifications => 'Panel powiadomień';

  @override
  String get buttonVolumeUp => 'Głośniej';

  @override
  String get buttonVolumeDown => 'Ciszej';

  @override
  String get buttonPower => 'Zasilanie';

  @override
  String get more => 'Więcej';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => 'kliknięcie prawym przyciskiem';

  @override
  String get keyMiddleClick => 'kliknięcie środkowym przyciskiem';

  @override
  String get viewOnly => 'Tylko podgląd';

  @override
  String viewOnlyBody(String device) {
    return '$device udostępnia obraz, ale nie sterowanie. Aby klikać i pisać, podłącz go kablem.';
  }

  @override
  String get viewOnlyAirplayBody =>
      'iPhone lub iPad udostępnia obraz, ale nie sterowanie.';

  @override
  String get controlWithCable => 'Steruj przez kabel';

  @override
  String get viewOnlyToast => 'Tylko podgląd.';

  @override
  String get keepToolbar => 'Pokazuj pasek narzędzi cały czas';

  @override
  String get phoneScreenOff => 'Ekran telefonu wyłączony';

  @override
  String get soundTitle => 'Dźwięk';

  @override
  String get soundDetailHere => 'Tutaj';

  @override
  String get soundDetailThere => 'Na telefonie';

  @override
  String get soundDetailNone => 'Brak';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Na $_temp0';
  }

  @override
  String soundThere(String device) {
    return 'Na $device';
  }

  @override
  String get soundVolume => 'Głośność';

  @override
  String soundMovesNote(String device) {
    return 'Urządzenie $device milknie, gdy jego dźwięk gra tutaj.';
  }

  @override
  String soundCopiesNote(String device) {
    return 'Urządzenie $device nadal też gra: ścisz je, aby słyszeć dźwięk tylko tutaj. Aplikacje blokujące przechwytywanie, jak niektóre aplikacje wideo, pozostają ciche.';
  }

  @override
  String soundNextTime(String device) {
    return 'Urządzenie $device musi znów wyrazić zgodę, więc dźwięk ruszy następnym razem.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device nie wysyła dźwięku. Na telefonie otwórz Ferret, potem Ustawienia → Ekran i włącz Wysyłaj też dźwięk.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device nie może wysłać dźwięku. Wymaga to Androida 11 lub nowszego i odblokowanego ekranu w chwili startu obrazu.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device nie może wysłać dźwięku. Wymaga to Androida 10 lub nowszego i najnowszej wersji Ferret na nim.';
  }

  @override
  String soundFailed(String device) {
    return 'Nie udało się przechwycić dźwięku z $device. Zatrzymaj, a potem pokaż ekran ponownie.';
  }

  @override
  String get soundNoOutput =>
      'Ten komputer nie mógł odtworzyć dźwięku. Sprawdź jego wyjście audio.';

  @override
  String get soundAirplay =>
      'Dźwięk przez AirPlay jeszcze nie jest dostępny. Zostaje na iPhonie.';

  @override
  String get soundWaiting => 'Czekanie na dźwięk…';

  @override
  String get qualityGood => 'Dobre';

  @override
  String get qualitySlow => 'Wolne';

  @override
  String get qualityPoor => 'Słabe';

  @override
  String get pictureTitle => 'Obraz';

  @override
  String pictureTooltip(String quality) {
    return 'Obraz: $quality';
  }

  @override
  String get presetAuto => 'Auto';

  @override
  String get presetAutoBody => 'Ferret dostosowuje';

  @override
  String get presetSharp => 'Ostry';

  @override
  String get presetSharpBody => 'Pełny rozmiar';

  @override
  String get presetFast => 'Szybki';

  @override
  String get presetFastBody => 'Mniejszy, płynny';

  @override
  String get presetRestarts => 'Zmiana restartuje obraz.';

  @override
  String presetNextTime(String device) {
    return 'Urządzenie $device musi znów wyrazić zgodę na zmianę, więc zadziała następnym razem.';
  }

  @override
  String get presetAirplay => 'Jakość wybiera iPhone.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Na razie podstawowy obraz na $_temp0 (około 10 klatek na sekundę).';
  }

  @override
  String get details => 'Szczegóły';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'Kabel';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => 'Zamiast tego pokazywanie przez kabel.';

  @override
  String noticeCableNoAsk(String device) {
    return 'Przez kabel $device nie pyta za każdym razem. Rób tak tylko z własnym telefonem.';
  }

  @override
  String noticeSlow(String device) {
    return 'Wolne połączenie z $device.';
  }

  @override
  String noticeSlowHelp(String device) {
    return 'Wolne połączenie z $device. Zbliż się do Wi-Fi albo podłącz kabel.';
  }

  @override
  String get useFast => 'Użyj trybu Szybki';

  @override
  String get textFieldHint => 'Wpisz lub wklej, potem naciśnij Enter';

  @override
  String get send => 'Wyślij';

  @override
  String replaceTitle(String current, String next) {
    return 'Przestać pokazywać $current i pokazać $next?';
  }

  @override
  String replaceConfirm(String device) {
    return 'Pokaż $device';
  }

  @override
  String leaveTitle(String device) {
    return 'Przestać pokazywać $device?';
  }

  @override
  String get leaveBody =>
      'Opuszczenie tej strony zatrzymuje udostępnianie na obu urządzeniach.';

  @override
  String get keepShowing => 'Pokazuj dalej';

  @override
  String setupTitle(String device) {
    return 'Pokaż $device przez kabel';
  }

  @override
  String get setupSubtitle => 'Aplikacja na telefonie nie jest potrzebna.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Podłącz telefon do $_temp0';
  }

  @override
  String get stepDebugging => 'Włącz debugowanie USB';

  @override
  String get stepDebuggingOn => 'Na telefonie:';

  @override
  String get stepDebugging1 => 'Ustawienia → Informacje o telefonie';

  @override
  String get stepDebugging2 => 'Stuknij 7 razy Numer kompilacji';

  @override
  String get stepDebugging3 =>
      'Ustawienia → System → Opcje programisty → Debugowanie USB';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, inne';

  @override
  String get brandsBody =>
      'Samsung: Numer kompilacji jest w Informacje o telefonie → Informacje o oprogramowaniu.\nXiaomi: stuknij wersję systemu zamiast Numeru kompilacji i włącz też Debugowanie USB (ustawienia zabezpieczeń), bo kliknięcia nie będą działać.\nInny telefon: wyszukaj Numer kompilacji w jego Ustawieniach.';

  @override
  String get stepAllow => 'Stuknij Zezwól na telefonie';

  @override
  String stepAllowNamed(String device) {
    return 'Na $device: stuknij Zezwól. Zaznacz Zawsze zezwalaj z tego komputera.';
  }

  @override
  String get setupWaiting => 'Czekanie na telefon…';

  @override
  String get setupCables => 'Wiele kabli tylko ładuje. Spróbuj innego.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Po zezwoleniu $_temp0 może widzieć telefon i sterować nim bez pytania. Rób tak tylko z własnym telefonem.';
  }

  @override
  String get setupUnsupported =>
      'Ten komputer nie może pokazać telefonu przez kabel.';

  @override
  String airplayOn(String device) {
    return 'Na $device:';
  }

  @override
  String get airplayStep1 =>
      'Otwórz Centrum sterowania (przesuń w dół z prawego górnego rogu)';

  @override
  String get airplayStep2 => 'Stuknij Klonowanie ekranu';

  @override
  String airplayStep3(String computer) {
    return 'Wybierz „$computer”';
  }

  @override
  String airplayListeningLeft(String time) {
    return 'Nasłuchiwanie… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote =>
      'Tylko podgląd. Bez dźwięku. Beta: aktualizacja iOS może to zepsuć.';

  @override
  String get airplayMacTitle => 'Maki już to potrafią';

  @override
  String airplayMacBody(String device) {
    return 'Na $device wybierz ten Mac w sekcji Klonowanie ekranu albo użyj Klonowania iPhone’a.';
  }

  @override
  String get useFerretAnyway => 'Użyj mimo to Ferret';

  @override
  String airplayConnecting(String device) {
    return '$device się łączy';
  }

  @override
  String get airplayConnectingBody =>
      'Nazwa pochodzi od samego urządzenia. Zgódź się tylko wtedy, gdy jest Twoje.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Nikt nie wybrał: $_temp0';
  }

  @override
  String get airplayTimedOutBody =>
      'Ferret nasłuchiwał przez dwie minuty, a potem przestał.';

  @override
  String get listenAgain => 'Nasłuchuj ponownie';

  @override
  String viewingDetail(String time, String way) {
    return 'Od $time · $way';
  }

  @override
  String viewingAsking(String device) {
    return 'Wysyłanie prośby do $device…';
  }

  @override
  String get lookForCableTitle => 'Szukaj telefonów przez kabel';

  @override
  String get lookForCableBody =>
      'Pokazuje każdy telefon z Androidem podłączony kablem z włączonym debugowaniem USB.';

  @override
  String get summaryCable => 'Szuka kabla';

  @override
  String sharingReconnecting(String device) {
    return 'Utracono $device. Chwila czekania, aż wróci.';
  }

  @override
  String get endStoppedHereTitle => 'Zatrzymano';

  @override
  String endStoppedHereBody(String device) {
    return '$device już nie udostępnia ekranu.';
  }

  @override
  String get allowNoticeBody => 'Zgódź się tylko wtedy, gdy jest Twoje.';

  @override
  String get controlAsk => 'Sterowanie';

  @override
  String get controlAsking => 'Pytanie…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Na $device stuknij Raz lub Zawsze, aby $_temp0 mógł tam klikać i pisać.';
  }

  @override
  String noticeControlAllowed(String device) {
    return 'Możesz teraz klikać i pisać na $device.';
  }

  @override
  String noticeControlDenied(String device) {
    return 'Odmowa sterowania ze strony $device. Nadal możesz oglądać.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return 'Nikt nie odpowiedział na $device. Kliknij Sterowanie, aby zapytać ponownie.';
  }

  @override
  String noticeControlStopped(String device) {
    return 'Sterowanie zatrzymane przez $device. Nadal możesz oglądać.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Aby klikać i pisać przez Wi-Fi, włącz sterowanie Ferret na $device: otwórz tam Ferret, potem Ustawienia → Na komputer.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return 'Pozwolić urządzeniu $computer sterować $phone, gdy pokazuje jego ekran?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return 'Pozwolić urządzeniu $computer sterować $phone?';
  }

  @override
  String controlAskBody(String computer) {
    return 'Gdy pokazuje ten ekran, $computer może tu stukać, przesuwać i pisać, dopóki tego nie zatrzymasz.';
  }

  @override
  String get controlAlways => 'Zawsze';

  @override
  String get controlOnce => 'Raz';

  @override
  String get controlNo => 'Nie';

  @override
  String controlledTitle(String computer) {
    return 'Sterowanie przez $computer';
  }

  @override
  String get controlledBody =>
      'Może tu stukać i pisać, gdy pokazuje ten ekran.';

  @override
  String get controlStop => 'Zatrzymaj sterowanie';

  @override
  String get controlStopSharing => 'Zatrzymaj udostępnianie';

  @override
  String get noticeControlChannel => 'Sterowanie z komputera';

  @override
  String get settingsControlTitle => 'Sterowanie z komputera';

  @override
  String get settingsControlPowerUps =>
      'Komputer, który pokazuje ten ekran, może tu stukać i pisać przez Dodatki. Najpierw pyta Cię o zgodę.';

  @override
  String get settingsControlService =>
      'Sterowanie Ferret jest włączone. Komputer, który pokazuje ten ekran, może tu stukać i pisać, gdy o to zapyta.';

  @override
  String get settingsControlOff =>
      'Aby komputer pokazujący ten ekran mógł tu stukać i pisać, włącz sterowanie Ferret w ustawieniach Ułatwień dostępu Androida.';

  @override
  String get settingsControlTurnOn => 'Włącz sterowanie Ferret…';

  @override
  String get settingsControlTurnOnShort => 'Włącz sterowanie…';

  @override
  String get settingsControlOpen => 'Ustawienia ułatwień dostępu';

  @override
  String get settingsControlOpenShort => 'Otwórz ustawienia';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komputera steruje',
      many: '$count komputerów steruje',
      few: '$count komputery sterują',
      one: '$count komputer steruje',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tabletem',
        'other': 'tym telefonem',
      },
    );
    return '$_temp0 $_temp1 bez pytania.';
  }

  @override
  String get settingsControlAskAgain => 'Pytaj za każdym razem';

  @override
  String get controlDisclosureTitle => 'Włączyć sterowanie Ferret?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Sterowanie Ferret to usługa ułatwień dostępu Androida. Dzięki niej sparowany komputer może stukać, przesuwać, naciskać Wstecz i Ekran główny oraz pisać na $_temp0.\n\nDziała tylko wtedy, gdy pokazujesz ten ekran temu komputerowi i wyrazisz zgodę na sterowanie. Przez cały ten czas widać o tym powiadomienie z przyciskiem Zatrzymaj.\n\nAby pisać, odczytuje pole tekstowe, do którego piszesz. Niczego więcej nie czyta, niczego nie zapisuje i niczego nigdzie nie wysyła.';
  }

  @override
  String get controlDisclosureSteps =>
      'Dalej w Ułatwieniach dostępu stuknij Sterowanie Ferret i włącz je.';

  @override
  String get controlDisclosureOpen => 'Otwórz ustawienia';

  @override
  String get notNow => 'Nie teraz';

  @override
  String useCamera(String device) {
    return 'Użyj aparatu $device';
  }

  @override
  String get useCameraShort => 'Użyj aparatu';

  @override
  String cameraWindowTitle(String device) {
    return '$device — Aparat';
  }

  @override
  String get cameraSavePicture => 'Zapisz obraz';

  @override
  String get cameraSwitch => 'Przełącz aparat';

  @override
  String get cameraUseAgain => 'Użyj ponownie';

  @override
  String get cameraPictureNote =>
      '720p, 30 klatek na sekundę, jak w kamerze internetowej.';

  @override
  String cameraWaitingBody(String device) {
    return 'Na $device stuknij Raz lub Zawsze, aby włączyć jego aparat.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return 'Nic nie widać na $device? Otwórz tam Ferret.';
  }

  @override
  String cameraDeniedBody(String device) {
    return 'Ktoś stuknął Nie na $device.';
  }

  @override
  String cameraBusyTitle(String device) {
    return 'Urządzenie $device jest zajęte';
  }

  @override
  String get cameraBusyBody =>
      'Jego ekran lub aparat jest już włączony dla innego urządzenia. Najpierw zatrzymaj tamto.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device nie może udostępniać aparatu';
  }

  @override
  String get cameraUnsupportedBody =>
      'Użycie aparatu telefonu wymaga telefonu z Androidem i najnowszym Ferret.';

  @override
  String cameraTurnedOffTitle(String device) {
    return 'Aparat jest wyłączony na $device';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Na $device: otwórz Ferret → Ustawienia → Na komputer i włącz Pozwól moim komputerom prosić o użycie tego aparatu. Potem otwórz tam $_temp0 i sprawdź, czy może prosić.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return 'Nie udało się włączyć aparatu na $device';
  }

  @override
  String cameraCannotStartBody(String device) {
    return 'Na $device: otwórz Ferret i zezwól na aparat. Potem zapytaj ponownie.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return 'Aparat $device jest wyłączony.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return 'Aparat na $device wyłączony';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android zamknął aparat albo przejęła go inna aplikacja. Użyj go ponownie, gdy urządzenie $device będzie gotowe.';
  }

  @override
  String cameraFailedBody(String device) {
    return 'Nie udało się uruchomić aparatu na $device.';
  }

  @override
  String cameraViewingTitle(String device) {
    return 'Używanie aparatu $device';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return 'Używano aparatu $device przez $duration, o $time';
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
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Na $device użyto aparatu $_temp0 przez $duration, o $time';
  }

  @override
  String cameraLeaveTitle(String device) {
    return 'Przestać używać aparatu $device?';
  }

  @override
  String get cameraLeaveBody => 'Opuszczenie tej strony wyłącza aparat.';

  @override
  String get cameraKeep => 'Zostaw włączony';

  @override
  String cameraAskTitle(String computer) {
    return '$computer chce użyć Twojego aparatu';
  }

  @override
  String get cameraAskBody =>
      'Będzie widzieć przez aparat i słyszeć przez mikrofon, dopóki tego nie zatrzymasz.';

  @override
  String cameraOnTitle(String computer) {
    return 'Aparat włączony dla $computer';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'ten tablet',
        'other': 'ten telefon',
      },
    );
    return 'Widzi i słyszy przez $_temp0. Od $time.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Widzi przez aparat $_temp0. Mikrofon jest wyłączony. Od $time.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'ten tablet',
        'other': 'ten telefon',
      },
    );
    return 'Widzi i słyszy przez $_temp0';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Widzi przez aparat $_temp0';
  }

  @override
  String get noticeCameraChannel => 'Aparat dla komputera';

  @override
  String get settingsCameraTitle => 'Aparat dla komputera';

  @override
  String get settingsCameraAllow =>
      'Pozwól moim komputerom prosić o użycie tego aparatu';

  @override
  String get settingsCameraAllowBody =>
      'Odpowiadasz Raz, Zawsze lub Nie. Powiadomienie z przyciskiem Zatrzymaj widać, dopóki aparat jest włączony.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komputera używa tego aparatu bez pytania.',
      many: '$count komputerów używa tego aparatu bez pytania.',
      few: '$count komputery używają tego aparatu bez pytania.',
      one: '$count komputer używa tego aparatu bez pytania.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Prośby o użycie aparatu $_temp0';
  }

  @override
  String get permissionCameraAskOff =>
      'Aparat jest wyłączony dla wszystkich komputerów. Włącz go w Ustawienia → Na komputer.';

  @override
  String get cameraTitle => 'Aparat';

  @override
  String displayUse(String device) {
    return 'Użyj $device jako monitora';
  }

  @override
  String displayStopUsing(String device) {
    return 'Przestań używać $device jako monitora';
  }

  @override
  String get displayUseShort => 'Użyj jako monitora';

  @override
  String get displayStopShort => 'Zatrzymaj monitor';

  @override
  String displayAskingTitle(String device) {
    return 'Prośba do $device o użycie jako monitora…';
  }

  @override
  String displayAskingBody(String device) {
    return 'Ktoś na $device musi tam wyrazić zgodę.';
  }

  @override
  String displayStartingTitle(String device) {
    return 'Tworzenie monitora dla $device…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return '$device jest monitorem dla $_temp0';
  }

  @override
  String displayExtendingDetail(String time) {
    return 'Od $time · Ułóż go w Ustawienia systemowe → Monitory';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': 'Odmowa ze strony $device na użycie jako monitora',
        'timedOut': 'Nikt nie odpowiedział na $device',
        'busy': '$device jest już monitorem innego komputera',
        'unsupported':
            '$device nie może jeszcze być monitorem. Zaktualizuj tam Ferret.',
        'notConnected': 'Brak połączenia z $device',
        'noAnswer': 'Brak odpowiedzi od $device',
        'cannotExtend': 'Ten Mac nie może utworzyć dodatkowego monitora. Wymaga macOS 12.3 lub nowszego.',
        'needsScreenRecording':
            'Zezwól Ferret w sekcji Nagrywanie ekranu, aby używać $device jako monitora',
        'stoppedHere': 'Zatrzymano używanie $device jako monitora',
        'stoppedThere': 'Monitor $device został zatrzymany',
        'lostConnection': 'Utracono $device, więc monitor zniknął',
        'systemEnded': 'macOS zakończył monitor na $device',
        'other': 'Monitor na $device przestał działać',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      'Ustawienia systemowe → Prywatność i ochrona → Nagrywanie ekranu. Włącz Ferret, potem zamknij go i otwórz ponownie. Przełącznik jest wyszarzony? Na Macu służbowym decyduje dział IT.';

  @override
  String get displayOpenSettings => 'Otwórz Ustawienia';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'android': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return '$device chce użyć $_temp0 jako monitora';
  }

  @override
  String get displayAllowBody =>
      'Mysz i klawiatura będą działać na jego pulpicie. Zezwól tylko wtedy, gdy jest Twoje.';

  @override
  String get displayAllow => 'Zezwól';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Ten Mac',
        'windows': 'Ten komputer',
        'android': 'Ten telefon',
        'tablet': 'Ten tablet',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 jest monitorem $device';
  }

  @override
  String displayShowingDetail(String time) {
    return 'Od $time · Esc kończy pełny ekran';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — Monitor';
  }

  @override
  String displayConnectingTitle(String device) {
    return 'Łączenie z $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device tworzy monitor o rozmiarze tego ekranu.';
  }

  @override
  String displayBarTitle(String device) {
    return 'Monitor $device';
  }

  @override
  String get displayEscHint => 'Esc kończy pełny ekran';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'android': 'tego telefonu',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone':
            'Urządzenie $device przestało używać $_temp0 jako monitora',
        'stoppedHere': 'Przestano być monitorem dla $device',
        'lostConnection': 'Utracono $device',
        'noAnswer': 'Brak monitora od $device',
        'denied': '$device wycofuje swoją ofertę',
        'other': 'Monitor $device przestał działać',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device nie może jeszcze przyjmować Twoich kliknięć: zezwól tam Ferret w ustawieniach dostępności.';
  }

  @override
  String get displayAllowBodyTouch =>
      'Twoje palce będą działać jak jego mysz. Zezwól tylko wtedy, gdy jest Twoje.';

  @override
  String displayShowingSince(String time) {
    return 'Od $time';
  }

  @override
  String get displayTouchHint =>
      'Stuknij, aby kliknąć · Przytrzymaj, aby kliknąć prawym · Dwa palce przewijają';

  @override
  String displayHandleLabel(String device) {
    return 'Pokaż pasek monitora $device';
  }

  @override
  String displayStopTitle(String device) {
    return 'Przestać być monitorem dla $device?';
  }

  @override
  String displayStopBody(String device) {
    return 'Jego okna na tym ekranie wracają na $device.';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip =>
      'Działa w naszych testach, ale nie na wystarczającej liczbie prawdziwych urządzeń';

  @override
  String inBeta(String text) {
    return '$text (beta)';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Ten tablet',
        'other': 'Ten telefon',
      },
    );
    return '$_temp0 jest monitorem dla $device';
  }

  @override
  String get displayingBody =>
      'Stuknij, aby zobaczyć go ponownie. Zatrzymuje się sam po 10 minutach w tle.';

  @override
  String get desktop => 'Pulpit';

  @override
  String get openAppShort => 'Otwórz aplikację';

  @override
  String openAppOn(String device) {
    return 'Otwórz aplikację z $device w oknie';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — Pulpit';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key kończy pełny ekran';
  }

  @override
  String desktopSearchHint(String device) {
    return 'Szukaj w aplikacjach na $device';
  }

  @override
  String desktopOnPhone(String device) {
    return 'Otwarte na $device';
  }

  @override
  String get appKeepOnTop => 'Zawsze na wierzchu';

  @override
  String appMoveToPhone(String device) {
    return 'Przenieś na $device';
  }

  @override
  String get appOpenOwnWindow => 'Otwórz w osobnym oknie';

  @override
  String get appMoveToDesktop => 'Przenieś na Pulpit';

  @override
  String get desktopFavourites => 'Ulubione';

  @override
  String get desktopRecent => 'Ostatnie';

  @override
  String get desktopAllApps => 'Wszystkie aplikacje';

  @override
  String desktopNoResults(String query) {
    return 'Żadna aplikacja nie pasuje do „$query”';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => 'Ustawienia';

  @override
  String get desktopSettingsApp => 'Ustawienia Pulpitu';

  @override
  String get desktopWallpaperTracks => 'Ślady';

  @override
  String get desktopWallpaperPaws => 'Łapki';

  @override
  String get desktopWallpaperRelay => 'Sztafeta';

  @override
  String get desktopWallpaperOled => 'Czerń (OLED)';

  @override
  String get desktopPhoneApps => 'Aplikacje telefonu';

  @override
  String get desktopAppSize => 'Rozmiar aplikacji';

  @override
  String get desktopAppSizeKeywords =>
      'skala powiększenie większy mniejszy tekst';

  @override
  String get desktopAppSizeNote =>
      'Aplikacje otwierane od teraz mają nowy rozmiar.';

  @override
  String get desktopPictures => 'Obrazy';

  @override
  String get desktopAddFavourite => 'Dodaj do ulubionych';

  @override
  String get desktopRemoveFavourite => 'Usuń z ulubionych';

  @override
  String desktopLoading(String device) {
    return 'Sprawdzanie aplikacji na $device…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return 'Połącz $device';
  }

  @override
  String get desktopNeedsCableBody =>
      'Pulpit otwiera aplikacje telefonu przez adb: kablem USB z debugowaniem USB albo przez debugowanie bezprzewodowe w tej samej sieci Wi-Fi.';

  @override
  String get desktopNeedsAndroidTitle =>
      'Pulpit wymaga Androida 10 lub nowszego';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device ma Androida $version.';
  }

  @override
  String get desktopNoAppsTitle => 'Nie znaleziono aplikacji';

  @override
  String desktopNoAppsBody(String device) {
    return 'Odblokuj $device i spróbuj ponownie.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device nie może wysyłać więcej aplikacji naraz';
  }

  @override
  String desktopLimitBody(String app) {
    return 'Zamknij jedno z jego okien, aby otworzyć $app.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app wróciła na $device';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret nie mógł przenieść jej na pierwszy plan. Otwórz ją z ostatnich aplikacji telefonu.';

  @override
  String desktopWelcomeTitle(String device) {
    return 'Aplikacje z $device są w Docku';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'Kliknij jedną, aby otworzyć ją w oknie, lub naciśnij $keys, aby przeszukać wszystkie.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'Kliknij jedną, aby otworzyć ją w oknie, lub przeszukaj wszystkie lupą.';

  @override
  String appOpening(String app) {
    return 'Otwieranie $app…';
  }

  @override
  String appMoving(String app, String device) {
    return 'Przenoszenie $app z $device…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app została na $device';
  }

  @override
  String get appStayedBody =>
      'Niektóre aplikacje otwierają się tylko na ekranie samego telefonu. Podzielony ekran? Wyjdź z niego i spróbuj ponownie.';

  @override
  String appLockedTitle(String device) {
    return 'Odblokuj urządzenie $device';
  }

  @override
  String appLockedBody(String app) {
    return '$app otworzy się tutaj, gdy tylko je odblokujesz.';
  }

  @override
  String get endPhoneLockedBody => 'Odblokuj je i spróbuj ponownie.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device nie może wysłać $app';
  }

  @override
  String get appFailedBody => 'Spróbuj ponownie albo uruchom telefon ponownie.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device nie jest już połączony';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'Połącz go ponownie, a potem znów otwórz $app.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return 'Nie udało się sprawdzić aplikacji na $device';
  }

  @override
  String dropHoverTitle(String device) {
    return 'Upuść, aby wysłać do $device';
  }

  @override
  String get dropHoverAdb =>
      'Aplikacje (.apk) zostaną zainstalowane. Inne pliki trafią do Pobranych.';

  @override
  String get dropHoverFerret =>
      'Pliki trafią tam, gdzie Ferret zapisuje odebrane pliki. Aby instalować aplikacje, podłącz kabel lub włącz Debugowanie bezprzewodowe.';

  @override
  String filesCopying(String file, String device, int percent) {
    return 'Kopiowanie $file na $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kopiowanie plików ($count) na $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return 'Wysyłanie $file do $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysyłanie plików ($count) do $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return 'Kopiowanie $app na $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return 'Instalowanie $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return 'Instalowanie $app, $index z $total…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return 'Instalowanie $app… Sprawdź $device, może o coś pyta.';
  }

  @override
  String appInstalled(String app) {
    return 'Zainstalowano $app.';
  }

  @override
  String appUpdated(String app) {
    return 'Zaktualizowano $app.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zainstalowano $count aplikacji.',
      many: 'Zainstalowano $count aplikacji.',
      few: 'Zainstalowano $count aplikacje.',
      one: 'Zainstalowano $count aplikację.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: 'Zainstalowano $installed aplikacji',
      many: 'Zainstalowano $installed aplikacji',
      few: 'Zainstalowano $installed aplikacje',
      one: 'Zainstalowano $installed aplikację',
    );
    return '$_temp0, nie udało się: $failed.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device ma nowszą wersję $app. Jej dane mogą nie działać z tą starszą.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device zostaje przy nowszej wersji $app. Android pozwala wrócić do starszej wersji tylko kompilacjom testowym.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$app na $device pochodzi od kogoś innego. Najpierw odinstaluj ją tam, aby zainstalować tę. To usunie jej dane, więc najpierw zrób kopię zapasową.';
  }

  @override
  String appNoSpace(String device, String app) {
    return 'Za mało miejsca na $device dla $app.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app nie jest przeznaczona dla $device.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app wymaga nowszej wersji systemu Android.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device blokuje instalacje z komputera.';
  }

  @override
  String appCouldNotInstall(String app) {
    return 'Nie udało się zainstalować $app.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android zwrócił: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file jest w Pobranych na $device.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pliki ($count) są w Pobranych na $device.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret nie umie jeszcze instalować plików .$extension. Plik jest w Pobranych na $device.';
  }

  @override
  String get foldersNotYet => 'Folderów nie można jeszcze wysyłać.';

  @override
  String filesCouldNotSend(String file, String device) {
    return 'Nie udało się wysłać $file do $device.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się wysłać plików ($count) do $device.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file jest na $device. Aby zainstalować go stąd, podłącz kabel lub włącz Debugowanie bezprzewodowe.';
  }

  @override
  String filesSent(String file, String device) {
    return 'Wysłano $file do $device.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysłano pliki ($count) do $device.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'Spróbuj mimo to';

  @override
  String get openApp => 'Otwórz';

  @override
  String get showDetails => 'Szczegóły';

  @override
  String get showFailed => 'Pokaż';

  @override
  String get sendFile => 'Wyślij plik…';

  @override
  String closeAppTitle(String app) {
    return 'Zamknąć $app?';
  }

  @override
  String closeAppBody(String device) {
    return 'Zamknie się też na urządzeniu $device.';
  }

  @override
  String closeAppNamed(String app) {
    return 'Zamknij $app';
  }

  @override
  String get dontAskAgain => 'Nie pytaj ponownie';

  @override
  String get forceStop => 'Wymuś zatrzymanie';

  @override
  String forceStopTitle(String app) {
    return 'Wymusić zatrzymanie $app?';
  }

  @override
  String forceStopBody(String device) {
    return 'Wszystko, co robi na urządzeniu $device, zatrzyma się, także w tle. Niezapisane dane mogą przepaść.';
  }

  @override
  String get desktopAskBeforeClosing => 'Pytaj przed zamknięciem aplikacji';

  @override
  String get desktopAskBeforeClosingKeywords =>
      'zamknij wyjdź zatrzymaj potwierdź okno';

  @override
  String get desktopOpenInWindow => 'Otwórz w oknie';
}
