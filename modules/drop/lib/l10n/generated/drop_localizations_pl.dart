// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class DropLocalizationsPl extends DropLocalizations {
  DropLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get title => 'Pliki';

  @override
  String get cardEmpty =>
      'Upuść pliki tutaj, aby wysłać je na swoje urządzenia.';

  @override
  String get cardEmptyPhone =>
      'Wysyłaj zdjęcia i pliki na swoje inne urządzenia.';

  @override
  String get otherApps => 'Pozwól innym telefonom wysyłać Ci pliki';

  @override
  String get sendFiles => 'Wyślij pliki';

  @override
  String activityFrom(String what, String device) {
    return '$what z urządzenia $device';
  }

  @override
  String activityTo(String what, String device) {
    return '$what na urządzenie $device';
  }

  @override
  String get activityText => 'Tekst';

  @override
  String activitySavedTo(String folder) {
    return 'Zapisano w: $folder';
  }

  @override
  String get activitySaved => 'Zapisano';

  @override
  String get activitySent => 'Wysłano';

  @override
  String activityProgress(String done, String total) {
    return '$done z $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done z $total · zostało $eta';
  }

  @override
  String get activityWaiting => 'Czekanie na odpowiedź…';

  @override
  String activityOffer(String device) {
    return '$device chce coś wysłać';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Pokaż w Finderze';

  @override
  String get guestTitle => 'Odbierz plik przez Quick Share lub LocalSend';

  @override
  String get guestTitleLocalSend => 'Odbierz plik przez LocalSend';

  @override
  String get guestBody =>
      'Ktoś niesparowany może wysłać tu jeden plik przez Quick Share, LocalSend lub Ferret. Nie zobaczy tu nic więcej. Zamyka się po 10 minutach lub gdy plik dotrze.';

  @override
  String get guestBodyLocalSend =>
      'Ktoś niesparowany może wysłać tu jeden plik przez LocalSend lub Ferret. Nie zobaczy tu nic więcej. Zamyka się po 10 minutach lub gdy plik dotrze.';

  @override
  String get guestBodyFerret =>
      'Ktoś niesparowany może wysłać tu jeden plik przez Ferret. Nie zobaczy tu nic więcej. Zamyka się po 10 minutach lub gdy plik dotrze.';

  @override
  String get guestBodyQuickShare =>
      'Ktoś niesparowany może wysłać tu jeden plik przez Quick Share lub Ferret. Nie zobaczy tu nic więcej. Zamyka się po 10 minutach lub gdy plik dotrze.';

  @override
  String get guestTitleQuickShare => 'Odbierz plik przez Quick Share';

  @override
  String get guestTitleFerret => 'Odbierz plik przez Ferret';

  @override
  String get guestAction => 'Zezwól raz';

  @override
  String get guestWaiting =>
      'Otwarte na jeden plik od gościa. Na swoim urządzeniu wybiera nazwę podaną poniżej, a Ty najpierw się zgadzasz. Zamyka się, gdy plik dotrze.';

  @override
  String get guestUnseen =>
      'Nie widać Cię na ich urządzeniu? Wi-Fi w hotelach i dla gości często rozdziela urządzenia. Spróbuj z hotspotem telefonu.';

  @override
  String get clearFinished => 'Wyczyść zakończone';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'Tekst';

  @override
  String statusWaitingOutgoing(String device) {
    return 'Czekanie, aż $device zaakceptuje…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device chce to wysłać';
  }

  @override
  String statusSending(String device, String done, String total) {
    return 'Do: $device · $done z $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return 'Z: $device · $done z $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/s · zostało $eta';
  }

  @override
  String get statusVerifying => 'Sprawdzanie pliku…';

  @override
  String statusSent(String device) {
    return 'Wysłano do: $device ✓';
  }

  @override
  String statusReceived(String device) {
    return 'Zapisano ✓ · z: $device';
  }

  @override
  String statusTextReceived(String device) {
    return 'Z: $device';
  }

  @override
  String get statusCancelled => 'Anulowano';

  @override
  String get statusDeclined => 'Odrzucono';

  @override
  String failureDeclined(String device) {
    return 'Urządzenie $device odrzuciło.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device nie odpowiada: minął czas oczekiwania.';
  }

  @override
  String failureDisconnected(String device) {
    return 'Urządzenie $device przeszło w tryb offline. Wznowi się, gdy wróci.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return 'Urządzenie $device przeszło w tryb offline. Wysyłanie będzie kontynuowane, gdy wróci.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return 'Wstrzymano na $done z $total. Będzie kontynuowane, gdy $device wróci.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return 'Czekanie na $device. Ruszy, gdy tylko $device wróci.';
  }

  @override
  String noticePaused(String device) {
    return 'Wstrzymano z: $device';
  }

  @override
  String get actionTryNow => 'Spróbuj teraz';

  @override
  String failureNotConnected(String device) {
    return 'Brak połączenia z urządzeniem $device. Na urządzeniu $device: otwórz Ferret, a potem spróbuj tu ponownie.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device potrzebuje nowszego Ferret, aby odbierać pliki.';
  }

  @override
  String get failureStorage =>
      'Nie udało się zapisać pliku. Sprawdź wolne miejsce i folder odbioru.';

  @override
  String failureStorageSending(String device) {
    return 'Urządzenie $device nie mogło zapisać pliku. Może brakować miejsca.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return 'Za mało miejsca na: $name. Potrzeba $needed, wolne: $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device nie ma miejsca. Potrzeba $needed, wolne: $free';
  }

  @override
  String get actionStorageSettings => 'Otwórz Ustawienia';

  @override
  String get failureChecksum =>
      'Plik dotarł uszkodzony. Spróbuj ponownie, aby wysłać go jeszcze raz.';

  @override
  String get failureSourceChanged =>
      'Plik zmienił się lub został przeniesiony w trakcie wysyłania. Wyślij go ponownie.';

  @override
  String failureCancelledByPeer(String device) {
    return 'Urządzenie $device anulowało.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return 'Urządzenie $device zgubiło ten transfer. Wyślij go ponownie.';
  }

  @override
  String failureProtocol(String device) {
    return 'Coś poszło nie tak z urządzeniem $device. Spróbuj ponownie, aby kontynuować.';
  }

  @override
  String get actionOpen => 'Otwórz';

  @override
  String get actionReveal => 'Pokaż w folderze';

  @override
  String get actionRetry => 'Spróbuj ponownie';

  @override
  String get actionCancel => 'Anuluj';

  @override
  String get actionAccept => 'Akceptuj';

  @override
  String get actionDecline => 'Odrzuć';

  @override
  String get actionCopy => 'Kopiuj';

  @override
  String get actionDismiss => 'Odrzuć';

  @override
  String noticeSending(String device) {
    return 'Wysyłanie do: $device';
  }

  @override
  String noticeReceiving(String device) {
    return 'Odbieranie z: $device';
  }

  @override
  String noticeSent(String device) {
    return 'Wysłano do: $device';
  }

  @override
  String noticeText(String device) {
    return 'Tekst z: $device';
  }

  @override
  String noticeFailed(String device) {
    return 'Transfer z urządzeniem $device został zatrzymany';
  }

  @override
  String noticeOffer(String device) {
    return '$device chce Ci coś wysłać';
  }

  @override
  String get noticeNoDevice => 'Brak urządzenia, do którego można wysłać';

  @override
  String get noticeNoDeviceBody =>
      'Otwórz Ferret na jednym ze swoich urządzeń i spróbuj ponownie.';

  @override
  String get noticeNothing => 'Nie ma czego wysłać';

  @override
  String get noticeNothingBody =>
      'Folderów nie można jeszcze wysyłać. Wybierz pliki z ich wnętrza.';

  @override
  String get pickerTitle => 'Wysłać na które urządzenie?';

  @override
  String get settingsReceiveFolder => 'Folder odbioru';

  @override
  String get settingsChange => 'Zmień…';

  @override
  String get settingsUseDefault => 'Użyj domyślnego';

  @override
  String get settingsFolderName => 'Nazwa folderu w Pobranych';

  @override
  String get settingsSave => 'Zapisz';

  @override
  String get settingsAutoAccept => 'Akceptuj z moich urządzeń';

  @override
  String get settingsAutoAcceptBody =>
      'Pliki z Twoich sparowanych urządzeń trafiają od razu do folderu odbioru. Wyłącz, aby zatwierdzać każdy z osobna.';

  @override
  String failurePinRequired(String device) {
    return '$device prosi o PIN. Poproś o niego właściciela i wpisz go.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return 'Za dużo błędnych PIN-ów dla urządzenia $device. Poczekaj chwilę i spróbuj ponownie.';
  }

  @override
  String failureBusy(String device) {
    return 'Urządzenie $device jest zajęte innym transferem. Spróbuj ponownie, gdy skończy.';
  }

  @override
  String failureUnreachable(String device) {
    return 'Nie udało się połączyć z urządzeniem $device. Na urządzeniu $device: zostaw otwarty LocalSend, w tej samej sieci Wi-Fi.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device nie jest urządzeniem, za które się podało. Nic nie zostało wysłane.';
  }

  @override
  String get actionEnterPin => 'Wpisz PIN';

  @override
  String pinTitle(String device) {
    return 'PIN dla urządzenia $device';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => 'Wyślij';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'Odcisk $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count więcej',
      many: '$count więcej',
      few: '$count więcej',
      one: '$count więcej',
    );
    return '$names i $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return 'Urządzenie $device nie jest sparowane z Ferret. Zaakceptuj tylko wtedy, gdy się tego spodziewasz.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'Szukanie urządzeń z LocalSend…';

  @override
  String get pickerNoLocalSend =>
      'Nie znaleziono urządzeń z LocalSend. Na drugim urządzeniu: otwórz LocalSend, w tej samej sieci Wi-Fi.';

  @override
  String get pickerNoDevices => 'Żadne z Twoich urządzeń nie jest połączone.';

  @override
  String get pickerSearchAgain => 'Szukaj ponownie';

  @override
  String get pickerLinkTitle => 'Wysłać link na które urządzenie?';

  @override
  String get pickerOpenTitle => 'Lub otwórz tam';

  @override
  String pickerOpenOn(String device) {
    return 'Otwórz na urządzeniu $device';
  }

  @override
  String noticeGone(String device) {
    return 'Nie znaleziono urządzenia $device';
  }

  @override
  String noticeGoneBody(String device) {
    return 'Na urządzeniu $device: otwórz LocalSend, a potem wyślij ponownie.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff =>
      'Pozwól urządzeniom z aplikacją LocalSend wysyłać tutaj.';

  @override
  String get receiveStarting => 'Włączanie…';

  @override
  String receiveTimed(String alias, String time) {
    return 'Widoczne jako $alias · zostało $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return 'Widoczne jako $alias · zawsze włączone';
  }

  @override
  String get receiveCannotListen =>
      'Nie udało się uruchomić. Może to blokować zapora lub inna aplikacja.';

  @override
  String get receiveNoIdentity =>
      'Nie udało się przygotować tego urządzenia do LocalSend.';

  @override
  String get receiveTurnOn => 'Zezwól na 10 min';

  @override
  String get receiveTryAgain => 'Spróbuj ponownie';

  @override
  String get receiveStop => 'Zatrzymaj';

  @override
  String get settingsLocalSend => 'Współpracuj z LocalSend';

  @override
  String get settingsLocalSendBody =>
      'Wysyłaj pliki na urządzenia z aplikacją LocalSend i odbieraj od nich, gdy to włączysz. Każdy plik z LocalSend najpierw pyta o zgodę.';

  @override
  String get settingsReceiveAlways => 'Zawsze odbieraj z LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      'Utrzymuje to urządzenie widoczne dla urządzeń z LocalSend w Twojej sieci, także po ponownym uruchomieniu. Gdy wyłączone, jest widoczne przez 10 minut na Twoją prośbę.';

  @override
  String failureConnectionLost(String device) {
    return 'Połączenie z urządzeniem $device zostało przerwane. Na urządzeniu $device: wyślij ponownie.';
  }

  @override
  String failureQuickShare(String device) {
    return 'Coś poszło nie tak z urządzeniem $device. Na urządzeniu $device: wyślij ponownie.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. Musi pasować do PIN-u na urządzeniu $device.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'Kod $code. Musi być taki sam jak na $device.';
  }

  @override
  String noticeCode(String code) {
    return 'Kod $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return 'Sprawdź, czy $device pokazuje kod $code.';
  }

  @override
  String get pickerGuest => 'Ferret, niesparowane';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff =>
      'Pozwól telefonom z Androidem bez Ferret wysyłać tutaj.';

  @override
  String get quickShareFinishing => 'Już niewidoczne. Kończenie transferu…';

  @override
  String get quickShareCannotAdvertise =>
      'Nie udało się stać widocznym. Może to blokować zapora lub VPN.';

  @override
  String get quickShareTurnOn => 'Pokaż na 10 min';

  @override
  String get settingsQuickShare => 'Współpracuj z Quick Share';

  @override
  String get settingsQuickShareBody =>
      'Telefony z Androidem mogą wysyłać pliki na to urządzenie przez Quick Share, gdy je uwidocznisz. Każdy plik najpierw pyta o zgodę.';

  @override
  String get healthOk => 'Nic jeszcze nie wysłano';

  @override
  String healthArrive(String folder) {
    return 'Trafiają do: $folder';
  }

  @override
  String healthLastSent(String name) {
    return 'Urządzenie $name dostało ostatnią rzecz, którą wysłano';
  }

  @override
  String healthLastReceived(String name) {
    return 'Ostatnia rzecz od urządzenia $name dotarła';
  }

  @override
  String healthDeclinedThere(String name) {
    return 'Urządzenie $name odrzuciło ostatnią rzecz, którą wysłano';
  }

  @override
  String healthDeclinedHere(String name) {
    return 'Odrzucono ostatnią rzecz od urządzenia $name';
  }

  @override
  String healthCancelledThere(String name) {
    return 'Urządzenie $name anulowało ostatni transfer';
  }

  @override
  String get healthCancelledHere => 'Anulowano ostatni transfer';

  @override
  String healthNoAnswerThere(String name) {
    return 'Urządzenie $name nie odpowiedziało przy ostatnim wysyłaniu';
  }

  @override
  String healthNoAnswerHere(String name) {
    return 'Ostatnia rzecz od urządzenia $name nie została zaakceptowana na czas';
  }

  @override
  String get healthSendAgain => 'Wyślij pliki ponownie stąd.';

  @override
  String healthSendAgainThere(String name) {
    return 'Na urządzeniu $name: wyślij pliki ponownie.';
  }

  @override
  String summaryFolder(String folder) {
    return 'Do: $folder';
  }

  @override
  String get summaryOff => 'Wyłączone';

  @override
  String get summaryAlwaysReceives => 'Zawsze odbiera';

  @override
  String get summaryReceivingNow => 'Odbiera teraz';

  @override
  String get summaryReceivesOnAsk => 'Odbiera, gdy pozwolisz';

  @override
  String get summaryCannotReceive => 'Teraz nie może odbierać';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
      many: '$seconds s',
      few: '$seconds s',
      one: '$seconds s',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      many: '$minutes min',
      few: '$minutes min',
      one: '$minutes min',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godz.',
      many: '$hours godz.',
      few: '$hours godz.',
      one: '$hours godz.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      many: '$minutes min',
      few: '$minutes min',
      one: '$minutes min',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return 'Upuść pliki tutaj, aby wysłać je na urządzenie $device.';
  }

  @override
  String filesPickToSend(String device) {
    return 'Wybierz zdjęcia i pliki do wysłania na urządzenie $device.';
  }

  @override
  String get filesChoose => 'Wybierz pliki…';

  @override
  String filesOffline(String device) {
    return 'Brak połączenia z urządzeniem $device. Wyślij pliki, gdy znów będzie online.';
  }

  @override
  String get filesRecent => 'Wysłane i odebrane';

  @override
  String filesNone(String device) {
    return 'Tutaj pojawią się pliki, które wyślesz na urządzenie $device, i te, które wyśle ono Tobie.';
  }

  @override
  String get back => 'Wstecz';

  @override
  String progressWeak(String progress) {
    return 'Słabe połączenie · $progress';
  }

  @override
  String get actionTryAll => 'Spróbuj ponownie wszystkie';

  @override
  String failureFoldersUnsupported(String device) {
    return 'Ferret na urządzeniu $device jest za stary na foldery. Zaktualizuj go albo wyślij pliki.';
  }

  @override
  String get actionSendLoose => 'Wyślij pliki';

  @override
  String get filesChooseFolder => 'Wybierz folder…';

  @override
  String get sendFolder => 'Wyślij folder';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total pliku',
      many: '$total plików',
      few: '$total plików',
      one: '$total pliku',
    );
    return '$done z $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pominięto $count linku lub pliku specjalnego',
      many: 'Pominięto $count linków lub plików specjalnych',
      few: 'Pominięto $count linki lub pliki specjalne',
      one: 'Pominięto $count link lub plik specjalny',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'Pliki › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'tym iPadzie',
        'other': 'tym iPhonie',
      },
    );
    return 'Zostaw Ferret otwarty na $_temp0, dopóki wysyłają.';
  }

  @override
  String get heldTitle => 'Wysłać to, co przyszło, gdy Ferret był zablokowany?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gdy Ferret był zablokowany, udostępniono mu $count elementu.',
      many: 'Gdy Ferret był zablokowany, udostępniono mu $count elementów.',
      few: 'Gdy Ferret był zablokowany, udostępniono mu $count elementy.',
      one: 'Gdy Ferret był zablokowany, udostępniono mu $count element.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => 'Wyślij';

  @override
  String get heldDiscard => 'Odrzuć';
}
