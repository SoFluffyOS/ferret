// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class MirroringLocalizationsJa extends MirroringLocalizations {
  MirroringLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '画面';

  @override
  String get showScreen => '画面を表示';

  @override
  String windowTitle(String device) {
    return '$device — 画面';
  }

  @override
  String inWindowTitle(String device) {
    return '$deviceの画面は別のウインドウで表示されています';
  }

  @override
  String get bringToFront => '手前に表示';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceの画面を$_temp0で見る';
  }

  @override
  String launcherBody(String device) {
    return '許可したケーブルでつないでいる場合を除き、毎回$deviceで確認が表示されます。';
  }

  @override
  String get stop => '停止';

  @override
  String get cancel => 'キャンセル';

  @override
  String get tryAgain => '再試行';

  @override
  String get back => '戻る';

  @override
  String get dismiss => '閉じる';

  @override
  String get fullScreen => '全画面表示';

  @override
  String get exitFullScreen => '全画面表示を終了';

  @override
  String requestingTitle(String device) {
    return '$deviceに確認しています…';
  }

  @override
  String waitingTitle(String device) {
    return '$deviceで応答してください';
  }

  @override
  String waitingBody(String device) {
    return '$deviceで、画面全体を共有する設定を選んでから「開始」を押してください。';
  }

  @override
  String startingTitle(String device) {
    return '$deviceで許可されました';
  }

  @override
  String get startingBody => '最初の映像を待っています…';

  @override
  String screenOffTitle(String device) {
    return '$deviceの画面がオフです';
  }

  @override
  String screenOffBody(String device) {
    return 'もう一度表示するには、$deviceのスリープを解除してください。';
  }

  @override
  String endDeniedTitle(String device) {
    return '$deviceで許可されませんでした';
  }

  @override
  String endDeniedBody(String device) {
    return '$deviceで「キャンセル」がタップされました。';
  }

  @override
  String endTimedOutTitle(String device) {
    return '$deviceで応答がありませんでした';
  }

  @override
  String endTimedOutBody(String device) {
    return '確認は$deviceに1分間表示されたままになります。$deviceのスリープを解除してから、もう一度お試しください。';
  }

  @override
  String endBusyTitle(String device) {
    return '$deviceはすでに画面を共有しています';
  }

  @override
  String get endBusyBody => 'スマートフォンの画面を同時に共有できるのは1台までです。先にもう一方を停止してください。';

  @override
  String endUnsupportedTitle(String device) {
    return '$deviceは画面を共有できません';
  }

  @override
  String get endUnsupportedBody =>
      '画面を表示するには、Ferret が入った Android スマートフォンが必要です。';

  @override
  String endTurnedOffTitle(String device) {
    return '$deviceで画面の共有がオフです';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceで Ferret を開き、「設定」→「パソコン向け」で「パソコンからの画面表示の確認を許可」をオンにしてください。そのあと、そちらで$_temp0を開き、確認が許可されているか見てください。';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$deviceで確認を表示できませんでした';
  }

  @override
  String endCannotAskBody(String device) {
    return '$deviceで Ferret を開くか、通知を許可してください。そのあと、もう一度お試しください。';
  }

  @override
  String endVersionTitle(String device) {
    return '$deviceの Ferret が古いバージョンです';
  }

  @override
  String endVersionBody(String device) {
    return '$deviceで Ferret をアップデートしてから、もう一度お試しください。';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceは、$_temp0で表示できる映像を送れません';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceと$_temp0の両方で Ferret をアップデートしてから、もう一度お試しください。';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$deviceは接続されていません';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceで Ferret を開いてください。$_temp0と同じ Wi-Fi に接続していますか？';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$deviceから応答がありません';
  }

  @override
  String endNoAnswerBody(String device) {
    return '$deviceで Ferret を開いてから、もう一度お試しください。';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return '$deviceで停止されました';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return '$deviceで「停止」がタップされました。';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$deviceが共有を停止しました';
  }

  @override
  String endSystemEndedBody(String device) {
    return 'Android は、$deviceがロックされたときや、ステータスバーから停止されたときに、共有を停止します。$deviceのロックを解除してから、もう一度表示してください。';
  }

  @override
  String endLostConnectionTitle(String device) {
    return '$deviceとの接続が切れました';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceの電源が入っていて、$_temp0と同じ Wi-Fi に接続されているか確認してください。';
  }

  @override
  String get endFailedTitle => '映像が止まりました';

  @override
  String endFailedBody(String device) {
    return '$deviceが画面をキャプチャできませんでした。';
  }

  @override
  String get endDecoderFailedTitle => 'このパソコンで映像を表示できませんでした';

  @override
  String endDecoderFailedBody(String device) {
    return '$deviceからのビデオを、ここで再生できませんでした。';
  }

  @override
  String get endDecoderMissingTitle => 'このパソコンではまだビデオを再生できません';

  @override
  String endDecoderMissingBody(String device, String package) {
    return '$deviceをここに表示するには、$packageをインストールしてから、もう一度お試しください。';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return '$deviceをここに表示するには、WindowsにMedia Feature Packが必要です。Windows 11：設定 → システム → オプション機能 → 機能を表示。Windows 10：設定 → アプリ → アプリと機能 → オプション機能 → 機能の追加。インストールしてPCを再起動し、もう一度お試しください。';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countフレーム破棄',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return '$deviceの画面を表示中';
  }

  @override
  String sharingTitle(String device) {
    return '$deviceに画面を共有中';
  }

  @override
  String sharingBody(String time) {
    return 'この画面の内容がすべて、そちらに表示されます。$timeから。';
  }

  @override
  String askingTitle(String device) {
    return '$deviceがこの画面の表示を求めています';
  }

  @override
  String get askingBody =>
      'Android に表示される確認に応答してください。表示されない場合は、Ferret からの通知をタップしてください。';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$timeに$deviceが$_temp0の画面を$duration表示しました';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return '$timeに$deviceの画面を$duration表示しました';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds秒',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get noticeAskBody => 'タップして応答';

  @override
  String get noticeAskChannel => '画面共有のリクエスト';

  @override
  String get noticeSharingBody => 'この画面の内容がすべて、そちらに表示されます';

  @override
  String get noticeSharingChannel => '画面共有';

  @override
  String get settingsAllow => 'パソコンからの画面表示の確認を許可';

  @override
  String get settingsAllowBody => 'Android では毎回確認が表示されます。許可するまで、何も共有されません。';

  @override
  String sharingTitleSound(String device) {
    return '$deviceに画面と音声を共有中';
  }

  @override
  String sharingBodySound(String time) {
    return 'この画面の内容がすべて、音声つきでそちらに表示されます。$timeから。';
  }

  @override
  String get noticeSharingBodySound => 'この画面の内容がすべて、音声つきでそちらに表示されます';

  @override
  String get settingsSendSound => '音声も送信';

  @override
  String get settingsSendSoundBody =>
      'この画面を表示しているパソコンでも、音楽、動画、ゲームなど、再生中の音が聞こえます。画面の共有中のみで、マイクの音は送りません。アプリによっては音が出ないことがあります。';

  @override
  String get settingsSendSoundPermission =>
      'Android ではこの権限を「音声の録音」と呼び、「マイク」の項目に表示します。Ferret が取得するのは、スマートフォンが再生する音だけです。';

  @override
  String get settingsSendSoundDenied =>
      'Android で許可されませんでした。変更するには、Android のアプリ設定で Ferret を開き、「権限」→「マイク」を選んでください。';

  @override
  String get settingsSendSoundUnsupported => '音声の送信には Android 10 以降が必要です。';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'タブレット',
        'other': 'スマートフォン',
      },
    );
    return 'この$_temp0では画面をキャプチャできません';
  }

  @override
  String get settingsHistoryTitle => '履歴';

  @override
  String get settingsHistoryEmptyShared => 'この画面を表示したデバイスはまだありません。';

  @override
  String get clearHistory => '履歴を消去';

  @override
  String get settingsPerDevice => '特定のパソコンからの確認を止めるには、ホームからそのパソコンを開いてください。';

  @override
  String get summaryOff => 'オフ';

  @override
  String get summaryAsks => '毎回確認';

  @override
  String get summaryCantCapture => 'キャプチャできません';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0の画面の表示を確認する';
  }

  @override
  String get permissionAskOff => '画面はすべてのパソコンに対してオフです。「設定」→「パソコン向け」でオンにしてください。';

  @override
  String healthAsks(String device) {
    return '$deviceで毎回確認します';
  }

  @override
  String get healthTryAgainHelp => '「画面を表示」を選ぶと、もう一度試せます。';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'タブレット',
        'other': 'スマートフォン',
      },
    );
    return 'この$_temp0ではオフです';
  }

  @override
  String get healthShareOffHelp =>
      '「設定」→「パソコン向け」を開き、「パソコンからの画面表示の確認を許可」をオンにしてください。';

  @override
  String healthShareBlocked(String device) {
    return '$deviceに対してオフです';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return 'このページの下にある「$_temp0の画面の表示を確認する」を、$deviceについてオンにしてください。';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return 'いま$_temp0の画面を表示中';
  }

  @override
  String get healthShareAsks => '毎回確認します';

  @override
  String get healthViewing => 'ここに画面を表示中';

  @override
  String healthTurnedOff(String device) {
    return '$deviceではオフです';
  }

  @override
  String healthUnsupported(String device) {
    return '$deviceは画面を共有できません';
  }

  @override
  String healthCannotAsk(String device) {
    return '$deviceで確認を表示できませんでした';
  }

  @override
  String healthFailed(String device) {
    return '$deviceが画面をキャプチャできませんでした';
  }

  @override
  String get healthDecoderFailed => 'このパソコンで映像を表示できませんでした';

  @override
  String get healthDecoderMissing => 'このパソコンには、まずビデオデコーダーが必要です';

  @override
  String get targetCable => 'ケーブル';

  @override
  String get targetWireless => 'ワイヤレス デバッグ';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0に、Android のプラットフォームツール(adb を含みます)をインストールしてください。このページは自動で次に進みます。';
  }

  @override
  String get setupDownloadToolTitle => 'Android のヘルパーツールを入手';

  @override
  String get setupDownloadToolBody =>
      'Ferret が Google から Android のプラットフォームツール(約 16 MB)を1回だけダウンロードします。';

  @override
  String get download => 'ダウンロード';

  @override
  String get downloading => 'ダウンロード中…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'ダウンロードが完了しませんでした。$_temp0のインターネット接続を確認して、もう一度お試しください。';
  }

  @override
  String get setupStartToolTitle => 'Android のヘルパーツールを起動';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'Ferret は$_temp0で adb を起動できません。Android Studio を開くか、ターミナルで adb start-server を実行してください。このページは自動で次に進みます。';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0で Ferret の許可が必要です';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のプライバシー設定の「ローカルネットワーク」で Ferret を許可してください。';
  }

  @override
  String get buttonBack => '戻る';

  @override
  String get buttonHome => 'ホーム';

  @override
  String get buttonRecents => '最近使ったアプリ';

  @override
  String get receiverAirplayTitle => 'iPhone と iPad の画面をここに表示';

  @override
  String get receiverAirplayBody =>
      'このパソコンが、iPhone のコントロールセンターの「画面ミラーリング」に表示されます。表示する前に、毎回確認されます。';

  @override
  String get receiverOtherTitle => 'ほかのデバイスの画面をここに表示';

  @override
  String get receiverOtherBody => '表示する前に、毎回確認されます。';

  @override
  String allowTitle(String device) {
    return '$deviceが画面をここに表示しようとしています';
  }

  @override
  String get allow => '表示';

  @override
  String get dontAllow => '許可しない';

  @override
  String get close => '閉じる';

  @override
  String get showAgain => 'もう一度表示';

  @override
  String get askAgain => 'もう一度確認';

  @override
  String askAgainIn(String time) {
    return '$time後にもう一度確認できます。';
  }

  @override
  String get how => '方法';

  @override
  String get why => '理由';

  @override
  String get wake => 'スリープ解除';

  @override
  String get notMine => '自分のではない';

  @override
  String get showIt => '表示';

  @override
  String startingCableTitle(String device) {
    return '$deviceを表示しています…';
  }

  @override
  String waitingNothing(String device) {
    return '$deviceに何も表示されませんか？ Ferret からの通知を開いてください。';
  }

  @override
  String get waitingWhy => 'Android は毎回確認します。Ferret は省略できませんし、省略もしません。';

  @override
  String timeLeft(String time) {
    return '残り$time';
  }

  @override
  String reconnectingTitle(String device) {
    return '$deviceに再接続中…';
  }

  @override
  String lostTitle(String device) {
    return '$deviceとの接続が切れました';
  }

  @override
  String lostBody(String device) {
    return '$deviceが戻ると、自動で再開します。';
  }

  @override
  String lostCableBody(String device) {
    return '$deviceをもう一度つないでください。映像は自動で再開します。';
  }

  @override
  String notConnectedWaits(String device) {
    return '$deviceが接続されると、自動で始まります。';
  }

  @override
  String get orDivider => 'または';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceを$_temp0につなぐ';
  }

  @override
  String get plugInBody => 'クリックや入力もできます。';

  @override
  String get buttonRotate => '回転';

  @override
  String get buttonKeyboard => 'キーボード';

  @override
  String get buttonScreenshot => 'スクリーンショット';

  @override
  String screenshotSaved(String folder) {
    return '$folderに保存しました';
  }

  @override
  String get screenshotFailed => 'スクリーンショットを保存できませんでした。';

  @override
  String get showInFinder => 'Finder で表示';

  @override
  String get showInFolder => 'フォルダで表示';

  @override
  String get buttonNotifications => '通知パネル';

  @override
  String get buttonVolumeUp => '音量を上げる';

  @override
  String get buttonVolumeDown => '音量を下げる';

  @override
  String get buttonPower => '電源';

  @override
  String get more => 'その他';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name（$key）';
  }

  @override
  String get keyRightClick => '右クリック';

  @override
  String get keyMiddleClick => '中クリック';

  @override
  String get viewOnly => '表示のみ';

  @override
  String viewOnlyBody(String device) {
    return '$deviceが共有するのは映像だけで、操作はできません。クリックや入力をするには、ケーブルでつないでください。';
  }

  @override
  String get viewOnlyAirplayBody => 'iPhone や iPad が共有するのは映像だけで、操作はできません。';

  @override
  String get controlWithCable => 'ケーブルで操作';

  @override
  String get viewOnlyToast => '表示のみです。';

  @override
  String get keepToolbar => 'ツールバーを表示したままにする';

  @override
  String get phoneScreenOff => 'スマホの画面をオフ';

  @override
  String get soundTitle => 'サウンド';

  @override
  String get soundDetailHere => 'ここ';

  @override
  String get soundDetailThere => 'スマートフォン';

  @override
  String get soundDetailNone => 'なし';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0で再生';
  }

  @override
  String soundThere(String device) {
    return '$deviceで再生';
  }

  @override
  String get soundVolume => '音量';

  @override
  String soundMovesNote(String device) {
    return 'ここで音を再生している間、$deviceは無音になります。';
  }

  @override
  String soundCopiesNote(String device) {
    return '$deviceでも音が鳴り続けます。ここだけで聞くには、$deviceの音量を下げてください。一部の動画アプリなど、キャプチャを禁止しているアプリは無音になります。';
  }

  @override
  String soundNextTime(String device) {
    return '$deviceでもう一度許可が必要なため、音声は次回から始まります。';
  }

  @override
  String soundNotAllowed(String device) {
    return '$deviceは音声を送信していません。スマートフォンで Ferret を開き、「設定」→「画面」で「音声も送信」をオンにしてください。';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$deviceは音声を送信できません。Android 11 以降が必要で、映像を始めるときに画面のロックが解除されている必要があります。';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$deviceは音声を送信できません。Android 10 以降と、最新の Ferret が必要です。';
  }

  @override
  String soundFailed(String device) {
    return '$deviceの音声をキャプチャできませんでした。停止してから、もう一度画面を表示してください。';
  }

  @override
  String get soundNoOutput => 'このパソコンで音を再生できませんでした。サウンド出力を確認してください。';

  @override
  String get soundAirplay => 'AirPlay の音声にはまだ対応していません。音は iPhone から出ます。';

  @override
  String get soundWaiting => '音声を待っています…';

  @override
  String get qualityGood => '良好';

  @override
  String get qualitySlow => '遅い';

  @override
  String get qualityPoor => '悪い';

  @override
  String get pictureTitle => '映像';

  @override
  String pictureTooltip(String quality) {
    return '映像: $quality';
  }

  @override
  String get presetAuto => '自動';

  @override
  String get presetAutoBody => 'Ferret が調整します';

  @override
  String get presetSharp => '高画質';

  @override
  String get presetSharpBody => '元のサイズ';

  @override
  String get presetFast => '高速';

  @override
  String get presetFastBody => '小さめで滑らか';

  @override
  String get presetRestarts => '変更すると、映像が再開されます。';

  @override
  String presetNextTime(String device) {
    return '変更には$deviceでもう一度許可が必要なため、次回から反映されます。';
  }

  @override
  String get presetAirplay => '画質は iPhone が選びます。';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'いまは$_temp0で簡易表示です(毎秒約10コマ)。';
  }

  @override
  String get details => '詳細';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => 'ケーブル';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => '代わりにケーブルで表示しています。';

  @override
  String noticeCableNoAsk(String device) {
    return 'ケーブルでつないでいると、$deviceは毎回確認しません。ご自分のスマートフォンでのみ使ってください。';
  }

  @override
  String noticeSlow(String device) {
    return '$deviceとの接続が遅くなっています。';
  }

  @override
  String noticeSlowHelp(String device) {
    return '$deviceとの接続が遅くなっています。Wi-Fi に近づくか、ケーブルでつないでください。';
  }

  @override
  String get useFast => '高速にする';

  @override
  String get textFieldHint => '入力またはペーストして Enter キーを押す';

  @override
  String get send => '送信';

  @override
  String replaceTitle(String current, String next) {
    return '$currentの表示を止めて、$nextを表示しますか？';
  }

  @override
  String replaceConfirm(String device) {
    return '$deviceを表示';
  }

  @override
  String leaveTitle(String device) {
    return '$deviceの表示を止めますか？';
  }

  @override
  String get leaveBody => 'このページを離れると、両方のデバイスで共有が停止します。';

  @override
  String get keepShowing => '表示を続ける';

  @override
  String setupTitle(String device) {
    return '$deviceをケーブルで表示';
  }

  @override
  String get setupSubtitle => 'スマートフォン側にアプリは不要です。';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'スマートフォンを$_temp0につなぐ';
  }

  @override
  String get stepDebugging => 'USB デバッグをオンにする';

  @override
  String get stepDebuggingOn => 'スマートフォンで:';

  @override
  String get stepDebugging1 => '「設定」→「デバイス情報」';

  @override
  String get stepDebugging2 => '「ビルド番号」を7回タップ';

  @override
  String get stepDebugging3 => '「設定」→「システム」→「開発者向けオプション」→「USB デバッグ」';

  @override
  String get brandsToggle => 'Samsung、Xiaomi、そのほか';

  @override
  String get brandsBody =>
      'Samsung: 「ビルド番号」は「デバイス情報」→「ソフトウェア情報」にあります。\nXiaomi: 「ビルド番号」ではなく OS バージョンをタップし、さらに(セキュリティ設定の)「USB デバッグ」もオンにしてください。そうしないと、クリックが効きません。\nそのほかのスマートフォン: 「設定」で「ビルド番号」を検索してください。';

  @override
  String get stepAllow => 'スマートフォンで「許可」をタップ';

  @override
  String stepAllowNamed(String device) {
    return '$deviceで「許可」をタップします。「このパソコンからの USB デバッグを常に許可する」にチェックを入れてください。';
  }

  @override
  String get setupWaiting => 'スマートフォンを待っています…';

  @override
  String get setupCables => '充電専用のケーブルが多くあります。別のケーブルをお試しください。';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '許可すると、$_temp0は確認なしでスマートフォンの画面を見たり操作したりできます。ご自分のスマートフォンでのみ行ってください。';
  }

  @override
  String get setupUnsupported => 'このパソコンでは、ケーブルでスマートフォンを表示できません。';

  @override
  String airplayOn(String device) {
    return '$deviceで:';
  }

  @override
  String get airplayStep1 => 'コントロールセンターを開く(右上から下にスワイプ)';

  @override
  String get airplayStep2 => '「画面ミラーリング」をタップ';

  @override
  String airplayStep3(String computer) {
    return '「$computer」を選ぶ';
  }

  @override
  String airplayListeningLeft(String time) {
    return '待機中… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote => '表示のみで、音声は出ません。ベータ版: iOS のアップデートで使えなくなることがあります。';

  @override
  String get airplayMacTitle => 'Mac にはすでに機能があります';

  @override
  String airplayMacBody(String device) {
    return '$deviceで、「画面ミラーリング」からこの Mac を選ぶか、iPhone ミラーリングを使ってください。';
  }

  @override
  String get useFerretAnyway => 'Ferret を使う';

  @override
  String airplayConnecting(String device) {
    return '$deviceが接続しようとしています';
  }

  @override
  String get airplayConnectingBody =>
      '表示されている名前は、そのデバイスが自分で付けたものです。ご自分のものである場合のみ許可してください。';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0は選ばれませんでした';
  }

  @override
  String get airplayTimedOutBody => 'Ferret は2分間待機してから、停止しました。';

  @override
  String get listenAgain => 'もう一度待機';

  @override
  String viewingDetail(String time, String way) {
    return '$timeから · $way';
  }

  @override
  String viewingAsking(String device) {
    return '$deviceに確認しています…';
  }

  @override
  String get lookForCableTitle => 'ケーブルでつないだスマートフォンを探す';

  @override
  String get lookForCableBody => 'USB デバッグをオンにして接続している Android スマートフォンを表示します。';

  @override
  String get summaryCable => 'ケーブルを探します';

  @override
  String sharingReconnecting(String device) {
    return '$deviceとの接続が切れました。戻るまで少し待っています。';
  }

  @override
  String get endStoppedHereTitle => '停止しました';

  @override
  String endStoppedHereBody(String device) {
    return '$deviceは画面を共有しなくなりました。';
  }

  @override
  String get allowNoticeBody => 'ご自分のものである場合のみ許可してください。';

  @override
  String get controlAsk => '操作';

  @override
  String get controlAsking => '確認中…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceで「今回のみ」か「常に」をタップすると、$_temp0からクリックや入力ができます。';
  }

  @override
  String noticeControlAllowed(String device) {
    return '$deviceをクリックや入力で操作できます。';
  }

  @override
  String noticeControlDenied(String device) {
    return '$deviceで操作が許可されませんでした。表示は引き続き見られます。';
  }

  @override
  String noticeControlTimedOut(String device) {
    return '$deviceで応答がありませんでした。「操作」をクリックすると、もう一度確認できます。';
  }

  @override
  String noticeControlStopped(String device) {
    return '$deviceが操作を停止しました。表示は引き続き見られます。';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Wi-Fi 経由でクリックや入力をするには、$deviceで Ferret の操作をオンにしてください。そちらで Ferret を開き、「設定」→「パソコン向け」を選びます。';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return '画面の表示中に、$computerに$phoneの操作を許可しますか？';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return '$computerに$phoneの操作を許可しますか？';
  }

  @override
  String controlAskBody(String computer) {
    return 'この画面を表示している間、停止するまで、$computerからここをタップ、スワイプ、入力できます。';
  }

  @override
  String get controlAlways => '常に';

  @override
  String get controlOnce => '今回のみ';

  @override
  String get controlNo => 'しない';

  @override
  String controlledTitle(String computer) {
    return '$computerに操作されています';
  }

  @override
  String get controlledBody => 'この画面を表示している間、ここをタップしたり入力したりできます。';

  @override
  String get controlStop => '操作を停止';

  @override
  String get controlStopSharing => '共有を停止';

  @override
  String get noticeControlChannel => 'パソコンからの操作';

  @override
  String get settingsControlTitle => 'パソコンからの操作';

  @override
  String get settingsControlPowerUps =>
      'この画面を表示しているパソコンは、パワーアップを通じて、ここをタップしたり入力したりできます。先に確認が表示されます。';

  @override
  String get settingsControlService =>
      'Ferret の操作がオンです。この画面を表示しているパソコンは、確認のあと、ここをタップしたり入力したりできます。';

  @override
  String get settingsControlOff =>
      'この画面を表示しているパソコンに、ここをタップしたり入力したりさせるには、Android の「ユーザー補助」設定で Ferret の操作をオンにしてください。';

  @override
  String get settingsControlTurnOn => 'Ferret の操作をオンにする…';

  @override
  String get settingsControlTurnOnShort => '操作をオンにする…';

  @override
  String get settingsControlOpen => 'ユーザー補助の設定';

  @override
  String get settingsControlOpenShort => '設定を開く';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台のパソコン',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0が、確認なしで$_temp1を操作できます。';
  }

  @override
  String get settingsControlAskAgain => '毎回確認';

  @override
  String get controlDisclosureTitle => 'Ferret の操作をオンにしますか？';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return 'Ferret の操作は、Android のユーザー補助サービスです。オンにすると、ペアリングしたパソコンから、$_temp0でタップ、スワイプ、「戻る」や「ホーム」の操作、入力ができます。\n\n動作するのは、そのパソコンにこの画面を表示していて、操作を許可した間だけです。その間は、「停止」つきの通知がずっと表示されます。\n\n入力のために、入力中のテキスト欄を読み取ります。それ以外は読み取らず、保存もせず、どこにも送信しません。';
  }

  @override
  String get controlDisclosureSteps =>
      '次に、「ユーザー補助」で Ferret の操作をタップし、オンにしてください。';

  @override
  String get controlDisclosureOpen => '設定を開く';

  @override
  String get notNow => '今はしない';

  @override
  String useCamera(String device) {
    return '$deviceのカメラを使う';
  }

  @override
  String get useCameraShort => 'カメラを使う';

  @override
  String cameraWindowTitle(String device) {
    return '$device — カメラ';
  }

  @override
  String get cameraSavePicture => '写真を保存';

  @override
  String get cameraSwitch => 'カメラを切り替え';

  @override
  String get cameraUseAgain => 'もう一度使う';

  @override
  String get cameraPictureNote => '720p、毎秒30フレーム。Web カメラと同じです。';

  @override
  String cameraWaitingBody(String device) {
    return '$deviceで「今回のみ」か「常に」をタップすると、カメラがオンになります。';
  }

  @override
  String cameraWaitingNothing(String device) {
    return '$deviceに何も表示されませんか？ そちらで Ferret を開いてください。';
  }

  @override
  String cameraDeniedBody(String device) {
    return '$deviceで「しない」がタップされました。';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$deviceは使用中です';
  }

  @override
  String get cameraBusyBody => '画面またはカメラが、すでにほかのデバイスに使われています。先にそちらを停止してください。';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$deviceはカメラを共有できません';
  }

  @override
  String get cameraUnsupportedBody =>
      'スマートフォンのカメラを使うには、最新の Ferret が入った Android スマートフォンが必要です。';

  @override
  String cameraTurnedOffTitle(String device) {
    return '$deviceでカメラがオフです';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceで Ferret を開き、「設定」→「パソコン向け」で「パソコンからのカメラ使用の確認を許可」をオンにしてください。そのあと、そちらで$_temp0を開き、確認が許可されているか見てください。';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$deviceでカメラをオンにできませんでした';
  }

  @override
  String cameraCannotStartBody(String device) {
    return '$deviceで Ferret を開き、カメラを許可してください。そのあと、もう一度お試しください。';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return '$deviceのカメラはオフです。';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$deviceがカメラをオフにしました';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android がカメラを閉じたか、別のアプリが使い始めました。$deviceの準備ができたら、もう一度使ってください。';
  }

  @override
  String cameraFailedBody(String device) {
    return '$deviceでカメラを起動できませんでした。';
  }

  @override
  String cameraViewingTitle(String device) {
    return '$deviceのカメラを使用中';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return '$timeに$deviceのカメラを$duration使いました';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$timeに$deviceが$_temp0のカメラを$duration使いました';
  }

  @override
  String cameraLeaveTitle(String device) {
    return '$deviceのカメラの使用を止めますか？';
  }

  @override
  String get cameraLeaveBody => 'このページを離れると、カメラがオフになります。';

  @override
  String get cameraKeep => 'オンのままにする';

  @override
  String cameraAskTitle(String computer) {
    return '$computerがカメラを使おうとしています';
  }

  @override
  String get cameraAskBody => '停止するまで、カメラで映像を見たり、マイクで音を聞いたりします。';

  @override
  String cameraOnTitle(String computer) {
    return '$computerにカメラを使用中';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0を通じて、映像を見たり音を聞いたりしています。$timeから。';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレットの',
        'other': 'このスマートフォンの',
      },
    );
    return '$_temp0カメラで映像を見ています。マイクはオフです。$timeから。';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0を通じて、映像を見たり音を聞いたりしています';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレットの',
        'other': 'このスマートフォンの',
      },
    );
    return '$_temp0カメラで映像を見ています';
  }

  @override
  String get noticeCameraChannel => 'パソコン向けのカメラ';

  @override
  String get settingsCameraTitle => 'パソコン向けのカメラ';

  @override
  String get settingsCameraAllow => 'パソコンからのカメラ使用の確認を許可';

  @override
  String get settingsCameraAllowBody =>
      '「今回のみ」「常に」「しない」から選びます。カメラがオンの間は、「停止」つきの通知が表示されたままになります。';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台のパソコンが、確認なしでこのカメラを使えます。',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0のカメラの使用を確認する';
  }

  @override
  String get permissionCameraAskOff =>
      'カメラはすべてのパソコンに対してオフです。「設定」→「パソコン向け」でオンにしてください。';

  @override
  String get cameraTitle => 'カメラ';

  @override
  String displayUse(String device) {
    return '$deviceをディスプレイとして使う';
  }

  @override
  String displayStopUsing(String device) {
    return '$deviceをディスプレイとして使うのをやめる';
  }

  @override
  String get displayUseShort => 'ディスプレイにする';

  @override
  String get displayStopShort => 'ディスプレイを停止';

  @override
  String displayAskingTitle(String device) {
    return '$deviceにディスプレイになるよう確認しています…';
  }

  @override
  String displayAskingBody(String device) {
    return '$deviceで許可する必要があります。';
  }

  @override
  String displayStartingTitle(String device) {
    return '$device用のディスプレイを作成しています…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceは$_temp0のディスプレイです';
  }

  @override
  String displayExtendingDetail(String time) {
    return '$timeから · 配置は「システム設定」→「ディスプレイ」で調整できます';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$deviceでディスプレイになるのが許可されませんでした',
        'timedOut': '$deviceで応答がありませんでした',
        'busy': '$deviceはすでに別のパソコンのディスプレイです',
        'unsupported': '$deviceはまだディスプレイになれません。そちらで Ferret をアップデートしてください。',
        'notConnected': '$deviceは接続されていません',
        'noAnswer': '$deviceから応答がありません',
        'cannotExtend': 'この Mac では拡張ディスプレイを作成できません。macOS 12.3 以降が必要です。',
        'needsScreenRecording':
            '$deviceをディスプレイとして使うには、「画面収録」で Ferret を許可してください',
        'stoppedHere': '$deviceをディスプレイとして使うのをやめました',
        'stoppedThere': '$deviceがディスプレイでなくなりました',
        'lostConnection': '$deviceとの接続が切れたため、ディスプレイがなくなりました',
        'systemEnded': 'macOS が$deviceのディスプレイを終了しました',
        'other': '$deviceのディスプレイが動作しなくなりました',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      '「システム設定」→「プライバシーとセキュリティ」→「画面収録」で Ferret をオンにし、Ferret を終了してからもう一度開いてください。スイッチがグレーの場合、会社の Mac では IT 管理者が設定を決めています。';

  @override
  String get displayOpenSettings => '設定を開く';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'android': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceが、$_temp0をディスプレイとして使おうとしています';
  }

  @override
  String get displayAllowBody =>
      'マウスとキーボードで、そのデスクトップを操作できます。ご自分のものである場合のみ許可してください。';

  @override
  String get displayAllow => '許可';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'android': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0は$deviceのディスプレイです';
  }

  @override
  String displayShowingDetail(String time) {
    return '$timeから · Esc キーで全画面表示を終了';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — ディスプレイ';
  }

  @override
  String displayConnectingTitle(String device) {
    return '$deviceに接続中…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$deviceが、この画面と同じサイズのディスプレイを作成しています。';
  }

  @override
  String displayBarTitle(String device) {
    return '$deviceのディスプレイ';
  }

  @override
  String get displayEscHint => 'Esc キーで全画面表示を終了';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'android': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$deviceが$_temp0をディスプレイとして使うのをやめました',
        'stoppedHere': '$deviceのディスプレイをやめました',
        'lostConnection': '$deviceとの接続が切れました',
        'noAnswer': '$deviceがディスプレイを送ってきませんでした',
        'denied': '$deviceが申し出を取り下げました',
        'other': '$deviceのディスプレイが動作しなくなりました',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$deviceではまだクリックを受け付けられません。そちらで、アクセシビリティで Ferret を許可してください。';
  }

  @override
  String get displayAllowBodyTouch => '指がマウスの代わりになります。ご自分のものである場合のみ許可してください。';

  @override
  String displayShowingSince(String time) {
    return '$timeから';
  }

  @override
  String get displayTouchHint => 'タップでクリック · 長押しで右クリック · 2本指でスクロール';

  @override
  String displayHandleLabel(String device) {
    return '$deviceのディスプレイのバーを表示';
  }

  @override
  String displayStopTitle(String device) {
    return '$deviceのディスプレイをやめますか？';
  }

  @override
  String displayStopBody(String device) {
    return 'この画面にあるウインドウは、$deviceに戻ります。';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip => 'テストでは動作していますが、実機での検証はまだ十分ではありません';

  @override
  String inBeta(String text) {
    return '$text（ベータ版）';
  }

  @override
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'タブレット',
        'other': 'スマートフォン',
      },
    );
    return 'この$_temp0は$deviceのディスプレイです';
  }

  @override
  String get displayingBody => 'タップすると、もう一度表示します。バックグラウンドで10分たつと、自動で停止します。';

  @override
  String get desktop => 'デスクトップ';

  @override
  String get openAppShort => 'アプリを開く';

  @override
  String openAppOn(String device) {
    return '$device のアプリをウインドウで開く';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — デスクトップ';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key キーで全画面表示を終了';
  }

  @override
  String desktopSearchHint(String device) {
    return '$device のアプリを検索';
  }

  @override
  String desktopOnPhone(String device) {
    return '$device で開いているアプリ';
  }

  @override
  String get appKeepOnTop => '常に手前に表示';

  @override
  String appMoveToPhone(String device) {
    return '$device に戻す';
  }

  @override
  String get appOpenOwnWindow => '別のウインドウで開く';

  @override
  String get appMoveToDesktop => 'デスクトップに移す';

  @override
  String get desktopFavourites => 'お気に入り';

  @override
  String get desktopRecent => '最近';

  @override
  String get desktopAllApps => 'すべてのアプリ';

  @override
  String desktopNoResults(String query) {
    return '「$query」に一致するアプリはありません';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => '設定';

  @override
  String get desktopSettingsApp => 'デスクトップの設定';

  @override
  String get desktopWallpaperTracks => '足あと';

  @override
  String get desktopWallpaperPaws => '肉球';

  @override
  String get desktopWallpaperRelay => 'リレー';

  @override
  String get desktopWallpaperOled => 'ブラック（OLED）';

  @override
  String get desktopPhoneApps => 'スマートフォンのアプリ';

  @override
  String get desktopAppSize => 'アプリのサイズ';

  @override
  String get desktopAppSizeKeywords => '拡大 縮小 ズーム 大きく 小さく 文字';

  @override
  String get desktopAppSizeNote => 'これから開くアプリに新しいサイズが使われます。';

  @override
  String get desktopPictures => '画像';

  @override
  String get desktopAddFavourite => 'お気に入りに追加';

  @override
  String get desktopRemoveFavourite => 'お気に入りから削除';

  @override
  String desktopLoading(String device) {
    return '$device のアプリを確認しています…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return '$device を接続';
  }

  @override
  String get desktopNeedsCableBody =>
      'デスクトップは adb でスマートフォンのアプリを開きます: USB デバッグを有効にした USB ケーブル、または同じ Wi-Fi でのワイヤレスデバッグ。';

  @override
  String get desktopNeedsAndroidTitle => 'デスクトップには Android 10 以降が必要です';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device は Android $version です。';
  }

  @override
  String get desktopNoAppsTitle => 'アプリが見つかりません';

  @override
  String desktopNoAppsBody(String device) {
    return '$device のロックを解除して、もう一度お試しください。';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device はこれ以上同時にアプリを送れません';
  }

  @override
  String desktopLimitBody(String app) {
    return '$app を開くには、ウィンドウを 1 つ閉じてください。';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app は $device に戻りました';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret はアプリを前面に表示できませんでした。スマートフォンの最近使ったアプリから開いてください。';

  @override
  String desktopWelcomeTitle(String device) {
    return '$device のアプリは Dock にあります';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return 'クリックするとウインドウで開きます。$keys ですべてのアプリを検索できます。';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      'クリックするとウインドウで開きます。虫めがねですべてのアプリを検索できます。';

  @override
  String appOpening(String app) {
    return '$app を開いています…';
  }

  @override
  String appMoving(String app, String device) {
    return '$app を $device から移動しています…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app は $device に残りました';
  }

  @override
  String get appStayedBody =>
      'スマートフォン本体の画面でしか開かないアプリもあります。分割画面中なら、解除してもう一度お試しください。';

  @override
  String appLockedTitle(String device) {
    return '$deviceのロックを解除してください';
  }

  @override
  String appLockedBody(String app) {
    return 'ロックが解除されるとすぐに、$appがここで開きます。';
  }

  @override
  String get endPhoneLockedBody => 'ロックを解除してから、もう一度お試しください。';

  @override
  String appFailedTitle(String device, String app) {
    return '$device は $app を送れませんでした';
  }

  @override
  String get appFailedBody => 'もう一度試すか、スマートフォンを再起動してください。';

  @override
  String appDisconnectedTitle(String device) {
    return '$device は接続されていません';
  }

  @override
  String appDisconnectedBody(String app) {
    return 'もう一度接続してから、$app を開き直してください。';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return '$device のアプリを確認できませんでした';
  }

  @override
  String dropHoverTitle(String device) {
    return 'ドロップして$deviceに送信';
  }

  @override
  String get dropHoverAdb => 'アプリ (.apk) はインストールされます。ほかのファイルはダウンロードに保存されます。';

  @override
  String get dropHoverFerret =>
      'ファイルは Ferret が受け取ったものを保存する場所に届きます。アプリをインストールするには、ケーブルでつなぐか、ワイヤレス デバッグをオンにしてください。';

  @override
  String filesCopying(String file, String device, int percent) {
    return '$fileを$deviceにコピーしています… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイルを$deviceにコピーしています… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return '$fileを$deviceに送信しています… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイルを$deviceに送信しています… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return '$appを$deviceにコピーしています… $percent%';
  }

  @override
  String appInstalling(String app) {
    return '$appをインストールしています…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return '$appをインストールしています ($index/$total)…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return '$appをインストールしています… $deviceで確認を求められていないか見てください。';
  }

  @override
  String appInstalled(String app) {
    return '$appをインストールしました。';
  }

  @override
  String appUpdated(String app) {
    return '$appを更新しました。';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のアプリをインストールしました。',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '$installed個のアプリをインストールしました',
    );
    return '$_temp0。$failed個はできませんでした。';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$deviceには新しいバージョンの$appがあります。そのデータはこの古いバージョンでは使えないかもしれません。';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device では新しい $app がそのまま残ります。古いバージョンに戻せるのはテスト用ビルドだけです。';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$deviceの$appは別の提供元のものです。これをインストールするには、先にそちらでアンインストールしてください。アプリのデータは消えるので、先にバックアップしてください。';
  }

  @override
  String appNoSpace(String device, String app) {
    return '$deviceの空き容量が足りないため、$appを入れられません。';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$appは$device向けではありません。';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$appには新しい Android が必要です。';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$deviceはパソコンからのインストールをブロックしています。';
  }

  @override
  String appCouldNotInstall(String app) {
    return '$appをインストールできませんでした。';
  }

  @override
  String appFailureCode(String code) {
    return 'Android の応答: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$fileは$deviceのダウンロードにあります。';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイルが$deviceのダウンロードにあります。',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret はまだ .$extension ファイルをインストールできません。ファイルは$deviceのダウンロードにあります。';
  }

  @override
  String get foldersNotYet => 'フォルダはまだ送信できません。';

  @override
  String filesCouldNotSend(String file, String device) {
    return '$fileを$deviceに送信できませんでした。';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイルを$deviceに送信できませんでした。',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$fileは$deviceにあります。ここからインストールするには、ケーブルでつなぐか、ワイヤレス デバッグをオンにしてください。';
  }

  @override
  String filesSent(String file, String device) {
    return '$fileを$deviceに送信しました。';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイルを$deviceに送信しました。',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => 'それでも試す';

  @override
  String get openApp => '開く';

  @override
  String get showDetails => '詳細';

  @override
  String get showFailed => '表示';

  @override
  String get sendFile => 'ファイルを送信…';

  @override
  String closeAppTitle(String app) {
    return '$app を閉じますか？';
  }

  @override
  String closeAppBody(String device) {
    return '$device でも閉じられます。';
  }

  @override
  String closeAppNamed(String app) {
    return '$app を閉じる';
  }

  @override
  String get dontAskAgain => '今後は確認しない';

  @override
  String get forceStop => '強制停止';

  @override
  String forceStopTitle(String app) {
    return '$app を強制停止しますか？';
  }

  @override
  String forceStopBody(String device) {
    return '$device での動作はバックグラウンドも含めてすべて止まります。保存していない内容は失われることがあります。';
  }

  @override
  String get desktopAskBeforeClosing => 'アプリを閉じる前に確認';

  @override
  String get desktopAskBeforeClosingKeywords => '閉じる 終了 停止 確認 ウィンドウ';

  @override
  String get desktopOpenInWindow => 'ウィンドウで開く';
}
