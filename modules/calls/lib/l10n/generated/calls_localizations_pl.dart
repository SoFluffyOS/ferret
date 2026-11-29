// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class CallsLocalizationsPl extends CallsLocalizations {
  CallsLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Połączenia';

  @override
  String get back => 'Wstecz';

  @override
  String get unknownCaller => 'Nieznany numer';

  @override
  String incomingOn(String device) {
    return 'Połączenie przychodzące: $device';
  }

  @override
  String callingOn(String device) {
    return 'Dzwonienie z urządzenia $device';
  }

  @override
  String onCallOn(String device) {
    return 'Rozmowa na urządzeniu $device';
  }

  @override
  String onHoldOn(String device) {
    return 'Rozmowa wstrzymana na urządzeniu $device';
  }

  @override
  String get answer => 'Odbierz';

  @override
  String get decline => 'Odrzuć';

  @override
  String get hangUp => 'Rozłącz';

  @override
  String activityRinging(String caller, String device) {
    return '$caller dzwoni na urządzenie $device';
  }

  @override
  String activityOnCall(String caller) {
    return 'Rozmowa z: $caller';
  }

  @override
  String activityDialing(String caller) {
    return 'Dzwonienie do: $caller';
  }

  @override
  String activityOnHold(String caller) {
    return 'Rozmowa wstrzymana: $caller';
  }

  @override
  String get silence => 'Wycisz';

  @override
  String get silenced => 'Dzwonek wyciszony';

  @override
  String audioStays(String device) {
    return 'Dźwięk na razie zostaje na urządzeniu $device. Rozmawiaj na nim lub przez jego zestaw słuchawkowy.';
  }

  @override
  String get outcomeNoCall => 'To połączenie już się zakończyło.';

  @override
  String outcomeDisabled(String device) {
    return 'Połączenia są wyłączone na urządzeniu $device. Na urządzeniu $device: Ferret → Więcej możliwości → Połączenia.';
  }

  @override
  String outcomePermission(String device) {
    return 'Urządzenie $device jeszcze tego nie zezwoliło. Na urządzeniu $device: Ferret → Ustawienia → Na komputer, a potem zezwól w sekcji Połączenia.';
  }

  @override
  String outcomeUnsupported(String device) {
    return 'Wersja Androida na urządzeniu $device tego nie obsługuje.';
  }

  @override
  String get outcomeInvalidNumber => 'To nie wygląda na numer telefonu.';

  @override
  String outcomeFailed(String device) {
    return 'Urządzenie $device nie mogło tego zrobić. Spróbuj na urządzeniu $device.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device nie odpowiada. Sprawdź połączenie.';
  }

  @override
  String noticeIncomingBody(String device) {
    return 'Połączenie przychodzące · $device';
  }

  @override
  String privateCallCover(String device) {
    return 'Rozmowa na urządzeniu $device';
  }

  @override
  String get noticeMissedTitle => 'Nieodebrane połączenie';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => 'Zadzwoń…';

  @override
  String dialerTitle(String device) {
    return 'Zadzwoń z urządzenia $device';
  }

  @override
  String get numberLabel => 'Numer telefonu';

  @override
  String get numberHint => 'Wpisz numer, pod który chcesz zadzwonić';

  @override
  String get call => 'Zadzwoń';

  @override
  String callStarted(String device) {
    return '$device dzwoni. Dźwięk na razie zostaje na urządzeniu $device.';
  }

  @override
  String get dialSection => 'Nowe połączenie';

  @override
  String get recentCalls => 'Ostatnie połączenia';

  @override
  String get recentEmpty => 'Brak ostatnich połączeń.';

  @override
  String get recentLoading => 'Wczytywanie ostatnich połączeń…';

  @override
  String logUnreachable(String device) {
    return '$device nie odpowiada. Sprawdź połączenie.';
  }

  @override
  String logPermission(String device) {
    return '$device nie pozwala Ferret odczytywać ostatnich połączeń. Na urządzeniu $device: Ferret → Ustawienia → Na komputer, a potem zezwól na Rejestr połączeń w sekcji Połączenia.';
  }

  @override
  String logDisabled(String device) {
    return 'Połączenia są wyłączone na urządzeniu $device. Na urządzeniu $device: Ferret → Więcej możliwości → Połączenia.';
  }

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get typeIncoming => 'Przychodzące';

  @override
  String get typeOutgoing => 'Wychodzące';

  @override
  String get typeMissed => 'Nieodebrane';

  @override
  String get typeRejected => 'Odrzucone';

  @override
  String get privateNumber => 'Numer zastrzeżony';

  @override
  String get explainer => 'Zobacz, kto dzwoni, i odbierz z komputera.';

  @override
  String get explainerDetail =>
      'Android poprosi o dostęp do telefonu, rejestru połączeń i kontaktów. Połączenia trafiają tylko na Twoje własne sparowane urządzenia. Dźwięk na razie zostaje na tym telefonie.';

  @override
  String get turnOn => 'Włącz';

  @override
  String get turnOff => 'Wyłącz';

  @override
  String get setUp => 'Skonfiguruj';

  @override
  String get fix => 'Napraw';

  @override
  String get phoneHomePaused =>
      'Połączenia są włączone, ale Ferret nie widzi jeszcze połączeń tego telefonu.';

  @override
  String get permissionOff => 'Ferret nie widzi jeszcze połączeń';

  @override
  String get permissionStillOff =>
      'Nadal wyłączone. Android nie zapyta ponownie, więc zezwól w ustawieniach aplikacji.';

  @override
  String get permissionHowTo =>
      'Zezwól na dostęp do telefonu, aby Ferret mógł powiedzieć komputerowi, że ktoś dzwoni.';

  @override
  String get permissionHowToSettings =>
      'W ustawieniach aplikacji otwórz Uprawnienia, potem Telefon, potem Zezwól. Zrób to samo dla Rejestru połączeń i Kontaktów.';

  @override
  String get allow => 'Zezwól na dostęp';

  @override
  String get allowRest => 'Zezwól na resztę';

  @override
  String get openSettings => 'Otwórz ustawienia aplikacji';

  @override
  String get openSettingsFailed =>
      'Nie udało się otworzyć ustawień. Otwórz Ustawienia Androida, potem Aplikacje, Ferret i Uprawnienia.';

  @override
  String get ready => 'Twoje komputery widzą połączenia tego telefonu';

  @override
  String get capNumbers => 'Kto dzwoni i ostatnie połączenia';

  @override
  String get capContacts => 'Nazwy i zdjęcia';

  @override
  String get capAnswer => 'Odbieranie, odrzucanie i rozłączanie';

  @override
  String get capDial => 'Rozpoczynanie połączeń z komputera';

  @override
  String get audioOnPhone =>
      'Dźwięk rozmowy na razie zostaje na tym telefonie.';

  @override
  String get showIncoming => 'Pokazuj połączenia przychodzące';

  @override
  String get showIncomingDetail =>
      'Powiadomienie z przyciskami Odbierz i Odrzuć, gdy telefon dzwoni.';

  @override
  String get settingsAudio =>
      'Dźwięk rozmowy na razie zostaje na telefonie. Ferret odbiera połączenie, a Ty rozmawiasz przez telefon lub jego zestaw słuchawkowy.';

  @override
  String healthNoAnswer(String device) {
    return '$device nie odpowiada';
  }

  @override
  String healthOff(String device) {
    return 'Wyłączone na urządzeniu $device';
  }

  @override
  String get healthNeedsPermission => 'Android wyłączył dostęp Ferret';

  @override
  String healthLimited(String device) {
    return 'Pokazuje połączenia. Odbierz na urządzeniu $device';
  }

  @override
  String get healthOk => 'Odbieranie i odrzucanie';

  @override
  String get healthChecking => 'Sprawdzanie…';

  @override
  String healthOffHelp(String device) {
    return 'Na urządzeniu $device: Ferret → Więcej możliwości → Połączenia.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return 'Na urządzeniu $device otwórz Ferret i stuknij Napraw.';
  }

  @override
  String get healthLocalOffHelp =>
      'Na tym telefonie: Ustawienia → Na komputer → Połączenia.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return 'Na urządzeniu $device otwórz Ferret. Następne połączenie pokaże się tam.';
  }

  @override
  String get settingsNeedsAccess => 'Wymaga dostępu';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Wymaga dostępu na urządzeniu $device';
  }

  @override
  String get healthLocalOff => 'Wyłączone na tym telefonie';

  @override
  String get healthLocalNeedsPermission => 'Android wyłączył dostęp Ferret';

  @override
  String healthLocalPushFailed(String device) {
    return 'Ostatnie połączenie nie dotarło do urządzenia $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device widzi połączenia tego telefonu';
  }

  @override
  String get callBack => 'Oddzwoń';
}
