// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ClipboardLocalizationsDe extends ClipboardLocalizations {
  ClipboardLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Zwischenablage';

  @override
  String sentTo(String devices) {
    return 'Gesendet an $devices';
  }

  @override
  String get sentNowhere => 'Hier kopiert, kein Gerät verbunden';

  @override
  String get sentWaiting => 'Warten auf die Verbindung eines Geräts';

  @override
  String sentWhenBack(String devices) {
    return 'An $devices gesendet, als es wieder da war';
  }

  @override
  String get skippedSensitive => 'Nicht synchronisiert: als privat markiert';

  @override
  String get skippedImagesOff =>
      'Nicht synchronisiert: Bilder sind ausgeschaltet';

  @override
  String get skippedTooLarge => 'Nicht synchronisiert: zu groß';

  @override
  String writeFailed(String device) {
    return 'Von $device, noch nicht in dieser Zwischenablage. Tippe auf „Kopieren“.';
  }

  @override
  String activityCopiedOn(String device) {
    return 'Auf $device kopiert';
  }

  @override
  String get activityNotSent => 'Zwischenablage nicht gesendet';

  @override
  String activityQuote(String text) {
    return '„$text“';
  }

  @override
  String get imageLabel => 'Bild';

  @override
  String get privateCleared => 'Privates Element, aus dem Speicher gelöscht';

  @override
  String get privateHidden => 'Privates Element';

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get sendClipboard => 'Zwischenablage senden';

  @override
  String get offerBackgroundSend =>
      'Sende, was du kopierst, von allein, auch im Hintergrund.';

  @override
  String get offerTurnOn => 'Einschalten';

  @override
  String get offerTile =>
      'Sende deine Zwischenablage mit einem Tippen über die Ferret-Kachel in den Schnelleinstellungen.';

  @override
  String get offerAddTile => 'Kachel hinzufügen';

  @override
  String get resultSent => 'Gesendet.';

  @override
  String get resultNothingToSend =>
      'Die Zwischenablage ist leer oder enthält etwas anderes als Text oder ein Bild.';

  @override
  String get resultDuplicate => 'Bereits gesendet.';

  @override
  String get resultSensitive =>
      'Nicht gesendet: Die App, aus der du kopiert hast, hat es als privat markiert. Schalte unter Einstellungen → Zwischenablage „Passwörter einbeziehen“ ein, um solche Inhalte zu senden.';

  @override
  String get resultImagesOff =>
      'Nicht gesendet: Bilder sind ausgeschaltet. Schalte unter Einstellungen → Zwischenablage „Bilder“ ein, um sie zu senden.';

  @override
  String get resultTooLarge => 'Nicht gesendet: Es ist größer als das Limit.';

  @override
  String get resultNoDevices =>
      'Kein Gerät ist verbunden. Öffne Ferret auf deinem anderen Gerät im selben Wi-Fi.';

  @override
  String get resultFailed =>
      'Deine Geräte waren nicht erreichbar. Prüfe, ob sie im selben Wi-Fi sind, und versuche es erneut.';

  @override
  String get summarySyncs => 'Synchronisiert von allein';

  @override
  String get summarySends => 'Sendet von allein';

  @override
  String get summaryByHand => 'Manuell senden';

  @override
  String get healthSyncs => 'Synchronisiert von allein';

  @override
  String get healthByHand => 'Manuell senden';

  @override
  String healthOnlyHereSends(String name) {
    return 'Sendet von allein. $name sendet manuell.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name sendet von allein. Von hier aus manuell senden.';
  }

  @override
  String healthUnsupported(String name) {
    return 'Auf $name ist ein Ferret-Update nötig';
  }

  @override
  String get settingsBackgroundSendLost =>
      'Das Senden im Hintergrund wurde gestoppt: Shizuku oder Root ist nicht mehr aktiv. Richte es unter Einstellungen → Steuerung → Power-ups erneut ein.';

  @override
  String get settingsAutoSend => 'Automatisch senden';

  @override
  String get settingsAutoSendBody =>
      'Sende, was du hier kopierst, an deine verbundenen Geräte.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'Dieses Tablet erlaubt',
        'other': 'Dieses Telefon erlaubt',
      },
    );
    return '$_temp0 das nur für Kopien, die in Ferret gemacht werden. Nutze für den Rest „Zwischenablage senden“.';
  }

  @override
  String get settingsBackgroundSend => 'Automatisch im Hintergrund senden';

  @override
  String get settingsBackgroundSendBody =>
      'Sende Text, den du in einer beliebigen App kopierst, auch wenn Ferret geschlossen ist. Nutzt dein Power-up (Shizuku oder Root). Bilder brauchen weiterhin „Zwischenablage senden“.';

  @override
  String get settingsWhyManual => 'Wozu „Zwischenablage senden“?';

  @override
  String get settingsWhyManualAndroid =>
      'Android erlaubt Apps nicht, deine Zwischenablage im Hintergrund zu lesen. Kopiere, und tippe dann in Ferret, in der Benachrichtigung oder in der Kachel der Schnelleinstellungen auf „Zwischenablage senden“.';

  @override
  String get settingsWhyManualIos =>
      'Das iPhone erlaubt Apps nur dann, die Zwischenablage zu lesen, wenn du es willst. Kopiere, und tippe dann auf „Zwischenablage senden“.';

  @override
  String get settingsBackgroundSendLocked =>
      'Braucht Shizuku oder Root. Richte eines davon unter Einstellungen → Steuerung → Power-ups ein.';

  @override
  String get settingsAutoReceive => 'Automatisch empfangen';

  @override
  String get settingsAutoReceiveBody =>
      'Lege, was deine Geräte senden, direkt in diese Zwischenablage. Wenn es aus ist, tippe neben dem Empfangenen auf „Kopieren“.';

  @override
  String get settingsImages => 'Bilder';

  @override
  String settingsImagesBody(int megabytes) {
    return 'Kopierte Bilder bis $megabytes MB synchronisieren.';
  }

  @override
  String get settingsSensitive => 'Passwörter einbeziehen';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min.',
    );
    return 'Standardmäßig aus: Kopierte Passwörter werden übersprungen. Wenn es an ist, werden sie synchronisiert und nach $_temp0 gelöscht.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente im Verlauf, nur im Speicher.',
      one: '1 Element im Verlauf, nur im Speicher.',
      zero: 'Der Verlauf ist leer. Er bleibt im Speicher, nie auf dem Datenträger.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => 'Verlauf löschen';

  @override
  String get settingsWhyManualWayland =>
      'Unter Wayland erfährt nur das Fenster im Vordergrund von einer neuen Kopie. GNOME bietet keinen Weg darum herum. Ferret sendet daher, was du kopiert hast, sobald sein Fenster wieder vorn ist, oder wenn du bei einem Gerät oder in der Taskleiste „Zwischenablage senden“ wählst. Installiere unter KDE Plasma und Sway wl-clipboard (ab Plasma 6.5 in Version 2.3 oder neuer), dann beobachtet Ferret von allein.';

  @override
  String get settingsAutoSendBodyWayland =>
      'Auf diesem Desktop werden Kopien gesendet, solange das Fenster von Ferret vorn ist. Nutze für den Rest „Zwischenablage senden“.';

  @override
  String get recentClips => 'Zuletzt kopiert';

  @override
  String get recentClipsMenu => 'Zuletzt kopiert …';

  @override
  String get recentClipsEmpty =>
      'Noch nichts kopiert. Was du hier oder auf deinen Geräten kopierst, erscheint hier.';

  @override
  String get recentClipsNote =>
      'Die letzten 20, im Speicher gehalten, bis Ferret beendet wird. Private Elemente erscheinen hier nie.';

  @override
  String recentClipsKeys(String keys) {
    return 'Öffne das in jeder App mit $keys.';
  }

  @override
  String recentFrom(String device) {
    return 'Von $device';
  }

  @override
  String get recentCopiedHere => 'Hier kopiert';

  @override
  String get recentHidden =>
      'Vorschauen von diesem Gerät sind hier ausgeblendet. Kopieren funktioniert weiterhin.';

  @override
  String get recentClipsDrag =>
      'Ziehe eines in eine beliebige App, um es dort abzulegen.';
}
