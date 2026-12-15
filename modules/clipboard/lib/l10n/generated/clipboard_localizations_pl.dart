// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class ClipboardLocalizationsPl extends ClipboardLocalizations {
  ClipboardLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Schowek';

  @override
  String sentTo(String devices) {
    return 'Wysłano do: $devices';
  }

  @override
  String get sentNowhere => 'Skopiowano tutaj, brak połączonego urządzenia';

  @override
  String get sentWaiting => 'Czekanie na połączenie urządzenia';

  @override
  String sentWhenBack(String devices) {
    return 'Wysłano do: $devices, gdy wróciło';
  }

  @override
  String get skippedSensitive =>
      'Nie zsynchronizowano: oznaczone jako prywatne';

  @override
  String get skippedImagesOff => 'Nie zsynchronizowano: obrazy są wyłączone';

  @override
  String get skippedTooLarge => 'Nie zsynchronizowano: za duże';

  @override
  String writeFailed(String device) {
    return 'Z urządzenia $device, jeszcze nie w tym schowku. Stuknij Kopiuj.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Skopiowano na urządzeniu $device';
  }

  @override
  String get activityNotSent => 'Schowek nie został wysłany';

  @override
  String activityQuote(String text) {
    return '„$text”';
  }

  @override
  String get imageLabel => 'Obraz';

  @override
  String get privateCleared => 'Element prywatny, usunięty z pamięci';

  @override
  String get privateHidden => 'Element prywatny';

  @override
  String get copy => 'Kopiuj';

  @override
  String get copied => 'Skopiowano';

  @override
  String get sendClipboard => 'Wyślij schowek';

  @override
  String get offerBackgroundSend =>
      'Wysyłaj to, co skopiujesz, samodzielnie, także w tle.';

  @override
  String get offerTurnOn => 'Włącz';

  @override
  String get offerTile =>
      'Wysyłaj schowek jednym stuknięciem z kafelka Ferret w Szybkich ustawieniach.';

  @override
  String get offerAddTile => 'Dodaj kafelek';

  @override
  String get resultSent => 'Wysłano.';

  @override
  String get resultNothingToSend =>
      'Schowek jest pusty albo zawiera coś innego niż tekst lub obraz.';

  @override
  String get resultDuplicate => 'Już wysłano.';

  @override
  String get resultSensitive =>
      'Nie wysłano: aplikacja, z której skopiowano, oznaczyła to jako prywatne. Włącz Uwzględniaj hasła w Ustawienia → Schowek, aby je wysyłać.';

  @override
  String get resultImagesOff =>
      'Nie wysłano: obrazy są wyłączone. Włącz Obrazy w Ustawienia → Schowek, aby je wysyłać.';

  @override
  String get resultTooLarge => 'Nie wysłano: przekracza limit rozmiaru.';

  @override
  String get resultNoDevices =>
      'Żadne urządzenie nie jest połączone. Otwórz Ferret na drugim urządzeniu, w tej samej sieci Wi-Fi.';

  @override
  String get resultFailed =>
      'Nie udało się połączyć z Twoimi urządzeniami. Sprawdź, czy są w tej samej sieci Wi-Fi, i spróbuj ponownie.';

  @override
  String get summarySyncs => 'Synchronizuje się samo';

  @override
  String get summarySends => 'Wysyła samo';

  @override
  String get summaryByHand => 'Wysyłaj ręcznie';

  @override
  String get healthSyncs => 'Synchronizuje się samo';

  @override
  String get healthByHand => 'Wysyłaj ręcznie';

  @override
  String healthOnlyHereSends(String name) {
    return 'To urządzenie wysyła automatycznie. $name wysyła ręcznie.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name wysyła automatycznie. Stąd wysyłaj ręcznie.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Wymaga aktualizacji Ferret na urządzeniu $name';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Wysyłanie w tle zatrzymano: Shizuku lub root nie jest już włączony. Skonfiguruj to ponownie w Ustawienia → Sterowanie → Dodatki.';

  @override
  String get settingsAutoSend => 'Wysyłaj automatycznie';

  @override
  String get settingsAutoSendBody =>
      'Wysyłaj to, co tu skopiujesz, na połączone urządzenia.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Ten tablet',
        'other': 'Ten telefon',
      },
    );
    return '$_temp0 pozwala na to tylko dla kopii zrobionych w Ferret. Resztę wyślij przyciskiem Wyślij schowek.';
  }

  @override
  String get settingsBackgroundSend => 'Wysyłaj automatycznie w tle';

  @override
  String get settingsBackgroundSendBody =>
      'Wysyłaj tekst skopiowany w dowolnej aplikacji, także gdy Ferret jest zamknięty. Korzysta z Twojego dodatku (Shizuku lub root). Obrazy nadal wymagają przycisku Wyślij schowek.';

  @override
  String get settingsWhyManual => 'Po co Wyślij schowek?';

  @override
  String get settingsWhyManualAndroid =>
      'Android nie pozwala aplikacjom czytać schowka w tle. Skopiuj, a potem stuknij Wyślij schowek w Ferret, w jego powiadomieniu lub na kafelku w Szybkich ustawieniach.';

  @override
  String get settingsWhyManualIos =>
      'iPhone pozwala aplikacjom czytać schowek tylko na Twoją prośbę. Skopiuj, a potem stuknij Wyślij schowek.';

  @override
  String get settingsBackgroundSendLocked =>
      'Wymaga Shizuku lub roota. Skonfiguruj jedno z nich w Ustawienia → Sterowanie → Dodatki.';

  @override
  String get settingsAutoReceive => 'Odbieraj automatycznie';

  @override
  String get settingsAutoReceiveBody =>
      'Wkładaj to, co wysyłają Twoje urządzenia, od razu do tego schowka. Gdy wyłączone, stuknij Kopiuj przy odebranym elemencie.';

  @override
  String get settingsImages => 'Obrazy';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Synchronizuj skopiowane obrazy do $megabytes MB.';
  }

  @override
  String get settingsSensitive => 'Uwzględniaj hasła';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      many: '$minutes min',
      few: '$minutes min',
      one: '$minutes min',
    );
    return 'Domyślnie wyłączone: skopiowane hasła są pomijane. Gdy włączone, synchronizują się i są usuwane po $_temp0.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu w historii, tylko w pamięci.',
      many: '$count elementów w historii, tylko w pamięci.',
      few: '$count elementy w historii, tylko w pamięci.',
      one: '$count element w historii, tylko w pamięci.',
      zero: 'Historia jest pusta. Zostaje w pamięci, nigdy na dysku.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Wyczyść historię';

  @override
  String get settingsWhyManualWayland =>
      'W Waylandzie o nowej kopii dowiaduje się tylko okno na wierzchu. GNOME nie ma na to sposobu, więc Ferret wysyła to, co skopiowano, gdy jego okno znów będzie na wierzchu, albo gdy wybierzesz Wyślij schowek na urządzeniu lub w zasobniku. W KDE Plasma i Sway zainstaluj wl-clipboard (wersję 2.3 lub nowszą w Plasma 6.5 i nowszych), a Ferret będzie obserwować samodzielnie.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Na tym pulpicie kopie są wysyłane, gdy okno Ferret jest na wierzchu. Resztę wyślij przyciskiem Wyślij schowek.';

  @override
  String get recentClips => 'Ostatnio skopiowane';

  @override
  String get recentClipsMenu => 'Ostatnio skopiowane…';

  @override
  String get recentClipsEmpty =>
      'Nic jeszcze nie skopiowano. To, co skopiujesz tutaj lub na swoich urządzeniach, pojawi się tutaj.';

  @override
  String get recentClipsNote =>
      'Ostatnie 20, trzymane w pamięci do zamknięcia Ferret. Elementy prywatne nigdy się tu nie pokazują.';

  @override
  String recentClipsKeys(String keys) {
    return 'Otwórz to z dowolnej aplikacji skrótem $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'Z urządzenia $device';
  }

  @override
  String get recentCopiedHere => 'Skopiowano tutaj';

  @override
  String get recentHidden =>
      'Podglądy z tego urządzenia są tu ukryte. Kopiowanie nadal działa.';

  @override
  String get recentClipsDrag =>
      'Przeciągnij element do dowolnej aplikacji, aby go tam upuścić.';
}
