import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'media_localizations_de.dart';
import 'media_localizations_en.dart';
import 'media_localizations_es.dart';
import 'media_localizations_fr.dart';
import 'media_localizations_id.dart';
import 'media_localizations_it.dart';
import 'media_localizations_ja.dart';
import 'media_localizations_ko.dart';
import 'media_localizations_nl.dart';
import 'media_localizations_pl.dart';
import 'media_localizations_pt.dart';
import 'media_localizations_ru.dart';
import 'media_localizations_th.dart';
import 'media_localizations_tr.dart';
import 'media_localizations_uk.dart';
import 'media_localizations_vi.dart';
import 'media_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of MediaLocalizations
/// returned by `MediaLocalizations.of(context)`.
///
/// Applications need to include `MediaLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/media_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: MediaLocalizations.localizationsDelegates,
///   supportedLocales: MediaLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the MediaLocalizations.supportedLocales
/// property.
abstract class MediaLocalizations {
  MediaLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static MediaLocalizations of(BuildContext context) {
    return Localizations.of<MediaLocalizations>(context, MediaLocalizations)!;
  }

  static const LocalizationsDelegate<MediaLocalizations> delegate =
      _MediaLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// Name of the feature that shows and controls what plays on your devices
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get title;

  /// No description provided for @nowPlayingOn.
  ///
  /// In en, this message translates to:
  /// **'Now playing on {device}'**
  String nowPlayingOn(String device);

  /// No description provided for @pausedOn.
  ///
  /// In en, this message translates to:
  /// **'Paused on {device}'**
  String pausedOn(String device);

  /// No description provided for @playerOn.
  ///
  /// In en, this message translates to:
  /// **'{app} on {device}'**
  String playerOn(String app, String device);

  /// No description provided for @settingsPauseOnCall.
  ///
  /// In en, this message translates to:
  /// **'Pause during calls'**
  String get settingsPauseOnCall;

  /// No description provided for @settingsPauseOnCallBody.
  ///
  /// In en, this message translates to:
  /// **'Pauses what plays on this device while a call rings or goes on, and plays it again after.'**
  String get settingsPauseOnCallBody;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// Media control: next track
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Media control: previous track
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @continueHere.
  ///
  /// In en, this message translates to:
  /// **'Continue here'**
  String get continueHere;

  /// No description provided for @continueOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening…'**
  String get continueOpening;

  /// No description provided for @continueFromStart.
  ///
  /// In en, this message translates to:
  /// **'Opens from the start'**
  String get continueFromStart;

  /// No description provided for @continueNoLink.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be opened here. {app} didn\'t share a link to it.'**
  String continueNoLink(String app);

  /// No description provided for @continueOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'No app here could open it. It keeps playing on {device}.'**
  String continueOpenFailed(String device);

  /// No description provided for @playerGone.
  ///
  /// In en, this message translates to:
  /// **'That player closed on {device}.'**
  String playerGone(String device);

  /// No description provided for @deviceUnreachable.
  ///
  /// In en, this message translates to:
  /// **'{device} didn\'t answer. On {device}: open Ferret, then try again.'**
  String deviceUnreachable(String device);

  /// No description provided for @deviceNotSharing.
  ///
  /// In en, this message translates to:
  /// **'{device} stopped sharing its media. On {device}: Settings → Continue & media → Share my media.'**
  String deviceNotSharing(String device);

  /// No description provided for @commandUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This player can\'t do that.'**
  String get commandUnsupported;

  /// No description provided for @commandFailed.
  ///
  /// In en, this message translates to:
  /// **'The player on {device} didn\'t respond. Try again.'**
  String commandFailed(String device);

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @settingsShare.
  ///
  /// In en, this message translates to:
  /// **'Share my media'**
  String get settingsShare;

  /// No description provided for @settingsShareBody.
  ///
  /// In en, this message translates to:
  /// **'Your other devices see what plays here and can control it.'**
  String get settingsShareBody;

  /// No description provided for @settingsShowRemote.
  ///
  /// In en, this message translates to:
  /// **'Show media from other devices'**
  String get settingsShowRemote;

  /// No description provided for @settingsShowRemoteBody.
  ///
  /// In en, this message translates to:
  /// **'What plays on your other devices, with controls and Continue here.'**
  String get settingsShowRemoteBody;

  /// No description provided for @summaryShowsAndShares.
  ///
  /// In en, this message translates to:
  /// **'Shows and shares what plays'**
  String get summaryShowsAndShares;

  /// No description provided for @summaryShows.
  ///
  /// In en, this message translates to:
  /// **'Shows what your devices play'**
  String get summaryShows;

  /// No description provided for @summaryShares.
  ///
  /// In en, this message translates to:
  /// **'Shares what plays here'**
  String get summaryShares;

  /// No description provided for @summaryOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get summaryOff;

  /// No description provided for @healthUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Needs a Ferret update on {name}'**
  String healthUnsupported(String name);

  /// Health line: the other device shares what it plays with this one
  ///
  /// In en, this message translates to:
  /// **'Shares what\'s playing.'**
  String get healthShowsTheirs;

  /// No description provided for @healthNothingPlaying.
  ///
  /// In en, this message translates to:
  /// **'Nothing playing right now'**
  String get healthNothingPlaying;

