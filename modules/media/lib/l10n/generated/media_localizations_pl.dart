// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class MediaLocalizationsPl extends MediaLocalizations {
  MediaLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Multimedia';

  @override
  String nowPlayingOn(String device) {
    return 'Teraz gra na urządzeniu $device';
  }

  @override
  String pausedOn(String device) {
    return 'Wstrzymano na urządzeniu $device';
  }

  @override
  String playerOn(String app, String device) {
    return '$app na urządzeniu $device';
  }

  @override
  String get settingsPauseOnCall => 'Wstrzymuj podczas połączeń';

  @override
  String get settingsPauseOnCallBody =>
      'Wstrzymuje to, co gra na tym urządzeniu, gdy telefon dzwoni lub trwa rozmowa, i wznawia po jej zakończeniu.';

  @override
  String get play => 'Odtwórz';

  @override
  String get pause => 'Wstrzymaj';

  @override
  String get next => 'Dalej';

  @override
  String get previous => 'Wstecz';

  @override
  String get continueHere => 'Kontynuuj tutaj';

  @override
  String get continueOpening => 'Otwieranie…';

  @override
  String get continueFromStart => 'Otwiera się od początku';

  @override
  String continueNoLink(String app) {
    return 'Nie można tego tu otworzyć. Aplikacja $app nie udostępniła linku do tego.';
  }

  @override
  String continueOpenFailed(String device) {
    return 'Żadna aplikacja tutaj nie mogła tego otworzyć. Nadal gra na urządzeniu $device.';
  }

  @override
  String playerGone(String device) {
    return 'Ten odtwarzacz został zamknięty na urządzeniu $device.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device nie odpowiada. Na urządzeniu $device: otwórz Ferret, a potem spróbuj ponownie.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device przestało udostępniać swoje multimedia. Na urządzeniu $device: Ustawienia → Kontynuuj i multimedia → Udostępniaj moje multimedia.';
  }

  @override
  String get commandUnsupported => 'Ten odtwarzacz tego nie umie.';

  @override
  String commandFailed(String device) {
    return 'Odtwarzacz na urządzeniu $device nie odpowiedział. Spróbuj ponownie.';
  }

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get settingsShare => 'Udostępniaj moje multimedia';

  @override
  String get settingsShareBody =>
      'Twoje pozostałe urządzenia widzą, co tu gra, i mogą tym sterować.';

  @override
  String get settingsShowRemote => 'Pokazuj multimedia z innych urządzeń';

  @override
  String get settingsShowRemoteBody =>
      'To, co gra na Twoich pozostałych urządzeniach, z przyciskami sterowania i opcją Kontynuuj tutaj.';

  @override
  String get summaryShowsAndShares => 'Pokazuje i udostępnia to, co gra';

  @override
  String get summaryShows => 'Pokazuje, co grają Twoje urządzenia';

  @override
  String get summaryShares => 'Udostępnia to, co gra tutaj';

  @override
  String get summaryOff => 'Wyłączone';

  @override
  String healthUnsupported(String name) {
    return 'Wymaga aktualizacji Ferret na urządzeniu $name';
  }

  @override
  String get healthShowsTheirs => 'Udostępnia to, co gra.';

  @override
  String get healthNothingPlaying => 'Nic teraz nie gra';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'tym Macu',
        'android': 'tym telefonie',
        'ios': 'tym iPhonie',
        'windows': 'tym komputerze',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return '$name widzi, co gra na $_temp0.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'tym Macu',
        'android': 'tym telefonie',
        'ios': 'tym iPhonie',
        'windows': 'tym komputerze',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Udostępnia to, co gra. $name widzi, co gra na $_temp0.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'tym Macu',
        'android': 'tym telefonie',
        'ios': 'tym iPhonie',
        'windows': 'tym komputerze',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Ferret nie widzi, co gra na $_temp0';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'tym Macu',
        'android': 'tym telefonie',
        'ios': 'tym iPhonie',
        'windows': 'tym komputerze',
        'tablet': 'tym tablecie',
        'other': 'tym komputerze',
      },
    );
    return 'Wyłączone na $_temp0';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'tego Maca',
        'android': 'tego telefonu',
        'ios': 'tego iPhone’a',
        'windows': 'tego komputera',
        'tablet': 'tego tabletu',
        'other': 'tego komputera',
      },
    );
    return 'Nie udostępniane z $_temp0';
  }

  @override
  String get healthShowHelp =>
      'Ustawienia → Kontynuuj i multimedia → Pokazuj multimedia z innych urządzeń';

  @override
  String get healthShareHelp =>
      'Ustawienia → Kontynuuj i multimedia → Udostępniaj moje multimedia';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Ferret potrzebuje dostępu do powiadomień, aby widzieć, co gra na $_temp0. Odczytuje tu tylko elementy sterowania multimediami.';
  }

  @override
  String get accessMacos =>
      'macOS zapyta raz, czy pozwolić Ferret sterować aplikacjami Muzyka i Spotify.';

  @override
  String get accessDenied =>
      'Ferret nie może jeszcze sterować aplikacjami Muzyka i Spotify. Zezwól na to w Ustawieniach systemowych, w Prywatność i ochrona → Automatyzacja.';

  @override
  String get accessAllow => 'Zezwól na dostęp';

  @override
  String get accessOpenSettings => 'Otwórz ustawienia';

  @override
  String get accessCheckAgain => 'Sprawdź ponownie';

  @override
  String get limitMacos =>
      'Na Macu Ferret widzi Muzykę i Spotify. macOS nie pozwala aplikacjom widzieć innych odtwarzaczy.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0 nie pozwala aplikacjom widzieć, co grają inne aplikacje. Nadal możesz widzieć multimedia na swoich pozostałych urządzeniach i nimi sterować.';
  }

  @override
  String get limitWindows =>
      'Ferret widzi odtwarzacze, które pokazują się w elementach sterowania multimediami Windows. Głośność zostaje na tym komputerze.';

  @override
  String get limitLinux =>
      'Ferret widzi odtwarzacze obsługujące MPRIS, a obsługuje go większość odtwarzaczy w Linuxie.';

  @override
  String get back => 'Wstecz';

  @override
  String get nowPlayingShort => 'Teraz gra';

  @override
  String controlMediaOn(String device) {
    return 'Steruj tym, co gra na urządzeniu $device';
  }
}
