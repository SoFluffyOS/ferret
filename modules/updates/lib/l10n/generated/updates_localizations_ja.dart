// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class UpdatesLocalizationsJa extends UpdatesLocalizations {
  UpdatesLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'アップデート';

  @override
  String get checkSwitch => 'アップデートを確認';

  @override
  String get checkSwitchBody =>
      '1日に1回、Ferret が GitHub で最新バージョンを確認します。自分やデバイスに関する情報は送信されません。';

  @override
  String get betaSwitch => 'ベータ版を含める';

  @override
  String get betaSwitchBody => '次の機能をいち早く試せます。ベータ版には不安定な部分があるかもしれません。';

  @override
  String get checkNow => '今すぐ確認';

  @override
  String get checkNowTooltip => 'GitHub で Ferret の最新バージョンを今すぐ確認します';

  @override
  String get checking => '確認中…';

  @override
  String upToDate(String version) {
    return 'Ferret $versionは最新バージョンです。';
  }

  @override
  String get checkFailed =>
      'GitHub に接続できませんでした。しばらくしてから、もう一度お試しください。職場のネットワークでは、プロキシやファイアウォールがブロックしている可能性があります。';

  @override
  String statusOff(String version) {
    return 'Ferret はアップデートを確認していません。現在のバージョンは$versionです。';
  }

  @override
  String ready(String version) {
    return 'Ferret $versionを利用できます';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $versionが公開されました';
  }

  @override
  String youHave(String version) {
    return '現在のバージョン: $version';
  }

  @override
  String get packageManager => 'パッケージマネージャまたはソフトウェアセンターでアップデートしてください。';

  @override
  String get manualInstall => 'ウェブサイトからダウンロードしてインストールしてください。';

  @override
  String get install => 'インストール';

  @override
  String installTooltip(String version) {
    return 'Ferret $versionをダウンロードして確認し、インストールしてから再起動します';
  }

  @override
  String get whatsNew => '新機能';

  @override
  String whatsNewTitle(String version) {
    return 'Ferret $versionの新機能';
  }

  @override
  String get noNotes => 'このバージョンにはリリースノートがありません。';

  @override
  String get later => 'あとで';

  @override
  String get close => '閉じる';

  @override
  String get downloadPage => 'ダウンロードページ';

  @override
  String get downloadPageTooltip => 'Ferret のダウンロードページをブラウザで開きます';

  @override
  String downloading(int percent) {
    return 'ダウンロード中… $percent%';
  }

  @override
  String get downloadingNoSize => 'ダウンロード中…';

  @override
  String get verifying => 'ダウンロードしたファイルを確認中…';

  @override
  String get installing => 'インストール中…';

  @override
  String get restarting => 'まもなく Ferret が再起動します。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get tryAgain => '再試行';

  @override
  String get notInstalled => 'アップデートをインストールできませんでした';

  @override
  String get downloadFailed => 'ダウンロードが完了しませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get noFile => 'このリリースには、このシステム用のファイルがまだありません。';

  @override
  String get checksumMissing =>
      'このリリースにはファイルのチェックサムが記載されていないため、Ferret は確認できません。何もインストールしていません。';

  @override
  String get checksumMismatch =>
      'ダウンロードしたファイルが GitHub のチェックサムと一致しません。壊れているか、改ざんされている可能性があります。何もインストールしていません。';

  @override
  String get notSigned => 'ダウンロードしたファイルに正しい署名がありません。何もインストールしていません。';

  @override
  String get wrongPublisher =>
      'ダウンロードしたファイルは Ferret の開発者が署名したものではありません。何もインストールしていません。';

  @override
  String get notNotarized =>
      'このダウンロードは Apple に確認されていません（公証されていません）。何もインストールしていません。';

  @override
  String get unsignedHere =>
      'この Ferret には署名がないため、アップデートの作成元を確認できません。ダウンロードページからインストールしてください。';

  @override
  String get installFailed =>
      'Ferret がアップデートをインストールできませんでした。ダウンロードページからインストールしてください。';

  @override
  String get permissionTitle => 'Ferret によるアップデートのインストールを許可';

  @override
  String get permissionBody =>
      'Android が1回だけ確認します。Ferret がインストールするのは自分自身のアップデートだけで、事前に確認も行います。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get openSettingsTooltip =>
      'Ferret の「不明なアプリのインストール」のスイッチを Android で開きます';

  @override
  String get confirmOnPhone => 'Android の確認画面でアップデートを承認してください。';

  @override
  String get showPrompt => '確認画面を表示';

  @override
  String get showPromptTooltip => 'Android のインストール確認画面をもう一度表示します';

  @override
  String get dragTitle => 'Ferret をApplicationsにドラッグ';

  @override
  String get dragBody =>
      '管理者権限がないと、Ferret はそのフォルダ内の自分自身を置き換えられません。確認済みのアップデートを Finder で開きました。';

  @override
  String get openPlayStore => 'Play ストアを開く';

  @override
  String get openPlayStoreTooltip => 'Play ストアで Ferret を更新します';

  @override
  String get playStoreInstall =>
      'Google Play から更新してください。表示されるまで 1 日ほどかかることがあります。';
}
