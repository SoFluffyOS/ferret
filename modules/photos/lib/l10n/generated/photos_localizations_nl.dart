// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class PhotosLocalizationsNl extends PhotosLocalizations {
  PhotosLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Foto’s';

  @override
  String get back => 'Terug';

  @override
  String get autoScreenshots => 'Nieuwe screenshots komen vanzelf binnen';

  @override
  String autoScreenshotsBody(String device) {
    return 'Elke screenshot die je op $device maakt, komt hier terecht zolang Ferret op beide draait.';
  }

  @override
  String get recent => 'Recent';

  @override
  String get select => 'Selecteren';

  @override
  String get cancel => 'Annuleren';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto’s bewaren',
      one: '1 foto bewaren',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Bewaren';

  @override
  String get saving => 'Bewaren…';

  @override
  String get openSaved => 'Open';

  @override
  String get revealSaved => 'Toon in map';

  @override
  String get revealSavedFinder => 'Toon in Finder';

  @override
  String get saved => 'Bewaard in je ontvangstmap.';

  @override
  String get saveFailed => 'Kon het niet bewaren. Probeer het opnieuw.';

  @override
  String limited(String device) {
    return '$device deelt alleen de foto’s die je hebt gekozen.';
  }

  @override
  String get allowMore => 'Meer foto’s toestaan';

  @override
  String loading(String device) {
    return 'Foto’s laden van $device…';
  }

  @override
  String offline(String device) {
    return '$device is offline. De foto’s verschijnen hier zodra het apparaat terug is.';
  }

  @override
  String unsupported(String device) {
    return '$device heeft een nieuwere versie van Ferret nodig om foto’s te delen.';
  }

  @override
  String failed(String device) {
    return '$device heeft niet geantwoord.';
  }

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String notAllowedTitle(String device) {
    return '$device deelt de foto’s hier nog niet';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Je foto’s blijven op de telefoon tot je het toestaat. Open op $device in Ferret $_temp0 en zet de fotoschakelaar aan onder Wat het mag gebruiken.';
  }

  @override
  String noPermissionTitle(String device) {
    return 'Ferret op $device kan nog geen foto’s zien';
  }

  @override
  String noPermissionBody(String device) {
    return 'De telefoon heeft Ferret geen toegang tot foto’s gegeven. Sta het toe op $device.';
  }

  @override
  String askOnDevice(String device) {
    return 'Vragen op $device';
  }

  @override
  String get askShort => 'Toegang vragen';

  @override
  String askedOnDevice(String device) {
    return 'Er wacht een melding op $device.';
  }

  @override
  String unavailableTitle(String device) {
    return 'Open Ferret op $device om foto’s te zien';
  }

  @override
  String unavailableBody(String device) {
    return '$device deelt foto’s alleen zolang Ferret erop open is.';
  }

  @override
  String empty(String device) {
    return 'Nog geen foto’s op $device.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Foto’s van $device zijn nu verborgen op $_temp0.';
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
      other: '$count foto’s van $device bewaren',
      one: 'Een foto van $device bewaren',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto’s van $device bewaard',
      one: 'Een foto van $device bewaard',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return 'Screenshot van $device';
  }

  @override
  String activityFailed(String device) {
    return 'Kon de foto’s van $device niet bewaren';
  }

  @override
  String get activityInFolder => 'In je ontvangstmap';

  @override
  String failOffline(String device) {
    return '$device is offline gegaan.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return '$device deelt geen foto’s met $_temp0.';
  }

  @override
  String failNoPermission(String device) {
    return 'Ferret op $device kan geen foto’s lezen.';
  }

  @override
  String failMissing(String device) {
    return 'Die foto’s staan niet meer op $device.';
  }

  @override
  String get failOther => 'De overdracht is gestopt. Probeer het opnieuw.';

  @override
  String permissionLabel(String device) {
    return '$device je foto’s laten zien';
  }

  @override
  String permissionDetail(String device) {
    return 'Recente foto’s en screenshots, zolang Ferret draait. $device kan kijken en bewaren, nooit verwijderen.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret ziet alleen de foto’s die je hebt gekozen. Wijzig dat in Instellingen, Foto’s.';

  @override
  String get permissionDetailDenied =>
      'Toegang tot foto’s staat uit voor Ferret. Zet het aan in Instellingen, Foto’s.';

  @override
  String noticeAskTitle(String device) {
    return '$device wil je foto’s zien';
  }

  @override
  String get noticeAskBody => 'Tik om te kiezen wat het mag zien.';

  @override
  String get settingsFull => 'Ferret kan al je foto’s zien.';

  @override
  String get settingsLimited =>
      'Ferret ziet alleen de foto’s die je hebt gekozen.';

  @override
  String get settingsDenied => 'Toegang tot foto’s staat uit voor Ferret.';

  @override
  String get settingsNotAsked =>
      'Ferret vraagt om toegang tot foto’s als je foto’s met een computer deelt.';

  @override
  String get settingsUnavailable => 'Foto’s kunnen nu niet worden gelezen.';

  @override
  String get allowPhotos => 'Foto’s toestaan';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get settingsPerDevice =>
      'Kies welke computers je foto’s zien op de pagina van elke computer, onder Wat het mag gebruiken. Hiervandaan wordt nooit iets verwijderd.';

  @override
  String settingsSharing(String devices) {
    return 'Gedeeld met: $devices';
  }

  @override
  String get settingsSharingNone => 'Met geen enkele computer gedeeld.';

  @override
  String get dragHint =>
      'Sleep een foto naar een app om hem daar neer te zetten.';
}
