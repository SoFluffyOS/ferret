// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class PhotosLocalizationsDe extends PhotosLocalizations {
  PhotosLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Fotos';

  @override
  String get back => 'Zurück';

  @override
  String get autoScreenshots => 'Neue Screenshots kommen von allein an';

  @override
  String autoScreenshotsBody(String device) {
    return 'Jeder Screenshot, den du auf $device machst, landet hier, solange Ferret auf beiden läuft.';
  }

  @override
  String get recent => 'Neueste';

  @override
  String get select => 'Auswählen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos speichern',
      one: '1 Foto speichern',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Speichern';

  @override
  String get saving => 'Wird gespeichert …';

  @override
  String get openSaved => 'Öffnen';

  @override
  String get revealSaved => 'Im Ordner anzeigen';

  @override
  String get revealSavedFinder => 'Im Finder anzeigen';

  @override
  String get saved => 'In deinem Ordner für empfangene Dateien gespeichert.';

  @override
  String get saveFailed =>
      'Es konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String limited(String device) {
    return '$device teilt nur die Fotos, die du ausgewählt hast.';
  }

  @override
  String get allowMore => 'Mehr Fotos erlauben';

  @override
  String loading(String device) {
    return 'Fotos von $device werden geladen …';
  }

  @override
  String offline(String device) {
    return '$device ist offline. Seine Fotos erscheinen hier, sobald es wieder da ist.';
  }

  @override
  String unsupported(String device) {
    return '$device braucht ein neueres Ferret, um Fotos zu teilen.';
  }

  @override
  String failed(String device) {
    return '$device hat nicht geantwortet.';
  }

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String notAllowedTitle(String device) {
    return '$device teilt seine Fotos hier noch nicht';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Deine Fotos bleiben auf dem Telefon, bis du es erlaubst. Öffne auf $device in Ferret $_temp0 und schalte unter „Was es nutzen kann“ den Schalter für Fotos ein.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret auf $device sieht noch keine Fotos';
  }

  @override
  String noPermissionBody(String device) {
    return 'Das Telefon hat Ferret keinen Zugriff auf Fotos gegeben. Erlaube ihn auf $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Auf $device fragen';
  }

  @override
  String get askShort => 'Zugriff anfragen';

  @override
  String askedOnDevice(String device) {
    return 'Auf $device wartet eine Mitteilung.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Öffne Ferret auf $device, um Fotos zu sehen';
  }

  @override
  String unavailableBody(String device) {
    return '$device teilt Fotos nur, solange Ferret darauf geöffnet ist.';
  }

  @override
  String empty(String device) {
    return 'Noch keine Fotos auf $device.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return 'Fotos von $device sind gerade auf $_temp0 ausgeblendet.';
  }

  @override
  String kindPhoto(String date) {
    return 'Foto, $date';
  }

  @override
  String kindScreenshot(String date) {
    return 'Screenshot, $date';
  }

  @override
  String kindVideo(String date) {
    return 'Video, $date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos von $device werden gespeichert',
      one: 'Ein Foto von $device wird gespeichert',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos von $device gespeichert',
      one: 'Ein Foto von $device gespeichert',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Screenshot von $device';
  }

  @override
  String activityFailed(String device) {
    return 'Fotos von $device konnten nicht gespeichert werden';
  }

  @override
  String get activityInFolder => 'In deinem Ordner für empfangene Dateien';

  @override
  String failOffline(String device) {
    return '$device ist offline gegangen.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'diesem Mac',
        'windows': 'diesem PC',
        'other': 'diesem Computer',
      },
    );
    return '$device teilt keine Fotos mit $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret auf $device kann keine Fotos lesen.';
  }

  @override
  String failMissing(String device) {
    return 'Diese Fotos sind nicht mehr auf $device.';
  }

  @override
  String get failOther => 'Die Übertragung wurde gestoppt. Versuche es erneut.';

  @override
  String permissionLabel(String device) {
    return '$device deine Fotos sehen lassen';
  }

  @override
  String permissionDetail(String device) {
    return 'Neueste Fotos und Screenshots, solange Ferret läuft. $device kann sie ansehen und speichern, aber nie löschen.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret sieht nur die Fotos, die du ausgewählt hast. Ändere das unter Einstellungen → Fotos.';

  @override
  String get permissionDetailDenied =>
      'Der Zugriff auf Fotos ist für Ferret aus. Schalte ihn unter Einstellungen → Fotos ein.';

  @override
  String noticeAskTitle(String device) {
    return '$device möchte deine Fotos sehen';
  }

  @override
  String get noticeAskBody => 'Tippe, um auszuwählen, was es sehen darf.';

  @override
  String get settingsFull => 'Ferret kann alle deine Fotos sehen.';

  @override
  String get settingsLimited =>
      'Ferret sieht nur die Fotos, die du ausgewählt hast.';

  @override
  String get settingsDenied => 'Der Zugriff auf Fotos ist für Ferret aus.';

  @override
  String get settingsNotAsked =>
      'Ferret fragt nach dem Zugriff auf Fotos, wenn du Fotos mit einem Computer teilst.';

  @override
  String get settingsUnavailable => 'Fotos können gerade nicht gelesen werden.';

  @override
  String get allowPhotos => 'Fotos erlauben';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get settingsPerDevice =>
      'Wähle auf der Seite jedes Computers unter „Was es nutzen kann“, welche Computer deine Fotos sehen. Von hier aus wird nie etwas gelöscht.';

  @override
  String settingsSharing(String devices) {
    return 'Geteilt mit: $devices';
  }

  @override
  String get settingsSharingNone => 'Mit keinem Computer geteilt.';

  @override
  String get dragHint =>
      'Ziehe ein Foto in eine beliebige App, um es dort abzulegen.';
}
