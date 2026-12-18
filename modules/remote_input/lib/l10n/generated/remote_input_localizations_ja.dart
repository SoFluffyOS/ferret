// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class RemoteInputLocalizationsJa extends RemoteInputLocalizations {
  RemoteInputLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '操作';

  @override
  String get useAsTouchpad => '操作';

  @override
  String get back => '戻る';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceに$_temp0の操作を許可しますか？';
  }

  @override
  String consentBody(String device) {
    return '停止するまで、$deviceがここでポインタの移動、クリック、入力を行えます。操作中はずっと表示されます。';
  }

  @override
  String get allowOnce => '今回のみ許可';

  @override
  String get allowAlways => '常に許可';

  @override
  String get dontAllow => '許可しない';

  @override
  String controlledBy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0を操作中';
  }

  @override
  String controlledSince(String time) {
    return '$timeから。ポインタの移動と入力ができます。';
  }

  @override
  String get stop => '操作を停止';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0を操作中';
  }

  @override
  String get activityStop => '停止';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0を操作しました';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分間',
      zero: '1分未満',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '「操作を停止」をタップすると、$_temp0を取り戻せます。';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceはまだ$_temp0を操作できません';
  }

  @override
  String permissionBody(String device) {
    return 'アクセシビリティ設定で Ferret を許可してから、$deviceでもう一度お試しください。';
  }

  @override
  String get openSettings => '設定を開く';

  @override
  String get dismiss => '閉じる';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分間',
      zero: '1分未満',
    );
    return '$timeに$deviceが$_temp0を$_temp1操作しました';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '自分のデバイスに$_temp0の操作を許可';
  }

  @override
  String get settingsEnabledBody =>
      'iPhone や Android がトラックパッドとキーボードになったり、別のパソコンのキーボードとマウスを使えたりします。毎回、先に確認が表示されます。';

  @override
  String get statusReadyQuartz => 'オンです。アクセシビリティのアクセスを使います。';

  @override
  String get statusReadySendInput => 'オンです。管理者として実行中のアプリは操作できません。';

  @override
  String get statusReadyUinput => 'オンです。仮想入力デバイスを使います。';

  @override
  String get statusReadyXdotool => 'オンです。X11 でのみ動作する xdotool を使います。';

  @override
  String get statusReadyYdotool => 'オンです。ydotool を使います。';

  @override
  String get statusNeedsPermission => 'アクセシビリティのアクセスがオフです';

  @override
  String get statusNeedsPermissionBody =>
      'macOS では、アプリがポインタを動かしたり入力したりする前に許可が必要です。リストで Ferret をオンにしてから戻ってください。スイッチがグレーの場合、会社の Mac では IT 管理者が設定を決めています。';

  @override
  String get allowAccess => 'アクセスを許可';

  @override
  String get statusNoLinuxBackend => 'このパソコンはまだ操作できません';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret には /dev/uinput への書き込み権限、または xdotool (X11)か ydotool (Wayland)が必要です。パッケージマネージャでどれかをインストールしてから、もう一度確認してください。';

  @override
  String get statusYdotoolNotRunning => 'ydotool はインストール済みですが、サービスが動いていません';

  @override
  String get statusYdotoolNotRunningBody =>
      'ydotoold サービスを開始してから、もう一度確認してください。';

  @override
  String get statusFailed => 'まだ確認していません';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'Ferret は、$_temp0を操作できるかどうかをまだ把握していません。もう一度確認してください。';
  }

  @override
  String get checkAgain => '再確認';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '特定の iPhone やパソコンに、確認なしで$_temp0の操作を許可するには、ホームからそのデバイスを開いてください。';
  }

  @override
  String get settingsHostTitle => 'ポインタとキーボード';

  @override
  String get settingsTouchpadTitle => 'タッチパッド';

  @override
  String get summaryOn => 'オン';

  @override
  String get summaryOff => 'オフ';

  @override
  String get summaryNeedsAccess => 'アクセスが必要';

  @override
  String get summaryUnavailable => 'まだ使えません';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '確認なしで$_temp0を操作';
  }

  @override
  String get permissionAlwaysDetail => '「操作を停止」で止められるよう、操作中はずっと表示されます。';

  @override
  String get permissionAlwaysOff => '操作がオフです。「設定」→「操作」でオンにしてください。';

  @override
  String get settingsHistoryTitle => '操作した人';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0を操作したデバイスはまだありません。';
  }

  @override
  String get clearHistory => '履歴を消去';

  @override
  String get settingsSpeed => 'タッチパッドの速度';

  @override
  String get settingsSpeedBody => '同じ指の動きに対して、ポインタが動く距離です。';

  @override
  String get settingsNaturalScroll => 'ナチュラルなスクロール';

  @override
  String get settingsNaturalScrollBody =>
      '2本の指を上に動かすと下にスクロールします。スマートフォンの画面と同じ動きです。';

  @override
  String requesting(String device) {
    return '$deviceに確認しています…';
  }

  @override
  String waitingTitle(String device) {
    return '$deviceの応答を待っています';
  }

  @override
  String waitingBody(String device) {
    return '$deviceで「今回のみ許可」をクリックしてください。「常に許可」を選ぶと、次からは確認されません。';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get touchpadHint =>
      '1本指で移動します。タップでクリック、長押しで右クリック。2本指でスクロール。タップしてそのままスライドするとドラッグできます。';

  @override
  String get leftButton => '左クリック';

  @override
  String get rightButton => '右クリック';

  @override
  String get keyboardHint => 'ここに入力';

  @override
  String get showKeyboard => 'キーボード';

  @override
  String get hideKeyboard => 'キーボードを隠す';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => '左';

  @override
  String get keyRight => '右';

  @override
  String get keyUp => '上';

  @override
  String get keyDown => '下';

  @override
  String get mediaPrevious => '前へ';

  @override
  String get mediaPlayPause => '再生 / 一時停止';

  @override
  String get mediaNext => '次へ';

  @override
  String get volumeDown => '音量を下げる';

  @override
  String get volumeMute => 'ミュート';

  @override
  String get volumeUp => '音量を上げる';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$deviceで許可されませんでした。';
  }

  @override
  String deniedTimeout(String device) {
    return '$deviceで応答がありませんでした。';
  }

  @override
  String deniedBusy(String device) {
    return 'いま$deviceは別のデバイスが操作しています。';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$deviceでは、先にアクセシビリティのアクセスが必要です。$deviceで Ferret を開いて許可してください。',
        'linux':
            '$deviceでは、先に /dev/uinput への書き込み権限、または xdotool か ydotool が必要です。$deviceで Ferret を開き、「設定」→「操作」で必要なものを確認してください。',
        'other':
            '$deviceでは、先にポインタの移動と入力の許可が必要です。$deviceで Ferret を開き、「設定」→「操作」で「アクセスを許可」をクリックしてください。',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$deviceはまだ操作できません。/dev/uinput への書き込み権限、または xdotool か ydotool が必要です。$deviceで Ferret を開き、「設定」→「操作」で確認してください。',
        'other': '$deviceはまだ操作できません。$deviceで Ferret を開き、「設定」→「操作」で理由を確認してください。',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return '$deviceで操作がオフになっています。$deviceで Ferret を開き、「設定」→「操作」でオンにしてください。';
  }

  @override
  String deniedVersion(String device) {
    return '$deviceの Ferret が古いバージョンです。$deviceで Ferret をアップデートしてから、もう一度お試しください。';
  }

  @override
  String stoppedOnHost(String device) {
    return '$deviceで停止されました。';
  }

  @override
  String get stoppedIdle => 'しばらく入力がなかったため停止しました。';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'タブレット',
        'other': 'スマートフォン',
      },
    );
    return '$deviceは、この$_temp0からの操作を許可しなくなりました。';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$deviceでポインタの移動と入力ができなくなりました。$deviceでアクセシビリティのアクセスを確認してください。',
        'linux':
            '$deviceでポインタの移動と入力ができなくなりました。$deviceで Ferret を開き、「設定」→「操作」で /dev/uinput、xdotool、ydotool を確認してください。',
        'other':
            '$deviceでポインタの移動と入力ができなくなりました。$deviceで Ferret を開き、「設定」→「操作」で理由を確認してください。',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return '$deviceとの接続が切れました。';
  }

  @override
  String unreachable(String device) {
    return '$deviceから応答がありません。$deviceで Ferret を開いてください。';
  }

  @override
  String get tryAgain => '再試行';

  @override
  String healthAsksFirst(String device) {
    return '$deviceで先に確認します';
  }

  @override
  String healthAlways(String device) {
    return '$deviceで確認なしに許可済み';
  }

  @override
  String healthControlling(String device) {
    return '$deviceを操作中';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '$deviceで Ferret を開き、「設定」→「操作」で「アクセスを許可」をクリックしてください。';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return '$deviceで Ferret を開き、「設定」→「操作」で必要なものを確認してください。';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceで Ferret を開き、「設定」→「操作」で「自分のデバイスに$_temp0の操作を許可」をオンにしてください。';
  }

  @override
  String healthVersion(String device) {
    return '$deviceの Ferret のアップデートが必要です';
  }

  @override
  String healthVersionHelp(String device) {
    return '$deviceで Ferret をアップデートしてください。';
  }

  @override
  String healthNotAnswering(String device) {
    return '$deviceは前回応答しませんでした';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return '$deviceで Ferret を開いてください。';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0を操作する前に確認します';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '確認なしで$_temp0を操作できます';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0を操作中';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0ではオフです';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '「設定」→「操作」を開き、「自分のデバイスに$_temp0の操作を許可」をオンにしてください。';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac でアクセシビリティのアクセスが必要です',
        'windows': 'この PC で許可が必要です',
        'other': 'このパソコンで許可が必要です',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp => '「設定」→「操作」を開き、「アクセスを許可」をクリックしてください。';

  @override
  String get healthHostUnavailable => 'まだ操作できません';

  @override
  String get healthHostUnavailableHelp => '「設定」→「操作」を開いて、必要なものを確認してください。';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$deviceでアクセシビリティのアクセスが必要です',
        'linux': '$deviceで uinput、xdotool、ydotool のいずれかが必要です',
        'other': '$deviceで許可が必要です',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$deviceは操作できません';
  }

  @override
  String healthTurnedOff(String device) {
    return '$deviceではオフです';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceに$_temp0のロックを許可しますか？';
  }

  @override
  String lockConsentBody(String device) {
    return '$deviceが今すぐ画面をロックしようとしています。「常に許可」にすると、次からはすぐにロックされます。';
  }

  @override
  String lockDevice(String device) {
    return '$deviceをロック';
  }

  @override
  String get lockShort => 'ロック';

  @override
  String lockAsking(String device) {
    return '$deviceをロックしています…';
  }

  @override
  String lockAskingDetail(String device) {
    return '確認が表示されたら、$deviceで応答してください。';
  }

  @override
  String lockLocked(String device) {
    return '$deviceをロックしました';
  }

  @override
  String lockDenied(String device) {
    return '$deviceでロックが許可されませんでした';
  }

  @override
  String lockTimedOut(String device) {
    return '$deviceから応答がありません';
  }

  @override
  String get lockTimedOutDetail => '時間内に許可されなかったか、オフラインになりました。';

  @override
  String lockBusy(String device) {
    return '$deviceは別のデバイスについて確認中です';
  }

  @override
  String lockTurnedOff(String device) {
    return '$deviceでは操作がオフです';
  }

  @override
  String get lockTurnedOffDetail => 'そのデバイスの「設定」→「操作」でオンにしてください。';

  @override
  String lockFailed(String device) {
    return '$deviceをロックできませんでした';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '確認なしで$_temp0をロック';
  }

  @override
  String get permissionLockDetail => 'iPhone などからロックできます。ここでの確認は表示されません。';

  @override
  String presentOn(String device) {
    return '$deviceでプレゼン';
  }

  @override
  String get presentShort => 'プレゼン';

  @override
  String get presentTitle => 'プレゼンテーション';

  @override
  String get presentNext => '次へ';

  @override
  String get presentPrevious => '前へ';

  @override
  String get presentBlackScreen => '画面を暗くする';

  @override
  String get presentShowSlides => 'スライドを表示';

  @override
  String get presentTimerHint => '最初のスライドでタイマーが始まります';

  @override
  String get presentRestartTimer => '時間をタップするとリセットします';

  @override
  String get presentWorksWith =>
      'PowerPoint、Keynote、Google スライド、PDF を全画面で表示しているとき、プレゼン用リモコンのように使えます。';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceのキーボードとマウスで$_temp0を使うことを許可しますか？';
  }

  @override
  String screenConsentBody(String device) {
    return '$deviceで切り替えると、停止するまで、そのキーボードとマウスがここでポインタの移動、クリック、入力を行います。操作中はずっと表示されます。';
  }

  @override
  String get settingsScreenTitle => '1組のキーボードとマウス';

  @override
  String get shortcutScreenNext => '次のパソコンにキーボードとマウスを移す';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'キーボードとマウスを$_temp0に戻す';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のキーボードとマウスを、ほかのパソコンで使う';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next で次の接続中のパソコンに移り、$home で戻ります。各パソコンで、初回に確認が表示されます。';
  }

  @override
  String get settingsScreenSwapMac => 'PC や Linux では ⌘ を Ctrl として送る';

  @override
  String get settingsScreenSwapPc => 'Mac では Ctrl を ⌘ として送る';

  @override
  String get settingsScreenSwapBody =>
      'どちらでもコピーとペーストが同じように使えます。macOS の設定で Ctrl と ⌘ を入れ替えている場合はオフにしてください。';

  @override
  String settingsScreenNext(String names, String next) {
    return 'オンです。$next で$namesに移ります。';
  }

  @override
  String get settingsScreenNoTarget =>
      'オンです。切り替え先のパソコンがまだありません。ほかのパソコンで Ferret を開いてください。';

  @override
  String get settingsScreenAccess => '入力監視とアクセシビリティが必要です';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のキーとポインタを、ほかのパソコンに移している間も Ferret が保持するために必要です。両方を許可しても表示が残る場合は、Ferret を終了してもう一度開いてください。';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return '別のアプリが $next または $home を使っているため、Ferret に届きません。';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next で次のパソコンへ、$home でここに戻る';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0で $next を押すと、キーボードとマウスが、名前順で次の接続中のパソコンに移ります。$deviceに着くまで繰り返し押してください。$home で戻ります。$deviceでは初回に確認が表示されます。';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '「設定」→「操作」を開き、「$_temp0のキーボードとマウスを、ほかのパソコンで使う」をオンにしてください。';
  }

  @override
  String activityScreenAway(String device) {
    return '$deviceでキーボードとマウスを使用中';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home で戻ります';
  }

  @override
  String activityScreenAsking(String device) {
    return 'キーボードとマウスの許可を$deviceで待っています';
  }

  @override
  String get screenBringBack => '戻す';

  @override
  String get screenNoComputer => '切り替え先のパソコンがありません';

  @override
  String get screenNoComputerBody => '先に、Mac、PC、Linux パソコンを Ferret で接続してください。';

  @override
  String get screenNeedsAccess => 'Ferret に2つの許可が必要です';

  @override
  String get screenNeedsAccessBody =>
      '「システム設定」→「プライバシーとセキュリティ」で、入力監視とアクセシビリティを許可してから、もう一度 ⌃⌥→ を押してください。スイッチがグレーの場合、会社の Mac では IT 管理者が設定を決めています。';

  @override
  String get settingsScreenAccessLinux => 'キーボードとマウスの読み取りが必要です';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret は /dev/input から読み取るため、input グループが必要です。ターミナルで sudo usermod -aG input \$USER を実行し、ログアウトして再ログインしてください。';

  @override
  String get screenNeedsAccessLinux => 'Ferret がキーボードとマウスを読み取れません';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return 'ターミナルで sudo usermod -aG input \$USER を実行し、ログアウトして再ログインしてから、もう一度 $next を押してください。';
  }

  @override
  String get screenSecureInput => 'パスワード欄が開いています';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '入力を終えるか閉じてから、もう一度 ⌃⌥→ を押してください。開いている間は、macOS が入力を Ferret から隠すため、キーは$_temp0に残ります。';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$appがキーを保持しています';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return '$appを終了するかパスワード欄を閉じてから、もう一度 ⌃⌥→ を押してください。$appが macOS のセキュア入力をオンにしたため、入力が Ferret から隠されています。';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のキーボードとマウスを保持できませんでした';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'キーボードとマウスを$_temp0に戻しました。';
  }

  @override
  String screenDenied(String device) {
    return '$deviceはキーボードとマウスを受け付けませんでした';
  }

  @override
  String screenLost(String device) {
    return '$deviceとの接続が切れました';
  }

  @override
  String screenStopped(String device) {
    return '$deviceで停止されました';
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
  String controlWithTouchpad(String device) {
    return '$deviceをタッチパッドとキーボードで操作';
  }
}
