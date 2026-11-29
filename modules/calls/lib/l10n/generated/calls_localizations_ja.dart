// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class CallsLocalizationsJa extends CallsLocalizations {
  CallsLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '通話';

  @override
  String get back => '戻る';

  @override
  String get unknownCaller => '不明な発信者';

  @override
  String incomingOn(String device) {
    return '$deviceに着信中';
  }

  @override
  String callingOn(String device) {
    return '$deviceから発信中';
  }

  @override
  String onCallOn(String device) {
    return '$deviceで通話中';
  }

  @override
  String onHoldOn(String device) {
    return '$deviceで保留中';
  }

  @override
  String get answer => '応答';

  @override
  String get decline => '拒否';

  @override
  String get hangUp => '通話を終了';

  @override
  String activityRinging(String caller, String device) {
    return '$callerから$deviceに着信中';
  }

  @override
  String activityOnCall(String caller) {
    return '$callerと通話中';
  }

  @override
  String activityDialing(String caller) {
    return '$callerに発信中';
  }

  @override
  String activityOnHold(String caller) {
    return '$callerと保留中';
  }

  @override
  String get silence => '消音';

  @override
  String get silenced => '着信音を消しました';

  @override
  String audioStays(String device) {
    return '今のところ音声は$deviceに残ります。$deviceまたはヘッドセットで話してください。';
  }

  @override
  String get outcomeNoCall => 'その通話はすでに終了しています。';

  @override
  String outcomeDisabled(String device) {
    return '$deviceでは通話がオフです。$deviceで「Ferret」→「もっと便利に」→「通話」を開いてください。';
  }

  @override
  String outcomePermission(String device) {
    return '$deviceでまだ許可されていません。$deviceで「Ferret」→「設定」→「パソコン向け」を開き、「通話」で許可してください。';
  }

  @override
  String outcomeUnsupported(String device) {
    return '$deviceの Android バージョンでは対応していません。';
  }

  @override
  String get outcomeInvalidNumber => '電話番号として正しくないようです。';

  @override
  String outcomeFailed(String device) {
    return '$deviceで実行できませんでした。$deviceで直接お試しください。';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$deviceから応答がありません。接続されているか確認してください。';
  }

  @override
  String noticeIncomingBody(String device) {
    return '着信 · $device';
  }

  @override
  String privateCallCover(String device) {
    return '$deviceで通話中';
  }

  @override
  String get noticeMissedTitle => '不在着信';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => '発信…';

  @override
  String dialerTitle(String device) {
    return '$deviceから発信';
  }

  @override
  String get numberLabel => '電話番号';

  @override
  String get numberHint => '発信する番号を入力';

  @override
  String get call => '発信';

  @override
  String callStarted(String device) {
    return '$deviceが発信中です。今のところ音声は$deviceに残ります。';
  }

  @override
  String get dialSection => '新規発信';

  @override
  String get recentCalls => '最近の通話';

  @override
  String get recentEmpty => '最近の通話はありません。';

  @override
  String get recentLoading => '最近の通話を読み込み中…';

  @override
  String logUnreachable(String device) {
    return '$deviceから応答がありません。接続されているか確認してください。';
  }

  @override
  String logPermission(String device) {
    return '$deviceで Ferret が通話履歴の読み取りを許可されていません。$deviceで「Ferret」→「設定」→「パソコン向け」を開き、「通話」の「通話履歴」を許可してください。';
  }

  @override
  String logDisabled(String device) {
    return '$deviceでは通話がオフです。$deviceで「Ferret」→「もっと便利に」→「通話」を開いてください。';
  }

  @override
  String get retry => '再試行';

  @override
  String get typeIncoming => '着信';

  @override
  String get typeOutgoing => '発信';

  @override
  String get typeMissed => '不在着信';

  @override
  String get typeRejected => '拒否';

  @override
  String get privateNumber => '非通知';

  @override
  String get explainer => '誰からの電話かを確認して、パソコンから応答できます。';

  @override
  String get explainerDetail =>
      'Android から「電話」「通話履歴」「連絡先」へのアクセスを求められます。通話の情報は、ペアリングした自分のデバイスにだけ送られます。今のところ音声はこのスマートフォンに残ります。';

  @override
  String get turnOn => 'オンにする';

  @override
  String get turnOff => 'オフにする';

  @override
  String get setUp => '設定する';

  @override
  String get fix => '修復';

  @override
  String get phoneHomePaused => '通話はオンですが、Ferret はまだこのスマートフォンの通話を確認できません。';

  @override
  String get permissionOff => 'Ferret がまだ通話を確認できません';

  @override
  String get permissionStillOff =>
      'まだオフです。Android からは再度確認されないため、アプリの設定で許可してください。';

  @override
  String get permissionHowTo => '「電話」を許可すると、着信があったときに Ferret がパソコンへ知らせられます。';

  @override
  String get permissionHowToSettings =>
      'アプリの設定で「権限」→「電話」→「許可」の順に開いてください。「通話履歴」と「連絡先」も同じように許可します。';

  @override
  String get allow => 'アクセスを許可';

  @override
  String get allowRest => '残りを許可';

  @override
  String get openSettings => 'アプリの設定を開く';

  @override
  String get openSettingsFailed =>
      '設定を開けませんでした。Android の「設定」→「アプリ」→「Ferret」→「権限」を開いてください。';

  @override
  String get ready => 'パソコンからこのスマートフォンの通話を確認できます';

  @override
  String get capNumbers => '発信者と最近の通話';

  @override
  String get capContacts => '名前と写真';

  @override
  String get capAnswer => '応答、拒否、通話の終了';

  @override
  String get capDial => 'パソコンから発信';

  @override
  String get audioOnPhone => '今のところ通話の音声はこのスマートフォンに残ります。';

  @override
  String get showIncoming => '着信を表示';

  @override
  String get showIncomingDetail => 'スマートフォンに着信があると、「応答」と「拒否」付きの通知を表示します。';

  @override
  String get settingsAudio =>
      '今のところ通話の音声はスマートフォンに残ります。Ferret が応答し、スマートフォンまたはヘッドセットで話します。';

  @override
  String healthNoAnswer(String device) {
    return '$deviceから応答がありません';
  }

  @override
  String healthOff(String device) {
    return '$deviceではオフです';
  }

  @override
  String get healthNeedsPermission => 'Android が Ferret のアクセスをオフにしました';

  @override
  String healthLimited(String device) {
    return '通話を表示します。応答は$deviceで';
  }

  @override
  String get healthOk => '応答と拒否ができます';

  @override
  String get healthChecking => '確認中…';

  @override
  String healthOffHelp(String device) {
    return '$deviceで「Ferret」→「もっと便利に」→「通話」を開いてください。';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '$deviceで Ferret を開き、「修復」をタップしてください。';
  }

  @override
  String get healthLocalOffHelp => 'このスマートフォンで「設定」→「パソコン向け」→「通話」を開いてください。';

  @override
  String healthLocalPushFailedHelp(String device) {
    return '$deviceで Ferret を開いてください。次の通話から表示されます。';
  }

  @override
  String get settingsNeedsAccess => 'アクセスが必要';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$deviceでアクセスが必要';
  }

  @override
  String get healthLocalOff => 'このスマートフォンではオフです';

  @override
  String get healthLocalNeedsPermission => 'Android が Ferret のアクセスをオフにしました';

  @override
  String healthLocalPushFailed(String device) {
    return '直前の通話が$deviceに届きませんでした';
  }

  @override
  String healthLocalOk(String device) {
    return '$deviceからこのスマートフォンの通話を確認できます';
  }

  @override
  String get callBack => 'かけ直す';
}
