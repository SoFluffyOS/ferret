// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class HandoffLocalizationsPl extends HandoffLocalizations {
  HandoffLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Kontynuuj';

  @override
  String get cardTitle => 'Kontynuuj';

  @override
  String continueFrom(String title, String device) {
    return 'Kontynuuj „$title” z urządzenia $device';
  }

  @override
  String get open => 'Otwórz';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String get cancel => 'Anuluj';

  @override
  String get openFailed =>
      'To urządzenie nie może tego otworzyć. Może brakować tu aplikacji.';

  @override
  String get openDeferred => 'Otwórz Ferret, aby to kontynuować.';

  @override
  String get actionSendLink => 'Wyślij link…';

  @override
  String get actionSendCurrentPage => 'Wyślij bieżącą stronę';

  @override
  String sendLinkTitle(String device) {
    return 'Wyślij na urządzenie $device';
  }

  @override
  String get sendLinkLabel => 'Link lub tekst';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => 'Wyślij';

  @override
  String get sendEmpty => 'Nie ma czego wysłać. Wklej link lub tekst.';

  @override
  String sendOpened(String device) {
    return 'Otwarto na urządzeniu $device';
  }

  @override
  String sendSuggested(String device) {
    return 'Na urządzeniu $device: stuknij powiadomienie, aby to otworzyć.';
  }

  @override
  String sendFailed(String device) {
    return 'Urządzenie $device nie mogło tego otworzyć. Może brakować tam aplikacji.';
  }

  @override
  String sendUnreachable(String device) {
    return 'Nie udało się połączyć z urządzeniem $device. Sprawdź, czy jest włączone i w tej samej sieci Wi-Fi.';
  }

  @override
  String get currentPageNone =>
      'Nie znaleziono strony w przeglądarce. Otwórz stronę w Safari lub przeglądarce opartej na Chromium i spróbuj ponownie.';

  @override
  String get currentPageDenied =>
      'macOS zablokował Ferret odczyt przeglądarki. Zezwól na to w Ustawieniach systemowych, w Prywatność i ochrona → Automatyzacja.';

  @override
  String get currentPageFailed =>
      'Nie udało się odczytać strony z przeglądarki. Spróbuj ponownie albo wyślij link przez „Wyślij link…”.';

  @override
  String get settingsPassive => 'Podpowiadaj, co robię';

  @override
  String get settingsPassiveBody =>
      'Twoje pozostałe urządzenia po cichu proponują kontynuowanie strony, na której jesteś. Podpowiedzi znikają po 5 minutach.';

  @override
  String get settingsOpenAutomatically => 'Otwieraj wysłane linki od razu';

  @override
  String get settingsOpenAutomaticallyBody =>
      'Gdy wyłączone, to, co tu wysłano, czeka w powiadomieniu, aż to otworzysz.';

  @override
  String get settingsBrowserTab => 'Odczytuj bieżącą stronę w przeglądarce';

  @override
  String get settingsBrowserTabBody =>
      'Dodaje „Wyślij bieżącą stronę” i podpowiada stronę, którą opuszczasz. macOS pyta raz dla każdej przeglądarki.';

  @override
  String get settingsAssistantTitle => 'Kontynuuj z dowolnej aplikacji';

  @override
  String get settingsAssistantBody =>
      'Ustaw Ferret jako asystenta cyfrowego, a potem przytrzymaj przycisk ekranu głównego (albo przesuń w górę z dolnego rogu) na dowolnym ekranie, aby wysłać go na inne urządzenie. Włącz „Użyj tekstu z ekranu” na tej samej stronie ustawień.';

  @override
  String get settingsAssistantOn => 'Ferret jest Twoim asystentem';

  @override
  String get settingsAssistantOff => 'Ferret nie jest jeszcze Twoim asystentem';

  @override
  String get settingsAssistantOpen => 'Ustawienia asystenta';

  @override
  String get settingsShareHint =>
      'Możesz też udostępnić dowolny link do „Wyślij przez Ferret” i wybrać „Otwórz na…”.';

  @override
  String get summaryPassive => 'Proponuje stronę, na której jesteś';

  @override
  String get summarySendsOnly => 'Tylko to, co wyślesz';

  @override
  String get summaryBrowserOff => 'Wyłączone';

  @override
  String get summaryNoBrowser => 'Brak przeglądarki';

  @override
  String healthUnsupported(String name) {
    return 'Wymaga aktualizacji Ferret na urządzeniu $name';
  }

  @override
  String healthOpensRightAway(String name) {
    return 'Linki z urządzenia $name otwierają się od razu';
  }

  @override
  String healthWaits(String name) {
    return 'Linki z urządzenia $name czekają w powiadomieniu';
  }

  @override
  String healthLastSendFailed(String name) {
    return 'Urządzenie $name nie dostało ostatniego wysłanego linku';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return 'Na urządzeniu $name: otwórz Ferret, a potem wyślij link ponownie.';
  }

  @override
  String noticeTitle(String title) {
    return 'Kontynuuj „$title”';
  }

  @override
  String noticeFrom(String device) {
    return 'Z urządzenia $device';
  }

  @override
  String noticeTextCopied(String device) {
    return 'Skopiowano tekst z urządzenia $device';
  }

  @override
  String noticeSent(String device) {
    return 'Wysłano do: $device';
  }

  @override
  String noticeNotSent(String device) {
    return 'Nie udało się wysłać do: $device';
  }

  @override
  String get noticeNotSentBody =>
      'Sprawdź, czy jest włączone i w tej samej sieci Wi-Fi, a potem udostępnij ponownie.';

  @override
  String get noticeNothingToSend =>
      'W tym, co udostępniono, nie było nic do kontynuowania.';

  @override
  String get pickDeviceTitle => 'Kontynuuj na';

  @override
  String get pickDeviceEmpty =>
      'Żadne urządzenie nie jest teraz połączone. Otwórz Ferret na drugim urządzeniu, w tej samej sieci Wi-Fi.';

  @override
  String get back => 'Wstecz';

  @override
  String browserPairTitle(String browser) {
    return 'Zezwolić przeglądarce $browser na korzystanie z Ferret?';
  }

  @override
  String browserPairBody(String code) {
    return 'Sprawdź, czy przeglądarka pokazuje $code. Będzie wtedy mogła wysyłać karty na Twoje urządzenia i otwierać strony, które stamtąd wyślesz.';
  }

  @override
  String get browserPairAllow => 'Zezwól';

  @override
  String get browserPairDeny => 'Nie zezwalaj';

  @override
  String noticeBrowserPairBody(String code) {
    return 'Kod $code. Otwórz Ferret, aby zezwolić.';
  }

  @override
  String get settingsBrowserBridge => 'Rozszerzenie przeglądarki';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Pozwala rozszerzeniu Ferret w Chrome, Edge, Brave lub Firefox wysyłać karty i otwierać strony z Twoich urządzeń. Nasłuchuje tylko na $_temp0.';
  }

  @override
  String get browserBridgeListening =>
      'Aby dodać kolejną przeglądarkę, sparuj ją na stronie ustawień rozszerzenia.';

  @override
  String get browserBridgeFailed =>
      'Ferret nie mógł uruchomić połączenia z przeglądarką. Może działać inna kopia Ferret: zamknij ją i spróbuj ponownie.';

  @override
  String get browserBridgeRetry => 'Spróbuj ponownie';

  @override
  String get browserClientsEmpty =>
      'Brak przeglądarki. Zainstaluj rozszerzenie, otwórz jego ustawienia i wybierz „Sparuj z Ferret”.';

  @override
  String get browserClientConnected => 'Połączono';

  @override
  String get browserClientOffline => 'Brak połączenia';

  @override
  String get browserClientRemove => 'Usuń';

  @override
  String continueUntitledFrom(String device) {
    return 'Kontynuuj z urządzenia $device';
  }

  @override
  String get settingsHistory => 'Historia';

  @override
  String get settingsHistoryBody =>
      'To, co kontynuowano między urządzeniami, przechowywane na tym urządzeniu maksymalnie 30 dni.';

  @override
  String get settingsHistoryClear => 'Wyczyść';

  @override
  String healthLastOpenFailed(String name) {
    return 'Urządzenie $name nie mogło otworzyć ostatniego wysłanego linku';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return 'Czeka w Aktywności na urządzeniu $name, z przyciskami Kopiuj i Otwórz.';
  }

  @override
  String get copy => 'Kopiuj';

  @override
  String get copied => 'Skopiowano';

  @override
  String activityReceived(String device) {
    return 'Z urządzenia $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return 'Nie udało się otworzyć tego, co wysłało urządzenie $device';
  }

  @override
  String activitySent(String device) {
    return 'Wysłano do: $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return 'Urządzenie $device nie mogło tego otworzyć';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return 'Nie udało się otworzyć „$title”';
  }
}
