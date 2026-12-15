// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class ActionsLocalizationsPl extends ActionsLocalizations {
  ActionsLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Akcje komputera';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String get cancel => 'Anuluj';

  @override
  String get allowOnce => 'Zezwól raz';

  @override
  String get allowAlways => 'Zawsze zezwalaj';

  @override
  String get dontAllow => 'Nie zezwalaj';

  @override
  String get actionLock => 'Zablokuj';

  @override
  String get actionSleep => 'Uśpij';

  @override
  String get actionRestart => 'Uruchom ponownie';

  @override
  String get actionShutDown => 'Wyłącz';

  @override
  String get actionMute => 'Wycisz lub włącz dźwięk';

  @override
  String get actionVolumeUp => 'Głośniej';

  @override
  String get actionVolumeDown => 'Ciszej';

  @override
  String get actionVolume => 'Głośność';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Czy $device może uśpić $_temp0?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Czy $device może uruchomić ponownie $_temp0?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Czy $device może wyłączyć $_temp0?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Czy $device może zmieniać głośność $_temp0?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Czy $device może uruchomić „$name” na $_temp0?';
  }

  @override
  String consentBody(String device) {
    return 'Wybierz „Zawsze zezwalaj”, a $device nie będzie już o to pytać. Możesz to cofnąć na stronie tego urządzenia.';
  }

  @override
  String get consentCountsDown =>
      'Masz 10 sekund na anulowanie, zanim to się stanie.';

  @override
  String get consentCommandLabel => 'Uruchomi się dokładnie to:';

  @override
  String consentCommandNotice(String command) {
    return 'Uruchamia: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekundę',
    );
    return 'Ponowne uruchomienie $_temp0 za $_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekundę',
    );
    return 'Wyłączenie $_temp0 za $_temp1';
  }

  @override
  String countdownBody(String device) {
    return 'Prosi o to $device. Zapisz swoją pracę albo anuluj.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return '$device uruchamia ponownie $_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return '$device wyłącza $_temp0';
  }

  @override
  String get countdownNoticeBody =>
      'Stanie się to za 10 sekund. Anuluj, aby to zatrzymać.';

  @override
  String recordTitle(String action, String device) {
    return '$action, na prośbę: $device';
  }

  @override
  String get recordDone => 'Gotowe';

  @override
  String get recordDenied => 'Odmówiono.';

  @override
  String get recordNotAnswered => 'Nikt tu nie odpowiedział.';

  @override
  String get recordCancelled => 'Anulowano tutaj.';

  @override
  String get recordFailed => 'Nie udało się.';

  @override
  String recordExitCode(int code) {
    return 'Zakończono z kodem $code.';
  }

  @override
  String recordTimedOut(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekundę',
    );
    return 'Zatrzymano: działało dłużej niż $_temp0.';
  }

  @override
  String get recordNotStarted =>
      'Nie udało się uruchomić. Sprawdź polecenie w Ustawieniach.';

  @override
  String get groupTitle => 'Zasilanie i dźwięk';

  @override
  String groupHint(String device) {
    return 'Za pierwszym razem $device zapyta na własnym ekranie.';
  }

  @override
  String get groupYourActions => 'Twoje akcje';

  @override
  String get restartEllipsis => 'Uruchom ponownie…';

  @override
  String get shutDownEllipsis => 'Wyłącz…';

  @override
  String confirmRestartTitle(String device) {
    return 'Uruchomić ponownie: $device?';
  }

  @override
  String confirmRestartBody(String device) {
    return 'Najpierw odliczy 10 sekund, a każdy przy urządzeniu $device może to anulować. Ferret połączy się ponownie, gdy urządzenie wróci.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return 'Wyłączyć: $device?';
  }

  @override
  String confirmShutDownBody(String device) {
    return 'Najpierw odliczy 10 sekund, a każdy przy urządzeniu $device może to anulować. Po wyłączeniu Ferret nie będzie miał z nim kontaktu, dopóki ktoś go nie włączy.';
  }

  @override
  String outAsking(String device, String action) {
    return 'Pytanie do urządzenia $device: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return 'Jeśli zapyta, odpowiedz na urządzeniu $device.';
  }

  @override
  String outCountingDown(String device) {
    return '$device najpierw odlicza 10 sekund.';
  }

  @override
  String outSleep(String device) {
    return '$device idzie spać';
  }

  @override
  String outRestart(String device) {
    return '$device uruchamia się ponownie';
  }

  @override
  String outShutDown(String device) {
    return '$device się wyłącza';
  }

  @override
  String outCustom(String device, String name) {
    return 'Urządzenie $device uruchomiło „$name”';
  }

  @override
  String outDenied(String device) {
    return 'Urządzenie $device odmówiło';
  }

  @override
  String outNotAnswered(String device) {
    return 'Nikt nie odpowiedział na urządzeniu $device';
  }

  @override
  String get outNotAnsweredDetail =>
      'Pytanie zostaje na jego ekranie przez minutę. Spróbuj ponownie, gdy ktoś będzie przy nim.';

  @override
  String outBusy(String device) {
    return 'Urządzenie $device jest zajęte inną prośbą';
  }

  @override
  String outTurnedOff(String device) {
    return 'Akcje są wyłączone na urządzeniu $device';
  }

  @override
  String get outTurnedOffDetail => 'Włącz je tam: Ustawienia → Sterowanie.';

  @override
  String outUnknown(String device) {
    return '$device nie ma już tej akcji';
  }

  @override
  String outFailed(String device) {
    return 'Nie udało się na urządzeniu $device';
  }

  @override
  String outFailedCode(String name, int code) {
    return '„$name” zakończyło się tam kodem $code.';
  }

  @override
  String outCancelled(String device) {
    return 'Anulowano na urządzeniu $device';
  }

  @override
  String outTimedOut(String name, String device) {
    return '„$name” działało zbyt długo na urządzeniu $device';
  }

  @override
  String get outTimedOutDetail => 'Zostało tam zatrzymane.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Pozwól swoim urządzeniom uruchamiać akcje na $_temp0';
  }

  @override
  String get settingsEnabledBody =>
      'Uśpienie, ponowne uruchomienie, wyłączenie, głośność i Twoje własne akcje. Każde urządzenie zapyta tutaj za pierwszym razem.';

  @override
  String get settingsPerDevice =>
      'To, co urządzenie może robić bez pytania, ustawisz na jego stronie.';

  @override
  String get yourActionsTitle => 'Twoje akcje';

  @override
  String get yourActionsEmpty =>
      'Twoje polecenie, skrypt lub skrót pod wybraną nazwą. Urządzenia widzą tylko nazwę.';

  @override
  String get addAction => 'Dodaj akcję';

  @override
  String get editAction => 'Edytuj';

  @override
  String get editNewTitle => 'Nowa akcja';

  @override
  String get editTitle => 'Edytuj akcję';

  @override
  String get editName => 'Nazwa';

  @override
  String get editNameHint => 'Dobranoc';

  @override
  String get editCommand => 'Polecenie, skrypt lub skrót';

  @override
  String editCommandHelp(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekundach',
      few: '$seconds sekundach',
      one: '$seconds sekundzie',
    );
    return 'Działa jako Ty, bez powłoki: bez potoków i bez &&. Umieść je w skrypcie i podaj jego ścieżkę. Zatrzyma się po $_temp0.';
  }

  @override
  String get editCommandChanged =>
      'Nowe polecenie ponownie pyta każde urządzenie.';

  @override
  String get save => 'Zapisz';

  @override
  String get remove => 'Usuń';

  @override
  String get historyTitle => 'Akcje uruchomione tutaj';

  @override
  String get historyEmpty => 'Nic jeszcze nie uruchomiono.';

  @override
  String get clearHistory => 'Wyczyść historię';

  @override
  String get summaryOff => 'Wyłączone';

  @override
  String get summaryOn => 'Najpierw pyta';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Twojej własnej',
      many: '$count Twoich własnych',
      few: '$count Twoje własne',
      one: '$count Twoja własna',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Blokuj $_temp0 jednym stuknięciem';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Usypiaj $_temp0 bez pytania';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Uruchamiaj ponownie $_temp0 bez pytania';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Wyłączaj $_temp0 bez pytania';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Zmieniaj głośność $_temp0 bez pytania';
  }

  @override
  String permissionCustom(String name) {
    return 'Uruchamiaj „$name” bez pytania';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akcji',
      many: '$count akcji',
      few: '$count akcje',
      one: '$count akcja',
    );
    return '$_temp0. $device pyta za pierwszym razem.';
  }

  @override
  String healthRemoteOff(String device) {
    return 'Akcje są wyłączone na urządzeniu $device';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return 'Na urządzeniu $device otwórz Ustawienia → Sterowanie i włącz Akcje komputera.';
  }

  @override
  String get healthHostAsks => 'Zapyta Cię tutaj za pierwszym razem';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Akcje są wyłączone na $_temp0';
  }

  @override
  String get healthHostOffHelp =>
      'Włącz Akcje komputera w Ustawienia → Sterowanie.';

  @override
  String get leaveTitle => 'Blokuj, gdy telefon się oddali';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Blokuj $_temp0, gdy $device się oddali';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minutę',
    );
    return 'Gdy $device wypadnie z Wi-Fi i nie wróci przez $_temp0.';
  }

  @override
  String get leaveAfter => 'Zablokuj po';

  @override
  String leaveMinutes(int minutes) {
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
  String get leaveNote =>
      'Czeka, aż przez minutę nikt nie dotknie klawiatury ani myszy, a potem daje Ci 10 sekund na anulowanie. Nigdy nie odblokowuje. Wstrzymanie Ferret na telefonie to nie oddalenie się.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Sparuj telefon z Androidem, aby blokować $_temp0, gdy się oddali. iPhone tego nie umie: iOS zatrzymuje Ferret w tle, więc wyglądałby, jakby cały czas był poza zasięgiem.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekundę',
    );
    return 'Blokowanie $_temp0 za $_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return 'Urządzenie $device się oddaliło. Anuluj, jeśli nadal tu jesteś.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Blokowanie $_temp0: oddalono $device';
  }

  @override
  String get leaveNoticeBody => 'Anuluj, aby nie blokować.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'ten komputer',
        'other': 'ten komputer',
      },
    );
    return 'Zablokowano $_temp0: oddalono $device';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minutę',
    );
    return 'Nie było go przez $_temp0, a przy klawiaturze nikogo nie było';
  }

  @override
  String leaveCancelled(String device) {
    return 'Nie zablokowano po oddaleniu się urządzenia $device';
  }

  @override
  String get leaveCancelledDetail => 'Anulowano blokowanie';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Nie udało się zablokować $_temp0 po oddaleniu się urządzenia $device';
  }

  @override
  String get leaveFailedDetail => 'System odmówił. Zablokuj ręcznie.';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minutach',
      few: '$minutes minutach',
      one: '$minutes minucie',
    );
    return 'Po $_temp0 nieobecności, gdy nikogo nie ma przy klawiaturze';
  }
}
