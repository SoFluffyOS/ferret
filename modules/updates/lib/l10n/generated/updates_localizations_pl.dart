// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class UpdatesLocalizationsPl extends UpdatesLocalizations {
  UpdatesLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Aktualizacje';

  @override
  String get checkSwitch => 'Szukaj aktualizacji';

  @override
  String get checkSwitchBody =>
      'Raz dziennie Ferret pyta GitHub o swoją najnowszą wersję. Nie wysyła nic o Tobie ani Twoich urządzeniach.';

  @override
  String get betaSwitch => 'Uwzględniaj wersje beta';

  @override
  String get betaSwitchBody =>
      'Wypróbuj to, co nadchodzi, przed wszystkimi. Wersje beta mogą mieć niedociągnięcia.';

  @override
  String get checkNow => 'Sprawdź teraz';

  @override
  String get checkNowTooltip =>
      'Zapytaj GitHub o najnowszą wersję Ferret teraz';

  @override
  String get checking => 'Sprawdzanie…';

  @override
  String upToDate(String version) {
    return 'Ferret $version to najnowsza wersja.';
  }

  @override
  String get checkFailed =>
      'Nie udało się połączyć z GitHubem. Spróbuj później. W sieci służbowej może go blokować serwer proxy lub zapora.';

  @override
  String statusOff(String version) {
    return 'Ferret nie szuka aktualizacji. Masz wersję $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version jest gotowy';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version jest dostępny';
  }

  @override
  String youHave(String version) {
    return 'Masz wersję $version';
  }

  @override
  String get packageManager =>
      'Zaktualizuj go w menedżerze pakietów lub centrum oprogramowania.';

  @override
  String get manualInstall =>
      'Pobierz go ze strony internetowej, aby zainstalować.';

  @override
  String get install => 'Zainstaluj';

  @override
  String installTooltip(String version) {
    return 'Pobierz, sprawdź i zainstaluj Ferret $version, a potem uruchom ponownie';
  }

  @override
  String get whatsNew => 'Co nowego';

  @override
  String whatsNewTitle(String version) {
    return 'Co nowego w Ferret $version';
  }

  @override
  String get noNotes => 'Ta wersja nie ma opisu zmian.';

  @override
  String get later => 'Później';

  @override
  String get close => 'Zamknij';

  @override
  String get downloadPage => 'Strona pobierania';

  @override
  String get downloadPageTooltip =>
      'Otwórz stronę pobierania Ferret w przeglądarce';

  @override
  String downloading(int percent) {
    return 'Pobieranie… $percent%';
  }

  @override
  String get downloadingNoSize => 'Pobieranie…';

  @override
  String get verifying => 'Sprawdzanie pobranego pliku…';

  @override
  String get installing => 'Instalowanie…';

  @override
  String get restarting => 'Ferret za chwilę uruchomi się ponownie.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get notInstalled => 'Aktualizacja nie została zainstalowana';

  @override
  String get downloadFailed =>
      'Pobieranie nie zakończyło się. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get noFile => 'Ta wersja nie ma jeszcze pliku dla tego systemu.';

  @override
  String get checksumMissing =>
      'Ta wersja nie podaje sumy kontrolnej pliku, więc Ferret nie może go sprawdzić. Nic nie zostało zainstalowane.';

  @override
  String get checksumMismatch =>
      'Pobrany plik nie zgadza się z sumą kontrolną na GitHubie, więc może być uszkodzony lub zmieniony. Nic nie zostało zainstalowane.';

  @override
  String get notSigned =>
      'Pobrany plik nie jest poprawnie podpisany. Nic nie zostało zainstalowane.';

  @override
  String get wrongPublisher =>
      'Pobrany plik nie jest podpisany przez twórcę Ferret. Nic nie zostało zainstalowane.';

  @override
  String get notNotarized =>
      'Apple nie sprawdziło tego pliku (nie jest notaryzowany). Nic nie zostało zainstalowane.';

  @override
  String get unsignedHere =>
      'Ta kopia Ferret nie jest podpisana, więc nie może ustalić, kto wydał aktualizację. Zainstaluj ją ze strony pobierania.';

  @override
  String get installFailed =>
      'Ferret nie mógł zainstalować aktualizacji. Zainstaluj ją ze strony pobierania.';

  @override
  String get permissionTitle =>
      'Zezwól Ferret na instalowanie własnej aktualizacji';

  @override
  String get permissionBody =>
      'Android pyta raz. Ferret instaluje tylko własne aktualizacje, wcześniej je sprawdzając.';

  @override
  String get openSettings => 'Otwórz ustawienia';

  @override
  String get openSettingsTooltip =>
      'Otwórz w Androidzie przełącznik Instalowanie nieznanych aplikacji dla Ferret';

  @override
  String get confirmOnPhone => 'Potwierdź aktualizację w oknie Androida.';

  @override
  String get showPrompt => 'Pokaż okno';

  @override
  String get showPromptTooltip => 'Pokaż ponownie okno instalacji Androida';

  @override
  String get dragTitle => 'Przeciągnij Ferret do Programów';

  @override
  String get dragBody =>
      'Ferret nie może zastąpić się w tym folderze bez administratora, więc sprawdzona aktualizacja jest otwarta w Finderze.';

  @override
  String get openPlayStore => 'Otwórz Sklep Play';

  @override
  String get openPlayStoreTooltip => 'Zaktualizuj Ferret w Sklepie Play';

  @override
  String get playStoreInstall =>
      'Zaktualizuj go w Google Play. Może się tam pojawić dzień później.';
}
