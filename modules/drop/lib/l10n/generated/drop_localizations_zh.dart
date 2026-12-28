// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class DropLocalizationsZh extends DropLocalizations {
  DropLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '文件';

  @override
  String get cardEmpty => '把文件拖动到这里，发送到你的设备。';

  @override
  String get cardEmptyPhone => '把照片和文件发送到你的其他设备。';

  @override
  String get otherApps => '允许其他手机给你发送文件';

  @override
  String get sendFiles => '发送文件';

  @override
  String activityFrom(String what, String device) {
    return '来自 $device 的$what';
  }

  @override
  String activityTo(String what, String device) {
    return '发送给 $device 的$what';
  }

  @override
  String get activityText => '文字';

  @override
  String activitySavedTo(String folder) {
    return '已保存到 $folder';
  }

  @override
  String get activitySaved => '已保存';

  @override
  String get activitySent => '已发送';

  @override
  String activityProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done / $total · 还剩 $eta';
  }

  @override
  String get activityWaiting => '等待回应…';

  @override
  String activityOffer(String device) {
    return '$device 想发送';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => '在访达中显示';

  @override
  String get guestTitle => '通过 Quick Share 或 LocalSend 接收文件';

  @override
  String get guestTitleLocalSend => '通过 LocalSend 接收文件';

  @override
  String get guestBody =>
      '未配对的人可以用 Quick Share、LocalSend 或 Ferret 向这里发送一个文件。对方看不到这里的其他内容。10 分钟后或文件到达后关闭。';

  @override
  String get guestBodyLocalSend =>
      '未配对的人可以用 LocalSend 或 Ferret 向这里发送一个文件。对方看不到这里的其他内容。10 分钟后或文件到达后关闭。';

  @override
  String get guestBodyFerret =>
      '未配对的人可以用 Ferret 向这里发送一个文件。对方看不到这里的其他内容。10 分钟后或文件到达后关闭。';

  @override
  String get guestBodyQuickShare =>
      '未配对的人可以用 Quick Share 或 Ferret 向这里发送一个文件。对方看不到这里的其他内容。10 分钟后或文件到达后关闭。';

  @override
  String get guestTitleQuickShare => '通过 Quick Share 接收文件';

  @override
  String get guestTitleFerret => '通过 Ferret 接收文件';

  @override
  String get guestAction => '允许一次';

  @override
  String get guestWaiting =>
      '已开放，可接收访客的一个文件。对方在自己的设备上选择下方的名称，你需要先同意。文件到达后自动关闭。';

  @override
  String get guestUnseen => '对方看不到吗？酒店和访客 Wi-Fi 常常会把设备隔开。试试用手机的热点。';

  @override
  String get clearFinished => '清除已完成';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => '文字';

  @override
  String statusWaitingOutgoing(String device) {
    return '等待 $device 接收…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device 想发送这个';
  }

  @override
  String statusSending(String device, String done, String total) {
    return '发给 $device · $done / $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return '来自 $device · $done / $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/秒';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/秒 · 还剩 $eta';
  }

  @override
  String get statusVerifying => '正在检查文件…';

  @override
  String statusSent(String device) {
    return '已发送给 $device ✓';
  }

  @override
  String statusReceived(String device) {
    return '已保存 ✓ · 来自 $device';
  }

  @override
  String statusTextReceived(String device) {
    return '来自 $device';
  }

  @override
  String get statusCancelled => '已取消';

  @override
  String get statusDeclined => '已拒绝';

  @override
  String failureDeclined(String device) {
    return '$device 拒绝了。';
  }

  @override
  String failureTimedOut(String device) {
    return '$device 没有及时回应。';
  }

  @override
  String failureDisconnected(String device) {
    return '$device 已离线。$device 回来后会继续。';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device 已离线。$device 回来后会继续发送。';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return '已暂停在 $done / $total。$device 回来后会继续。';
  }

  @override
  String statusWaitingForDevice(String device) {
    return '正在等待 $device。$device 一回来就会继续。';
  }

  @override
  String noticePaused(String device) {
    return '与 $device 的传输已暂停';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file：$reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device 未连接。请在 $device 上打开 Ferret，然后回到这里重试。';
  }

  @override
  String failureUnsupported(String device) {
    return '$device 需要更新 Ferret 才能接收文件。';
  }

  @override
  String get failureStorage => '无法保存文件。请检查可用空间和接收文件夹。';

  @override
  String failureStorageSending(String device) {
    return '$device 无法保存文件，可能是空间不足。';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return '$name 的空间不足：需要 $needed，可用 $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device 空间不足：需要 $needed，可用 $free';
  }

  @override
  String get actionStorageSettings => '打开设置';

  @override
  String get failureChecksum => '文件在传输中损坏了。';

  @override
  String get failureSourceChanged => '发送期间文件被改动或移走了。';

  @override
  String failureCancelledByPeer(String device) {
    return '$device 已取消。';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device 丢失了这次传输。请重新发送。';
  }

  @override
  String failureProtocol(String device) {
    return '与 $device 之间出了点问题。';
  }

  @override
  String get actionOpen => '打开';

  @override
  String get actionReveal => '在文件夹中显示';

  @override
  String get actionRetry => '重试';

  @override
  String get actionResume => '继续';

  @override
  String get actionCancel => '取消';

  @override
  String get actionAccept => '接收';

  @override
  String get actionDecline => '拒绝';

  @override
  String get actionCopy => '复制';

  @override
  String get actionDismiss => '关闭';

  @override
  String noticeSending(String device) {
    return '正在发送给 $device';
  }

  @override
  String noticeReceiving(String device) {
    return '正在接收 $device 的文件';
  }

  @override
  String noticeSent(String device) {
    return '已发送给 $device';
  }

  @override
  String noticeText(String device) {
    return '来自 $device 的文字';
  }

  @override
  String noticeFailed(String device) {
    return '与 $device 的传输已停止';
  }

  @override
  String noticeOffer(String device) {
    return '$device 想发送内容给你';
  }

  @override
  String get noticeNoDevice => '没有可发送的设备';

  @override
  String get noticeNoDeviceBody => '请在你的某台设备上打开 Ferret，然后重试。';

  @override
  String get noticeNothing => '没有可发送的内容';

  @override
  String get noticeNothingBody => '暂时不能发送文件夹。请改选里面的文件。';

  @override
  String get pickerTitle => '发送到哪台设备？';

  @override
  String get settingsReceiveFolder => '接收文件夹';

  @override
  String get settingsChange => '更改…';

  @override
  String get settingsUseDefault => '使用默认值';

  @override
  String get settingsFolderName => '“下载”中的文件夹名称';

  @override
  String get settingsSave => '保存';

  @override
  String get settingsAutoAccept => '接收我的设备发来的文件';

  @override
  String get settingsAutoAcceptBody => '已配对设备发来的文件会直接放进接收文件夹。关闭后，每个文件都需要你确认。';

  @override
  String failurePinRequired(String device) {
    return '$device 需要 PIN 码。请向它的主人询问，然后输入。';
  }

  @override
  String failureTooManyAttempts(String device) {
    return '$device 的 PIN 码输错次数太多。请稍等片刻，再试一次。';
  }

  @override
  String failureBusy(String device) {
    return '$device 正忙于另一项传输。请在它完成后重试。';
  }

  @override
  String failureUnreachable(String device) {
    return '无法连接 $device。请在 $device 上保持 LocalSend 打开，并连接同一个 Wi-Fi。';
  }

  @override
  String failureUntrusted(String device) {
    return '$device 不是它声称的那台设备。没有发送任何内容。';
  }

  @override
  String get actionEnterPin => '输入 PIN 码';

  @override
  String pinTitle(String device) {
    return '$device 的 PIN 码';
  }

  @override
  String get pinLabel => 'PIN 码';

  @override
  String get pinSend => '发送';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return '识别码 $fingerprint';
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
      other: '$count 个',
    );
    return '$names 等 $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
      one: '1 个文件',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device 尚未与 Ferret 配对。只有在你确实在等它发送时才接收。';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => '正在查找 LocalSend 设备…';

  @override
  String get pickerNoLocalSend =>
      '没有找到 LocalSend 设备。请在另一台设备上打开 LocalSend，并连接同一个 Wi-Fi。';

  @override
  String get pickerNoDevices => '你的设备都没有连接。';

  @override
  String get pickerSearchAgain => '重新搜索';

  @override
  String get pickerLinkTitle => '把链接发送到哪台设备？';

  @override
  String get pickerOpenTitle => '或者直接在那里打开';

  @override
  String pickerOpenOn(String device) {
    return '在 $device 上打开';
  }

  @override
  String noticeGone(String device) {
    return '找不到 $device';
  }

  @override
  String noticeGoneBody(String device) {
    return '请在 $device 上打开 LocalSend，然后重新发送。';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff => '允许安装了 LocalSend 的设备向这里发送。';

  @override
  String get receiveStarting => '正在打开…';

  @override
  String receiveTimed(String alias, String time) {
    return '显示为 $alias · 还剩 $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return '显示为 $alias · 保持开启';
  }

  @override
  String get receiveCannotListen => '无法启动。可能是防火墙或其他应用拦住了它。';

  @override
  String get receiveNoIdentity => '无法为 LocalSend 准备好这台设备。';

  @override
  String get receiveTurnOn => '允许 10 分钟';

  @override
  String get receiveTryAgain => '重试';

  @override
  String get receiveStop => '停止';

  @override
  String get settingsLocalSend => '配合 LocalSend 使用';

  @override
  String get settingsLocalSendBody =>
      '向运行 LocalSend 的设备发送文件，打开后也能接收它们发来的文件。LocalSend 发来的每个文件都会先询问你。';

  @override
  String get settingsReceiveAlways => '始终接收 LocalSend';

  @override
  String get settingsReceiveAlwaysBody =>
      '让这台设备一直对网络上的 LocalSend 设备可见，重新启动后也一样。关闭时，只在你请求后的 10 分钟内可见。';

  @override
  String failureConnectionLost(String device) {
    return '与 $device 的连接断开了。请在 $device 上重新发送。';
  }

  @override
  String failureQuickShare(String device) {
    return '与 $device 之间出了点问题。请在 $device 上重新发送。';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN 码 $pin。它必须与 $device 上显示的一致。';
  }

  @override
  String noticePin(String pin) {
    return 'PIN 码 $pin';
  }

  @override
  String offerCode(String code, String device) {
    return '代码 $code。它必须与$device上显示的一致。';
  }

  @override
  String noticeCode(String code) {
    return '代码 $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return '请确认$device显示的代码是 $code。';
  }

  @override
  String get pickerGuest => 'Ferret,未配对';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff => '允许没有 Ferret 的 Android 手机向这里发送。';

  @override
  String get quickShareFinishing => '已不可见。正在完成传输…';

  @override
  String get quickShareCannotAdvertise => '无法变为可见。可能是防火墙或 VPN 拦住了它。';

  @override
  String get quickShareTurnOn => '显示 10 分钟';

  @override
  String get settingsQuickShare => '配合 Quick Share 使用';

  @override
  String get settingsQuickShareBody =>
      '在你让这台设备可见期间，Android 手机可以用 Quick Share 向它发送文件。每个文件都会先询问你。';

  @override
  String get healthOk => '还没有发送过内容';

  @override
  String healthArrive(String folder) {
    return '到达 $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name 收到了你最近发送的内容';
  }

  @override
  String healthLastReceived(String name) {
    return '$name 最近发送的内容已送达';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name 拒绝了你最近发送的内容';
  }

  @override
  String healthDeclinedHere(String name) {
    return '你拒绝了 $name 最近发送的内容';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name 取消了最近一次传输';
  }

  @override
  String get healthCancelledHere => '你取消了最近一次传输';

  @override
  String healthNoAnswerThere(String name) {
    return '上次你发送时，$name 没有回应';
  }

  @override
  String healthNoAnswerHere(String name) {
    return '$name 最近发送的内容没有被及时接收';
  }

  @override
  String get healthSendAgain => '请从这里重新发送文件。';

  @override
  String healthSendAgainThere(String name) {
    return '请在 $name 上重新发送文件。';
  }

  @override
  String summaryFolder(String folder) {
    return '保存到 $folder';
  }

  @override
  String get summaryOff => '关闭';

  @override
  String get summaryAlwaysReceives => '始终接收';

  @override
  String get summaryReceivingNow => '正在接收';

  @override
  String get summaryReceivesOnAsk => '你允许时才接收';

  @override
  String get summaryCannotReceive => '现在无法接收';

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
      other: '$seconds 秒',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小时',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return '把文件拖动到这里，发送到 $device。';
  }

  @override
  String filesPickToSend(String device) {
    return '选择要发送到 $device 的照片和文件。';
  }

  @override
  String get filesChoose => '选择文件…';

  @override
  String filesOffline(String device) {
    return '$device 未连接。等它连接后再发送文件。';
  }

  @override
  String get filesRecent => '已发送和已接收';

  @override
  String filesNone(String device) {
    return '你发给 $device 的文件，以及它发给你的文件，都会显示在这里。';
  }

  @override
  String get back => '返回';

  @override
  String progressWeak(String progress) {
    return '连接较弱 · $progress';
  }

  @override
  String get actionTryAll => '全部重试';

  @override
  String failureFoldersUnsupported(String device) {
    return '$device 上的 Ferret 太旧，不支持文件夹。请更新它，或者改为发送文件。';
  }

  @override
  String get actionSendLoose => '发送文件';

  @override
  String get filesChooseFolder => '选择文件夹…';

  @override
  String get sendFolder => '发送文件夹';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total 个文件',
      one: '1 个文件',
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
      other: '$count 个链接或特殊文件未包含',
      one: '1 个链接或特殊文件未包含',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => '文件 › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台 iPad',
        'other': '这部 iPhone',
      },
    );
    return '发送期间，请让 Ferret 在$_temp0上保持打开。';
  }

  @override
  String get heldTitle => '发送 Ferret 锁定期间收到的内容？';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ferret 锁定期间收到 $count 项分享的内容。',
      one: 'Ferret 锁定期间收到 1 项分享的内容。',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => '发送';

  @override
  String get heldDiscard => '丢弃';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class DropLocalizationsZhHant extends DropLocalizationsZh {
  DropLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '檔案';

  @override
  String get cardEmpty => '把檔案拖到這裡，就能傳送到你的裝置。';

  @override
  String get cardEmptyPhone => '傳送照片和檔案到你的其他裝置。';

  @override
  String get otherApps => '讓其他手機傳檔案給你';

  @override
  String get sendFiles => '傳送檔案';

  @override
  String activityFrom(String what, String device) {
    return '來自「$device」的$what';
  }

  @override
  String activityTo(String what, String device) {
    return '傳送到「$device」的$what';
  }

  @override
  String get activityText => '文字';

  @override
  String activitySavedTo(String folder) {
    return '已儲存到 $folder';
  }

  @override
  String get activitySaved => '已儲存';

  @override
  String get activitySent => '已傳送';

  @override
  String activityProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done / $total · 剩 $eta';
  }

  @override
  String get activityWaiting => '正在等待回應…';

  @override
  String activityOffer(String device) {
    return '「$device」想傳送';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => '在 Finder 中顯示';

  @override
  String get guestTitle => '透過 Quick Share 或 LocalSend 接收檔案';

  @override
  String get guestTitleLocalSend => '透過 LocalSend 接收檔案';

  @override
  String get guestBody =>
      '未配對的人可以用 Quick Share、LocalSend 或 Ferret 傳送一個檔案到這裡。對方看不到這裡的其他內容。10 分鐘後或檔案送達後關閉。';

  @override
  String get guestBodyLocalSend =>
      '未配對的人可以用 LocalSend 或 Ferret 傳送一個檔案到這裡。對方看不到這裡的其他內容。10 分鐘後或檔案送達後關閉。';

  @override
  String get guestBodyFerret =>
      '未配對的人可以用 Ferret 傳送一個檔案到這裡。對方看不到這裡的其他內容。10 分鐘後或檔案送達後關閉。';

  @override
  String get guestBodyQuickShare =>
      '未配對的人可以用 Quick Share 或 Ferret 傳送一個檔案到這裡。對方看不到這裡的其他內容。10 分鐘後或檔案送達後關閉。';

  @override
  String get guestTitleQuickShare => '透過 Quick Share 接收檔案';

  @override
  String get guestTitleFerret => '透過 Ferret 接收檔案';

  @override
  String get guestAction => '允許一次';

  @override
  String get guestWaiting => '已開放接收訪客的一個檔案。對方要在自己的裝置上選下方的名稱，你要先同意。檔案送達後就會關閉。';

  @override
  String get guestUnseen => '對方看不到嗎？飯店和訪客 Wi-Fi 常常會把裝置彼此隔開。試試用手機的熱點。';

  @override
  String get clearFinished => '清除已完成項目';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個檔案',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => '文字';

  @override
  String statusWaitingOutgoing(String device) {
    return '正在等待「$device」接受…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '「$device」想傳送這個';
  }

  @override
  String statusSending(String device, String done, String total) {
    return '傳送到「$device」 · $done / $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return '來自「$device」 · $done / $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/秒';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/秒 · 剩 $eta';
  }

  @override
  String get statusVerifying => '正在檢查檔案…';

  @override
  String statusSent(String device) {
    return '已傳送到「$device」✓';
  }

  @override
  String statusReceived(String device) {
    return '已儲存 ✓ · 來自「$device」';
  }

  @override
  String statusTextReceived(String device) {
    return '來自「$device」';
  }

  @override
  String get statusCancelled => '已取消';

  @override
  String get statusDeclined => '已拒絕';

  @override
  String failureDeclined(String device) {
    return '「$device」拒絕了。';
  }

  @override
  String failureTimedOut(String device) {
    return '「$device」沒有及時回應。';
  }

  @override
  String failureDisconnected(String device) {
    return '「$device」已離線。它回來後會繼續。';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '「$device」已離線。它回來後會繼續傳送。';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return '已暫停，進度 $done / $total。「$device」回來後會繼續。';
  }

  @override
  String statusWaitingForDevice(String device) {
    return '正在等待「$device」。它一回來就會傳送。';
  }

  @override
  String noticePaused(String device) {
    return '與「$device」的傳輸已暫停';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file：$reason';
  }

  @override
  String failureNotConnected(String device) {
    return '「$device」沒有連線。請在「$device」開啟 Ferret，再回到這裡重試。';
  }

  @override
  String failureUnsupported(String device) {
    return '「$device」需要較新版本的 Ferret，才能接收檔案。';
  }

  @override
  String get failureStorage => '無法儲存檔案。請檢查可用空間和接收資料夾。';

  @override
  String failureStorageSending(String device) {
    return '「$device」無法儲存檔案，可能空間已滿。';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return '空間不足，無法接收 $name：需要 $needed，剩下 $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '「$device」空間不足：需要 $needed，剩下 $free';
  }

  @override
  String get actionStorageSettings => '開啟設定';

  @override
  String get failureChecksum => '檔案送達時已損毀。';

  @override
  String get failureSourceChanged => '傳送期間檔案被修改或移動了。';

  @override
  String failureCancelledByPeer(String device) {
    return '「$device」已取消。';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '「$device」找不到這項傳輸。請重新傳送。';
  }

  @override
  String failureProtocol(String device) {
    return '與「$device」之間發生問題。';
  }

  @override
  String get actionOpen => '開啟';

  @override
  String get actionReveal => '在資料夾中顯示';

  @override
  String get actionRetry => '再試一次';

  @override
  String get actionResume => '繼續';

  @override
  String get actionCancel => '取消';

  @override
  String get actionAccept => '接受';

  @override
  String get actionDecline => '拒絕';

  @override
  String get actionCopy => '複製';

  @override
  String get actionDismiss => '關閉';

  @override
  String noticeSending(String device) {
    return '正在傳送到「$device」';
  }

  @override
  String noticeReceiving(String device) {
    return '正在接收「$device」的檔案';
  }

  @override
  String noticeSent(String device) {
    return '已傳送到「$device」';
  }

  @override
  String noticeText(String device) {
    return '來自「$device」的文字';
  }

  @override
  String noticeFailed(String device) {
    return '與「$device」的傳輸已停止';
  }

  @override
  String noticeOffer(String device) {
    return '「$device」想傳東西給你';
  }

  @override
  String get noticeNoDevice => '沒有可傳送的裝置';

  @override
  String get noticeNoDeviceBody => '請在你的其中一台裝置開啟 Ferret，再試一次。';

  @override
  String get noticeNothing => '沒有東西可傳送';

  @override
  String get noticeNothingBody => '目前還不能傳送資料夾。請改選資料夾裡的檔案。';

  @override
  String get pickerTitle => '傳送到哪台裝置？';

  @override
  String get settingsReceiveFolder => '接收資料夾';

  @override
  String get settingsChange => '變更…';

  @override
  String get settingsUseDefault => '使用預設';

  @override
  String get settingsFolderName => '「下載」裡的資料夾名稱';

  @override
  String get settingsSave => '儲存';

  @override
  String get settingsAutoAccept => '接受我的裝置傳來的檔案';

  @override
  String get settingsAutoAcceptBody => '已配對裝置傳來的檔案會直接放進接收資料夾。關閉後，每個檔案都要由你批准。';

  @override
  String failurePinRequired(String device) {
    return '「$device」需要 PIN。請向它的擁有者詢問，再輸入。';
  }

  @override
  String failureTooManyAttempts(String device) {
    return '「$device」的 PIN 輸入錯誤太多次。請稍候再試。';
  }

  @override
  String failureBusy(String device) {
    return '「$device」正在進行另一項傳輸。等它完成後再試一次。';
  }

  @override
  String failureUnreachable(String device) {
    return '無法連到「$device」。請在「$device」保持 LocalSend 開啟，並連上同一個 Wi-Fi。';
  }

  @override
  String failureUntrusted(String device) {
    return '「$device」不是它所宣稱的裝置。沒有傳送任何東西。';
  }

  @override
  String get actionEnterPin => '輸入 PIN';

  @override
  String pinTitle(String device) {
    return '「$device」的 PIN';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => '傳送';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return '指紋 $fingerprint';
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
      other: '$count 個',
    );
    return '$names和另外 $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個檔案',
      one: '1 個檔案',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '「$device」尚未與 Ferret 配對。只有在你預期會收到時才接受。';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => '正在尋找 LocalSend 裝置…';

  @override
  String get pickerNoLocalSend =>
      '找不到 LocalSend 裝置。請在另一台裝置開啟 LocalSend，並連上同一個 Wi-Fi。';

  @override
  String get pickerNoDevices => '你的裝置都沒有連線。';

  @override
  String get pickerSearchAgain => '重新搜尋';

  @override
  String get pickerLinkTitle => '把連結傳送到哪台裝置？';

  @override
  String get pickerOpenTitle => '或直接在那裡開啟';

  @override
  String pickerOpenOn(String device) {
    return '在「$device」上開啟';
  }

  @override
  String noticeGone(String device) {
    return '找不到「$device」';
  }

  @override
  String noticeGoneBody(String device) {
    return '請在「$device」開啟 LocalSend，再傳送一次。';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff => '讓有 LocalSend App 的裝置傳檔案到這裡。';

  @override
  String get receiveStarting => '正在開啟…';

  @override
  String receiveTimed(String alias, String time) {
    return '顯示為 $alias · 剩 $time';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return '顯示為 $alias · 持續開啟';
  }

  @override
  String get receiveCannotListen => '無法啟動。可能是防火牆或其他 App 擋住了。';

  @override
  String get receiveNoIdentity => '無法讓這台裝置準備好使用 LocalSend。';

  @override
  String get receiveTurnOn => '允許 10 分鐘';

  @override
  String get receiveTryAgain => '再試一次';

  @override
  String get receiveStop => '停止';

  @override
  String get settingsLocalSend => '與 LocalSend 搭配使用';

  @override
  String get settingsLocalSendBody =>
      '傳送檔案給使用 LocalSend App 的裝置；開啟後也能接收它們傳來的檔案。LocalSend 傳來的每個檔案都會先詢問你。';

  @override
  String get settingsReceiveAlways => '一律接收 LocalSend 的檔案';

  @override
  String get settingsReceiveAlwaysBody =>
      '讓這台裝置持續顯示給網路上的 LocalSend 裝置，重新啟動後也一樣。關閉時，只有你要求時才會顯示 10 分鐘。';

  @override
  String failureConnectionLost(String device) {
    return '與「$device」的連線中斷了。請在「$device」再傳送一次。';
  }

  @override
  String failureQuickShare(String device) {
    return '與「$device」之間發生問題。請在「$device」再傳送一次。';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin。必須與「$device」上的相同。';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return '代碼 $code。它必須與$device上顯示的一致。';
  }

  @override
  String noticeCode(String code) {
    return '代碼 $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return '請確認$device顯示的代碼是 $code。';
  }

  @override
  String get pickerGuest => 'Ferret,未配對';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff => '讓沒有 Ferret 的 Android 手機傳檔案到這裡。';

  @override
  String get quickShareFinishing => '已不再顯示。正在完成傳輸…';

  @override
  String get quickShareCannotAdvertise => '無法顯示。可能是防火牆或 VPN 擋住了。';

  @override
  String get quickShareTurnOn => '顯示 10 分鐘';

  @override
  String get settingsQuickShare => '與 Quick Share 搭配使用';

  @override
  String get settingsQuickShareBody =>
      '你讓這台裝置顯示期間，Android 手機可以用 Quick Share 傳檔案給它。每個檔案都會先詢問你。';

  @override
  String get healthOk => '還沒有傳送過任何內容';

  @override
  String healthArrive(String folder) {
    return '會存到 $folder';
  }

  @override
  String healthLastSent(String name) {
    return '$name 收到了你最後傳送的內容';
  }

  @override
  String healthLastReceived(String name) {
    return '$name 最後傳來的內容已送達';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name 拒絕了你最後傳送的內容';
  }

  @override
  String healthDeclinedHere(String name) {
    return '你拒絕了 $name 最後傳來的內容';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name 取消了最後一次傳輸';
  }

  @override
  String get healthCancelledHere => '你取消了最後一次傳輸';

  @override
  String healthNoAnswerThere(String name) {
    return '你上次傳送時，$name 沒有回應';
  }

  @override
  String healthNoAnswerHere(String name) {
    return '$name 最後傳來的內容沒有及時被接受';
  }

  @override
  String get healthSendAgain => '請從這裡重新傳送檔案。';

  @override
  String healthSendAgainThere(String name) {
    return '請在 $name 上重新傳送檔案。';
  }

  @override
  String summaryFolder(String folder) {
    return '存到 $folder';
  }

  @override
  String get summaryOff => '關閉';

  @override
  String get summaryAlwaysReceives => '一律接收';

  @override
  String get summaryReceivingNow => '正在接收';

  @override
  String get summaryReceivesOnAsk => '你允許時才接收';

  @override
  String get summaryCannotReceive => '目前無法接收';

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
      other: '$seconds 秒',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小時',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return '把檔案拖到這裡，傳送到「$device」。';
  }

  @override
  String filesPickToSend(String device) {
    return '選擇要傳送到「$device」的照片和檔案。';
  }

  @override
  String get filesChoose => '選擇檔案…';

  @override
  String filesOffline(String device) {
    return '「$device」沒有連線。連線後再傳檔案給它。';
  }

  @override
  String get filesRecent => '已傳送和已接收';

  @override
  String filesNone(String device) {
    return '你傳給「$device」的檔案，和它傳給你的檔案，都會顯示在這裡。';
  }

  @override
  String get back => '返回';

  @override
  String progressWeak(String progress) {
    return '連線不穩 · $progress';
  }

  @override
  String get actionTryAll => '全部重試';

  @override
  String failureFoldersUnsupported(String device) {
    return '「$device」上的 Ferret 版本太舊，不支援資料夾。請更新它，或改傳檔案。';
  }

  @override
  String get actionSendLoose => '傳送檔案';

  @override
  String get filesChooseFolder => '選擇資料夾…';

  @override
  String get sendFolder => '傳送資料夾';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total 個檔案',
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
      other: '略過了 $count 個連結或特殊檔案',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => '檔案 › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台 iPad',
        'other': '這支 iPhone',
      },
    );
    return '傳送期間，請讓 Ferret 在$_temp0上保持開啟。';
  }

  @override
  String get heldTitle => '要傳送 Ferret 鎖定期間收到的內容嗎？';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ferret 鎖定期間收到 $count 項分享的內容。',
      one: 'Ferret 鎖定期間收到 1 項分享的內容。',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => '傳送';

  @override
  String get heldDiscard => '捨棄';
}
