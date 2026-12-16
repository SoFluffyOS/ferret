// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class IphoneLocalizationsPl extends IphoneLocalizations {
  IphoneLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return 'Teraz gra na urządzeniu $device';
  }

  @override
  String pausedOn(String device) {
    return 'Wstrzymano na urządzeniu $device';
  }

  @override
  String get play => 'Odtwórz';

  @override
  String get pause => 'Wstrzymaj';

  @override
  String get next => 'Dalej';

  @override
  String get previous => 'Wstecz';

  @override
  String get volumeUp => 'Głośniej';

  @override
  String get volumeDown => 'Ciszej';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return '$device nie odpowiada. Trzymaj urządzenie blisko $_temp0 i spróbuj ponownie.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth jest wyłączony';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Włącz Bluetooth na $_temp0, aby widzieć tutaj powiadomienia i multimedia z iPhone’a.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret nie może używać Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Zezwól Ferret na Bluetooth w ustawieniach prywatności $_temp0 i spróbuj ponownie.';
  }

  @override
  String get problemNoDeviceTitle => 'Wybierz swój iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Makiem',
        'windows': 'tym komputerem',
        'other': 'tym komputerem',
      },
    );
    return 'Sparuj go z $_temp0, a potem wybierz go w Ferret.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'temu Macowi',
        'windows': 'temu komputerowi',
        'other': 'temu komputerowi',
      },
    );
    return '$device nie udostępnia $_temp0';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'Na urządzeniu $device: Ustawienia → Bluetooth, stuknij ⓘ obok $_temp0, a potem włącz Udostępniaj powiadomienia systemowe. Nie ma go tam? Sparuj ponownie.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Ustawienia Bluetooth';

  @override
  String get openFailed =>
      'Nie udało się otworzyć ustawień Bluetooth. Otwórz je z ustawień systemu.';

  @override
  String get setUp => 'Skonfiguruj';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get settingsEnable => 'Połącz iPhone’a';

  @override
  String get settingsEnableBody =>
      'Pokazuje jego powiadomienia i to, co odtwarza, przez Bluetooth. Na iPhonie nie trzeba nic instalować.';

  @override
  String get worksTitle => 'Co działa z iPhonem';

  @override
  String get worksBody =>
      'Powiadomienia w chwili nadejścia, z przyciskami Wyczyść, Odbierz i Odrzuć. Odtwarzanie, wstrzymywanie, pomijanie i głośność dla tego, co gra na iPhonie.';

  @override
  String get limitsTitle => 'Jeszcze nie';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Czytanie i wysyłanie wiadomości (SMS i iMessage) oraz odbieranie połączeń na $_temp0. Apple zachowuje pliki, schowek i Handoff tylko dla swoich urządzeń.';
  }

  @override
  String get macNoteTitle => 'Beta na Macu';

  @override
  String get macNote =>
      'Działa tylko wtedy, gdy sam macOS jest połączony z iPhonem przez Bluetooth, a macOS może zachowywać powiadomienia iPhone’a dla siebie.';

  @override
  String get statusUnsupported =>
      'Ten komputer nie ma Bluetooth LE, którego wymaga połączenie z iPhonem.';

  @override
  String get statusNotConfigured =>
      'Ta wersja Ferret nie ma zgody na używanie Bluetooth.';

  @override
  String statusConnecting(String device) {
    return 'Łączenie z urządzeniem $device…';
  }

  @override
  String statusConnected(String device) {
    return 'Połączono z urządzeniem $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device jest poza zasięgiem. Ferret połączy się ponownie, gdy wróci.';
  }

  @override
  String statusFailed(String device) {
    return 'Nie udało się porozumieć z urządzeniem $device. Za chwilę spróbuję ponownie.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Niedostępne na $_temp0';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device jest poza zasięgiem';
  }

  @override
  String summaryNotShared(String device) {
    return '$device nie udostępnia';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return '$device nie udostępnia swoich powiadomień. Na urządzeniu $device: Ustawienia → Bluetooth, stuknij ⓘ obok $_temp0, a potem włącz Udostępniaj powiadomienia systemowe.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'temu Macowi',
        'windows': 'temu komputerowi',
        'other': 'temu komputerowi',
      },
    );
    return '$device nie udostępnia tego, co odtwarza, $_temp0.';
  }

  @override
  String get setupTitle => 'Sparuj swój iPhone';

  @override
  String get setupStepUnlock =>
      'Na iPhonie: odblokuj go i otwórz Ustawienia → Bluetooth. Zostaw ten ekran otwarty.';

  @override
  String get setupStepPairWindows =>
      'Na tym komputerze otwórz ustawienia Bluetooth, wybierz Dodaj urządzenie → Bluetooth i wskaż iPhone’a. Potwierdź kod na obu urządzeniach.';

  @override
  String get setupStepPairMac =>
      'Zostaw iPhone’a zalogowanego i blisko tego Maca z włączonym Bluetooth, aby macOS mógł się z nim połączyć.';

  @override
  String get setupStepPairLinux =>
      'Ten komputer pokazuje się teraz na iPhonie w sekcji Inne urządzenia. Stuknij go tam i potwierdź kod na obu urządzeniach.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Gdy iPhone zapyta, zezwól mu na pokazywanie powiadomień na $_temp0.';
  }

  @override
  String get setupStepChoose => 'Wybierz iPhone’a poniżej.';

  @override
  String get devicesTitle => 'Sparowane urządzenia';

  @override
  String get devicesEmpty => 'Nie znaleziono jeszcze sparowanego iPhone’a.';

  @override
  String get devicesRefresh => 'Szukaj ponownie';

  @override
  String get deviceUse => 'Użyj';

  @override
  String get deviceConnected => 'Połączono';

  @override
  String get deviceUnnamed => 'Urządzenie bez nazwy';

  @override
  String get forget => 'Użyj innego iPhone’a';

  @override
  String get settingsNotifications => 'Pokazuj powiadomienia';

  @override
  String get settingsNotificationsBody =>
      'Tylko nowe. To, co już było na iPhonie, tam zostaje.';

  @override
  String get settingsMedia => 'Sterowanie multimediami';

  @override
  String get settingsMediaBody =>
      'Karta z tym, co gra na iPhonie, i jego przyciskami.';

  @override
  String get settingsHidePreviews => 'Ukrywaj treść powiadomień';

  @override
  String get settingsHidePreviewsBody =>
      'Pokazuje tylko, z której to aplikacji, na wypadek gdy inni widzą Twój ekran.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => 'Nowe powiadomienie';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => 'Wyczyść';

  @override
  String get actionAnswer => 'Odbierz';

  @override
  String get actionDecline => 'Odrzuć';

  @override
  String get actionCallBack => 'Oddzwoń';

  @override
  String get actionAccept => 'Akceptuj';

  @override
  String actionFailedTitle(String device) {
    return '$device nie odpowiada';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tego Maca',
        'windows': 'tego komputera',
        'other': 'tego komputera',
      },
    );
    return 'To nie dotarło do urządzenia $device. Trzymaj je blisko $_temp0 i spróbuj ponownie.';
  }
}
