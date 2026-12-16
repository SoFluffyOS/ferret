// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class MediaLocalizationsJa extends MediaLocalizations {
  MediaLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'メディア';

  @override
  String nowPlayingOn(String device) {
    return '$deviceで再生中';
  }

  @override
  String pausedOn(String device) {
    return '$deviceで一時停止中';
  }

  @override
  String playerOn(String app, String device) {
    return '$deviceの$app';
  }

  @override
  String get settingsPauseOnCall => '通話中は一時停止';

  @override
  String get settingsPauseOnCallBody =>
      '着信中や通話中は、このデバイスで再生中の内容を一時停止し、終わると再開します。';

  @override
  String get play => '再生';

  @override
  String get pause => '一時停止';

  @override
  String get next => '次へ';

  @override
  String get previous => '前へ';

  @override
  String get continueHere => 'ここで続きを再生';

  @override
  String get continueOpening => '開いています…';

  @override
  String get continueFromStart => '最初から開きます';

  @override
  String continueNoLink(String app) {
    return 'ここでは開けません。$appがリンクを共有していません。';
  }

  @override
  String continueOpenFailed(String device) {
    return 'ここには開けるアプリがありません。$deviceでは再生が続いています。';
  }

  @override
  String playerGone(String device) {
    return '$deviceでそのプレーヤーが閉じられました。';
  }

  @override
  String deviceUnreachable(String device) {
    return '$deviceから応答がありません。$deviceで Ferret を開いてから、もう一度お試しください。';
  }

  @override
  String deviceNotSharing(String device) {
    return '$deviceがメディアの共有を停止しました。$deviceで「設定」→「継続とメディア」→「メディアを共有」を開いてください。';
  }

  @override
  String get commandUnsupported => 'このプレーヤーでは実行できません。';

  @override
  String commandFailed(String device) {
    return '$deviceのプレーヤーが応答しませんでした。もう一度お試しください。';
  }

  @override
  String get tryAgain => '再試行';

  @override
  String get settingsShare => 'メディアを共有';

  @override
  String get settingsShareBody => 'ほかのデバイスで、ここで再生中の内容を確認して操作できます。';

  @override
  String get settingsShowRemote => 'ほかのデバイスのメディアを表示';

  @override
  String get settingsShowRemoteBody =>
      'ほかのデバイスで再生中の内容を、操作ボタンと「ここで続きを再生」付きで表示します。';

  @override
  String get summaryShowsAndShares => '再生中の内容を表示して共有';

  @override
  String get summaryShows => 'デバイスの再生中の内容を表示';

  @override
  String get summaryShares => 'ここで再生中の内容を共有';

  @override
  String get summaryOff => 'オフ';

  @override
  String healthUnsupported(String name) {
    return '$nameで Ferret のアップデートが必要です';
  }

  @override
  String get healthShowsTheirs => '再生中の内容を共有しています。';

  @override
  String get healthNothingPlaying => '現在再生中の内容はありません';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'この Mac',
        'android': 'このスマートフォン',
        'ios': 'この iPhone',
        'windows': 'この PC',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$nameから$_temp0で再生中の内容を確認できます。';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'この Mac',
        'android': 'このスマートフォン',
        'ios': 'この iPhone',
        'windows': 'この PC',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '再生中の内容を共有しています。$nameから$_temp0で再生中の内容を確認できます。';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'この Mac',
        'android': 'このスマートフォン',
        'ios': 'この iPhone',
        'windows': 'この PC',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return 'Ferret が$_temp0で再生中の内容を確認できません';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'この Mac',
        'android': 'このスマートフォン',
        'ios': 'この iPhone',
        'windows': 'この PC',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0ではオフです';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': 'この Mac',
        'android': 'このスマートフォン',
        'ios': 'この iPhone',
        'windows': 'この PC',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0からは共有されていません';
  }

  @override
  String get healthShowHelp => '「設定」→「継続とメディア」→「ほかのデバイスのメディアを表示」';

  @override
  String get healthShareHelp => '「設定」→「継続とメディア」→「メディアを共有」';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0で再生中の内容を確認するには、Ferret に通知へのアクセスが必要です。ここで読み取るのはメディアコントロールだけです。';
  }

  @override
  String get accessMacos => 'Ferret がミュージックと Spotify を操作できるよう、macOS が1回確認します。';

  @override
  String get accessDenied =>
      'Ferret はまだミュージックや Spotify を操作できません。「システム設定」→「プライバシーとセキュリティ」→「オートメーション」で許可してください。';

  @override
  String get accessAllow => 'アクセスを許可';

  @override
  String get accessOpenSettings => '設定を開く';

  @override
  String get accessCheckAgain => 'もう一度確認';

  @override
  String get limitMacos =>
      'Mac では、Ferret はミュージックと Spotify を確認できます。macOS では、ほかのプレーヤーをアプリから確認できません。';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0では、ほかのアプリで再生中の内容をアプリから確認できません。ほかのデバイスのメディアは引き続き確認と操作ができます。';
  }

  @override
  String get limitWindows =>
      'Ferret は Windows のメディアコントロールに表示されるプレーヤーを確認できます。音量はこの PC のままです。';

  @override
  String get limitLinux =>
      'Ferret は MPRIS に対応したプレーヤーを確認できます。ほとんどの Linux のプレーヤーが対応しています。';

  @override
  String get back => '戻る';

  @override
  String get nowPlayingShort => '再生中';

  @override
  String controlMediaOn(String device) {
    return '$deviceで再生中の内容を操作';
  }
}
