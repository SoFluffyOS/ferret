// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class ShellLocalizationsJa extends ShellLocalizations {
  ShellLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => '自分のデバイス';

  @override
  String get homeNearby => '近く';

  @override
  String get homePairDevice => 'デバイスを追加';

  @override
  String get deviceConnected => '接続済み';

  @override
  String get deviceOffline => '未接続';

  @override
  String get deviceReconnecting => '再接続中…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => '接続済み · 接続が不安定';

  @override
  String get deviceNeedsAttention => '接続済み、対応が必要です';

  @override
  String get spokenOk => 'OK';

  @override
  String get spokenOff => 'オフ';

  @override
  String get spokenWarning => '対応が必要です';

  @override
  String get spokenProblem => '問題あり';

  @override
  String get spokenChecking => '確認中';

  @override
  String get deviceConnectsWhenOpen => 'そのデバイスで Ferret を開くと接続します';

  @override
  String get pairTitle => 'デバイスを追加';

  @override
  String get pairShowCode => 'QR コードでペアリング';

  @override
  String get pairShowCodeShort => 'QR コードを使う';

  @override
  String get pairEnterCode => 'ほかの方法';

  @override
  String get pairIphoneBody =>
      '両方で Ferret を開いていると、パソコンが「近く」に表示されます。見つからない場合は、パソコンで Ferret を開き、「+」をクリックして「QR コードでペアリング」を選びます。ここで、または「カメラ」アプリで読み取ってください。';

  @override
  String get pairShowCodeBody =>
      'スマートフォンで Ferret を開き、「+」をタップして、「QR コードでペアリング」を選んでください。';

  @override
  String get pairCopyLink => 'リンクをコピー';

  @override
  String get pairLinkCopied => 'コピーしました';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'あと$minutes分で期限切れ',
    );
    return '$_temp0';
  }

  @override
  String get pairNewCode => '新しいコード';

  @override
  String get pairLinkLabel => 'リンクをペースト';

  @override
  String get pairLinkHint => 'ferret://pair のリンクをペースト';

  @override
  String get pairLinkInvalid => 'Ferret のペアリング用リンクではありません。';

  @override
  String get pairAddressLabel => 'もう一方のデバイスのアドレス';

  @override
  String get pairAddressHint => '例: 192.168.1.20:47640';

  @override
  String get pairCompareTitle =>
      'もう一方のデバイスに同じコードが表示されていることを確認してから、そちらで「ペアリング」をタップしてください。';

  @override
  String get pairWaiting => 'もう一方のデバイスを待っています…';

  @override
  String pairSuccess(String device) {
    return '$deviceとペアリングしました';
  }

  @override
  String get pairFailedUnreachable =>
      'そのデバイスに接続できませんでした。両方を同じ Wi-Fi に接続してから、もう一度お試しください。';

  @override
  String get pairFailedUnreachableIphone =>
      'そのパソコンに接続できませんでした。両方が同じ Wi-Fi に接続されていることと、「設定」で Ferret にローカルネットワークの使用が許可されていることを確認してください。';

  @override
  String get pairFailedRejected => 'もう一方のデバイスで「今はしない」が選ばれました。';

  @override
  String get pairFailedExpired =>
      'コードの期限が切れました。パソコンで「新しいコード」をクリックして、もう一度読み取ってください。';

  @override
  String get pairFailedBadProof =>
      'コードが一致しなかったため、ペアリングしませんでした。もう一方のデバイスに近づいて、もう一度お試しください。';

  @override
  String get pairFailedWrongDevice => '別のデバイスが応答しました。安全のため、ペアリングを中止しました。';

  @override
  String get pairFailedTimedOut => 'もう一方のデバイスから応答がありませんでした。';

  @override
  String pairFailedUpdateHere(String name) {
    return '$nameの Ferret のほうが新しいバージョンです。ここで Ferret をアップデートしてから、もう一度読み取ってください。';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$nameの Ferret を新しいバージョンにする必要があります。そちらでアップデートしてから、もう一度コードを表示してください。';
  }

  @override
  String get pairFailedProtocol => 'ペアリングが途中で止まりました。もう一度お試しください。';

  @override
  String pairCodeSpoken(String digits) {
    return 'コード: $digits';
  }

  @override
  String promptTitle(String device) {
    return '$deviceとペアリングしますか？';
  }

  @override
  String promptBody(String device) {
    return '$deviceに同じコードが表示されている場合のみペアリングしてください。';
  }

  @override
  String get promptAccept => 'ペアリング';

  @override
  String get promptReject => '今はしない';

  @override
  String deviceIdLine(String id) {
    return 'デバイス ID $id';
  }

  @override
  String get deviceActions => 'アクション';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsThisDevice => 'このデバイス';

  @override
  String get settingsPrivacy => 'プライバシー';

  @override
  String get settingsPrivacyBody =>
      '共有した内容は、ペアリングしたデバイスにだけ、ネットワーク内で直接、エンドツーエンドで暗号化して届きます。アカウントもクラウドも不要で、利用状況の収集もありません。';

  @override
  String get settingsQuit => 'Ferret を終了';

  @override
  String get settingsClose => 'Ferret を閉じる';

  @override
  String get settingsCloseTip =>
      'この画面を閉じます。Ferret はバックグラウンドで動き続けるため、デバイスは接続されたままです。';

  @override
  String get back => '戻る';

  @override
  String get cancel => 'キャンセル';

  @override
  String get menuOpen => 'Ferret を開く';

  @override
  String get menuOpenWindow => 'Ferret のウインドウを開く';

  @override
  String get homeOpenWindow => 'Ferret のウインドウを開く';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => '常に Dock に表示';

  @override
  String get settingsAlwaysInDockBody =>
      'オフの場合、Ferret はウインドウを開いている間だけ Dock に表示されます。';

  @override
  String get menuPair => 'デバイスを追加…';

  @override
  String get menuSettings => '設定…';

  @override
  String get menuQuit => 'Ferret を終了';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · $deviceに接続中';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台のデバイスが接続中',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · 接続中のデバイスなし';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · $deviceに送信中';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · $deviceから受信中';
  }

  @override
  String get menubarTipSending => 'Ferret · 送信中';

  @override
  String get menubarTipReceiving => 'Ferret · 受信中';

  @override
  String get menubarTipDone => 'Ferret · 完了';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $deviceがペアリングを求めています';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $deviceが何かを送ろうとしています';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリクエストが待っています',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · 一時停止中';

  @override
  String get welcomeTitle => '自分のデバイスを、ひとつに';

  @override
  String get welcomePrivacy => 'アカウント不要。クラウド不要。ネットワークの外には出ません。';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => '最終確認: たった今';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '最終確認: $_temp0前';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
    );
    return '最終確認: $_temp0前';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日',
    );
    return '最終確認: $_temp0前';
  }

  @override
  String get resume => '再開';

  @override
  String get pause => '一時停止';

  @override
  String get pauseOneHour => '同期を1時間一時停止';

  @override
  String get pauseUntilTomorrow => '同期を明日まで一時停止';

  @override
  String get pauseUntilResume => '再開するまで同期を一時停止';

  @override
  String get doctorTitle => '接続を修復';

  @override
  String doctorIntro(String device) {
    return '$deviceに接続できない理由を調べています。';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac は Wi-Fi またはケーブルでつながっています',
        'windows': 'この PC は Wi-Fi またはケーブルでつながっています',
        'phone': 'このスマートフォンは Wi-Fi につながっています',
        'tablet': 'このタブレットは Wi-Fi につながっています',
        'other': 'このパソコンは Wi-Fi またはケーブルでつながっています',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0はネットワークにつながっていません。Wi-Fi またはイーサネットに接続してください。';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0はモバイルデータ通信を使っています。Ferret がデバイスを見つけるには Wi-Fi が必要です。ほかのデバイスと同じ Wi-Fi に接続してください。';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0はモバイルデータ通信を使っています。Ferret が$deviceを見つけるには Wi-Fi が必要です。同じ Wi-Fi に接続するか、ご自分の VPN 経由で$deviceにつないでください。';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0はモバイルデータ通信を使っています。Ferret は VPN 経由で$deviceへの接続を試みます。';
  }

  @override
  String doctorVpn(String name) {
    return 'VPN がオンです($name)。VPN によって、Wi-Fi 上のデバイスが見えなくなることがあります。VPN アプリでローカルネットワークへのアクセスを許可するか、VPN をオフにしてください。会社のパソコンの場合は、IT 管理者に相談してください。';
  }

  @override
  String doctorPort(String port) {
    return 'いつものポートが使われていたため、Ferret はポート $port を使っています。問題ありません。';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '前回、$deviceと$_temp0は同じ Wi-Fi に接続していました';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceは前回、別のネットワーク($address)にいました。$deviceと$_temp0を同じ Wi-Fi に接続してください。';
  }

  @override
  String doctorReachableRunning(String device) {
    return '$deviceに呼びかけています…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$deviceが応答しました';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$deviceから応答がありません。';
  }

  @override
  String get doctorAcceptedRunning => '接続しています…';

  @override
  String get doctorAcceptedOk => '接続しました。問題ありません。';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceは応答しましたが、$_temp0をもう覚えていません。リセットされたか、再インストールされた可能性があります。もう一度ペアリングしてください。';
  }

  @override
  String get doctorFixTryAgain => '再試行';

  @override
  String get doctorFixConnectByAddress => 'アドレスで接続';

  @override
  String get doctorFixPairAgain => 'もう一度ペアリング';

  @override
  String get doctorFixCopy => '詳細をコピーして相談';

  @override
  String get connectTitle => 'アドレスで接続';

  @override
  String get connectBody =>
      'もう一方のデバイスで Ferret を開き、「設定」の「詳細設定」を選びます。表示されるアドレスを入力してください。';

  @override
  String get stayTitle => '接続を維持';

  @override
  String get stayBody =>
      'Android は、バッテリーを節約するためにバックグラウンドのアプリを停止します。次の手順で、Ferret の接続を保てます。使うバッテリーは1日に約 1% です。';

  @override
  String get stayNotifications =>
      'Android が Ferret を動かし続けられるよう、Ferret の通知を許可してください。';

  @override
  String get stayNotificationsFix => '許可';

  @override
  String get stayBattery =>
      'Android がバックグラウンドで Ferret を停止することがあります。動かし続けられるようにしてください。';

  @override
  String get stayBatteryFix => '修復';

  @override
  String get stayRestricted =>
      'Ferret のバッテリー使用量が「制限」になっているため、アプリを閉じるたびに Android が Ferret を停止します。';

  @override
  String get stayRestrictedSteps => '「アプリのバッテリー使用量」を開き、「制限なし」を選んでください。';

  @override
  String get stayRestrictedFix => '修復';

  @override
  String get stayStepsXiaomi =>
      '「設定」→「アプリ」→「アプリを管理」→「Ferret」で、「自動起動」をオンにし、「バッテリーセーバー」を「制限なし」にしてください。';

  @override
  String get stayStepsSamsung =>
      '「設定」→「バッテリー」→「バックグラウンド使用制限」→「スリープしないアプリ」に Ferret を追加してください。';

  @override
  String get stayStepsOneplus =>
      '「設定」→「アプリ」→「Ferret」→「バッテリー使用量」で、「バックグラウンド アクティビティを許可」をオンにしてください。そのあと、最近使ったアプリの画面で Ferret をロックしてください。';

  @override
  String get stayStepsHuawei =>
      '「設定」→「バッテリー」→「アプリの起動」→「Ferret」で、「自動的に管理」をオフにし、3つのスイッチをすべてオンのままにしてください。';

  @override
  String get stayStepsOppo =>
      '「設定」→「アプリ」→「Ferret」→「バッテリー使用量」で、「バックグラウンド アクティビティを許可」と「自動起動を許可」をオンにしてください。';

  @override
  String get stayStepsVivo =>
      '「設定」→「バッテリー」→「バックグラウンドの電力消費の管理」→「Ferret」で許可してください。Ferret の「自動起動」もオンにしてください。';

  @override
  String stayMaker(String maker) {
    return '$makerのスマートフォンには、独自のバッテリーセーバーもあります。そちらでも Ferret を許可してください。';
  }

  @override
  String get stayMakerFix => '設定を開く';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
    );
    return '今日、Android が Ferret を停止した回数: $_temp0';
  }

  @override
  String stayBootAsk(String device) {
    return '$deviceを再起動したときに Ferret を起動しますか？ 起動しない場合、Ferret を開いたときにだけ再接続します。';
  }

  @override
  String get stayBootYes => 'はい';

  @override
  String get stayBootNotNow => '今はしない';

  @override
  String get settingsBackground => 'バックグラウンド';

  @override
  String get settingsKeepRunning => 'バックグラウンドで動かし続ける';

  @override
  String get settingsKeepRunningBody => 'Ferret を閉じても接続を維持します。目立たない通知が表示されます。';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'タブレット',
        'other': 'スマートフォン',
      },
    );
    return '$_temp0の起動時に開始';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイルの送信先…',
      zero: 'ファイルの送信先…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => 'ドロップして送信';

  @override
  String get dropTilePick => 'ここに送信';

  @override
  String get dropTileOffline => 'オフライン';

  @override
  String get dropAllDevices => '自分のすべてのデバイス';

  @override
  String get dropNobody => '送信先のデバイスがありません';

  @override
  String get dropNobodyDetail => '先に、もう一方のデバイスで Ferret を開いてください。';

  @override
  String dropSendingTo(String name) {
    return '$nameに送信中';
  }

  @override
  String dropSentTo(String name) {
    return '$nameに送信しました';
  }

  @override
  String dropFailedTo(String name) {
    return '$nameに送信できませんでした';
  }

  @override
  String get dropFailedDetail => 'ファイルを送信できませんでした。しばらくしてから、もう一度お試しください。';

  @override
  String get dropAllDevicesName => '自分のすべてのデバイス';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のフォルダ',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$filesと$folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイル',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => 'テキストの送信先…';

  @override
  String get dropTitleLink => 'リンクを開くデバイス…';

  @override
  String get dropKindText => 'テキスト(相手のクリップボードに入ります)';

  @override
  String get dropKindLink => 'リンク(相手で開きます)';

  @override
  String get dropTryAgain => '再試行';

  @override
  String get dropResume => '再開';

  @override
  String get dropClose => '閉じる';

  @override
  String get dropCancel => 'キャンセル';

  @override
  String get dropHide => '隠す';

  @override
  String dropSendTo(String name) {
    return '$nameに送信';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台',
    );
    return '$_temp0すべてに送信';
  }

  @override
  String dropToSendTo(String name) {
    return 'ドロップして$nameに送信';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$nameはオフラインです';
  }

  @override
  String get scanTitle => 'コードを読み取る';

  @override
  String get scanBody =>
      'パソコンで Ferret を開き、「QR コードでペアリング」を選んでください。そのあと、カメラをコードに向けます。';

  @override
  String get scanButton => 'パソコンのコードを読み取る';

  @override
  String get scanButtonShort => 'コードを読み取る';

  @override
  String get scanNotFerret =>
      'Ferret のコードではありません。パソコンで Ferret を開き、「+」をクリックして「QR コードでペアリング」を選んでください。';

  @override
  String get scanCameraOff => 'Ferret はカメラを使えません。「設定」で許可してから、ここに戻ってください。';

  @override
  String get offersTitle => 'もっと便利に';

  @override
  String get offersSubtitle => 'オンにできる追加機能です。すべて任意です。';

  @override
  String get offersNotNow => '今はしない';

  @override
  String get offersNotNowTooltip => '今はしない。「もっと便利に」は設定に残ります。';

  @override
  String get offersAllOn => 'ここにあるものはすべてオンです。新しい追加機能は、ここに表示されます。';

  @override
  String get onboardNameLabel => 'デバイス名';

  @override
  String get settingsRename => '名前を変更';

  @override
  String get settingsRenameTitle => 'このデバイスに名前を付ける';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のほかのアカウントも Ferret を使っています。デバイスはアカウントごとに別々です。';
  }

  @override
  String get thisDeviceOnlyMe => '自分だけ';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0を使うのは自分だけです。デバイスごとにオフにしていない限り、プレビューが再び表示され、名前からアカウントが外れます。ここでほかのアカウントの Ferret を検出した場合は、再び共有と見なされます。';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return 'ポート $port で待機中: 別のアカウントが $usual を使っています。';
  }

  @override
  String get privateCoverBody => 'Ferret を開いて確認してください。';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0では非表示';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0にプレビューを表示';
  }

  @override
  String previewsBody(String device) {
    return '$deviceからの通知、メッセージ、発信者、コピーしたテキストを、この画面に表示します。オフの場合、Ferret は何かが届いたことだけを知らせます。画面がロックされているときや、別のアカウントが前面にあるときは、常に非表示になります。';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のほかのアカウントも Ferret を使っているため、最初はオフです。';
  }

  @override
  String settingsAddress(String address) {
    return 'アドレス: $address';
  }

  @override
  String get settingsAddressHint =>
      'ほかのデバイスがこのデバイスを見つけられない場合: そのデバイスで「デバイスを追加」を開き、「ほかの方法」を選んで、このアドレスを入力してください。';

  @override
  String get deviceWhyLong => 'なぜ接続できないのですか？';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': 'このスマートフォンのインターネット共有をオンにして、もう一方のデバイスから接続してください。',
        'other': 'スマートフォンのインターネット共有を試してください。',
      },
    );
    return 'この Wi-Fi は、デバイス同士を分離しているようです。$_temp0';
  }

  @override
  String get deviceWhyShort => '接続を修復';

  @override
  String deviceWhatWorks(String device) {
    return '$deviceで使える機能';
  }

  @override
  String get deviceDetails => '詳細';

  @override
  String deviceForget(String device) {
    return '$deviceのペアリングを解除';
  }

  @override
  String get deviceForgetShort => '解除';

  @override
  String deviceForgetConfirmTitle(String device) {
    return '$deviceのペアリングを解除しますか？';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceと$_temp0は、お互いを忘れます。いつでも、もう一度ペアリングできます。';
  }

  @override
  String get doctorTryAgainPrimary => '再試行';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '次の手順をお試しください。\n1. $deviceで Ferret を開く。\n2. $deviceと$_temp0を同じ Wi-Fi に接続する。\n3. ゲスト用や会社の Wi-Fi は、デバイス同士を分離していることがよくあります。自宅の Wi-Fi か、スマートフォンのインターネット共有を試してください。';
  }

  @override
  String get nearbyLooking => 'もう一方のデバイスを探しています…';

  @override
  String get nearbyNone => 'まだデバイスが見つかりません。';

  @override
  String get nearbyLookAgain => 'もう一度探す';

  @override
  String get nearbyPair => 'ペアリング';

  @override
  String nearbyPairWith(String name) {
    return '$nameとペアリング';
  }

  @override
  String nearbyConnecting(String device) {
    return '$deviceに接続しています…';
  }

  @override
  String nearbyCheckCode(String device) {
    return '$deviceに同じコードが表示されていることを確認してください。';
  }

  @override
  String get nearbyTheyMatch => '一致しています';

  @override
  String nearbyTapThere(String device) {
    return '$deviceで「ペアリング」をタップしてください。';
  }

  @override
  String nearbyWaiting(String device) {
    return '$deviceを待っています…';
  }

  @override
  String get nearbyTryAgain => '再試行';

  @override
  String nearbyNoAnswer(String device) {
    return '$deviceから応答がありません。';
  }

  @override
  String nearbyNotNow(String device) {
    return '$deviceで「今はしない」が選ばれました。';
  }

  @override
  String nearbyUnreachable(String device) {
    return '$deviceに接続できませんでした。両方が同じ Wi-Fi に接続されていますか？';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret はデバイスを探せません';

  @override
  String get nearbyBlockedBody =>
      'システムの許可が必要です。「プライバシーとセキュリティ」の「ローカルネットワーク」で Ferret を許可してください。';

  @override
  String get nearbyOpenSettings => '設定を開く';

  @override
  String get pairCantSeeSteps =>
      '1. もう一方のデバイスで Ferret を開く。\n2. 両方を同じ Wi-Fi に接続する。\n3. それでも見つからない場合は、「ネットワークを確認」で理由がわかります。';

  @override
  String promptAlsoOne(String first) {
    return '$firstにも接続されます。';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return '$firstと$secondにも接続されます。';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台',
    );
    return '$first、$second、ほか$_temp0にも接続されます。';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '残り$seconds秒',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$deviceがペアリングを求めています';
  }

  @override
  String get promptNoticeBody => 'Ferret を開いて、コードを比べてください。';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$askerが、$deviceを自分のデバイスに追加しようとしています';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$askerが使える機能が、そのまま使えるようになります。「今はしない」を選ぶと、$_temp0には追加されません。';
  }

  @override
  String get groupJoinAdd => '追加';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceを$_temp0に追加';
  }

  @override
  String get groupJoinNotNow => '今はしない';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceを$_temp0に追加しない';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$askerが、$deviceを$_temp0から削除しようとしています';
  }

  @override
  String get groupRemoveAskDetail =>
      'そちらでは、自分のすべてのデバイスから削除されました。「残す」を選ぶと、ここではペアリングしたままになります。';

  @override
  String get groupRemove => '削除';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceを$_temp0から削除';
  }

  @override
  String get groupKeep => '残す';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceと$_temp0のペアリングを残す';
  }

  @override
  String get groupRequestNoticeBody => 'Ferret を開いて応答してください。';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自分のデバイスへの$count件の変更に対応が必要です',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return '$device経由でペアリング';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$deviceは、ほかのデバイスにも接続されています。';
  }

  @override
  String get deviceForgetEverywhere => '自分のすべてのデバイスから削除';

  @override
  String get deviceForgetEverywhereShort => 'すべてから削除';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0でのみペアリングを解除';
  }

  @override
  String get deviceForgetHereShort => 'ここだけ解除';

  @override
  String get settingsSharePairings => '1回のペアリングを、自分のすべてのデバイスで共有';

  @override
  String get settingsSharePairingsBody =>
      'ここでペアリングしたデバイスは、ほかのデバイスにも追加されます。いずれかのデバイスが追加や削除をするときは、ここにある Ferret が先に確認します。';

  @override
  String get settingsAlwaysVisible => '常に表示';

  @override
  String get settingsAlwaysVisibleBody =>
      'どの Wi-Fi でも、このデバイスを表示します。オフの場合、以前にデバイスと出会った場所か、デバイスを追加している間だけ表示されます。それ以外の場所では待機するだけで、デバイス側からは見つけられます。';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return 'この Wi-Fi はデバイス同士を分離しているため、$_temp0から$deviceに接続できません。カフェ、ホテル、ゲスト用の Wi-Fi でよくあります。両方を自宅の Wi-Fi か、スマートフォンのインターネット共有に接続してください。';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret は、このネットワーク上でほかのデバイスを検出していません。もう一方のデバイスが同じ Wi-Fi にいる場合、カフェ、ホテル、ゲスト用の Wi-Fi のように、このネットワークがデバイス同士を分離している可能性があります。両方をスマートフォンのインターネット共有か、自宅のネットワークに接続してください。';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0に問題は見つかりませんでした。$deviceで Ferret を開いてください。';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のネットワークを確認しています。';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0に問題は見つかりませんでした。同じ Wi-Fi に接続した、もう一方のデバイスで Ferret を開いてください。';
  }

  @override
  String get connectAction => 'このアドレスを試す';

  @override
  String get settingsGroupClipboard => 'クリップボード';

  @override
  String get settingsGroupFiles => 'ファイル';

  @override
  String get settingsGroupContinue => '継続とメディア';

  @override
  String get settingsGroupFromPhone => 'スマートフォンから';

  @override
  String get settingsGroupToComputer => 'パソコン向け';

  @override
  String get settingsGroupControl => '操作';

  @override
  String get settingsGroupOtherApps => 'ほかのアプリ';

  @override
  String get settingsOn => 'オン';

  @override
  String get settingsOff => 'オフ';

  @override
  String settingsCountOn(int on, int total) {
    return '$total個中$on個がオン';
  }

  @override
  String settingsNamedOn(String names) {
    return '$namesがオン';
  }

  @override
  String get settingsNeedsAttention => '対応が必要';

  @override
  String get settingsAdvanced => '詳細設定';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システムと同じ';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'メニュー、メニューバーのアイコン、通知は、次に Ferret を起動したときに切り替わります。',
        'other': 'メニュー、トレイのアイコン、通知は、次に Ferret を起動したときに切り替わります。',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => '情報 · プライバシー';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense =>
      'GPL-3.0 のフリーソフトウェアです。プロトコルも MIT ライセンスで公開しています。';

  @override
  String get settingsSponsor => 'Ferret を支援';

  @override
  String get settingsSponsorDetail => 'Ferret は無料です。役に立ったら、GitHub で開発を支援できます。';

  @override
  String get settingsDeviceIdLabel => 'デバイス ID';

  @override
  String get settingsAddressLabel => 'アドレス';

  @override
  String get settingsCheckNetwork => 'ネットワークを確認';

  @override
  String get settingsNothingHere => 'まだ設定する項目がありません。先にデバイスをペアリングしてください。';

  @override
  String get settingsShortcutTitle => 'どこからでも Ferret を開く';

  @override
  String get settingsClipsShortcutTitle => 'どこからでも最近のクリップ';

  @override
  String get settingsClipsShortcutBody =>
      'どのアプリでもこのキーを押すと、どのデバイスでも、最近コピーしたものが見られます。';

  @override
  String get settingsShortcutBody =>
      'どのアプリでもこのキーを押すと、Ferret のメニューを開いたり閉じたりできます。';

  @override
  String get settingsShortcutOff => 'オフ';

  @override
  String get settingsShortcutChange => '変更';

  @override
  String get settingsShortcutTurnOff => 'オフにする';

  @override
  String get settingsShortcutTurnOn => 'オンにする';

  @override
  String get settingsShortcutRecording => '新しいキーを押してください。Esc でキャンセルします。';

  @override
  String get settingsShortcutTaken => 'macOS がこのキーを受け付けませんでした。別のキーをお試しください。';

  @override
  String deviceMay(String device) {
    return '$deviceに許可していること';
  }

  @override
  String deviceMayFolded(String device) {
    return '$deviceに許可していること';
  }

  @override
  String get deviceMayChange => '変更';

  @override
  String get deviceHow => '方法';

  @override
  String get deviceFix => '修復';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return '$dateにペアリング';
  }

  @override
  String deviceNothingWorks(String device) {
    return 'まだ表示するものがありません。$deviceで Ferret を開いたままにしてください。';
  }

  @override
  String get addDontSee => '見つかりませんか？';

  @override
  String addShowsAs(String name) {
    return '表示名: $name';
  }

  @override
  String get qrScanEnough => 'Ferret またはスマートフォンのカメラで読み取るだけです。コードを比べる必要はありません。';

  @override
  String get qrWaiting => 'スマートフォンを待っています…';

  @override
  String get otherShowQr => 'QR コードを表示';

  @override
  String get otherLinkTitle => 'リンクで';

  @override
  String get otherLinkBody =>
      'このデバイスのリンクをコピーして、もう一方のデバイスで開くか、もう一方のリンクをここにペーストしてください。';

  @override
  String get otherAddressTitle => 'アドレスで';

  @override
  String get otherAddressBody =>
      'デバイス同士が見えないネットワーク向けです。アドレスは、もう一方のデバイスの Ferret の「設定」の「詳細設定」にあります。';

  @override
  String get otherPairLink => 'リンクでペアリング';

  @override
  String get otherPairAddress => 'アドレスでペアリング';

  @override
  String get homeMore => 'その他';

  @override
  String get homeStatusPaused => '一時停止中';

  @override
  String deviceAttention(String feature) {
    return '接続済み · $feature: 対応が必要です';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台がオフライン',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => '表示';

  @override
  String get devicesPin => '一番上に固定';

  @override
  String get devicesUnpin => '固定を解除';

  @override
  String get devicePinned => '固定済み';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台が30日間確認されていません',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => '削除…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$namesを$_temp0から削除しますか？';
  }

  @override
  String get devicesStaleConfirmBody =>
      '30日間確認されていません。ほかのデバイスには残り、いつでももう一度ペアリングできます。';

  @override
  String get devicesStaleRemove => '削除';

  @override
  String get deviceRename => '名前を変更…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0での名前';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return 'この名前は$_temp0でのみ使われます。$device自身の名前は変わりません。';
  }

  @override
  String get deviceRenameSave => '保存';

  @override
  String get deviceRenameReset => '元の名前を使う';

  @override
  String deviceSameName(String name) {
    return '自分の別のデバイスも「$name」という名前です。区別しやすい名前を付けてください。';
  }

  @override
  String deviceOwnName(String name) {
    return '自称: $name';
  }

  @override
  String get activityFilterAll => 'すべて';

  @override
  String get sidebarFind => 'デバイスを探す';

  @override
  String sidebarNoMatch(String query) {
    return '「$query」というデバイスはありません';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台がオフライン',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      'もう一方のデバイスにも Ferret をインストールして、開いてください。両方が同じ Wi-Fi に接続されていると、ここに表示されます。';

  @override
  String get emptyBodyIphone =>
      'パソコンにも Ferret をインストールして、開いてください。両方が同じ Wi-Fi に接続されていると、ここに表示されます。';

  @override
  String get emptyCantSee => '見つかりませんか？';

  @override
  String get emptyGetForComputer => 'パソコン用の Ferret を入手';

  @override
  String get welcomeNearbyBody =>
      'もう一方のデバイスの横にある「ペアリング」をタップしてください。必要なのは1回だけです。';

  @override
  String get nearbyNotTheOne => '目的のデバイスではありませんか？ もう一方のデバイスで Ferret を開いてください。';

  @override
  String get activityTitle => 'アクティビティ';

  @override
  String get activitySeeAll => 'すべて表示';

  @override
  String get activityDismiss => '閉じる';

  @override
  String get activityQuickLook => 'クイックルック';

  @override
  String get needsYouTitle => '対応が必要';

  @override
  String get activityEmpty => 'まだありません。何かをコピーするか、ファイルを送ってみてください。';

  @override
  String get activityNow => '今';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => 'ファイルをデバイスにドラッグして送信';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return '同期するには Ferret を開いたままにしてください。開いていないと、$_temp0が同期を一時停止します。';
  }

  @override
  String get footerNobody =>
      'いまは接続されていません。同じ Wi-Fi に接続した、もう一方のデバイスで Ferret を開いてください。';

  @override
  String footerPausedUntil(String time) {
    return '$timeまで一時停止中';
  }

  @override
  String get footerPaused => '再開するまで一時停止中';

  @override
  String tipCopyHere(String device) {
    return '試してみましょう。ここで何かをコピーして、$deviceでペーストします。';
  }

  @override
  String tipCopyThere(String device) {
    return '試してみましょう。$deviceで何かをコピーして、ここでペーストします。';
  }

  @override
  String get tipDone => 'これだけです。';

  @override
  String get tipDrag => 'ファイルをメニューバーの Ferret アイコンにドラッグすると、送信できます。';

  @override
  String get tipDismiss => 'OK';

  @override
  String get tipPaste => '「ペーストを許可」の確認を省くには:「設定」→「Ferret」→「他の App からペースト」→「許可」';

  @override
  String get tipPasteOpen => '設定を開く';

  @override
  String get doctorFirewall =>
      'Windows ファイアウォールが Ferret をブロックしている可能性があります。\n1.「ファイアウォールで許可」をクリックし、Windows の確認で「はい」をクリックする。\n2. もう一度試す。\nまたは、「Windows ファイアウォールを開く」をクリックし、「設定の変更」を選んで、Ferret にチェックを入れてください。';

  @override
  String get doctorFixOpenFirewall => 'Windows ファイアウォールを開く';

  @override
  String get sidebarHide => 'サイドバーを隠す';

  @override
  String get sidebarShow => 'サイドバーを表示';

  @override
  String get activityPaneHide => 'アクティビティを隠す';

  @override
  String get activityPaneShow => 'アクティビティを表示';

  @override
  String get sectionOverview => '概要';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => 'ファイル';

  @override
  String get menuView => '表示';

  @override
  String get menuDevice => 'デバイス';

  @override
  String get menuWindow => 'ウインドウ';

  @override
  String get menuSendFiles => 'ファイルを送信…';

  @override
  String get menuSendClipboard => 'クリップボードを送信';

  @override
  String get menuTakePhoto => '写真を撮影';

  @override
  String menuTakePhotoWith(String device) {
    return '$deviceで写真を撮影';
  }

  @override
  String get menuCloseWindow => 'ウインドウを閉じる';

  @override
  String get menuShowSidebar => 'サイドバーを表示';

  @override
  String get menuHideSidebar => 'サイドバーを非表示';

  @override
  String get menuBack => '戻る';

  @override
  String get menuNextDevice => '次のデバイス';

  @override
  String get menuPreviousDevice => '前のデバイス';

  @override
  String get menuFixConnection => '接続を修復…';

  @override
  String get activityPaneNow => 'いま';

  @override
  String activityPaneRecent(String device) {
    return '$deviceとの最近のやりとり';
  }

  @override
  String activityPaneEmpty(String device) {
    return '$deviceと送受信したものが、ここに表示されます。';
  }

  @override
  String get menuShowActivityPane => 'アクティビティパネルを表示';

  @override
  String get menuHideActivityPane => 'アクティビティパネルを非表示';

  @override
  String get menuForgetDevice => 'このデバイスのペアリングを解除…';

  @override
  String get activityOpen => '開く';

  @override
  String sectionOffline(String device, String time) {
    return '$deviceはオフラインです。最終更新: $time';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$deviceはオフラインです。前回の内容を表示しています。';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewallがオンで、許可するまで Ferret をブロックします。\n1.「コマンドをコピー」をクリックする。\n2. ターミナルにペーストして、パスワードを入力する。\n3. もう一度試す。';
  }

  @override
  String get doctorFixCopyFirewallCommand => 'コマンドをコピー';

  @override
  String get doctorFirewallAllowed =>
      'Windows ファイアウォールは、プライベート ネットワークでの Ferret を許可しています。それでも見えない場合は、このネットワークが「プライベート」になっているか確認してください。「設定」→「ネットワークとインターネット」→ お使いの Wi-Fi。';

  @override
  String get doctorFixAllowFirewall => 'ファイアウォールで許可';

  @override
  String get traySendClipboard => 'クリップボードを自分のデバイスに送信';

  @override
  String get trayStillRunningTitle => 'Ferret は動いています';

  @override
  String get trayStillRunningBody => '時計の隣にあるトレイで見つかります。終了するには、そのメニューを使ってください。';

  @override
  String get noticeChannelTransfers => '転送';

  @override
  String get noticeChannelIncoming => '自分のデバイスから';

  @override
  String get noticeChannelSuggestions => '継続の提案';

  @override
  String get noticeChannelFind => '探す';

  @override
  String get noticeChannelProblems => '接続の問題';

  @override
  String get settingsStartAtLoginDenied =>
      'お使いのデスクトップで許可されませんでした。システム設定で Ferret のバックグラウンド実行を許可してから、もう一度オンにしてください。';

  @override
  String get settingsStartAtLogin => 'ログイン時に Ferret を開始';

  @override
  String get settingsStartAtLoginNoTray =>
      'このデスクトップにはトレイがないため、ログイン時にウインドウが開きます。必要になる前に、デバイスが接続されます。';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'メニューバーで開くため、必要になる前にデバイスが接続されます。',
        'other': 'トレイで開始するため、必要になる前にデバイスが接続されます。',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => 'ヘルプ';

  @override
  String get menuKeyboardShortcuts => 'キーボードショートカット';

  @override
  String get menuCheckNetwork => 'ネットワークを確認…';

  @override
  String get menuSponsor => 'Ferret を支援…';

  @override
  String get shortcutsTitle => 'キーボードショートカット';

  @override
  String get shortcutSections => '選択中のデバイスのセクション';

  @override
  String get shortcutSidebar => 'デバイスの一覧を表示または非表示';

  @override
  String get shortcutActivityPane => 'アクティビティパネルを表示または非表示';

  @override
  String get shortcutsInWindow => 'ウインドウ内';

  @override
  String get shortcutsAnyApp => 'どのアプリからでも';

  @override
  String get shortcutRecentClips => '最近のクリップ';

  @override
  String accessTitle(String device) {
    return '$deviceが使えるもの';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0に届くのは、ここでオンにしたものだけで、ネットワーク内で直接つながります。オフにすると、両方のデバイスですぐに止まります。';
  }

  @override
  String accessOffline(String device) {
    return '$deviceはオフラインです。変更した内容は、$deviceが何かを使えるようになる前に反映されます。';
  }

  @override
  String get accessSummaryAll => 'すべてオン';

  @override
  String get accessSummaryNone => 'すべてオフ';

  @override
  String accessSummarySome(int off, int total) {
    return '$total個中$off個がオフ';
  }

  @override
  String get accessTurnAllOff => 'すべてオフにする';

  @override
  String get accessTurnAllOn => 'すべてオンに戻す';

  @override
  String accessForgetHint(String device) {
    return 'すべてオフにしても、$deviceはペアリングされたままです。接続そのものを止めるには、ページの下でペアリングを解除してください。';
  }

  @override
  String get accessClipboard => 'コピーしたもの(双方向)';

  @override
  String get accessDrop => '送信するファイルとリンク(双方向)';

  @override
  String get accessNotifications => 'スマートフォンの通知と、そこへ返す返信やアクション';

  @override
  String get accessMessages => 'スマートフォンのメッセージと連絡先の名前、パソコンから送るメッセージ';

  @override
  String get accessCalls => '着信相手、最近の通話、通話の応答と発信';

  @override
  String get accessHandoff => '表示していたページや作業内容(もう一方のデバイスで続けるため)';

  @override
  String get accessMedia => '再生中の内容と、もう一方のデバイスからの再生、一時停止、スキップ';

  @override
  String get accessMirroring => 'スマートフォンの画面の表示(毎回、スマートフォンで許可した後のみ)';

  @override
  String get accessRemoteInput => 'ポインタの移動と入力(許可した後のみ)';

  @override
  String get accessFind => 'デバイスを探すために音を鳴らす';

  @override
  String get accessActions => 'スリープ、再起動、シャットダウン、音量、自分で作ったアクション(それぞれ許可した後のみ)';

  @override
  String menubarTipControlled(String device, String here) {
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
  String menubarTipScreenSeen(String device) {
    return '$deviceがこの画面を見ています';
  }

  @override
  String get deviceUpdateThere => 'Ferret のアップデートが必要です';

  @override
  String get deviceUpdateHere => '接続するには、ここで Ferret をアップデートしてください';

  @override
  String updateThereTitle(String name) {
    return '$nameの Ferret をアップデート';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$nameの Ferret は古いバージョン($version)のため、$_temp0とはもう通信できません。インストールした場所からアップデートして、一度開いてください。自動でもう一度つながります。';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0の Ferret をアップデート';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$nameの Ferret のほうが新しいバージョンのため、$_temp0はまだ通信できません。ここで Ferret をアップデートすると、自動でもう一度つながります。';
  }

  @override
  String get updateGet => 'アップデートを入手';

  @override
  String replaceTitle(String name) {
    return 'これは新しい$nameですか？';
  }

  @override
  String replaceBody(String old) {
    return '$oldは、それ以降確認されていません。置き換えると、$oldは自分のすべてのデバイスから削除され、このデバイスが名前、固定、許可している内容を引き継ぎます。';
  }

  @override
  String get replaceAction => '古いほうを置き換える';

  @override
  String get replaceKeepBoth => '両方残す';

  @override
  String whatsNewLine(String version) {
    return 'Ferret $versionにアップデートしました';
  }

  @override
  String get whatsNewAction => '新機能';

  @override
  String get settingsTipsAgain => 'ヒントをもう一度表示';

  @override
  String get settingsTipsAgainDetail =>
      'コピーしたものを別のデバイスで使う方法など、Ferret の上部に表示される短いヒントです。';

  @override
  String get settingsTipsAgainDone => 'ヒントが戻りました。1つずつ表示されます。';

  @override
  String get settingsPrivacyPerDevice =>
      'デバイスごとに使える機能を選ぶには、そのデバイスを開いて「使える機能」を見てください。';

  @override
  String get deviceAway => '接続済み · ロック中';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '共有できる Wi-Fi がありませんか？ $phoneのインターネット共有をオンにして、$_temp0から接続してください。Ferret はそれでも動作し、デバイス間でやりとりするデータにモバイルデータ通信は使われません。';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'もう一方のデバイス',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '共有できる Wi-Fi がありませんか？ スマートフォンのインターネット共有をオンにして、$_temp0から接続してください。Ferret はそれでも動作し、デバイス間でやりとりするデータにモバイルデータ通信は使われません。';
  }

  @override
  String doctorHotspotHere(String device) {
    return '共有できる Wi-Fi がありませんか？ このスマートフォンのインターネット共有をオンにして、$deviceから接続してください。Ferret はそれでも動作し、デバイス間でやりとりするデータにモバイルデータ通信は使われません。';
  }

  @override
  String webcamRow(String device) {
    return '$deviceを Web カメラとして使う';
  }

  @override
  String webcamTitle(String device) {
    return 'Web カメラとしての$device';
  }

  @override
  String get webcamIntro =>
      'Android 14 以降の多くの Android スマートフォンは、それだけで USB の Web カメラになります。アプリもドライバも不要です。';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '1. $deviceを、USB ケーブルで$_temp0につなぐ。\n2. $deviceで画面の上から下に引き下げて、USB の通知をタップする。\n3.「Web カメラ」を選ぶ。\n4. ビデオアプリで、カメラとしてスマートフォンを選ぶ。';
  }

  @override
  String webcamMissing(String device) {
    return '一覧に「Web カメラ」がありませんか？ $deviceはまだ対応していません。Pixel 6 以降の Pixel スマートフォンは対応しています。';
  }

  @override
  String webcamOverWifi(String device) {
    return 'ケーブルがありませんか？「$deviceのカメラを使う」を選ぶと、Wi-Fi 経由で Ferret のウインドウに映像を送ります。ビデオアプリからは、まだそこから選べません。';
  }

  @override
  String batteryLevel(String percent) {
    return 'バッテリー $percent';
  }

  @override
  String batteryCharging(String percent) {
    return 'バッテリー $percent、充電中';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$deviceのバッテリーが$percent%です';
  }

  @override
  String get lowBatteryBody => '接続を保つため、早めに充電してください。';

  @override
  String get settingsLowBattery => 'バッテリー残量の通知';

  @override
  String get settingsLowBatteryBody => '自分のデバイスのいずれかが15%まで下がったときに、1回だけお知らせします。';

  @override
  String get vpnRow => '外出先でも接続';

  @override
  String vpnTitle(String device) {
    return '外出先で$deviceに接続';
  }

  @override
  String vpnIntro(String device) {
    return '同じ Wi-Fi にいませんか？ $deviceとこのデバイスが、Tailscale、ZeroTier、WireGuard などの自分の VPN に両方つながっていれば、Ferret はそこで接続できます。Ferret のアカウントも Ferret のサーバも不要です。VPN はご自身のものです。';
  }

  @override
  String vpnSwitch(String device) {
    return 'VPN 経由でも$deviceに接続';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret は毎回、先にローカルネットワークを試します。オフの場合は、ローカルネットワークから出ません。';

  @override
  String get vpnReachAt => '接続先';

  @override
  String get vpnReachAtHint => '100.101.102.103 または pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => 'アドレスを保存';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$deviceが VPN のアドレスを共有しました: $addresses。上のアドレスは任意です。';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$deviceはまだ VPN のアドレスを共有していません。VPN につながっていれば、次に接続したときに共有します。または、上にアドレスを入力してください。';
  }

  @override
  String get vpnData =>
      'Wi-Fi の外では、VPN 経由のやりとりに、VPN につながっている各デバイスのモバイルデータ通信が使われます。画面の表示が最も多く使います。両方がモバイルデータ通信の場合、VPN が中継することがあります。暗号化されたままですが、速度は落ちます。同じ Wi-Fi に戻ると、Ferret は自動でそちらに切り替わります。';

  @override
  String vpnDataUsed(String megabytes) {
    return '接続してから VPN 経由で使った量: $megabytes MB';
  }

  @override
  String get vpnSlow => '大きなファイルは、自宅よりも時間がかかることがあります。';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$deviceに VPN のアドレスを求めます。$_temp0自身のアドレスは、このスイッチをオンにしたデバイスにのみ渡されます。';
  }

  @override
  String get deviceReachedOverVpn => 'VPN 経由で接続中';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret は VPN 経由でも$deviceへの接続を試みます。両方のデバイスで VPN がオンになっているか確認してください。';
  }

  @override
  String doctorVpnReachOff(String device) {
    return '外出先ですか？ $deviceも自分の VPN につながっていれば、Ferret はそこで接続できます。';
  }

  @override
  String get doctorFixReachOverVpn => 'VPN 経由で接続';

  @override
  String get iconDropChoose => 'デバイスを選択';

  @override
  String get iconDropShelf => '一時置き場に置く';

  @override
  String get iconDropKept => '一時置き場にあります';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイルを$nameに送信中',
      one: '$nameに送信中',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => '取り消す';

  @override
  String get localNetworkTitle => 'デバイスを探す';

  @override
  String get localNetworkBody =>
      'Ferret は、この Wi-Fi 上の自分のデバイスを見つけて通信します。Android ではアプリが使う前に確認が表示されるため、Ferret には許可が必要です。ネットワークの外には出ません。';

  @override
  String get localNetworkAllow => '許可';

  @override
  String get localNetworkAllowTooltip =>
      'この Wi-Fi 上の自分のデバイスに Ferret が接続することを許可';

  @override
  String get localNetworkBlocked =>
      'Android は、もう確認を表示しません。「設定」で「権限」→「付近のデバイス」を開き、「許可」を選んでください。';

  @override
  String get localNetworkOpenSettings => '設定を開く';

  @override
  String get localNetworkOpenSettingsTooltip => 'Android の設定にある Ferret のページを開く';

  @override
  String get doctorLocalNetwork =>
      'Ferret はまだこの Wi-Fi の使用を許可されていないため、デバイスを見つけたり接続したりできません。Android ではアプリが使う前に確認が表示されます。';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret はこの Wi-Fi の使用を許可されておらず、Android はもう確認を表示しません。「設定」で「権限」→「付近のデバイス」を開き、「許可」を選んでください。';

  @override
  String get doctorLocalNetworkMac =>
      'macOS が Ferret のローカルネットワークでの通信をブロックしているため、デバイスを見つけたり接続したりできません。「システム設定」→「プライバシーとセキュリティ」→「ローカルネットワーク」を開き、Ferret をオンにしてください。';

  @override
  String get doctorFixAllowLocalNetwork => 'この Wi-Fi で許可';

  @override
  String get localNetworkAskTitle => 'この Wi-Fi で自分のデバイスを探す';

  @override
  String get localNetworkAskBody =>
      'Ferret は、この Wi-Fi 上で自分のデバイスを探します。iOS の確認が1回表示されます。';

  @override
  String get localNetworkAskDetail => 'ネットワークの外には出ません。探すのは Ferret を開いている間だけです。';

  @override
  String get localNetworkAskContinue => '続ける';

  @override
  String get localNetworkAskNotNow => '今はしない';

  @override
  String get localNetworkDeniedTitle => 'Ferret のローカルネットワークがオフです';

  @override
  String get localNetworkDeniedBody =>
      'そのため、Ferret はデバイスを見つけたり接続したりできません。「設定」で Ferret を開き、「ローカルネットワーク」をオンにしてください。';

  @override
  String get doctorLocalNetworkIphone =>
      'Ferret のローカルネットワークがオフのため、デバイスを見つけたり接続したりできません。「設定」で Ferret を開き、「ローカルネットワーク」をオンにしてください。';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'VPN($name)がすべての通信を中継しているため、すぐそこにある$device宛ての通信も VPN を通り、Ferret が接続できません。VPN アプリで、ローカルネットワークへのアクセスを許可してください(「ローカル LAN アクセスを許可」などの名前です)。会社のパソコンの場合は、IT 管理者に相談してください。';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows がファイアウォールのルールを追加しませんでした。追加には管理者権限が必要です。会社の PC では、IT 管理者に、プライベート ネットワークでの Ferret の許可を依頼してください: TCP 47640 と 47642–47649、UDP 47641 と 5353。';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows はこのネットワークを「パブリック」と見なしているため、この PC がほかのデバイスから見えなくなっています。カフェでは安心です。自宅や職場では:\n1.「ネットワークの設定を開く」をクリックし、「プロパティ」を選ぶ。\n2.「プライベート ネットワーク」を選ぶ。\n3. もう一度試す。';

  @override
  String get doctorFirewallBlocked =>
      'Windows ファイアウォールのルールが Ferret をブロックしています。ネットワークへのアクセスの確認で、誰かが「キャンセル」をクリックすると、Windows がルールを追加します。\n1.「ファイアウォールで許可」をクリックし、Windows の確認で「はい」をクリックする。\n2. もう一度試す。';

  @override
  String get doctorFixOpenNetworkSettings => 'ネットワークの設定を開く';

  @override
  String get bootStarting => 'Ferret を起動しています…';

  @override
  String get bootFailedTitle => 'Ferret を起動できませんでした';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'linux': 'このパソコン',
        'other': 'このデバイス',
      },
    );
    return '準備中に問題が発生しました。もう一度お試しください。何度も起きる場合は、$_temp0を再起動してください。';
  }

  @override
  String get bootRetry => '再試行';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0は新しいデバイスになりました';
  }

  @override
  String movedBody(String names) {
    return 'Ferret が別のパソコンから引き継がれました。デバイスが2台を取り違えないよう、もう一度ペアリングしてください: $names。';
  }

  @override
  String get movedReplaceHint =>
      '古いほうはもうありませんか？ その場合、各デバイスに「古いほうを置き換える」が表示され、設定を引き継ぎます。';

  @override
  String get movedDismiss => 'OK';

  @override
  String get doctorWsl =>
      'ここでは Ferret が WSL の中で動いています。ほかに問題がなさそうでも、WSL のネットワークが原因でデバイス同士が見つけ合えません。もう一方のデバイスからペアリングするか、WSL でミラーモードのネットワークをオンにしてください。';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return '接続済み · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'phone': 'このスマートフォン',
        'tablet': 'このタブレット',
        'other': 'このパソコン',
      },
    );
    return '$_temp0も「$name」という名前です。区別できるよう、名前を変更してください。';
  }

  @override
  String get activityClear => '消去';

  @override
  String get activityUndo => '取り消す';

  @override
  String get activityClearHint => '終わったものをすべて消します。通話中や転送中のものは残ります。';

  @override
  String get settingsActivityShow => 'アクティビティを表示';

  @override
  String get settingsActivityShowBody =>
      'デバイスで最近あったことを、デバイスの下に表示します。オフにすると、転送など進行中のものだけが表示されます。';

  @override
  String get lockTitle => 'Ferret はロックされています';

  @override
  String get lockBody => 'Ferret の PIN を入力してください。';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'ロックを解除するには、メニューバーから Ferret を開いてください。',
        'other': 'ロックを解除するには、タスクトレイから Ferret を開いてください。',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => '削除';

  @override
  String get lockUnlock => 'ロック解除';

  @override
  String get lockUnlocking => 'ロック解除中…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN が違います。あと$count回間違えると、しばらく待つ必要があります。',
      one: 'PIN が違います。あと1回間違えると、しばらく待つ必要があります。',
      zero: 'PIN が違います。',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return '試行回数が多すぎます。$time後にもう一度お試しください。';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '試行回数が多すぎます。$seconds 秒後にもう一度お試しください。',
      one: '試行回数が多すぎます。1 秒後にもう一度お試しください。',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '試行回数が多すぎます。$minutes 分後にもう一度お試しください。',
      one: '試行回数が多すぎます。1 分後にもう一度お試しください。',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => '今すぐロック';

  @override
  String get menuUnlock => 'Ferret のロックを解除';

  @override
  String get lockedNoticeTitle => '新しいお知らせ';

  @override
  String get lockedNoticeBody => 'Ferret のロックを解除すると表示されます。';

  @override
  String get appLockSection => 'プライバシー';

  @override
  String get appLockTitle => 'PIN で Ferret をロック';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'スマートフォンを手にした人',
        'iOS': 'デバイスを手にした人',
        'other': '席に座った人',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': 'ただし、スマートフォン自身のクリップボードは送信できます。',
        'iOS': 'ただし、デバイス自身のクリップボードは送信できます。',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': 'スマートフォンの画面ロック',
        'iOS': 'パスコード',
        'macOS': 'Mac のパスワード',
        'windows': 'Windows のサインイン',
        'other': 'パソコンのパスワード',
      },
    );
    return 'Ferret は起動時とロックされるたびに専用の PIN を求めます。そのため、$_temp0が何かを読んだり送ったりすることはできません。$_temp1この PIN は$_temp2とは別のものです。';
  }

  @override
  String get appLockChange => 'PIN を変更';

  @override
  String get appLockPinSaved => 'PIN を保存しました';

  @override
  String get appLockPinChanged => 'PIN を変更しました';

  @override
  String get appLockHidden => '非表示時にロック';

  @override
  String get appLockHiddenTooltip => 'Ferret を非表示にしておける時間（この時間を過ぎるとロックされます）';

  @override
  String get appLockNever => 'しない';

  @override
  String get appLockRightAway => 'すぐに';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'PIN を設定';

  @override
  String get pinChooseBody => 'Ferret 専用の4〜6桁の数字です。';

  @override
  String get pinAgainTitle => 'もう一度 PIN を入力';

  @override
  String get pinMismatch => 'PIN が一致しませんでした。もう一度設定してください。';

  @override
  String get pinFormat => '4〜6桁の数字を使用してください。';

  @override
  String get pinCurrentTitle => '現在の PIN を入力';

  @override
  String get pinNewTitle => '新しい PIN を設定';

  @override
  String get pinOffTitle => 'ロックをオフにするには PIN を入力';

  @override
  String get pinNext => '次へ';

  @override
  String get pinSave => '保存';

  @override
  String get pinSaveFailed => 'PIN を保存できませんでした。もう一度お試しください。';

  @override
  String get lockForgot => 'PIN を忘れた場合';

  @override
  String get lockBroken => 'Ferret の PIN を読み取れません。「PIN を忘れた場合」から最初からやり直してください。';

  @override
  String get lockStoreUnavailable => 'Ferret が今は PIN を読み取れません。';

  @override
  String get lockTryAgain => 'もう一度試す';

  @override
  String get lockStoreError => 'PIN を確認できませんでした。もう一度お試しください。';

  @override
  String get forgotStartOverFailed => 'やり直せませんでした。もう一度お試しください。';

  @override
  String get forgotTitle => 'すべてのデバイスのペアリングを解除してやり直す';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': 'このスマートフォン',
        'iOS': 'このデバイス',
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '近くにスマートフォンやタブレットがない場合は、最初からやり直してください。Ferret はすべてのデバイスのペアリングを解除し、$_temp0のメッセージ、通知、クリップボードの履歴、アクティビティ、一時置き場を消去します。名前と設定はそのまま残ります。その後、デバイスをもう一度ペアリングしてください。';
  }

  @override
  String get forgotAction => 'やり直す';

  @override
  String get forgotStarting => 'やり直しています…';

  @override
  String get forgotConfirmTitle => 'すべてのデバイスのペアリングを解除しますか？';

  @override
  String get forgotConfirmBody =>
      'すべてのデバイスのペアリングを解除し、ここにあるメッセージ、通知、クリップボードの履歴、アクティビティ、一時置き場を消去します。この操作は取り消せません。';

  @override
  String get forgotPageTitle => 'PIN を忘れましたか？';

  @override
  String get resetApproveBody =>
      'お手持ちのスマートフォンまたはタブレットで承認すると、ここでの PIN が解除されます。デバイスや Ferret に保存されたものはそのまま残ります。';

  @override
  String get forgotNoApprover =>
      'ペアリング済みのスマートフォンまたはタブレットで Ferret を開き、そこで承認してください。';

  @override
  String resetApproveOn(String device) {
    return '$deviceで承認';
  }

  @override
  String resetWaiting(String device) {
    return '$deviceを確認して「承認」をタップしてください。';
  }

  @override
  String resetExpiresIn(String time) {
    return 'あと $timeで期限切れ';
  }

  @override
  String resetDeclined(String device) {
    return '$deviceで拒否されました。';
  }

  @override
  String resetExpired(String device) {
    return '$deviceから時間内に応答がありませんでした。';
  }

  @override
  String resetUnreachable(String device) {
    return '$deviceは接続されていません。';
  }

  @override
  String resetCoolingDown(String time) {
    return '$time後にもう一度お試しください。';
  }

  @override
  String get resetChooseBody =>
      'Ferret のロックを解除しました。新しい PIN を設定するか、キャンセルしてロックをオフのままにしてください。';

  @override
  String get resetLockOff => 'PIN がリセットされたため、ロックはオフです。設定でもう一度オンにしてください。';

  @override
  String resetAskTitle(String device) {
    return '$deviceの Ferret の PIN をリセットしますか？';
  }

  @override
  String get resetAskBody =>
      'そちらで、Ferret の PIN を忘れたというリクエストがありました。ご自身の場合のみ承認してください。';

  @override
  String get resetApprove => '承認';

  @override
  String get resetDecline => '拒否';

  @override
  String resetNoticeTitle(String device) {
    return '$deviceが Ferret の PIN のリセットを求めています';
  }

  @override
  String get resetNoticeBody => 'Ferret を開いて応答してください。';

  @override
  String resetDoneNotice(String device) {
    return '$deviceの Ferret のロックを解除しました';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID ',
        'faceId': 'Face ID ',
        'hello': 'Windows Hello ',
        'other': '顔または指紋',
      },
    );
    return '$_temp0でロック解除';
  }

  @override
  String get appLockBiometricsBody =>
      'PIN もいつでも使えます。Ferret の起動後は、最初に一度 PIN を入力する必要があります。';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID ',
        'faceId': 'Face ID ',
        'hello': 'Windows Hello ',
        'other': '顔または指紋',
      },
    );
    return '$_temp0を使用';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID ',
        'faceId': 'Face ID ',
        'hello': 'Windows Hello ',
        'other': '顔または指紋',
      },
    );
    return 'PIN を一度入力すると、$_temp0が再び使えるようになります。';
  }

  @override
  String get biometricReason => 'Ferret のロックを解除';

  @override
  String resetAuthReason(String device) {
    return '$deviceの Ferret のロック解除を承認';
  }

  @override
  String get resetPinTitle => 'このデバイスの Ferret の PIN を入力して承認';

  @override
  String get resetCannotTitle => '先にロックを設定';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'タブレット',
        'other': 'スマートフォン',
      },
    );
    return '承認するには、この$_temp0に Ferret の PIN か画面ロックが必要です。本人だけが承認できるようにするためです。';
  }

  @override
  String get resetCannotOk => 'OK';

  @override
  String resetTooOften(String device) {
    return '$deviceから Ferret の PIN リセットのリクエストが多すぎます。しばらくリクエストを保留します。';
  }

  @override
  String get appLockHelloPin => 'Windows Hello の PIN も使えます。';
}
