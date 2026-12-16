// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class PowerLocalizationsJa extends PowerLocalizations {
  PowerLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'パワーアップ';

  @override
  String get back => '戻る';

  @override
  String get settingsUnsupported =>
      'パワーアップは、Android スマートフォン向けの追加機能です。ここで設定するものはありません。';

  @override
  String get settingsSummaryStandard =>
      'Ferret は通常のアプリとして動作しています。Shizuku または root を使うと、バックグラウンドでもクリップボードを送信できます。';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku がオンです。Ferret はバックグラウンドでもクリップボードを送信できます。';

  @override
  String get settingsSummaryRoot =>
      'root がオンです。Ferret は再起動後も、バックグラウンドでクリップボードを送信できます。';

  @override
  String get settingsOpen => 'パワーアップを開く';

  @override
  String get settingsShortStandard => 'オフ';

  @override
  String get settingsShortShizuku => 'Shizuku オン';

  @override
  String get settingsShortRoot => 'root オン';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0で Ferret にできること';
  }

  @override
  String get rungBasic => '基本';

  @override
  String get rungNotifications => '+ 通知';

  @override
  String get rungMessagesAndCalls => '+ メッセージと通話';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ root';

  @override
  String get rungOn => 'オン';

  @override
  String get rungOff => 'まだオンではありません';

  @override
  String get perkFiles => 'ファイルの送受信';

  @override
  String get perkClipboardTap => 'ワンタップでクリップボードを送信';

  @override
  String get perkHandoff => 'ページの続きをほかのデバイスで開く';

  @override
  String get perkMedia => '再生中の内容を操作';

  @override
  String get perkFind => 'なくしたデバイスの音を鳴らす';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0の通知をほかのデバイスで確認';
  }

  @override
  String get perkReplies => 'そこから返信したり、通知を閉じたりする';

  @override
  String get perkMessages => 'パソコンからメッセージを読んで返信';

  @override
  String get perkCalls => '誰からの電話かを確認して、応答または拒否';

  @override
  String get perkClipboardBackground => 'コピーした内容を、バックグラウンドでも自動で送信';

  @override
  String get perkOneTapSetup => '通知へのアクセスとバックグラウンド動作をワンタップでオンにする';

  @override
  String get perkSameAsShizuku => 'Shizuku で追加される機能のすべて';

  @override
  String get perkSurvivesRestart => 'スマートフォンの再起動後も動作を継続';

  @override
  String get notificationsOpenSettings => '通知へのアクセスを開く';

  @override
  String get notificationsOpenShort => '設定を開く';

  @override
  String get notificationsTurnOnNow => '今すぐオンにする';

  @override
  String get notificationsRestricted =>
      'Android に「制限付き設定」と表示された場合は、「アプリ情報」を開き、3つの点をタップして「制限付き設定を許可」を選んでから、もう一度お試しください。';

  @override
  String get appInfo => 'アプリ情報';

  @override
  String get messagesHint =>
      'メッセージまたは通話をオンにすると、Ferret がこれらの許可を求めます。間違えて許可しなかった場合は、「アプリ情報」で変更できます。';

  @override
  String get shizukuTitle => 'Shizuku を設定';

  @override
  String get shizukuIntro =>
      'Shizuku は無料のオープンソースアプリです。スマートフォンを root せずに、Android がシステム用に確保している機能の一部を Ferret で使えるようにします。';

  @override
  String get stepInstallTitle => '1. Shizuku をインストール';

  @override
  String get stepInstallBody => 'Shizuku のウェブサイトから入手できます。F-Droid にもあります。';

  @override
  String get stepInstallButton => 'Shizuku を入手';

  @override
  String get stepStartTitle => '2. Shizuku を起動';

  @override
  String get stepStartBody =>
      'Shizuku を開き、「開始」の手順に従ってから、ここに戻ってきてください。戻ると、Ferret が改めて確認します。';

  @override
  String get stepStartButton => 'Shizuku を開く';

  @override
  String get stepAllowTitle => '3. Ferret を許可';

  @override
  String get stepAllowBody => 'Shizuku が Ferret に使用を許可するか確認します。「常に許可」を選んでください。';

  @override
  String get stepAllowButton => 'Ferret を許可';

  @override
  String get shizukuOn => 'Shizuku がオンです。';

  @override
  String get shizukuOnBody =>
      '次に、「設定」→「クリップボード」で「バックグラウンドで自動送信」をオンにしてください。Shizuku はスマートフォンの再起動で停止するため、アプリから起動し直してください。';

  @override
  String get stopUsingShizuku => 'Shizuku の使用を停止';

  @override
  String get noticeShizukuRefused =>
      'Shizuku に拒否されました。Shizuku を開き、アプリの一覧で Ferret を許可してから、もう一度お試しください。';

  @override
  String get noticeShizukuNotOpened =>
      'Shizuku を開けませんでした。インストールされているか確認してください。';

  @override
  String get noticeLinkFailed =>
      'ブラウザを開けませんでした。F-Droid か GitHub で Shizuku を検索してください。';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return 'Android が変更を受け付けませんでした。もう一度お試しいただくか、$_temp0の「設定」でオンにしてください。';
  }

  @override
  String get noticeRootRefused =>
      'root アクセスが拒否されました。root マネージャで Ferret を許可してから、もう一度お試しください。';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0の「設定」を開けませんでした。「設定」→「アプリ」→「Ferret」を開いてください。';
  }

  @override
  String get batteryTitle => 'Ferret をバックグラウンドで動作させる';

  @override
  String get batteryBody => 'Android が Ferret をスリープさせないようにして、デバイスとの接続を保ちます。';

  @override
  String get batteryOn => 'Ferret はバックグラウンドで動作できます。';

  @override
  String get turnOn => 'オンにする';

  @override
  String get rootTitle => 'root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0は root されていませんが、その必要はありません。Shizuku でも同じ機能を追加できます。';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0で root が見つかりました。';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0で root が見つかりました（$manager）。';
  }

  @override
  String get rootWarning =>
      'root を使うと、アプリがスマートフォンを完全に制御できるようになります。ご自身で root したスマートフォンでのみオンにしてください。Ferret は上に挙げた機能にだけ root を使い、オンにしているあいだだけ使用します。';

  @override
  String get useRoot => 'root を使用';

  @override
  String get rootPromptHint => 'root マネージャが確認を求めます。';

  @override
  String get rootOn => 'root がオンです。';

  @override
  String get stopUsingRoot => 'root の使用を停止';

  @override
  String get cardStartShizuku => 'Shizuku を起動すると、Ferret がコピーした内容を自動で送信します。';

  @override
  String get cardAllowShizuku => 'Shizuku を許可すると、Ferret がコピーした内容を自動で送信します。';

  @override
  String get cardShizukuStopped =>
      'Shizuku が停止したため、バックグラウンドのクリップボード送信は一時停止中です。スマートフォンを再起動するたびに停止します。もう一度起動してください。';

  @override
  String get cardShizukuRevoked =>
      'Shizuku が Ferret を許可しなくなったため、バックグラウンドのクリップボード送信は一時停止中です。';

  @override
  String get cardUseRoot => 'root を使用すると、Ferret がコピーした内容を自動で送信します。';

  @override
  String get cardRootLost => 'root アクセスが取り消されたため、バックグラウンドのクリップボード送信は一時停止中です。';

  @override
  String get cardSetUp => 'パワーアップを開く';

  @override
  String get cardAskAgain => 'もう一度確認';
}
