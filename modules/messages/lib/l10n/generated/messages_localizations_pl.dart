// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class MessagesLocalizationsPl extends MessagesLocalizations {
  MessagesLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Wiadomości';

  @override
  String cardTitle(String phone) {
    return 'Wiadomości · $phone';
  }

  @override
  String get back => 'Wstecz';

  @override
  String get explainer => 'Czytaj SMS-y i odpowiadaj na nie z komputera.';

  @override
  String get explainerDetail =>
      'Ferret czyta SMS-y na tym telefonie i pokazuje je tylko na Twoich własnych komputerach. Nic nie opuszcza Twojej sieci. Kontakty dodają rozmowom nazwy i zdjęcia.';

  @override
  String get rcsNote =>
      'Czatów w Wiadomościach Google (RCS, z kropkami pisania) nie mogą czytać inne aplikacje. Nadal docierają na komputer jako powiadomienia i możesz na nie tam odpowiadać.';

  @override
  String get turnOn => 'Włącz';

  @override
  String get turnOff => 'Wyłącz';

  @override
  String get noTelephony =>
      'To urządzenie nie może wysyłać ani odbierać SMS-ów, więc nie ma czego udostępniać.';

  @override
  String get accessOff => 'Dostęp do SMS-ów jest wyłączony';

  @override
  String get accessStillOff =>
      'Nadal wyłączone. Zezwól na SMS-y, aby Ferret mógł je czytać.';

  @override
  String get accessHowTo =>
      'Ferret potrzebuje dostępu do SMS-ów, aby czytać i wysyłać wiadomości, oraz do Kontaktów, aby pokazywać nazwy.';

  @override
  String get allowAccess => 'Zezwól na dostęp';

  @override
  String get accessBlocked =>
      'Android nie zapyta ponownie. Otwórz ustawienia Ferret, stuknij Uprawnienia, a potem zezwól na SMS-y i Kontakty.';

  @override
  String get openAppSettings => 'Otwórz ustawienia';

  @override
  String get openSettingsFailed =>
      'Nie udało się otworzyć Ustawień. Otwórz samodzielnie Ustawienia Androida → Aplikacje → Ferret → Uprawnienia.';

  @override
  String get accessOn =>
      'Twoje komputery mogą czytać SMS-y i odpowiadać na nie';

  @override
  String get contactsOff =>
      'Kontakty są wyłączone, więc rozmowy pokazują numery zamiast nazw.';

  @override
  String get sendOff =>
      'Wysyłanie jest wyłączone, więc odpowiedzi z komputera nie zostaną wysłane.';

  @override
  String get offerDescription =>
      'Czytaj SMS-y i odpowiadaj na nie z komputera.';

  @override
  String get phoneCardNeedsAccess =>
      'Wiadomości są włączone, ale Ferret nie może jeszcze czytać SMS-ów z tego telefonu.';

  @override
  String get fix => 'Napraw';

  @override
  String get setUp => 'Skonfiguruj';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanego SMS-a',
      many: '$count nieprzeczytanych SMS-ów',
      few: '$count nieprzeczytane SMS-y',
      one: '$count nieprzeczytany SMS',
      zero: 'Brak nieprzeczytanych SMS-ów',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Otwórz';

  @override
  String get conversationsEmpty => 'Brak rozmów.';

  @override
  String statusOffline(String name) {
    return '$name jest offline. Możesz czytać zapisane SMS-y i odpowiadać, gdy wróci.';
  }

  @override
  String statusChecking(String name) {
    return 'Łączenie z urządzeniem $name…';
  }

  @override
  String statusOff(String name) {
    return 'Wiadomości są wyłączone na urządzeniu $name. Na urządzeniu $name: Ferret → Więcej możliwości → Wiadomości.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret na urządzeniu $name nie może jeszcze czytać SMS-ów. Na urządzeniu $name: otwórz Ferret i zezwól na SMS-y.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name nie odpowiada. Na urządzeniu $name: otwórz Ferret, a potem spróbuj ponownie.';
  }

  @override
  String get healthOk => 'SMS-y i odpowiedzi';

  @override
  String healthOff(String name) {
    return 'Wyłączone na urządzeniu $name';
  }

  @override
  String get healthNoAccess => 'Android wyłączył dostęp Ferret';

  @override
  String get healthChecking => 'Sprawdzanie…';

  @override
  String healthOffHelp(String name) {
    return 'Na urządzeniu $name: Ferret → Więcej możliwości → Wiadomości.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'Na urządzeniu $name: otwórz Ferret i zezwól na SMS-y.';
  }

  @override
  String get healthOffThisPhone => 'Wyłączone na tym telefonie';

  @override
  String get healthOffThisPhoneHelp =>
      'Na tym telefonie: Ustawienia → Na komputer → Wiadomości.';

  @override
  String get settingsNeedsAccess => 'Wymaga dostępu';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Wymaga dostępu na urządzeniu $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name nie odpowiada';
  }

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get syncing => 'Synchronizowanie ostatnich rozmów…';

  @override
  String get loadingOlder => 'Wczytywanie starszych SMS-ów…';

  @override
  String loadFailed(String name) {
    return 'Nie udało się wczytać SMS-ów z urządzenia $name.';
  }

  @override
  String get pickConversation => 'Wybierz rozmowę';

  @override
  String get composerHint => 'Wiadomość SMS';

  @override
  String get send => 'Wyślij';

  @override
  String composerOffline(String name) {
    return 'Odpowiesz, gdy $name wróci.';
  }

  @override
  String composerGroup(String name) {
    return 'SMS-y grupowe wymagają MMS-ów, które może wysyłać tylko aplikacja do wiadomości na urządzeniu $name. Odpowiedz na urządzeniu $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'Wysyłanie jest wyłączone na urządzeniu $name. Na urządzeniu $name: otwórz Ferret i zezwól na SMS-y, aby odpowiadać stąd.';
  }

  @override
  String get sending => 'Wysyłanie…';

  @override
  String notSentBecause(String reason) {
    return 'Nie wysłano. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return 'Brak połączenia z urządzeniem $name.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret nie ma zgody na wysyłanie SMS-ów na urządzeniu $name. Na urządzeniu $name: otwórz Ferret i zezwól na SMS-y.';
  }

  @override
  String get outcomeNoRecipient =>
      'W tej rozmowie nie ma nikogo, do kogo można wysłać.';

  @override
  String outcomeGroup(String name) {
    return 'SMS-y grupowe można wysyłać tylko z urządzenia $name.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name nie ma zasięgu.';
  }

  @override
  String outcomeTimeout(String name) {
    return 'Brak potwierdzenia z urządzenia $name na czas. Sprawdź rozmowę na urządzeniu $name, zanim wyślesz ponownie.';
  }

  @override
  String outcomeFailed(String name) {
    return 'Nie udało się wysłać z urządzenia $name. Wyślij ponownie albo wyślij z urządzenia $name.';
  }

  @override
  String get retrySend => 'Wyślij ponownie';

  @override
  String get discard => 'Odrzuć';

  @override
  String get kindFailed => 'Nie dostarczono';

  @override
  String get kindQueued => 'Czeka na wysłanie';

  @override
  String get kindOutbox => 'Wysyłanie…';

  @override
  String get photo => 'Zdjęcie';

  @override
  String get video => 'Wideo';

  @override
  String get audio => 'Dźwięk';

  @override
  String get contactCard => 'Kontakt';

  @override
  String get attachment => 'Załącznik';

  @override
  String attachmentFrom(String name) {
    return '$name: Załącznik';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Dzisiaj';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get you => 'Ty';

  @override
  String imageFailed(String name) {
    return 'Nie udało się wczytać obrazu z urządzenia $name.';
  }

  @override
  String get rcsComputerNote =>
      'Czatów RCS tu nie widać. Docierają z powiadomieniami telefonu, gdzie możesz na nie odpowiadać.';

  @override
  String get replyAction => 'Odpowiedz';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Nowy SMS na urządzeniu $device';
  }

  @override
  String get markReadAction => 'Oznacz jako przeczytane';

  @override
  String get replyFailedTitle => 'Nie wysłano odpowiedzi';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowego',
      many: '$count nowych',
      few: '$count nowe',
      one: '$count nowe',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Pokazuj nowe SMS-y jako powiadomienia';

  @override
  String get notifyDetail =>
      'Z przyciskiem Odpowiedz, chyba że rozmowa jest już tu otwarta.';

  @override
  String get forgetHistory => 'Zapomnij zapisane SMS-y';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Ferret trzyma ostatnie SMS-y na $_temp0, żeby były widoczne, gdy telefon jest offline.';
  }

  @override
  String get forgetConfirmTitle => 'Zapomnieć zapisane SMS-y?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'To usuwa SMS-y zapisane na $_temp0. Telefon zachowuje je wszystkie.';
  }

  @override
  String get forgetConfirm => 'Zapomnij';

  @override
  String get cancel => 'Anuluj';

  @override
  String get searchHint => 'Szukaj nazw, numerów i SMS-ów';

  @override
  String get searchNoMatch => 'Żadna rozmowa nie pasuje.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeszukano $count rozmowy na tym komputerze.',
      many: 'Przeszukano $count rozmów na tym komputerze.',
      few: 'Przeszukano $count rozmowy na tym komputerze.',
      one: 'Przeszukano $count rozmowę na tym komputerze.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Szukaj głębiej';

  @override
  String get copyCode => 'Kopiuj kod';

  @override
  String get codeCopied => 'Skopiowano';
}
