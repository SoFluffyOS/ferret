// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class DropLocalizationsJa extends DropLocalizations {
  DropLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'ファイル';

  @override
  String get cardEmpty => 'ここにファイルをドロップすると、デバイスに送信できます。';

  @override
  String get cardEmptyPhone => '写真やファイルをほかのデバイスに送信します。';

  @override
  String get otherApps => 'ほかのスマートフォンからのファイル送信を許可';

  @override
  String get sendFiles => 'ファイルを送信';

  @override
  String activityFrom(String what, String device) {
    return '$deviceから$what';
  }

  @override
  String activityTo(String what, String device) {
    return '$deviceへ$what';
  }

  @override
  String get activityText => 'テキスト';

  @override
  String activitySavedTo(String folder) {
    return '$folderに保存しました';
  }

  @override
  String get activitySaved => '保存しました';

  @override
  String get activitySent => '送信しました';

  @override
  String activityProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done / $total · 残り$eta';
  }

  @override
  String get activityWaiting => '応答を待っています…';

  @override
  String activityOffer(String device) {
    return '$deviceが送信を希望しています';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Finder で表示';

  @override
  String get guestTitle => 'Quick Share または LocalSend でファイルを受信';

  @override
  String get guestTitleLocalSend => 'LocalSend でファイルを受信';

  @override
  String get guestBody =>
      'ペアリングしていない人が Quick Share、LocalSend、または Ferret でファイルを 1 つ送れます。ほかのものは見えません。10 分後、またはファイルが届いた時点で閉じます。';

  @override
  String get guestBodyLocalSend =>
      'ペアリングしていない人が LocalSend または Ferret でファイルを 1 つ送れます。ほかのものは見えません。10 分後、またはファイルが届いた時点で閉じます。';

  @override
  String get guestBodyFerret =>
      'ペアリングしていない人が Ferret でファイルを 1 つ送れます。ほかのものは見えません。10 分後、またはファイルが届いた時点で閉じます。';

  @override
  String get guestBodyQuickShare =>
      'ペアリングしていない人が Quick Share または Ferret でファイルを 1 つ送れます。ほかのものは見えません。10 分後、またはファイルが届いた時点で閉じます。';

  @override
  String get guestTitleQuickShare => 'Quick Share でファイルを受信';

  @override
  String get guestTitleFerret => 'Ferret でファイルを受信';

  @override
  String get guestAction => '今回のみ許可';

  @override
  String get guestWaiting =>
      'ゲストからのファイル1つを受け付けています。相手のデバイスで下の名前を選んでもらい、こちらで先に許可します。ファイルが届くと終了します。';

  @override
  String get guestUnseen =>
      '相手に表示されませんか？ ホテルやゲスト用の Wi-Fi では、デバイス同士が見えないことがよくあります。スマートフォンのインターネット共有をお試しください。';

  @override
  String get clearFinished => '完了分を消去';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイル',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => 'テキスト';

  @override
  String statusWaitingOutgoing(String device) {
    return '$deviceの受け入れを待っています…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$deviceがこれを送信しようとしています';
  }

  @override
  String statusSending(String device, String done, String total) {
    return '$deviceへ · $done / $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return '$deviceから · $done / $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/秒';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/秒 · 残り$eta';
  }

  @override
  String get statusVerifying => 'ファイルを確認中…';

  @override
  String statusSent(String device) {
    return '$deviceに送信しました ✓';
  }

  @override
  String statusReceived(String device) {
    return '保存しました ✓ · $deviceから';
  }

  @override
  String statusTextReceived(String device) {
    return '$deviceから';
  }

  @override
  String get statusCancelled => 'キャンセルしました';

  @override
  String get statusDeclined => '拒否しました';

  @override
  String failureDeclined(String device) {
    return '$deviceが拒否しました。';
  }

  @override
  String failureTimedOut(String device) {
    return '$deviceから時間内に応答がありませんでした。';
  }

  @override
  String failureDisconnected(String device) {
    return '$deviceがオフラインになりました。$deviceが戻ると再開します。';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$deviceがオフラインになりました。$deviceが戻ると続行します。';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return '$done / $totalで一時停止しました。$deviceが戻ると続行します。';
  }

  @override
  String statusWaitingForDevice(String device) {
    return '$deviceを待っています。$deviceが戻りしだい続行します。';
  }

  @override
  String noticePaused(String device) {
    return '$deviceとの転送を一時停止しました';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file：$reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$deviceに接続されていません。$deviceで Ferret を開いてから、もう一度お試しください。';
  }

  @override
  String failureUnsupported(String device) {
    return 'ファイルを受信するには、$deviceの Ferret を新しいバージョンにする必要があります。';
  }

  @override
  String get failureStorage => 'ファイルを保存できませんでした。空き容量と受信フォルダを確認してください。';

  @override
  String failureStorageSending(String device) {
    return '$deviceがファイルを保存できませんでした。空き容量が足りない可能性があります。';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return '$nameの空き容量が足りません: 必要な容量 $needed、空き $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$deviceの空き容量が足りません: 必要な容量 $needed、空き $free';
  }

  @override
  String get actionStorageSettings => '設定を開く';

  @override
  String get failureChecksum => 'ファイルが壊れた状態で届きました。';

  @override
  String get failureSourceChanged => '送信中にファイルが変更または移動されました。';

  @override
  String failureCancelledByPeer(String device) {
    return '$deviceがキャンセルしました。';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$deviceでこの転送が見つからなくなりました。もう一度送信してください。';
  }

  @override
  String failureProtocol(String device) {
    return '$deviceとの間で問題が起きました。';
  }

  @override
  String get actionOpen => '開く';

  @override
  String get actionReveal => 'フォルダで表示';

  @override
  String get actionRetry => '再試行';

  @override
  String get actionResume => '再開';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionAccept => '受け取る';

  @override
  String get actionDecline => '拒否';

  @override
  String get actionCopy => 'コピー';

  @override
  String get actionDismiss => '閉じる';

  @override
  String noticeSending(String device) {
    return '$deviceに送信中';
  }

  @override
  String noticeReceiving(String device) {
    return '$deviceから受信中';
  }

  @override
  String noticeSent(String device) {
    return '$deviceに送信しました';
  }

  @override
  String noticeText(String device) {
    return '$deviceからのテキスト';
  }

  @override
  String noticeFailed(String device) {
    return '$deviceとの転送が停止しました';
  }

  @override
  String noticeOffer(String device) {
    return '$deviceから送信の申し出があります';
  }

  @override
  String get noticeNoDevice => '送信先のデバイスがありません';

  @override
  String get noticeNoDeviceBody => 'デバイスのどれかで Ferret を開いてから、もう一度お試しください。';

  @override
  String get noticeNothing => '送信するものがありません';

  @override
  String get noticeNothingBody => 'フォルダはまだ送信できません。中のファイルを選んでください。';

  @override
  String get pickerTitle => '送信先のデバイス';

  @override
  String get settingsReceiveFolder => '受信フォルダ';

  @override
  String get settingsChange => '変更…';

  @override
  String get settingsUseDefault => '初期設定に戻す';

  @override
  String get settingsFolderName => 'ダウンロード内のフォルダ名';

  @override
  String get settingsSave => '保存';

  @override
  String get settingsAutoAccept => '自分のデバイスから自動で受け取る';

  @override
  String get settingsAutoAcceptBody =>
      'ペアリング済みのデバイスからのファイルは、そのまま受信フォルダに入ります。オフにすると、1件ずつ確認します。';

  @override
  String failurePinRequired(String device) {
    return '$deviceが PIN を求めています。持ち主に PIN を聞いて入力してください。';
  }

  @override
  String failureTooManyAttempts(String device) {
    return '$deviceの PIN の入力ミスが多すぎます。少し待ってから、もう一度お試しください。';
  }

  @override
  String failureBusy(String device) {
    return '$deviceは別の転送中です。終わってから、もう一度お試しください。';
  }

  @override
  String failureUnreachable(String device) {
    return '$deviceに接続できませんでした。$deviceで同じ Wi-Fi につないだまま LocalSend を開いておいてください。';
  }

  @override
  String failureUntrusted(String device) {
    return '$deviceは、名乗ったデバイスではありません。何も送信していません。';
  }

  @override
  String get actionEnterPin => 'PIN を入力';

  @override
  String pinTitle(String device) {
    return '$deviceの PIN';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => '送信';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return 'フィンガープリント $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
    );
    return '$namesほか$_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイル',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$deviceは Ferret とペアリングされていません。心当たりがある場合のみ受け取ってください。';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'LocalSend のデバイスを探しています…';

  @override
  String get pickerNoLocalSend =>
      'LocalSend のデバイスが見つかりません。相手のデバイスで同じ Wi-Fi につないで LocalSend を開いてください。';

  @override
  String get pickerNoDevices => '接続中のデバイスはありません。';

  @override
  String get pickerSearchAgain => 'もう一度探す';

  @override
  String get pickerLinkTitle => 'リンクの送信先のデバイス';

  @override
  String get pickerOpenTitle => 'または向こうで開く';

  @override
  String pickerOpenOn(String device) {
    return '$deviceで開く';
  }

  @override
  String noticeGone(String device) {
    return '$deviceが見つかりません';
  }

  @override
  String noticeGoneBody(String device) {
    return '$deviceで LocalSend を開いてから、もう一度送信してください。';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff => 'LocalSend アプリのデバイスからの送信を受け付けます。';

  @override
  String get receiveStarting => 'オンにしています…';

  @override
  String receiveTimed(String alias, String time) {
    return '$aliasとして表示中 · 残り$time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return '$aliasとして表示中 · 常にオン';
  }

  @override
  String get receiveCannotListen =>
      '開始できませんでした。ファイアウォールか、ほかのアプリがブロックしている可能性があります。';

  @override
  String get receiveNoIdentity => 'このデバイスを LocalSend 用に準備できませんでした。';

  @override
  String get receiveTurnOn => '10分間許可';

  @override
  String get receiveTryAgain => '再試行';

  @override
  String get receiveStop => '停止';

  @override
  String get settingsLocalSend => 'LocalSend と連携';

  @override
  String get settingsLocalSendBody =>
      'LocalSend アプリのデバイスにファイルを送信できます。オンにすると、そちらからの受信もできます。LocalSend からのファイルは、1件ずつ確認します。';

  @override
  String get settingsReceiveAlways => 'LocalSend から常に受信';

  @override
  String get settingsReceiveAlwaysBody =>
      '再起動後も、ネットワーク上の LocalSend デバイスにこのデバイスを表示し続けます。オフのときは、操作してから10分間だけ表示されます。';

  @override
  String failureConnectionLost(String device) {
    return '$deviceとの接続が切れました。$deviceから、もう一度送信してください。';
  }

  @override
  String failureQuickShare(String device) {
    return '$deviceとの間で問題が起きました。$deviceから、もう一度送信してください。';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin。$deviceに表示されている PIN と一致する必要があります。';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return 'コード $code。$deviceに表示されているコードと一致する必要があります。';
  }

  @override
  String noticeCode(String code) {
    return 'コード $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return '$deviceにコード $code が表示されていることを確認してください。';
  }

  @override
  String get pickerGuest => 'Ferret(未ペアリング)';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff => 'Ferret を使っていない Android スマートフォンからの送信を受け付けます。';

  @override
  String get quickShareFinishing => '表示を終了しました。転送を完了しています…';

  @override
  String get quickShareCannotAdvertise =>
      '表示できませんでした。ファイアウォールか VPN がブロックしている可能性があります。';

  @override
  String get quickShareTurnOn => '10分間表示';

  @override
  String get settingsQuickShare => 'Quick Share と連携';

  @override
  String get settingsQuickShareBody =>
      'このデバイスを表示しているあいだ、Android スマートフォンから Quick Share でファイルを送信できます。ファイルは1件ずつ確認します。';

  @override
  String get healthOk => 'まだ何も送信していません';

  @override
  String healthArrive(String folder) {
    return '$folderに届きます';
  }

  @override
  String healthLastSent(String name) {
    return '$nameに最後の送信が届きました';
  }

  @override
  String healthLastReceived(String name) {
    return '$nameからの最後の送信が届きました';
  }

  @override
  String healthDeclinedThere(String name) {
    return '最後に送信したものを$nameが拒否しました';
  }

  @override
  String healthDeclinedHere(String name) {
    return '$nameが最後に送信したものを拒否しました';
  }

  @override
  String healthCancelledThere(String name) {
    return '$nameが最後の転送をキャンセルしました';
  }

  @override
  String get healthCancelledHere => '最後の転送をキャンセルしました';

  @override
  String healthNoAnswerThere(String name) {
    return '最後に送信したとき、$nameから応答がありませんでした';
  }

  @override
  String healthNoAnswerHere(String name) {
    return '$nameが最後に送信したものを、時間内に受け取りませんでした';
  }

  @override
  String get healthSendAgain => 'ここからもう一度ファイルを送信してください。';

  @override
  String healthSendAgainThere(String name) {
    return '$nameで、もう一度ファイルを送信してください。';
  }

  @override
  String summaryFolder(String folder) {
    return '$folderへ';
  }

  @override
  String get summaryOff => 'オフ';

  @override
  String get summaryAlwaysReceives => '常に受信';

  @override
  String get summaryReceivingNow => '受信中';

  @override
  String get summaryReceivesOnAsk => '許可したときに受信';

  @override
  String get summaryCannotReceive => '現在は受信できません';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds秒',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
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
  String filesDropHere(String device) {
    return 'ここにファイルをドロップすると、$deviceに送信できます。';
  }

  @override
  String filesPickToSend(String device) {
    return '$deviceに送信する写真やファイルを選びます。';
  }

  @override
  String get filesChoose => 'ファイルを選択…';

  @override
  String filesOffline(String device) {
    return '$deviceに接続されていません。接続されたらファイルを送信できます。';
  }

  @override
  String get filesRecent => '送信と受信';

  @override
  String filesNone(String device) {
    return '$deviceに送信したファイルと、$deviceから届いたファイルがここに表示されます。';
  }

  @override
  String get back => '戻る';

  @override
  String progressWeak(String progress) {
    return '接続が不安定 · $progress';
  }

  @override
  String get actionTryAll => 'すべて再試行';

  @override
  String failureFoldersUnsupported(String device) {
    return '$deviceの Ferret が古いため、フォルダを受信できません。アップデートするか、ファイルを送信してください。';
  }

  @override
  String get actionSendLoose => 'ファイルを送信';

  @override
  String get filesChooseFolder => 'フォルダを選択…';

  @override
  String get sendFolder => 'フォルダを送信';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total個のファイル',
    );
    return '$done / $_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'リンクや特殊なファイル$count個を除外しました',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => 'ファイル › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'この iPad',
        'other': 'この iPhone',
      },
    );
    return '送信中は、$_temp0で Ferret を開いたままにしてください。';
  }

  @override
  String get heldTitle => 'Ferret のロック中に届いたものを送信しますか？';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ロック中に $count 件の項目が Ferret に共有されました。',
      one: 'ロック中に 1 件の項目が Ferret に共有されました。',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => '送信';

  @override
  String get heldDiscard => '破棄';
}
