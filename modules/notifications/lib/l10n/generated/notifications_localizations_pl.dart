// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class NotificationsLocalizationsPl extends NotificationsLocalizations {
  NotificationsLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Powiadomienia';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Pokazuje na komputerze powiadomienia $_temp0. Przychodzą ze wszystkich aplikacji, a te, których nie chcesz, możesz wyciszyć.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tego tabletu',
        'other': 'tego telefonu',
      },
    );
    return 'Zobacz na komputerze powiadomienia $_temp0.';
  }

  @override
  String get explainerDetail =>
      'Tylko nowe powiadomienia. Trafiają prosto na komputer, nigdy przez internet.';

  @override
  String get turnOn => 'Włącz';

  @override
  String get turnOff => 'Wyłącz';

  @override
  String get accessOn => 'Dostęp do powiadomień jest włączony';

  @override
  String get accessOff => 'Dostęp do powiadomień jest wyłączony';

  @override
  String get accessStillOff =>
      'Nadal wyłączone. Włącz Ferret na ekranie Dostęp do powiadomień i wróć.';

  @override
  String get accessHowTo => 'Na następnym ekranie włącz Ferret i wróć tutaj.';

  @override
  String get openAccessSettings => 'Otwórz dostęp do powiadomień';

  @override
  String get openAccessShort => 'Otwórz ustawienia';

  @override
  String get openSettingsFailed =>
      'Nie udało się otworzyć Ustawień. Otwórz samodzielnie Ustawienia → Powiadomienia → Dostęp do powiadomień.';

  @override
  String get restrictedTitle => 'Android zablokował to ustawienie';

  @override
  String get restrictedBody =>
      'Android blokuje je dla aplikacji zainstalowanych spoza sklepu z aplikacjami. Zezwól na to jednorazowo:';

  @override
  String get restrictedStepOne => 'Otwórz Informacje o aplikacji.';

  @override
  String get restrictedStepTwo =>
      'Stuknij ⋮ w rogu u góry, a potem Zezwól na ustawienia z ograniczeniami.';

  @override
  String get restrictedStepThree =>
      'Wróć i otwórz dostęp do powiadomień ponownie.';

  @override
  String get openAppInfo => 'Otwórz Informacje o aplikacji';

  @override
  String get skipWhileUsing => 'Wstrzymaj, gdy używam telefonu';

  @override
  String get skipWhileUsingDetail =>
      'Gdy ekran jest włączony i odblokowany, widzisz je już na nim.';

  @override
  String get chooseApps => 'Wybierz aplikacje';

  @override
  String get appsAll => 'Wszystkie aplikacje';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystkie aplikacje oprócz $count',
      many: 'Wszystkie aplikacje oprócz $count',
      few: 'Wszystkie aplikacje oprócz $count',
      one: 'Wszystkie aplikacje oprócz $count',
      zero: 'Wszystkie aplikacje',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikacji',
      many: '$count aplikacji',
      few: '$count aplikacje',
      one: '$count aplikacja',
      zero: 'Nie wybrano aplikacji',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Wszystkie aplikacje';

  @override
  String get filterAllDetail =>
      'Powiadomienia ze wszystkich aplikacji trafiają na komputer.';

  @override
  String get filterAllExcept => 'Wszystkie oprócz…';

  @override
  String get filterAllExceptDetail => 'Wycisz kilka hałaśliwych aplikacji.';

  @override
  String get filterOnly => 'Tylko te aplikacje…';

  @override
  String get filterOnlyDetail => 'Wybierz kilka potrzebnych aplikacji.';

  @override
  String get filterBuiltIn =>
      'Powiadomienia samego Ferret, sterowanie muzyką oraz ciche lub trwające powiadomienia zawsze zostają na telefonie.';

  @override
  String get appPickerMuteHint =>
      'Wyłącz aplikacje, których nie chcesz na komputerze.';

  @override
  String get appPickerOnlyHint =>
      'Włącz aplikacje, które chcesz mieć na komputerze.';

  @override
  String get appPickerApps => 'Aplikacje, od ostatnio używanych';

  @override
  String get selectAll => 'Zaznacz wszystko';

  @override
  String get selectNone => 'Odznacz wszystko';

  @override
  String get appPickerTitle => 'Wybierz aplikacje';

  @override
  String get appPickerSearch => 'Szukaj aplikacji';

  @override
  String get appPickerLoading => 'Pobieranie aplikacji…';

  @override
  String get appPickerEmpty => 'Żadna aplikacja nie pasuje.';

  @override
  String appPickerFailed(String device) {
    return 'Nie udało się pobrać aplikacji z urządzenia $device. Upewnij się, że jest połączone.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Nie udało się zapisać tej zmiany na urządzeniu $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'ten tablet',
        'other': 'ten telefon',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get back => 'Wstecz';

  @override
  String get noPhone =>
      'Połącz swój telefon z Androidem, aby widzieć tutaj jego powiadomienia.';

  @override
  String phoneMirroring(String apps) {
    return 'Włączone · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Wyłączone na urządzeniu $device';
  }

  @override
  String get phoneAccessOff => 'Android wyłączył dostęp Ferret';

  @override
  String get phoneChecking => 'Sprawdzanie…';

  @override
  String phoneUnreachable(String device) {
    return '$device nie odpowiada';
  }

  @override
  String get homeEmpty =>
      'Brak powiadomień. Nowe z Twojego telefonu pojawią się tutaj.';

  @override
  String homeEmptyFrom(String device) {
    return 'Brak powiadomień. Nowe z urządzenia $device pojawią się tutaj.';
  }

  @override
  String get clearAll => 'Wyczyść wszystko';

  @override
  String get reply => 'Odpowiedz';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String get offline => 'offline';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count powiadomienia podczas nieobecności',
      many: '$count powiadomień podczas nieobecności',
      few: '$count powiadomienia podczas nieobecności',
      one: '$count powiadomienie podczas nieobecności',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count powiadomienia podczas nieobecności, z: $apps',
      many: '$count powiadomień podczas nieobecności, z: $apps',
      few: '$count powiadomienia podczas nieobecności, z: $apps',
      one: '$count powiadomienie podczas nieobecności, z: $apps',
    );
    return '$_temp0';
  }

  @override
  String get replyFailedTitle => 'Nie wysłano odpowiedzi';

  @override
  String replyFailedBody(String device) {
    return '$device jest offline albo powiadomienie zniknęło. Odpowiedz na urządzeniu $device.';
  }

  @override
  String get setUp => 'Skonfiguruj';

  @override
  String get fix => 'Napraw';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Dostęp do powiadomień jest wyłączony na $_temp0, więc komputer nie dostaje powiadomień.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Włącz Powiadomienia na urządzeniu $device, aby widzieć tutaj jego powiadomienia.';
  }

  @override
  String homeOffline(String device) {
    return '$device jest offline. Powiadomienia pojawią się tutaj, gdy wróci.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android wyłączył dostęp Ferret na urządzeniu $device. Na urządzeniu $device: otwórz Ferret i stuknij Napraw.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device nie odpowiada. Na urządzeniu $device: otwórz Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Włącz Powiadomienia na urządzeniu $device';
  }

  @override
  String howBody(String device) {
    return 'Na urządzeniu $device: Ferret → Więcej możliwości → Powiadomienia. Ferret poprosi o dostęp do powiadomień, a potem powiadomienia ze wszystkich aplikacji pojawią się tutaj.';
  }

  @override
  String get how => 'Jak?';

  @override
  String get ok => 'Rozumiem';

  @override
  String get settingsNeedsAccess => 'Wymaga dostępu';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Wymaga dostępu na urządzeniu $device';
  }

  @override
  String get settingsPerPhone =>
      'Powiadomienia przychodzą ze wszystkich aplikacji, dopóki tego nie zmienisz. Aby wyciszyć aplikacje albo przestać pokazywać telefon tutaj, otwórz telefon z ekranu głównego.';

  @override
  String get permissionShow => 'Pokazuj jego powiadomienia tutaj';

  @override
  String get permissionHold => 'Wstrzymuj je, gdy jest używany';

  @override
  String get actionChooseApps => 'Wybierz aplikacje powiadomień';

  @override
  String get actionChooseAppsShort => 'Wybierz aplikacje';

  @override
  String get healthHiddenHere => 'Wyłączone tutaj';

  @override
  String get healthHiddenHelp =>
      'Włącz poniżej „Pokazuj jego powiadomienia tutaj”.';

  @override
  String healthAccessHelp(String device) {
    return 'Na urządzeniu $device: otwórz Ferret i stuknij Napraw.';
  }

  @override
  String healthOffThisPhone(String here) {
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
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Na $_temp0: Ustawienia → Na komputer → Powiadomienia.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count powiadomienia z urządzenia $device',
      many: '$count powiadomień z urządzenia $device',
      few: '$count powiadomienia z urządzenia $device',
      one: '$count powiadomienie z urządzenia $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Nowe powiadomienie z urządzenia $device';
  }

  @override
  String get hideCodes => 'Ukrywaj kody jednorazowe';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym tablecie',
        'other': 'tym telefonie',
      },
    );
    return 'Kody logowania, bankowe i dostawy zostają na $_temp0. Komputery pokazują aplikację i „Kod ukryty”.';
  }

  @override
  String get codeHidden => 'Kod ukryty. Otwórz go na telefonie.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Więcej z: $apps i jeszcze $others aplikacji.',
      many: 'Więcej z: $apps i jeszcze $others aplikacji.',
      few: 'Więcej z: $apps i jeszcze $others aplikacje.',
      one: 'Więcej z: $apps i jeszcze $others aplikacja.',
      zero: 'Więcej z: $apps.',
    );
    return '$_temp0 Ferret trzyma je cicho.';
  }

  @override
  String get replyHint => 'Twoja odpowiedź';

  @override
  String get replySent => 'Wysłano';
}
