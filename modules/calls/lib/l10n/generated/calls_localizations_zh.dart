// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class CallsLocalizationsZh extends CallsLocalizations {
  CallsLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '通话';

  @override
  String get back => '返回';

  @override
  String get unknownCaller => '未知来电';

  @override
  String incomingOn(String device) {
    return '$device 上有来电';
  }

  @override
  String callingOn(String device) {
    return '正在用 $device 拨出';
  }

  @override
  String onCallOn(String device) {
    return '正在 $device 上通话';
  }

  @override
  String onHoldOn(String device) {
    return '$device 上的通话已保持';
  }

  @override
  String get answer => '接听';

  @override
  String get decline => '拒接';

  @override
  String get hangUp => '挂断';

  @override
  String activityRinging(String caller, String device) {
    return '$caller 正在呼叫 $device';
  }

  @override
  String activityOnCall(String caller) {
    return '正在与 $caller 通话';
  }

  @override
  String activityDialing(String caller) {
    return '正在呼叫 $caller';
  }

  @override
  String activityOnHold(String caller) {
    return '与 $caller 的通话已保持';
  }

  @override
  String get silence => '静音';

  @override
  String get silenced => '已让铃声静音';

  @override
  String audioStays(String device) {
    return '声音暂时仍在 $device 上。请在 $device 或它的耳机上通话。';
  }

  @override
  String get outcomeNoCall => '这通电话已经结束了。';

  @override
  String outcomeDisabled(String device) {
    return '$device 上的通话已关闭。请在 $device 上打开：Ferret → 更多功能 → 通话。';
  }

  @override
  String outcomePermission(String device) {
    return '$device 还没有允许这项操作。请在 $device 上打开：Ferret → 设置 → 发送到电脑，然后在“通话”下允许。';
  }

  @override
  String outcomeUnsupported(String device) {
    return '$device 的 Android 版本无法这样做。';
  }

  @override
  String get outcomeInvalidNumber => '这看起来不像电话号码。';

  @override
  String outcomeFailed(String device) {
    return '$device 没能完成。请直接在 $device 上操作。';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device 没有回应。请检查它是否已连接。';
  }

  @override
  String noticeIncomingBody(String device) {
    return '来电 · $device';
  }

  @override
  String privateCallCover(String device) {
    return '$device 上的通话';
  }

  @override
  String get noticeMissedTitle => '未接来电';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => '拨打…';

  @override
  String dialerTitle(String device) {
    return '用 $device 拨打';
  }

  @override
  String get numberLabel => '电话号码';

  @override
  String get numberHint => '输入要拨打的号码';

  @override
  String get call => '拨打';

  @override
  String callStarted(String device) {
    return '$device 正在拨打。声音暂时仍在 $device 上。';
  }

  @override
  String get dialSection => '新通话';

  @override
  String get recentCalls => '最近通话';

  @override
  String get recentEmpty => '没有最近通话。';

  @override
  String get recentLoading => '正在加载最近通话…';

  @override
  String logUnreachable(String device) {
    return '$device 没有回应。请检查它是否已连接。';
  }

  @override
  String logPermission(String device) {
    return '$device 不允许 Ferret 读取它的最近通话。请在 $device 上打开：Ferret → 设置 → 发送到电脑，然后在“通话”下允许“通话记录”。';
  }

  @override
  String logDisabled(String device) {
    return '$device 上的通话已关闭。请在 $device 上打开：Ferret → 更多功能 → 通话。';
  }

  @override
  String get retry => '重试';

  @override
  String get typeIncoming => '来电';

  @override
  String get typeOutgoing => '拨出';

  @override
  String get typeMissed => '未接';

  @override
  String get typeRejected => '已拒接';

  @override
  String get privateNumber => '隐藏号码';

  @override
  String get explainer => '在电脑上查看谁来电，并直接接听。';

  @override
  String get explainerDetail =>
      'Android 会请求“电话”、“通话记录”和“联系人”权限。通话信息只会发给你自己已配对的设备。声音暂时仍在这部手机上。';

  @override
  String get turnOn => '打开';

  @override
  String get turnOff => '关闭';

  @override
  String get setUp => '设置';

  @override
  String get fix => '修复';

  @override
  String get phoneHomePaused => '通话已打开，但 Ferret 还看不到这部手机的通话。';

  @override
  String get permissionOff => 'Ferret 还看不到通话';

  @override
  String get permissionStillOff => '仍未打开。Android 不会再次询问，请到应用设置里允许。';

  @override
  String get permissionHowTo => '允许“电话”权限，来电时 Ferret 才能通知你的电脑。';

  @override
  String get permissionHowToSettings =>
      '在应用设置里打开“权限”，再点按“电话”，然后选择“允许”。“通话记录”和“联系人”也这样做。';

  @override
  String get allow => '允许访问';

  @override
  String get allowRest => '允许其余权限';

  @override
  String get openSettings => '打开应用设置';

  @override
  String get openSettingsFailed =>
      '无法打开设置。请打开 Android 设置，再依次点按“应用”、Ferret、“权限”。';

  @override
  String get ready => '你的电脑能看到这部手机的通话';

  @override
  String get capNumbers => '来电者和最近通话';

  @override
  String get capContacts => '姓名和照片';

  @override
  String get capAnswer => '接听、拒接和挂断';

  @override
  String get capDial => '从电脑上发起通话';

  @override
  String get audioOnPhone => '通话声音暂时仍在这部手机上。';

  @override
  String get showIncoming => '显示来电';

  @override
  String get showIncomingDetail => '手机响铃时，显示带有“接听”和“拒接”的通知。';

  @override
  String get settingsAudio => '通话声音暂时仍在手机上。Ferret 负责接听，你在手机或它的耳机上通话。';

  @override
  String healthNoAnswer(String device) {
    return '$device 没有回应';
  }

  @override
  String healthOff(String device) {
    return '$device 上已关闭';
  }

  @override
  String get healthNeedsPermission => 'Android 关闭了 Ferret 的访问权限';

  @override
  String healthLimited(String device) {
    return '可查看通话。请在 $device 上接听';
  }

  @override
  String get healthOk => '可接听和拒接';

  @override
  String get healthChecking => '正在检查…';

  @override
  String healthOffHelp(String device) {
    return '请在 $device 上打开：Ferret → 更多功能 → 通话。';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '请在 $device 上打开 Ferret，然后点按“修复”。';
  }

  @override
  String get healthLocalOffHelp => '请在这部手机上打开：设置 → 发送到电脑 → 通话。';

  @override
  String healthLocalPushFailedHelp(String device) {
    return '请在 $device 上打开 Ferret。下一通电话会显示在那里。';
  }

  @override
  String get settingsNeedsAccess => '需要权限';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$device 需要权限';
  }

  @override
  String get healthLocalOff => '这部手机上已关闭';

  @override
  String get healthLocalNeedsPermission => 'Android 关闭了 Ferret 的访问权限';

  @override
  String healthLocalPushFailed(String device) {
    return '上一通电话没有送达 $device';
  }

  @override
  String healthLocalOk(String device) {
    return '$device 能看到这部手机的通话';
  }

  @override
  String get callBack => '回拨';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class CallsLocalizationsZhHant extends CallsLocalizationsZh {
  CallsLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '通話';

  @override
  String get back => '返回';

  @override
  String get unknownCaller => '未知來電';

  @override
  String incomingOn(String device) {
    return '「$device」有來電';
  }

  @override
  String callingOn(String device) {
    return '正在從「$device」撥出';
  }

  @override
  String onCallOn(String device) {
    return '「$device」通話中';
  }

  @override
  String onHoldOn(String device) {
    return '「$device」通話保留中';
  }

  @override
  String get answer => '接聽';

  @override
  String get decline => '拒接';

  @override
  String get hangUp => '掛斷';

  @override
  String activityRinging(String caller, String device) {
    return '$caller 正在打給「$device」';
  }

  @override
  String activityOnCall(String caller) {
    return '與 $caller 通話中';
  }

  @override
  String activityDialing(String caller) {
    return '正在撥給 $caller';
  }

  @override
  String activityOnHold(String caller) {
    return '與 $caller 保留中';
  }

  @override
  String get silence => '靜音';

  @override
  String get silenced => '已將鈴聲靜音';

  @override
  String audioStays(String device) {
    return '目前聲音仍會留在「$device」。請在「$device」或它的耳機上通話。';
  }

  @override
  String get outcomeNoCall => '這通電話已經結束了。';

  @override
  String outcomeDisabled(String device) {
    return '「$device」已關閉通話功能。請在「$device」開啟：Ferret →「更多功能」→「通話」。';
  }

  @override
  String outcomePermission(String device) {
    return '「$device」還沒有允許這項操作。請在「$device」開啟：Ferret →「設定」→「傳到電腦」，再到「通話」下允許。';
  }

  @override
  String outcomeUnsupported(String device) {
    return '「$device」的 Android 版本無法執行這項操作。';
  }

  @override
  String get outcomeInvalidNumber => '這看起來不像電話號碼。';

  @override
  String outcomeFailed(String device) {
    return '「$device」無法執行。請直接在「$device」上操作。';
  }

  @override
  String outcomeUnreachable(String device) {
    return '「$device」沒有回應。請確認它已連線。';
  }

  @override
  String noticeIncomingBody(String device) {
    return '來電 · $device';
  }

  @override
  String privateCallCover(String device) {
    return '「$device」上的通話';
  }

  @override
  String get noticeMissedTitle => '未接來電';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => '撥打…';

  @override
  String dialerTitle(String device) {
    return '從「$device」撥打';
  }

  @override
  String get numberLabel => '電話號碼';

  @override
  String get numberHint => '輸入要撥打的號碼';

  @override
  String get call => '撥打';

  @override
  String callStarted(String device) {
    return '「$device」正在撥打。目前聲音仍會留在「$device」。';
  }

  @override
  String get dialSection => '新通話';

  @override
  String get recentCalls => '最近通話';

  @override
  String get recentEmpty => '沒有最近通話。';

  @override
  String get recentLoading => '正在載入最近通話…';

  @override
  String logUnreachable(String device) {
    return '「$device」沒有回應。請確認它已連線。';
  }

  @override
  String logPermission(String device) {
    return '「$device」不允許 Ferret 讀取最近通話。請在「$device」開啟：Ferret →「設定」→「傳到電腦」，再到「通話」下允許「通話紀錄」。';
  }

  @override
  String logDisabled(String device) {
    return '「$device」已關閉通話功能。請在「$device」開啟：Ferret →「更多功能」→「通話」。';
  }

  @override
  String get retry => '再試一次';

  @override
  String get typeIncoming => '已接來電';

  @override
  String get typeOutgoing => '撥出';

  @override
  String get typeMissed => '未接來電';

  @override
  String get typeRejected => '已拒接';

  @override
  String get privateNumber => '私人號碼';

  @override
  String get explainer => '看看是誰來電，並直接在電腦上接聽。';

  @override
  String get explainerDetail =>
      'Android 會要求「電話」、「通話紀錄」和「聯絡人」權限。通話資訊只會傳給你自己已配對的裝置。目前聲音仍會留在這支手機。';

  @override
  String get turnOn => '開啟';

  @override
  String get turnOff => '關閉';

  @override
  String get setUp => '設定';

  @override
  String get fix => '修復';

  @override
  String get phoneHomePaused => '通話功能已開啟，但 Ferret 還看不到這支手機的通話。';

  @override
  String get permissionOff => 'Ferret 還看不到通話';

  @override
  String get permissionStillOff => '仍未開啟。Android 不會再詢問，請到 App 的設定中允許。';

  @override
  String get permissionHowTo => '請允許「電話」，Ferret 才能在來電時通知你的電腦。';

  @override
  String get permissionHowToSettings =>
      '在 App 的設定中開啟「權限」，選擇「電話」，再選擇「允許」。「通話紀錄」和「聯絡人」也請這樣做。';

  @override
  String get allow => '允許存取';

  @override
  String get allowRest => '允許其餘權限';

  @override
  String get openSettings => '開啟 App 設定';

  @override
  String get openSettingsFailed =>
      '無法開啟設定。請開啟 Android「設定」，再依序選擇「應用程式」、Ferret、「權限」。';

  @override
  String get ready => '你的電腦可以看到這支手機的通話';

  @override
  String get capNumbers => '來電者和最近通話';

  @override
  String get capContacts => '姓名和照片';

  @override
  String get capAnswer => '接聽、拒接和掛斷';

  @override
  String get capDial => '從電腦撥打電話';

  @override
  String get audioOnPhone => '目前通話聲音仍會留在這支手機。';

  @override
  String get showIncoming => '顯示來電';

  @override
  String get showIncomingDetail => '手機響鈴時，會顯示有「接聽」和「拒接」的通知。';

  @override
  String get settingsAudio => '目前通話聲音仍會留在手機上。Ferret 負責接聽，你要在手機或它的耳機上通話。';

  @override
  String healthNoAnswer(String device) {
    return '「$device」沒有回應';
  }

  @override
  String healthOff(String device) {
    return '「$device」上已關閉';
  }

  @override
  String get healthNeedsPermission => 'Android 已關閉 Ferret 的存取權';

  @override
  String healthLimited(String device) {
    return '可顯示通話。請在「$device」接聽';
  }

  @override
  String get healthOk => '可接聽和拒接';

  @override
  String get healthChecking => '正在檢查…';

  @override
  String healthOffHelp(String device) {
    return '在「$device」上：Ferret →「更多功能」→「通話」。';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '在「$device」上：開啟 Ferret，再輕觸「修復」。';
  }

  @override
  String get healthLocalOffHelp => '在這支手機上：「設定」→「傳到電腦」→「通話」。';

  @override
  String healthLocalPushFailedHelp(String device) {
    return '在「$device」上：開啟 Ferret。下一通來電會顯示在那裡。';
  }

  @override
  String get settingsNeedsAccess => '需要存取權';

  @override
  String settingsNeedsAccessOn(String device) {
    return '「$device」需要存取權';
  }

  @override
  String get healthLocalOff => '這支手機上已關閉';

  @override
  String get healthLocalNeedsPermission => 'Android 已關閉 Ferret 的存取權';

  @override
  String healthLocalPushFailed(String device) {
    return '最後一通來電沒有傳到「$device」';
  }

  @override
  String healthLocalOk(String device) {
    return '「$device」可以看到這支手機的通話';
  }

  @override
  String get callBack => '回撥';
}
