// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class HandoffLocalizationsJa extends HandoffLocalizations {
  HandoffLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '続きを開く';

  @override
  String get cardTitle => '続きを開く';

  @override
  String continueFrom(String title, String device) {
    return '$deviceの「$title」の続きを開く';
  }

  @override
  String get open => '開く';

  @override
  String get dismiss => '閉じる';

  @override
  String get cancel => 'キャンセル';

  @override
  String get openFailed => 'このデバイスでは開けません。必要なアプリがインストールされていない可能性があります。';

  @override
  String get openDeferred => '続きを開くには、Ferret を開いてください。';

  @override
  String get actionSendLink => 'リンクを送信…';

  @override
  String get actionSendCurrentPage => '現在のページを送信';

  @override
  String sendLinkTitle(String device) {
    return '$deviceに送信';
  }

  @override
  String get sendLinkLabel => 'リンクまたはテキスト';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => '送信';

  @override
  String get sendEmpty => '送信するものがありません。リンクかテキストをペーストしてください。';

  @override
  String sendOpened(String device) {
    return '$deviceで開きました';
  }

  @override
  String sendSuggested(String device) {
    return '$deviceで通知をタップすると開きます。';
  }

  @override
  String sendFailed(String device) {
    return '$deviceで開けませんでした。必要なアプリがインストールされていない可能性があります。';
  }

  @override
  String sendUnreachable(String device) {
    return '$deviceに接続できませんでした。電源が入っていて、同じ Wi-Fi につながっているか確認してください。';
  }

  @override
  String get currentPageNone =>
      'ブラウザのページが見つかりません。Safari か Chromium 系のブラウザでページを開いてから、もう一度お試しください。';

  @override
  String get currentPageDenied =>
      'macOS が Ferret によるブラウザの読み取りをブロックしました。「システム設定」→「プライバシーとセキュリティ」→「オートメーション」で許可してください。';

  @override
  String get currentPageFailed =>
      'ブラウザのページを読み取れませんでした。もう一度試すか、「リンクを送信…」でリンクを送信してください。';

  @override
  String get settingsPassive => '作業中の内容を提案';

  @override
  String get settingsPassiveBody => '開いているページの続きを、ほかのデバイスがそっと提案します。提案は5分で消えます。';

  @override
  String get settingsOpenAutomatically => '送られたリンクをすぐに開く';

  @override
  String get settingsOpenAutomaticallyBody => 'オフのときは、送られたものは開くまで通知に残ります。';

  @override
  String get settingsBrowserTab => '現在のブラウザのページを読み取る';

  @override
  String get settingsBrowserTabBody =>
      '「現在のページを送信」を追加し、閉じたページを提案します。macOS はブラウザごとに1回確認します。';

  @override
  String get settingsAssistantTitle => 'どのアプリからでも続きを開く';

  @override
  String get settingsAssistantBody =>
      'Ferret をデジタル アシスタントに設定すると、どの画面でもホームボタンを長押し（または下の角から上にスワイプ）して、ほかのデバイスに送信できます。同じ設定ページで「画面のテキストを使用」もオンにしてください。';

  @override
  String get settingsAssistantOn => 'Ferret がアシスタントです';

  @override
  String get settingsAssistantOff => 'Ferret はまだアシスタントではありません';

  @override
  String get settingsAssistantOpen => 'アシスタントの設定';

  @override
  String get settingsShareHint => '任意のリンクを「Ferret で送信」に共有して、「開く…」を選ぶこともできます。';

  @override
  String get summaryPassive => '開いているページを提案';

  @override
  String get summarySendsOnly => '送信したものだけ';

  @override
  String get summaryBrowserOff => 'オフ';

  @override
  String get summaryNoBrowser => 'ブラウザがありません';

  @override
  String healthUnsupported(String name) {
    return '$nameで Ferret のアップデートが必要です';
  }

  @override
  String healthOpensRightAway(String name) {
    return '$nameからのリンクはすぐに開きます';
  }

  @override
  String healthWaits(String name) {
    return '$nameからのリンクは通知に残ります';
  }

  @override
  String healthLastSendFailed(String name) {
    return '最後に送信したリンクが$nameに届きませんでした';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return '$nameで Ferret を開いてから、もう一度リンクを送信してください。';
  }

  @override
  String noticeTitle(String title) {
    return '「$title」の続きを開く';
  }

  @override
  String noticeFrom(String device) {
    return '$deviceから';
  }

  @override
  String noticeTextCopied(String device) {
    return '$deviceのテキストをコピーしました';
  }

  @override
  String noticeSent(String device) {
    return '$deviceに送信しました';
  }

  @override
  String noticeNotSent(String device) {
    return '$deviceに送信できませんでした';
  }

  @override
  String get noticeNotSentBody =>
      '電源が入っていて、同じ Wi-Fi につながっているか確認してから、もう一度共有してください。';

  @override
  String get noticeNothingToSend => '共有された内容に、続きを開けるものがありませんでした。';

  @override
  String get pickDeviceTitle => '続きを開くデバイス';

  @override
  String get pickDeviceEmpty =>
      '現在接続中のデバイスはありません。同じ Wi-Fi につないだもう一方のデバイスで Ferret を開いてください。';

  @override
  String get back => '戻る';

  @override
  String browserPairTitle(String browser) {
    return '$browserによる Ferret の使用を許可しますか？';
  }

  @override
  String browserPairBody(String code) {
    return 'ブラウザに$codeと表示されていることを確認してください。許可すると、タブをデバイスに送信したり、デバイスから送られたページを開いたりできます。';
  }

  @override
  String get browserPairAllow => '許可';

  @override
  String get browserPairDeny => '許可しない';

  @override
  String noticeBrowserPairBody(String code) {
    return 'コード $code。Ferret を開いて許可してください。';
  }

  @override
  String get settingsBrowserBridge => 'ブラウザ拡張機能';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'Chrome、Edge、Brave、Firefox の Ferret 拡張機能から、タブの送信やデバイスからのページの表示ができるようになります。接続を受け付けるのは$_temp0だけです。';
  }

  @override
  String get browserBridgeListening => 'ほかのブラウザを追加するには、拡張機能の設定ページでペアリングしてください。';

  @override
  String get browserBridgeFailed =>
      'Ferret がブラウザとの接続を開始できませんでした。別の Ferret が起動している可能性があります。終了してから、もう一度お試しください。';

  @override
  String get browserBridgeRetry => '再試行';

  @override
  String get browserClientsEmpty =>
      'ブラウザがまだありません。拡張機能をインストールして設定を開き、「Ferret とペアリング」を選んでください。';

  @override
  String get browserClientConnected => '接続済み';

  @override
  String get browserClientOffline => '未接続';

  @override
  String get browserClientRemove => '削除';

  @override
  String continueUntitledFrom(String device) {
    return '$deviceの続きを開く';
  }

  @override
  String get settingsHistory => '履歴';

  @override
  String get settingsHistoryBody => 'デバイス間で続きを開いた内容を、このデバイスに最長30日間保存します。';

  @override
  String get settingsHistoryClear => '消去';

  @override
  String healthLastOpenFailed(String name) {
    return '最後に送信したリンクを$nameで開けませんでした';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return '$nameの「アクティビティ」に残っています。「コピー」と「開く」が使えます。';
  }

  @override
  String get copy => 'コピー';

  @override
  String get copied => 'コピーしました';

  @override
  String activityReceived(String device) {
    return '$deviceから';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return '$deviceから送られたものを開けませんでした';
  }

  @override
  String activitySent(String device) {
    return '$deviceに送信しました';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$deviceで開けませんでした';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return '「$title」を開けませんでした';
  }
}
