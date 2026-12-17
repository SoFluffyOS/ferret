// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class RemoteInputLocalizationsPl extends RemoteInputLocalizations {
  RemoteInputLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Sterowanie';

  @override
  String get useAsTouchpad => 'Sterowanie';

  @override
  String get back => 'Wstecz';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Pozwolić urządzeniu $device sterować $_temp0?';
  }

  @override
  String consentBody(String device) {
    return '$device może tu przesuwać wskaźnik, klikać i pisać, dopóki tego nie zatrzymasz. Przez cały czas będziesz to widzieć.';
  }

  @override
  String get allowOnce => 'Zezwól raz';

  @override
  String get allowAlways => 'Zawsze zezwalaj';

  @override
  String get dontAllow => 'Nie zezwalaj';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return 'Od $time. Może przesuwać wskaźnik i pisać.';
  }

  @override
  String get stop => 'Zatrzymaj sterowanie';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return '$device steruje $_temp0';
  }

  @override
  String get activityStop => 'Zatrzymaj';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Ten Mac',
        'windows': 'Ten komputer',
        'other': 'Ten komputer',
      },
    );
    return '$_temp0 był sterowany przez $device';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Przez $minutes min',
      many: 'Przez $minutes min',
      few: 'Przez $minutes min',
      one: 'Przez $minutes min',
      zero: 'Przez mniej niż minutę',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Stuknij Zatrzymaj sterowanie, aby odzyskać $_temp0.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return '$device nie może jeszcze sterować $_temp0';
  }

  @override
  String permissionBody(String device) {
    return 'Zezwól Ferret w ustawieniach Dostępności, a potem spróbuj ponownie na $device.';
  }

  @override
  String get openSettings => 'Otwórz Ustawienia';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'Ten Mac',
        'windows': 'Ten komputer',
        'other': 'Ten komputer',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      many: '$minutes min',
      few: '$minutes min',
      one: '$minutes min',
      zero: 'mniej niż minutę',
    );
    return '$_temp0 był sterowany przez $device przez $_temp1, o $time';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Pozwól moim urządzeniom sterować $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Telefon staje się gładzikiem i klawiaturą, albo inny komputer użycza własnych. Każde urządzenie najpierw pyta Cię o zgodę.';

  @override
  String get statusReadyQuartz =>
      'Włączone. Wykorzystuje dostęp przez Dostępność.';

  @override
  String get statusReadySendInput =>
      'Włączone. Nie można sterować aplikacjami uruchomionymi jako administrator.';

  @override
  String get statusReadyUinput =>
      'Włączone. Używa wirtualnego urządzenia wejściowego.';

  @override
  String get statusReadyXdotool =>
      'Włączone. Używa xdotool, który działa tylko w X11.';

  @override
  String get statusReadyYdotool => 'Włączone. Używa ydotool.';

  @override
  String get statusNeedsPermission => 'Dostęp przez Dostępność jest wyłączony';

  @override
  String get statusNeedsPermissionBody =>
      'macOS pyta, zanim jakakolwiek aplikacja może przesuwać wskaźnik lub pisać. Włącz Ferret na liście, a potem wróć. Przełącznik jest wyszarzony? Na Macu służbowym decyduje dział IT.';

  @override
  String get allowAccess => 'Zezwól na dostęp';

  @override
  String get statusNoLinuxBackend =>
      'Tym komputerem nie można jeszcze sterować';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret potrzebuje prawa zapisu do /dev/uinput albo xdotool (X11) lub ydotool (Wayland). Zainstaluj jedno z nich menedżerem pakietów, a potem sprawdź ponownie.';

  @override
  String get statusYdotoolNotRunning =>
      'ydotool jest zainstalowane, ale jego usługa nie działa';

  @override
  String get statusYdotoolNotRunningBody =>
      'Uruchom usługę ydotoold, a potem sprawdź ponownie.';

  @override
  String get statusFailed => 'Jeszcze nie sprawdzono';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Ferret nie wie jeszcze, czy może sterować $_temp0. Sprawdź ponownie.';
  }

  @override
  String get checkAgain => 'Sprawdź ponownie';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Aby pozwolić jednemu telefonowi lub komputerowi sterować $_temp0 bez pytania, otwórz go na ekranie głównym.';
  }

  @override
  String get settingsHostTitle => 'Wskaźnik i klawiatura';

  @override
  String get settingsTouchpadTitle => 'Gładzik';

  @override
  String get summaryOn => 'Włączone';

  @override
  String get summaryOff => 'Wyłączone';

  @override
  String get summaryNeedsAccess => 'Wymaga dostępu';

  @override
  String get summaryUnavailable => 'Jeszcze niedostępne';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Steruj $_temp0 bez pytania';
  }

  @override
  String get permissionAlwaysDetail =>
      'Nadal widzisz to przez cały czas, z przyciskiem Zatrzymaj sterowanie.';

  @override
  String get permissionAlwaysOff =>
      'Sterowanie jest wyłączone. Włącz je w Ustawienia → Sterowanie.';

  @override
  String get settingsHistoryTitle => 'Kto sterował';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Żadne urządzenie nie sterowało jeszcze $_temp0.';
  }

  @override
  String get clearHistory => 'Wyczyść historię';

  @override
  String get settingsSpeed => 'Szybkość gładzika';

  @override
  String get settingsSpeedBody =>
      'Jak daleko przesuwa się wskaźnik przy takim samym ruchu palca.';

  @override
  String get settingsNaturalScroll => 'Naturalne przewijanie';

  @override
  String get settingsNaturalScrollBody =>
      'Przesuń dwa palce w górę, aby przewinąć w dół, jak na ekranie telefonu.';

  @override
  String requesting(String device) {
    return 'Wysyłanie prośby do $device…';
  }

  @override
  String waitingTitle(String device) {
    return 'Czekanie na $device';
  }

  @override
  String waitingBody(String device) {
    return 'Na $device kliknij Zezwól raz. Wybierz Zawsze zezwalaj, a nie zapyta ponownie.';
  }

  @override
  String get cancel => 'Anuluj';

  @override
  String get touchpadHint =>
      'Jeden palec przesuwa. Stuknij, aby kliknąć, przytrzymaj, aby kliknąć prawym. Dwa palce przewijają. Stuknij i przesuń, aby przeciągnąć.';

  @override
  String get leftButton => 'Lewy przycisk';

  @override
  String get rightButton => 'Prawy przycisk';

  @override
  String get keyboardHint => 'Pisz tutaj';

  @override
  String get showKeyboard => 'Klawiatura';

  @override
  String get hideKeyboard => 'Ukryj klawiaturę';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'W lewo';

  @override
  String get keyRight => 'W prawo';

  @override
  String get keyUp => 'W górę';

  @override
  String get keyDown => 'W dół';

  @override
  String get mediaPrevious => 'Poprzedni';

  @override
  String get mediaPlayPause => 'Odtwórz lub wstrzymaj';

  @override
  String get mediaNext => 'Następny';

  @override
  String get volumeDown => 'Ciszej';

  @override
  String get volumeMute => 'Wycisz';

  @override
  String get volumeUp => 'Głośniej';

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
    return 'Odmowa ze strony $device.';
  }

  @override
  String deniedTimeout(String device) {
    return 'Nikt nie odpowiedział na $device.';
  }

  @override
  String deniedBusy(String device) {
    return 'Inne urządzenie steruje teraz $device.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device najpierw potrzebuje dostępu przez Dostępność. Na $device: otwórz Ferret i zezwól.',
        'linux':
            '$device najpierw potrzebuje prawa zapisu do /dev/uinput albo xdotool lub ydotool. Na $device: otwórz Ferret → Ustawienia → Sterowanie, aby zobaczyć, czego brakuje.',
        'other':
            '$device najpierw potrzebuje zgody na przesuwanie wskaźnika i pisanie. Na $device: otwórz Ferret → Ustawienia → Sterowanie i kliknij Zezwól na dostęp.',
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
            'Nie można jeszcze sterować $device. Potrzebne jest prawo zapisu do /dev/uinput albo xdotool lub ydotool. Na $device: otwórz Ferret → Ustawienia → Sterowanie, aby zobaczyć, co dokładnie.',
        'other':
            'Nie można jeszcze sterować $device. Na $device: otwórz Ferret → Ustawienia → Sterowanie, aby zobaczyć dlaczego.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return 'Sterowanie jest wyłączone na $device. Na $device: otwórz Ferret → Ustawienia → Sterowanie i włącz je.';
  }

  @override
  String deniedVersion(String device) {
    return '$device ma starszą wersję Ferret. Zaktualizuj Ferret na $device i spróbuj ponownie.';
  }

  @override
  String stoppedOnHost(String device) {
    return 'Ktoś to zatrzymał na $device.';
  }

  @override
  String get stoppedIdle => 'Zatrzymano po długim czasie bez aktywności.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'temu tabletowi',
        'other': 'temu telefonowi',
      },
    );
    return '$device nie pozwala już $_temp0 sterować sobą.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device nie może już przesuwać wskaźnika ani pisać. Na $device: sprawdź dostęp w Dostępności.',
        'linux':
            '$device nie może już przesuwać wskaźnika ani pisać. Na $device: otwórz Ferret → Ustawienia → Sterowanie i sprawdź /dev/uinput, xdotool lub ydotool.',
        'other':
            '$device nie może już przesuwać wskaźnika ani pisać. Na $device: otwórz Ferret → Ustawienia → Sterowanie, aby zobaczyć dlaczego.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return 'Utracono połączenie z $device.';
  }

  @override
  String unreachable(String device) {
    return '$device nie odpowiada. Na $device: otwórz Ferret.';
  }

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String healthAsksFirst(String device) {
    return 'Najpierw pyta na $device';
  }

  @override
  String healthAlways(String device) {
    return 'Dozwolone na $device bez pytania';
  }

  @override
  String healthControlling(String device) {
    return 'Steruje teraz $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Na $device: otwórz Ferret → Ustawienia → Sterowanie i kliknij Zezwól na dostęp.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return 'Na $device: otwórz Ferret → Ustawienia → Sterowanie, aby zobaczyć, czego brakuje.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Na $device: otwórz Ferret → Ustawienia → Sterowanie i włącz Pozwól moim urządzeniom sterować $_temp0.';
  }

  @override
  String healthVersion(String device) {
    return 'Wymaga aktualizacji Ferret na $device';
  }

  @override
  String healthVersionHelp(String device) {
    return 'Na $device: zaktualizuj Ferret.';
  }

  @override
  String healthNotAnswering(String device) {
    return 'Ostatnio brak odpowiedzi od $device';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return 'Na $device: otwórz Ferret.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Pyta, zanim zacznie sterować $_temp0';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Może sterować $_temp0 bez pytania';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Steruje teraz $_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Wyłączone na $_temp0';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Otwórz Ustawienia → Sterowanie i włącz Pozwól moim urządzeniom sterować $_temp0.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Wymaga dostępu przez Dostępność na tym Macu',
        'windows': 'Wymaga uprawnienia na tym komputerze',
        'other': 'Wymaga uprawnienia na tym komputerze',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp =>
      'Otwórz Ustawienia → Sterowanie i kliknij Zezwól na dostęp.';

  @override
  String get healthHostUnavailable => 'Nie można jeszcze sterować';

  @override
  String get healthHostUnavailableHelp =>
      'Otwórz Ustawienia → Sterowanie, aby zobaczyć, czego brakuje.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'Wymaga dostępu przez Dostępność na $device',
        'linux': 'Wymaga uinput, xdotool lub ydotool na $device',
        'other': 'Wymaga uprawnienia na $device',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return 'Nie można sterować $device';
  }

  @override
  String healthTurnedOff(String device) {
    return 'Wyłączone na $device';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Pozwolić urządzeniu $device zablokować $_temp0?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device prosi o zablokowanie ekranu teraz. Wybierz Zawsze zezwalaj, a następnym razem zablokuje od razu.';
  }

  @override
  String lockDevice(String device) {
    return 'Zablokuj $device';
  }

  @override
  String get lockShort => 'Zablokuj';

  @override
  String lockAsking(String device) {
    return 'Blokowanie $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return 'Jeśli zapyta, odpowiedz na $device.';
  }

  @override
  String lockLocked(String device) {
    return 'Zablokowano $device';
  }

  @override
  String lockDenied(String device) {
    return 'Odmowa blokowania ze strony $device';
  }

  @override
  String lockTimedOut(String device) {
    return 'Brak odpowiedzi od $device';
  }

  @override
  String get lockTimedOutDetail =>
      'Nikt nie zgodził się tam na czas albo urządzenie przeszło w tryb offline.';

  @override
  String lockBusy(String device) {
    return '$device pyta o inne urządzenie';
  }

  @override
  String lockTurnedOff(String device) {
    return 'Sterowanie jest wyłączone na $device';
  }

  @override
  String get lockTurnedOffDetail => 'Włącz je tam w Ustawienia → Sterowanie.';

  @override
  String lockFailed(String device) {
    return 'Nie udało się zablokować $device';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Blokuj $_temp0 bez pytania';
  }

  @override
  String get permissionLockDetail => 'Blokuj z telefonu, bez pytania tutaj.';

  @override
  String presentOn(String device) {
    return 'Prezentuj na $device';
  }

  @override
  String get presentShort => 'Prezentuj';

  @override
  String get presentTitle => 'Prezentacja';

  @override
  String get presentNext => 'Następny';

  @override
  String get presentPrevious => 'Poprzedni';

  @override
  String get presentBlackScreen => 'Czarny ekran';

  @override
  String get presentShowSlides => 'Pokaż slajdy';

  @override
  String get presentTimerHint => 'Stoper rusza od pierwszego slajdu';

  @override
  String get presentRestartTimer => 'Stuknij czas, aby zacząć od nowa';

  @override
  String get presentWorksWith =>
      'Działa z PowerPoint, Keynote, Prezentacjami Google i plikami PDF na pełnym ekranie, jak pilot do prezentacji.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Pozwolić urządzeniu $device używać $_temp0 za pomocą swojej klawiatury i myszy?';
  }

  @override
  String screenConsentBody(String device) {
    return 'Gdy przełączysz się na $device, jego klawiatura i mysz przesuwają tu wskaźnik, klikają i piszą, dopóki tego nie zatrzymasz. Przez cały czas będziesz to widzieć.';
  }

  @override
  String get settingsScreenTitle => 'Jedna klawiatura i mysz';

  @override
  String get shortcutScreenNext => 'Klawiatura i mysz na następny komputer';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Klawiatura i mysz z powrotem na $_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Używaj klawiatury i myszy $_temp0 na moich innych komputerach';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next wysyła je na następny połączony komputer, $home je przywraca. Każdy komputer pyta za pierwszym razem.';
  }

  @override
  String get settingsScreenSwapMac =>
      '⌘ działa jak Ctrl na PC lub komputerze z Linuksem';

  @override
  String get settingsScreenSwapPc => 'Ctrl działa jak ⌘ na Macu';

  @override
  String get settingsScreenSwapBody =>
      'Kopiowanie i wklejanie działają tak samo na obu. Zamieniłeś już Ctrl i ⌘ w ustawieniach macOS? Wyłącz to.';

  @override
  String settingsScreenNext(String names, String next) {
    return 'Włączone. $next przechodzi na $names.';
  }

  @override
  String get settingsScreenNoTarget =>
      'Włączone. Nie ma jeszcze komputera do przełączenia: otwórz Ferret na drugim komputerze.';

  @override
  String get settingsScreenAccess =>
      'Wymaga Monitorowania danych wejściowych i Dostępności';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Aby Ferret mógł przejmować klawisze i wskaźnik $_temp0, gdy są na innym komputerze. Jeśli to się utrzymuje po zezwoleniu na oba, zamknij Ferret i otwórz go ponownie.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return 'Inna aplikacja używa $next lub $home, więc nie docierają do Ferret.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next na następny komputer, $home z powrotem tutaj';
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
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return '$next na $_temp0 wysyła klawiaturę i mysz na następny połączony komputer, w kolejności nazw. Naciskaj ponownie, aż dojdziesz do $device. $home je przywraca. $device pyta za pierwszym razem.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Otwórz Ustawienia → Sterowanie i włącz Używaj klawiatury i myszy $_temp0 na moich innych komputerach.';
  }

  @override
  String activityScreenAway(String device) {
    return 'Klawiatura i mysz na $device';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home je przywraca';
  }

  @override
  String activityScreenAsking(String device) {
    return 'Czekanie, aż $device zezwoli na Twoją klawiaturę i mysz';
  }

  @override
  String get screenBringBack => 'Przywróć';

  @override
  String get screenNoComputer => 'Brak komputera do przełączenia';

  @override
  String get screenNoComputerBody =>
      'Najpierw połącz z Ferret komputer z systemem macOS, Windows lub Linux.';

  @override
  String get screenNeedsAccess => 'Ferret potrzebuje dwóch uprawnień';

  @override
  String get screenNeedsAccessBody =>
      'Zezwól na Monitorowanie danych wejściowych i Dostępność w Ustawienia systemowe → Prywatność i ochrona, a potem naciśnij ⌃⌥→ ponownie. Przełącznik jest wyszarzony? Na Macu służbowym decyduje dział IT.';

  @override
  String get settingsScreenAccessLinux => 'Musi móc czytać klawiaturę i mysz';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret czyta je z /dev/input, co wymaga grupy input. Uruchom sudo usermod -aG input \$USER w terminalu, a potem wyloguj się i zaloguj ponownie.';

  @override
  String get screenNeedsAccessLinux =>
      'Ferret nie może czytać klawiatury i myszy';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'Uruchom sudo usermod -aG input \$USER w terminalu, wyloguj się i zaloguj ponownie, a potem naciśnij $next jeszcze raz.';
  }

  @override
  String get screenSecureInput => 'Otwarte jest pole hasła';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Dokończ lub zamknij je, a potem naciśnij ⌃⌥→ ponownie. Gdy jest otwarte, macOS ukrywa Twoje pisanie przed Ferret, więc klawisze zostają na $_temp0.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app przejmuje Twoje klawisze';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return 'Zamknij $app albo jego pole hasła, a potem naciśnij ⌃⌥→ ponownie. Aplikacja włączyła bezpieczne wprowadzanie macOS, które ukrywa Twoje pisanie przed Ferret.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Nie udało się przejąć klawiatury i myszy $_temp0';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ten Mac',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Klawiatura i mysz wróciły na $_temp0.';
  }

  @override
  String screenDenied(String device) {
    return 'Brak zgody $device na Twoją klawiaturę i mysz';
  }

  @override
  String screenLost(String device) {
    return 'Utracono $device';
  }

  @override
  String screenStopped(String device) {
    return 'Zatrzymano na $device';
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
  String controlWithTouchpad(String device) {
    return 'Steruj $device gładzikiem i klawiaturą';
  }
}
