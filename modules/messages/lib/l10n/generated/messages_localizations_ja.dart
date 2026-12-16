// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class MessagesLocalizationsJa extends MessagesLocalizations {
  MessagesLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'メッセージ';

  @override
  String cardTitle(String phone) {
    return 'メッセージ · $phone';
  }

  @override
  String get back => '戻る';

  @override
  String get explainer => 'パソコンからメッセージを読んで返信できます。';

  @override
  String get explainerDetail =>
      'Ferret はこのスマートフォンのメッセージを読み取り、自分のパソコンにだけ表示します。ネットワークの外には出ません。連絡先を使うと、会話に名前と写真が表示されます。';

  @override
  String get rcsNote =>
      'Google メッセージのチャット（RCS。入力中のドットが表示されるもの）は、ほかのアプリから読み取れません。通知としてはパソコンに届くので、そこから返信できます。';

  @override
  String get turnOn => 'オンにする';

  @override
  String get turnOff => 'オフにする';

  @override
  String get noTelephony => 'このデバイスはメッセージを送受信できないため、共有するものがありません。';

  @override
  String get accessOff => 'SMS へのアクセスがオフです';

  @override
  String get accessStillOff => 'まだオフです。Ferret がメッセージを読み取れるよう、SMS を許可してください。';

  @override
  String get accessHowTo => 'メッセージの読み取りと送信には SMS、名前の表示には連絡先へのアクセスが必要です。';

  @override
  String get allowAccess => 'アクセスを許可';

  @override
  String get accessBlocked =>
      'Android からは再度確認されません。Ferret の設定を開き、「権限」をタップして、SMS と連絡先を許可してください。';

  @override
  String get openAppSettings => '設定を開く';

  @override
  String get openSettingsFailed =>
      '設定を開けませんでした。Android の「設定」→「アプリ」→「Ferret」→「権限」を開いてください。';

  @override
  String get accessOn => 'パソコンからメッセージを読んで返信できます';

  @override
  String get contactsOff => '連絡先がオフのため、会話には名前ではなく番号が表示されます。';

  @override
  String get sendOff => '送信がオフのため、パソコンからの返信は送信されません。';

  @override
  String get offerDescription => 'パソコンからメッセージを読んで返信できます。';

  @override
  String get phoneCardNeedsAccess =>
      'メッセージはオンですが、Ferret はまだこのスマートフォンのメッセージを読み取れません。';

  @override
  String get fix => '修復';

  @override
  String get setUp => '設定する';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未読のメッセージ$count件',
      zero: '未読のメッセージはありません',
    );
    return '$_temp0';
  }

  @override
  String get open => '開く';

  @override
  String get conversationsEmpty => 'まだ会話はありません。';

  @override
  String statusOffline(String name) {
    return '$nameはオフラインです。保存済みのメッセージは読めます。返信は、$nameが戻ってから送信できます。';
  }

  @override
  String statusChecking(String name) {
    return '$nameに接続中…';
  }

  @override
  String statusOff(String name) {
    return '$nameではメッセージがオフです。$nameで「Ferret」→「もっと便利に」→「メッセージ」を開いてください。';
  }

  @override
  String statusNoAccess(String name) {
    return '$nameの Ferret はまだメッセージを読み取れません。$nameで Ferret を開いて、SMS を許可してください。';
  }

  @override
  String statusUnreachable(String name) {
    return '$nameから応答がありません。$nameで Ferret を開いてから、もう一度お試しください。';
  }

  @override
  String get healthOk => 'メッセージと返信';

  @override
  String healthOff(String name) {
    return '$nameではオフです';
  }

  @override
  String get healthNoAccess => 'Android が Ferret のアクセスをオフにしました';

  @override
  String get healthChecking => '確認中…';

  @override
  String healthOffHelp(String name) {
    return '$nameで「Ferret」→「もっと便利に」→「メッセージ」を開いてください。';
  }

  @override
  String healthNoAccessHelp(String name) {
    return '$nameで Ferret を開いて、SMS を許可してください。';
  }

  @override
  String get healthOffThisPhone => 'このスマートフォンではオフです';

  @override
  String get healthOffThisPhoneHelp =>
      'このスマートフォンで「設定」→「パソコン向け」→「メッセージ」を開いてください。';

  @override
  String get settingsNeedsAccess => 'アクセスが必要';

  @override
  String settingsNeedsAccessOn(String name) {
    return '$nameでアクセスが必要';
  }

  @override
  String healthUnreachable(String name) {
    return '$nameから応答がありません';
  }

  @override
  String get retry => '再試行';

  @override
  String get syncing => '最近の会話を同期中…';

  @override
  String get loadingOlder => '以前のメッセージを読み込み中…';

  @override
  String loadFailed(String name) {
    return '$nameのメッセージを読み込めませんでした。';
  }

  @override
  String get pickConversation => '会話を選択';

  @override
  String get composerHint => 'メッセージ';

  @override
  String get send => '送信';

  @override
  String composerOffline(String name) {
    return '$nameが戻ってから返信できます。';
  }

  @override
  String composerGroup(String name) {
    return 'グループメッセージには MMS が必要で、送信できるのは$nameのメッセージアプリだけです。$nameで返信してください。';
  }

  @override
  String composerNoSend(String name) {
    return '$nameでは送信がオフです。ここから返信するには、$nameで Ferret を開いて SMS を許可してください。';
  }

  @override
  String get sending => '送信中…';

  @override
  String notSentBecause(String reason) {
    return '送信できませんでした。$reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$nameに接続されていません。';
  }

  @override
  String outcomeNoAccess(String name) {
    return '$nameで Ferret にメッセージの送信が許可されていません。$nameで Ferret を開いて、SMS を許可してください。';
  }

  @override
  String get outcomeNoRecipient => 'この会話には送信先がありません。';

  @override
  String outcomeGroup(String name) {
    return 'グループメッセージは$nameからのみ送信できます。';
  }

  @override
  String outcomeNoService(String name) {
    return '$nameは圏外です。';
  }

  @override
  String outcomeTimeout(String name) {
    return '$nameから時間内に確認が取れませんでした。もう一度送信する前に、$nameで会話を確認してください。';
  }

  @override
  String outcomeFailed(String name) {
    return '$nameで送信できませんでした。もう一度送信するか、$nameから送信してください。';
  }

  @override
  String get retrySend => 'もう一度送信';

  @override
  String get discard => '破棄';

  @override
  String get kindFailed => '未配信';

  @override
  String get kindQueued => '送信待ち';

  @override
  String get kindOutbox => '送信中…';

  @override
  String get photo => '写真';

  @override
  String get video => 'ビデオ';

  @override
  String get audio => 'オーディオ';

  @override
  String get contactCard => '連絡先';

  @override
  String get attachment => '添付ファイル';

  @override
  String attachmentFrom(String name) {
    return '$name: 添付ファイル';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String get you => '自分';

  @override
  String imageFailed(String name) {
    return '$nameの画像を読み込めませんでした。';
  }

  @override
  String get rcsComputerNote =>
      'RCS のチャットはここに表示されません。スマートフォンの通知として届き、そこから返信できます。';

  @override
  String get replyAction => '返信';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return '$deviceに新着メッセージ';
  }

  @override
  String get markReadAction => '既読にする';

  @override
  String get replyFailedTitle => '返信を送信できませんでした';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新着$count件',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => '新着メッセージを通知で表示';

  @override
  String get notifyDetail => '「返信」付きで表示します。ここでその会話をすでに開いている場合は表示しません。';

  @override
  String get forgetHistory => '保存したメッセージを消去';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'スマートフォンがオフラインでも表示できるよう、Ferret は最近のメッセージを$_temp0に保存します。';
  }

  @override
  String get forgetConfirmTitle => '保存したメッセージを消去しますか？';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0に保存されたメッセージが削除されます。スマートフォンにはすべて残ります。';
  }

  @override
  String get forgetConfirm => '消去';

  @override
  String get cancel => 'キャンセル';

  @override
  String get searchHint => '名前、番号、メッセージを検索';

  @override
  String get searchNoMatch => '一致する会話がありません。';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このパソコン上の$count件の会話を検索しました。',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => 'さらに前までさかのぼる';

  @override
  String get copyCode => 'コードをコピー';

  @override
  String get codeCopied => 'コピーしました';
}
