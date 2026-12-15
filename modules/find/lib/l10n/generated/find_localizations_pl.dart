// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class FindLocalizationsPl extends FindLocalizations {
  FindLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Znajdź';

  @override
  String get ring => 'Zadzwoń';

  @override
  String get foundIt => 'Znaleziono';

  @override
  String get stop => 'Zatrzymaj';

  @override
  String get ringAgain => 'Zadzwoń ponownie';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String get done => 'Gotowe';

  @override
  String get ringingTitle => 'Ferret dzwoni';

  @override
  String ringingBody(String name) {
    return '$name szuka tego urządzenia.';
  }

  @override
  String get ringingMuted =>
      'To urządzenie jest wyciszone, więc tylko wibruje.';

  @override
  String get ringingHere => 'To urządzenie dzwoni';

  @override
  String findDevice(String name) {
    return 'Znajdź: $name';
  }

  @override
  String outgoingRequesting(String name) {
    return 'Prośba do urządzenia $name, aby zadzwoniło…';
  }

  @override
  String outgoingRinging(String name) {
    return 'Dzwonienie na urządzeniu $name…';
  }

  @override
  String get outgoingRingingDetail =>
      'Dzwoni do 2 minut albo dopóki ktoś nie stuknie Znaleziono.';

  @override
  String outgoingRingingMuted(String name) {
    return 'Urządzenie $name jest wyciszone, więc tylko wibruje. Na urządzeniu $name: otwórz Ferret → Ustawienia → Sterowanie i włącz Dzwonienie przy wyciszeniu.';
  }

  @override
  String outgoingFound(String name) {
    return 'Znaleziono urządzenie $name.';
  }

  @override
  String outgoingTimedOut(String name) {
    return 'Urządzenie $name przestało dzwonić samo.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return 'Zatrzymano dzwonienie na urządzeniu $name.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name zatrzymano z innego urządzenia.';
  }

  @override
  String outgoingNoSound(String name) {
    return 'Urządzenie $name nie mogło odtworzyć dźwięku.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return 'Na urządzeniu $name: sprawdź, czy dźwięk działa. Potem zadzwoń ponownie.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name nie odpowiada.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return 'Upewnij się, że $name jest włączone i w tej samej sieci Wi-Fi, a potem zadzwoń ponownie.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name nie umie jeszcze dzwonić.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return 'Zaktualizuj Ferret na urządzeniu $name, a potem zadzwoń ponownie.';
  }

  @override
  String outgoingLostConnection(String name) {
    return 'Utracono połączenie z urządzeniem $name.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name dzwoni dalej do 2 minut albo dopóki ktoś tam nie stuknie Znaleziono.';
  }

  @override
  String get settingsRingOnSilent => 'Dzwonienie przy wyciszeniu';

  @override
  String get settingsRingOnSilentAndroid =>
      'Dzwoni z pełną głośnością, nawet przy wyciszeniu lub w trybie Nie przeszkadzać. Potem głośność wraca do poprzedniej.';

  @override
  String get settingsRingOnSilentMac =>
      'Podgłaśnia i włącza dźwięk na czas dzwonienia, a potem przywraca poprzednie ustawienia.';

  @override
  String get settingsFlashTorch => 'Miganie latarką';

  @override
  String get settingsFlashTorchBody =>
      'Miga latarką podczas dzwonienia, żebyś znalazł urządzenie w ciemności.';

  @override
  String get settingsDndOn => 'Dzwoni mimo trybu Nie przeszkadzać.';

  @override
  String get settingsDndOff =>
      'Dostęp do trybu Nie przeszkadzać jest wyłączony';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'ten tablet',
        'other': 'ten telefon',
      },
    );
    return 'Bez niego $_temp0 dzwoni przy wyciszeniu, ale milczy w trybie Nie przeszkadzać. Stuknij Zezwól w Ustawieniach, znajdź Ferret na liście i włącz go.';
  }

  @override
  String get settingsDndStillOff =>
      'Nadal wyłączone. Znajdź Ferret na liście, włącz go i wróć.';

  @override
  String get settingsAllow => 'Zezwól w Ustawieniach';

  @override
  String get settingsOpenFailed =>
      'Nie udało się otworzyć Ustawień. Otwórz Ustawienia, potem Powiadomienia, potem dostęp do trybu Nie przeszkadzać i włącz Ferret.';

  @override
  String get settingsFullScreenOff =>
      'Ekran dzwonienia nie może się pokazać nad ekranem blokady';

  @override
  String get settingsFullScreenHowTo =>
      'Nadal go słyszysz i dostajesz powiadomienie. Zezwól na powiadomienia na pełnym ekranie, aby od razu widzieć Znaleziono.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Ten iPad',
        'other': 'Ten iPhone',
      },
    );
    return '$_temp0 dzwoni, nawet po wyciszeniu, tylko gdy Ferret jest otwarty. iOS zatrzymuje aplikacje wkrótce po opuszczeniu ekranu.';
  }

  @override
  String get settingsLimitDesktop =>
      'Dzwoni przy bieżącej głośności. Zostaw włączony dźwięk, aby go usłyszeć.';

  @override
  String get settingsLimitNoPlayer =>
      'Nie znaleziono odtwarzacza dźwięku, więc ten komputer nie może dzwonić. Zainstaluj pw-play, paplay lub aplay.';

  @override
  String get settingsTestRing => 'Przetestuj dzwonienie';

  @override
  String get settingsTestRingBody => 'Dzwoni tym urządzeniem przez 5 sekund.';

  @override
  String get summaryOnSilent => 'Dzwoni przy wyciszeniu';

  @override
  String get summaryQuietOnSilent => 'Cicho przy wyciszeniu';

  @override
  String get summaryQuietInDnd => 'Cicho w trybie Nie przeszkadzać';

  @override
  String get summaryCurrentVolume => 'Dzwoni przy bieżącej głośności';

  @override
  String get summaryWhileOpen => 'Dzwoni, gdy Ferret jest otwarty';

  @override
  String get summaryCantRing => 'Jeszcze nie umie dzwonić';

  @override
  String healthChecking(String name) {
    return 'Sprawdzanie urządzenia $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return 'Na urządzeniu $name: otwórz Ferret → Ustawienia → Sterowanie i stuknij Zezwól w Ustawieniach w sekcji Dzwonienie przy wyciszeniu.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return 'Na urządzeniu $name: zaktualizuj Ferret.';
  }

  @override
  String healthLoud(String name) {
    return 'Dzwoni, nawet przy wyciszeniu';
  }

  @override
  String healthFollowsSilent(String name) {
    return 'Dzwoni, cicho przy wyciszeniu';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return 'Dzwoni tylko wtedy, gdy Ferret jest otwarty na urządzeniu $name';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'Tryb Nie przeszkadzać wyciszył urządzenie $name';
  }

  @override
  String healthNotAnswering(String name) {
    return 'Urządzenie $name nie odpowiedziało na ostatnie dzwonienie';
  }

  @override
  String healthNoSound(String name) {
    return 'Urządzenie $name nie mogło ostatnio odtworzyć dźwięku';
  }

  @override
  String healthUnsupported(String name) {
    return 'Wymaga aktualizacji Ferret na urządzeniu $name';
  }

  @override
  String ringToFind(String name) {
    return 'Zadzwoń na urządzenie $name, aby je znaleźć';
  }
}
