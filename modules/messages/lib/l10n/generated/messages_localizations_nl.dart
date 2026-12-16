// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class MessagesLocalizationsNl extends MessagesLocalizations {
  MessagesLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get title => 'Berichten';

  @override
  String cardTitle(String phone) {
    return 'Berichten · $phone';
  }

  @override
  String get back => 'Terug';

  @override
  String get explainer =>
      'Lees en beantwoord je sms-berichten vanaf je computer.';

  @override
  String get explainerDetail =>
      'Ferret leest de berichten op deze telefoon en toont ze alleen op je eigen computers. Er verlaat niets je netwerk. Met Contacten krijgen gesprekken namen en foto’s.';

  @override
  String get rcsNote =>
      'Chats in Google Berichten (RCS, die met de typende puntjes) kunnen niet door andere apps worden gelezen. Ze komen nog wel als melding op je computer aan, en je kunt ze daar beantwoorden.';

  @override
  String get turnOn => 'Aanzetten';

  @override
  String get turnOff => 'Uitzetten';

  @override
  String get noTelephony =>
      'Dit apparaat kan geen sms-berichten versturen of ontvangen, dus er is niets te delen.';

  @override
  String get accessOff => 'Toegang tot sms staat uit';

  @override
  String get accessStillOff =>
      'Nog steeds uit. Sta Sms toe zodat Ferret je berichten kan lezen.';

  @override
  String get accessHowTo =>
      'Ferret heeft Sms nodig om berichten te lezen en te versturen, en Contacten om namen te tonen.';

  @override
  String get allowAccess => 'Toegang toestaan';

  @override
  String get accessBlocked =>
      'Android vraagt het niet nog een keer. Open de instellingen van Ferret, tik op Rechten en sta Sms en Contacten toe.';

  @override
  String get openAppSettings => 'Instellingen openen';

  @override
  String get openSettingsFailed =>
      'Kon Instellingen niet openen. Open zelf Android-instellingen → Apps → Ferret → Rechten.';

  @override
  String get accessOn =>
      'Je computers kunnen je berichten lezen en beantwoorden';

  @override
  String get contactsOff =>
      'Contacten staan uit, dus gesprekken tonen nummers in plaats van namen.';

  @override
  String get sendOff =>
      'Versturen staat uit, dus antwoorden vanaf je computer gaan niet de deur uit.';

  @override
  String get offerDescription =>
      'Lees en beantwoord berichten vanaf je computer.';

  @override
  String get phoneCardNeedsAccess =>
      'Berichten staan aan, maar Ferret kan de sms-berichten van deze telefoon nog niet lezen.';

  @override
  String get fix => 'Herstellen';

  @override
  String get setUp => 'Instellen';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelezen berichten',
      one: '1 ongelezen bericht',
      zero: 'Geen ongelezen berichten',
    );
    return '$_temp0';
  }

  @override
  String get open => 'Open';

  @override
  String get conversationsEmpty => 'Nog geen gesprekken.';

  @override
  String statusOffline(String name) {
    return '$name is offline. Je kunt bewaarde berichten lezen en antwoorden zodra het apparaat terug is.';
  }

  @override
  String statusChecking(String name) {
    return 'Verbinden met $name…';
  }

  @override
  String statusOff(String name) {
    return 'Berichten staan uit op $name. Op $name: Ferret → Meer doen → Berichten.';
  }

  @override
  String statusNoAccess(String name) {
    return 'Ferret op $name kan nog geen berichten lezen. Open Ferret op $name en sta Sms toe.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name heeft niet geantwoord. Open Ferret op $name en probeer het opnieuw.';
  }

  @override
  String get healthOk => 'Berichten en antwoorden';

  @override
  String healthOff(String name) {
    return 'Uit op $name';
  }

  @override
  String get healthNoAccess => 'Android heeft de toegang van Ferret uitgezet';

  @override
  String get healthChecking => 'Controleren…';

  @override
  String healthOffHelp(String name) {
    return 'Op $name: Ferret → Meer doen → Berichten.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return 'Open Ferret op $name en sta Sms toe.';
  }

  @override
  String get healthOffThisPhone => 'Uit op deze telefoon';

  @override
  String get healthOffThisPhoneHelp =>
      'Op deze telefoon: Instellingen → Naar je computer → Berichten.';

  @override
  String get settingsNeedsAccess => 'Toegang nodig';

  @override
  String settingsNeedsAccessOn(String name) {
    return 'Toegang nodig op $name';
  }

  @override
  String healthUnreachable(String name) {
    return '$name heeft niet geantwoord';
  }

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get syncing => 'Recente gesprekken synchroniseren…';

  @override
  String get loadingOlder => 'Oudere berichten laden…';

  @override
  String loadFailed(String name) {
    return 'Kon de berichten van $name niet laden.';
  }

  @override
  String get pickConversation => 'Kies een gesprek';

  @override
  String get composerHint => 'Bericht';

  @override
  String get send => 'Versturen';

  @override
  String composerOffline(String name) {
    return 'Antwoord zodra $name terug is.';
  }

  @override
  String composerGroup(String name) {
    return 'Groepsberichten hebben mms nodig, en dat kan alleen de berichten-app van $name versturen. Antwoord op $name.';
  }

  @override
  String composerNoSend(String name) {
    return 'Versturen staat uit op $name. Open Ferret op $name en sta Sms toe om vanaf hier te antwoorden.';
  }

  @override
  String get sending => 'Versturen…';

  @override
  String notSentBecause(String reason) {
    return 'Niet verstuurd. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name is niet verbonden.';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret mag op $name geen berichten versturen. Open Ferret op $name en sta Sms toe.';
  }

  @override
  String get outcomeNoRecipient =>
      'Dit gesprek heeft niemand om naar te versturen.';

  @override
  String outcomeGroup(String name) {
    return 'Groepsberichten kunnen alleen vanaf $name worden verstuurd.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name heeft geen bereik.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name heeft het niet op tijd bevestigd. Controleer het gesprek op $name voordat je het opnieuw verstuurt.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name kon het niet versturen. Verstuur het opnieuw, of verstuur het vanaf $name.';
  }

  @override
  String get retrySend => 'Opnieuw versturen';

  @override
  String get discard => 'Verwijderen';

  @override
  String get kindFailed => 'Niet afgeleverd';

  @override
  String get kindQueued => 'Wacht om te worden verstuurd';

  @override
  String get kindOutbox => 'Versturen…';

  @override
  String get photo => 'Foto';

  @override
  String get video => 'Video';

  @override
  String get audio => 'Audio';

  @override
  String get contactCard => 'Contact';

  @override
  String get attachment => 'Bijlage';

  @override
  String attachmentFrom(String name) {
    return '$name: Bijlage';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => 'Vandaag';

  @override
  String get yesterday => 'Gisteren';

  @override
  String get you => 'Jij';

  @override
  String imageFailed(String name) {
    return 'Kon de afbeelding van $name niet laden.';
  }

  @override
  String get rcsComputerNote =>
      'RCS-chats verschijnen hier niet. Ze komen binnen met de meldingen van je telefoon, waar je ze kunt beantwoorden.';

  @override
  String get replyAction => 'Beantwoorden';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return 'Nieuw bericht op $device';
  }

  @override
  String get markReadAction => 'Markeren als gelezen';

  @override
  String get replyFailedTitle => 'Antwoord niet verstuurd';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuw',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => 'Nieuwe berichten als melding tonen';

  @override
  String get notifyDetail =>
      'Met Beantwoorden, tenzij het gesprek hier al open is.';

  @override
  String get forgetHistory => 'Bewaarde berichten vergeten';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Ferret bewaart recente berichten op $_temp0, zodat ze te zien zijn terwijl de telefoon offline is.';
  }

  @override
  String get forgetConfirmTitle => 'Bewaarde berichten vergeten?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'deze Mac',
        'windows': 'deze pc',
        'other': 'deze computer',
      },
    );
    return 'Hiermee worden de berichten gewist die op $_temp0 zijn bewaard. Je telefoon houdt ze allemaal.';
  }

  @override
  String get forgetConfirm => 'Vergeten';

  @override
  String get cancel => 'Annuleren';

  @override
  String get searchHint => 'Zoek namen, nummers en berichten';

  @override
  String get searchNoMatch => 'Geen gesprekken gevonden.';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gesprekken op deze computer doorzocht.',
      one: '1 gesprek op deze computer doorzocht.',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'Verder terugzoeken';

  @override
  String get copyCode => 'Code kopiëren';

  @override
  String get codeCopied => 'Gekopieerd';
}