  /// No description provided for @healthSharesMine.
  ///
  /// In en, this message translates to:
  /// **'{name} sees what plays on {here, select, macos{this Mac} android{this phone} ios{this iPhone} windows{this PC} tablet{this tablet} other{this computer}}.'**
  String healthSharesMine(String name, String here);

  /// No description provided for @healthShowsAndShares.
  ///
  /// In en, this message translates to:
  /// **'Shares what\'s playing. {name} sees what plays on {here, select, macos{this Mac} android{this phone} ios{this iPhone} windows{this PC} tablet{this tablet} other{this computer}}.'**
  String healthShowsAndShares(String name, String here);

  /// No description provided for @healthLostAccess.
  ///
  /// In en, this message translates to:
  /// **'Ferret can\'t see what plays on {here, select, macos{this Mac} android{this phone} ios{this iPhone} windows{this PC} tablet{this tablet} other{this computer}}'**
  String healthLostAccess(String here);

  /// No description provided for @healthOffHere.
  ///
  /// In en, this message translates to:
  /// **'Off on {here, select, macos{this Mac} android{this phone} ios{this iPhone} windows{this PC} tablet{this tablet} other{this computer}}'**
  String healthOffHere(String here);

  /// No description provided for @healthNotShared.
  ///
  /// In en, this message translates to:
  /// **'Not shared from {here, select, macos{this Mac} android{this phone} ios{this iPhone} windows{this PC} tablet{this tablet} other{this computer}}'**
  String healthNotShared(String here);

  /// No description provided for @healthShowHelp.
  ///
  /// In en, this message translates to:
  /// **'Settings → Continue & media → Show media from other devices'**
  String get healthShowHelp;

  /// No description provided for @healthShareHelp.
  ///
  /// In en, this message translates to:
  /// **'Settings → Continue & media → Share my media'**
  String get healthShareHelp;

  /// No description provided for @accessAndroid.
  ///
  /// In en, this message translates to:
  /// **'Ferret needs Notification access to see what plays on {here, select, tablet{this tablet} other{this phone}}. It only reads media controls here.'**
  String accessAndroid(String here);

  /// No description provided for @accessMacos.
  ///
  /// In en, this message translates to:
  /// **'macOS asks once to let Ferret control Music and Spotify.'**
  String get accessMacos;

  /// No description provided for @accessDenied.
  ///
  /// In en, this message translates to:
  /// **'Ferret can\'t control Music or Spotify yet. Allow it in System Settings, Privacy & Security, Automation.'**
  String get accessDenied;

  /// No description provided for @accessAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get accessAllow;

  /// No description provided for @accessOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get accessOpenSettings;

  /// No description provided for @accessCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get accessCheckAgain;

  /// No description provided for @limitMacos.
  ///
  /// In en, this message translates to:
  /// **'On a Mac, Ferret sees Music and Spotify. macOS doesn\'t let apps see other players.'**
  String get limitMacos;

  /// No description provided for @limitIos.
  ///
  /// In en, this message translates to:
  /// **'{here, select, tablet{iPad} other{iPhone}} doesn\'t let apps see what other apps play. You can still see and control media on your other devices.'**
  String limitIos(String here);

  /// No description provided for @limitWindows.
  ///
  /// In en, this message translates to:
  /// **'Ferret sees players that show in the Windows media controls. Volume stays on this PC.'**
  String get limitWindows;

  /// No description provided for @limitLinux.
  ///
  /// In en, this message translates to:
  /// **'Ferret sees players that support MPRIS, which most Linux players do.'**
  String get limitLinux;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Short button on a device's page that opens the controls for what plays there; the full sentence is controlMediaOn
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlayingShort;

  /// No description provided for @controlMediaOn.
  ///
  /// In en, this message translates to:
  /// **'Control what plays on {device}'**
  String controlMediaOn(String device);
}

class _MediaLocalizationsDelegate
    extends LocalizationsDelegate<MediaLocalizations> {
  const _MediaLocalizationsDelegate();

  @override
  Future<MediaLocalizations> load(Locale locale) {
    return SynchronousFuture<MediaLocalizations>(
      lookupMediaLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_MediaLocalizationsDelegate old) => false;
}

MediaLocalizations lookupMediaLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return MediaLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return MediaLocalizationsDe();
    case 'en':
      return MediaLocalizationsEn();
    case 'es':
      return MediaLocalizationsEs();
    case 'fr':
      return MediaLocalizationsFr();
    case 'id':
      return MediaLocalizationsId();
    case 'it':
      return MediaLocalizationsIt();
    case 'ja':
      return MediaLocalizationsJa();
    case 'ko':
      return MediaLocalizationsKo();
    case 'nl':
      return MediaLocalizationsNl();
    case 'pl':
      return MediaLocalizationsPl();
    case 'pt':
      return MediaLocalizationsPt();
    case 'ru':
      return MediaLocalizationsRu();
    case 'th':
      return MediaLocalizationsTh();
    case 'tr':
      return MediaLocalizationsTr();
    case 'uk':
      return MediaLocalizationsUk();
    case 'vi':
      return MediaLocalizationsVi();
    case 'zh':
      return MediaLocalizationsZh();
  }

  throw FlutterError(
    'MediaLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
