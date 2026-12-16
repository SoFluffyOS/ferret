// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class ScriptingLocalizationsPl extends ScriptingLocalizations {
  ScriptingLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Skrypty';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return 'Powiadomienie ze skryptu na urządzeniu $device';
  }

  @override
  String permissionLabel(String device) {
    return 'Pozwól skryptom na urządzeniu $device pokazywać tutaj powiadomienia';
  }

  @override
  String get permissionDetail =>
      'Dla `ferret-cli notify`. Wyłączone, dopóki tego nie włączysz.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'tym Macu',
        'windows': 'tym komputerze',
        'other': 'tym komputerze',
      },
    );
    return 'Skrypty na $_temp0 mogą śledzić, co robi Ferret, przez `ferret-cli watch`, i reagować na to za pomocą hooków: pliku wykonywalnego nazwanego od zdarzenia, na przykład device.connected, w folderze poniżej.';
  }

  @override
  String get hooksFolder => 'Folder hooków';

  @override
  String get hooksNone => 'Brak hooków.';

  @override
  String hooksActive(String events) {
    return 'Uruchamiane hooki: $events';
  }

  @override
  String get hooksPrivacy =>
      'Hooki nigdy nie dostają skopiowanego tekstu ani treści powiadomień i nie dostają nazw, gdy podglądy z tego urządzenia są wyłączone.';

  @override
  String get copyPath => 'Kopiuj ścieżkę';

  @override
  String get checkAgain => 'Sprawdź ponownie';

  @override
  String failureTitle(String source) {
    return '$source nie mogło tego zrobić';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret nie mógł połączyć się z urządzeniem $device';
  }

  @override
  String failureNotConnected(String device) {
    return 'Brak połączenia z urządzeniem $device.';
  }

  @override
  String failureUnknownDevice(String device) {
    return 'Żadne sparowane urządzenie nie nazywa się $device.';
  }

  @override
  String failureAmbiguous(String device) {
    return 'Do nazwy $device pasuje kilka urządzeń. Użyj większej części nazwy.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device nie przyjmuje jeszcze tutaj powiadomień ze skryptów.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device nie ma akcji o tej nazwie.';
  }

  @override
  String failureNothingPlaying(String device) {
    return 'Na urządzeniu $device nic nie gra.';
  }

  @override
  String failureLockOff(String device) {
    return '$device nie pozwala temu telefonowi się blokować.';
  }

  @override
  String get failurePaused => 'Ferret jest wstrzymany.';

  @override
  String failureBusy(String device) {
    return 'Urządzenie $device jest zajęte. Spróbuj za chwilę.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device nie może tego zrobić.';
  }

  @override
  String get failureOther => 'Nie udało się. Sprawdź ustawienia akcji.';
}
