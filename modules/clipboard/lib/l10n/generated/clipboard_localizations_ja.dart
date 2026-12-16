// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class ClipboardLocalizationsJa extends ClipboardLocalizations {
  ClipboardLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'クリップボード';

  @override
  String sentTo(String devices) {
    return '$devicesに送信しました';
  }

  @override
  String get sentNowhere => 'ここにコピーしました。接続中のデバイスはありません';

  @override
  String get sentWaiting => 'デバイスの接続を待っています';

  @override
  String sentWhenBack(String devices) {
    return '戻ってきた$devicesに送信しました';
  }

  @override
  String get skippedSensitive => '同期しませんでした: 非公開として扱われています';

  @override
  String get skippedImagesOff => '同期しませんでした: 画像がオフです';

  @override
  String get skippedTooLarge => '同期しませんでした: サイズが大きすぎます';

  @override
  String writeFailed(String device) {
    return '$deviceから届きましたが、まだこのクリップボードに入っていません。「コピー」をタップしてください。';
  }

  @override
  String activityCopiedOn(String device) {
    return '$deviceでコピーしました';
  }

  @override
  String get activityNotSent => 'クリップボードは送信されませんでした';

  @override
  String activityQuote(String text) {
    return '「$text」';
  }

  @override
  String get imageLabel => '画像';

  @override
  String get privateCleared => '非公開の項目、メモリから消去しました';

  @override
  String get privateHidden => '非公開の項目';

  @override
  String get copy => 'コピー';

  @override
  String get copied => 'コピーしました';

  @override
  String get sendClipboard => 'クリップボードを送信';

  @override
  String get offerBackgroundSend => 'コピーした内容を、バックグラウンドでも自動で送信します。';

  @override
  String get offerTurnOn => 'オンにする';

  @override
  String get offerTile => 'クイック設定の Ferret タイルから、ワンタップでクリップボードを送信できます。';

  @override
  String get offerAddTile => 'タイルを追加';

  @override
  String get resultSent => '送信しました。';

  @override
  String get resultNothingToSend => 'クリップボードが空か、テキストと画像以外が入っています。';

  @override
  String get resultDuplicate => '送信済みです。';

  @override
  String get resultSensitive =>
      '送信しませんでした: コピー元のアプリが非公開として扱っています。送信するには、「設定」→「クリップボード」で「パスワードを含める」をオンにしてください。';

  @override
  String get resultImagesOff =>
      '送信しませんでした: 画像がオフです。送信するには、「設定」→「クリップボード」で「画像」をオンにしてください。';

  @override
  String get resultTooLarge => '送信しませんでした: サイズの上限を超えています。';

  @override
  String get resultNoDevices =>
      '接続中のデバイスはありません。同じ Wi-Fi につないだもう一方のデバイスで Ferret を開いてください。';

  @override
  String get resultFailed =>
      'デバイスに接続できませんでした。同じ Wi-Fi につながっているか確認して、もう一度お試しください。';

  @override
  String get summarySyncs => '自動で同期';

  @override
  String get summarySends => '自動で送信';

  @override
  String get summaryByHand => '手動で送信';

  @override
  String get healthSyncs => '自動で同期';

  @override
  String get healthByHand => '手動で送信';

  @override
  String healthOnlyHereSends(String name) {
    return 'こちらは自動で送信します。$nameは手動で送信します。';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$nameは自動で送信します。こちらからは手動で送信してください。';
  }

  @override
  String healthUnsupported(String name) {
    return '$nameで Ferret のアップデートが必要です';
  }

  @override
  String get settingsBackgroundSendLost =>
      'バックグラウンド送信が停止しました。Shizuku または root がオフになっています。「設定」→「操作」→「パワーアップ」でもう一度設定してください。';

  @override
  String get settingsAutoSend => '自動で送信';

  @override
  String get settingsAutoSendBody => 'ここでコピーした内容を、接続中のデバイスに送信します。';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0では、Ferret 内でコピーしたものだけが対象です。それ以外は「クリップボードを送信」を使ってください。';
  }

  @override
  String get settingsBackgroundSend => 'バックグラウンドで自動送信';

  @override
  String get settingsBackgroundSendBody =>
      'Ferret を閉じていても、どのアプリでコピーしたテキストも送信します。パワーアップ（Shizuku または root）を使います。画像は「クリップボードを送信」が必要です。';

  @override
  String get settingsWhyManual => 'なぜ「クリップボードを送信」？';

  @override
  String get settingsWhyManualAndroid =>
      'Android では、アプリがバックグラウンドでクリップボードを読み取れません。コピーしたあと、Ferret の画面、通知、またはクイック設定のタイルで「クリップボードを送信」をタップしてください。';

  @override
  String get settingsWhyManualIos =>
      'iPhone では、アプリがクリップボードを読み取れるのは操作したときだけです。コピーしたあと、「クリップボードを送信」をタップしてください。';

  @override
  String get settingsBackgroundSendLocked =>
      'Shizuku または root が必要です。「設定」→「操作」→「パワーアップ」で設定してください。';

  @override
  String get settingsAutoReceive => '自動で受信';

  @override
  String get settingsAutoReceiveBody =>
      'デバイスから届いた内容を、そのままこのクリップボードに入れます。オフのときは、届いた項目の横の「コピー」をタップしてください。';

  @override
  String get settingsImages => '画像';

  @override
  String settingsImagesBody(int megabytes) {
    return 'コピーした画像を$megabytes MBまで同期します。';
  }

  @override
  String get settingsSensitive => 'パスワードを含める';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '初期設定ではオフで、コピーしたパスワードは同期されません。オンにすると同期され、$_temp0後に消去されます。';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '履歴に$count件の項目があります（メモリ内のみ）。',
      zero: '履歴はありません。履歴はメモリ内にだけ保持され、ディスクには保存されません。',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => '履歴を消去';

  @override
  String get settingsWhyManualWayland =>
      'Wayland では、新しいコピーを検知できるのは最前面のウインドウだけです。GNOME には回避する方法がないため、Ferret はウインドウが再び最前面に来たとき、またはデバイスやトレイで「クリップボードを送信」を選んだときに、コピーした内容を送信します。KDE Plasma と Sway では、wl-clipboard（Plasma 6.5以降では2.3以降）をインストールすると、Ferret が自動で監視します。';

  @override
  String get settingsAutoSendBodyWayland =>
      'このデスクトップでは、Ferret のウインドウが最前面にあるあいだにコピーした内容を送信します。それ以外は「クリップボードを送信」を使ってください。';

  @override
  String get recentClips => '最近のクリップ';

  @override
  String get recentClipsMenu => '最近のクリップ…';

  @override
  String get recentClipsEmpty => 'まだコピーしたものはありません。ここやデバイスでコピーした内容が表示されます。';

  @override
  String get recentClipsNote =>
      '直近の20件を、Ferret を終了するまでメモリに保持します。非公開の項目は表示されません。';

  @override
  String recentClipsKeys(String keys) {
    return 'どのアプリからでも$keysで開けます。';
  }

  @override
  String recentFrom(String device) {
    return '$deviceから';
  }

  @override
  String get recentCopiedHere => 'ここでコピー';

  @override
  String get recentHidden => 'このデバイスのプレビューは非表示です。コピーはできます。';

  @override
  String get recentClipsDrag => 'ドラッグして、任意のアプリにドロップできます。';
}
