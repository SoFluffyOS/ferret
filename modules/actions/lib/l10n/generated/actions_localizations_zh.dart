// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class ActionsLocalizationsZh extends ActionsLocalizations {
  ActionsLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '电脑操作';

  @override
  String get dismiss => '关闭';

  @override
  String get cancel => '取消';

  @override
  String get allowOnce => '允许一次';

  @override
  String get allowAlways => '始终允许';

  @override
  String get dontAllow => '不允许';

  @override
  String get actionLock => '锁屏';

  @override
  String get actionSleep => '睡眠';

  @override
  String get actionRestart => '重新启动';

  @override
  String get actionShutDown => '关机';

  @override
  String get actionMute => '静音或取消静音';

  @override
  String get actionVolumeUp => '调高音量';

  @override
  String get actionVolumeDown => '调低音量';

  @override
  String get actionVolume => '音量';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 让$_temp0进入睡眠吗？';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 重新启动$_temp0吗？';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 关闭$_temp0吗？';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 调节$_temp0的音量吗？';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 在$_temp0上运行“$name”吗？';
  }

  @override
  String consentBody(String device) {
    return '选择“始终允许”后，下次 $device 不会再询问，直接执行。你可以在它的页面里撤销。';
  }

  @override
  String get consentCountsDown => '执行前有 10 秒时间可以取消。';

  @override
  String get consentCommandLabel => '它会原样运行：';

  @override
  String consentCommandNotice(String command) {
    return '运行：$command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    String _temp1 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0后重新启动$_temp1';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    String _temp1 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0后关闭$_temp1';
  }

  @override
  String countdownBody(String device) {
    return '这是 $device 的请求。请保存好你的工作，或者取消。';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 正在重新启动$_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 正在关闭$_temp0';
  }

  @override
  String get countdownNoticeBody => '10 秒后执行。取消即可阻止。';

  @override
  String recordTitle(String action, String device) {
    return '$action，来自 $device';
  }

  @override
  String get recordDone => '已完成';

  @override
  String get recordDenied => '你拒绝了。';

  @override
  String get recordNotAnswered => '这里没有人回应。';

  @override
  String get recordCancelled => '已在这里取消。';

  @override
  String get recordFailed => '没有成功。';

  @override
  String recordExitCode(int code) {
    return '已结束，返回代码 $code。';
  }

  @override
  String recordTimedOut(int seconds) {
    return '已停止：运行超过了 $seconds 秒。';
  }

  @override
  String get recordNotStarted => '无法启动。请在设置中检查命令。';

  @override
  String get groupTitle => '电源和声音';

  @override
  String groupHint(String device) {
    return '第一次时，$device 会在它自己的屏幕上询问。';
  }

  @override
  String get groupYourActions => '你的操作';

  @override
  String get restartEllipsis => '重新启动…';

  @override
  String get shutDownEllipsis => '关机…';

  @override
  String confirmRestartTitle(String device) {
    return '重新启动 $device？';
  }

  @override
  String confirmRestartBody(String device) {
    return '会先倒数 10 秒，$device 前的任何人都可以取消。重新开机后，Ferret 会自动重新连接。';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '关闭 $device？';
  }

  @override
  String confirmShutDownBody(String device) {
    return '会先倒数 10 秒，$device 前的任何人都可以取消。关机后，要有人把它打开，Ferret 才能再连上。';
  }

  @override
  String outAsking(String device, String action) {
    return '正在询问 $device：$action…';
  }

  @override
  String outAskingDetail(String device) {
    return '如果它询问，请在 $device 上回答。';
  }

  @override
  String outCountingDown(String device) {
    return '$device 会先倒数 10 秒。';
  }

  @override
  String outSleep(String device) {
    return '$device 即将睡眠';
  }

  @override
  String outRestart(String device) {
    return '$device 正在重新启动';
  }

  @override
  String outShutDown(String device) {
    return '$device 正在关机';
  }

  @override
  String outCustom(String device, String name) {
    return '$device 已运行“$name”';
  }

  @override
  String outDenied(String device) {
    return '$device 拒绝了';
  }

  @override
  String outNotAnswered(String device) {
    return '$device 上没有人回应';
  }

  @override
  String get outNotAnsweredDetail => '这个问题会在它的屏幕上保留一分钟。等有人在时再试一次。';

  @override
  String outBusy(String device) {
    return '$device 正忙于处理另一个请求';
  }

  @override
  String outTurnedOff(String device) {
    return '$device 上的操作已关闭';
  }

  @override
  String get outTurnedOffDetail => '请在那台设备上打开：设置 → 控制。';

  @override
  String outUnknown(String device) {
    return '$device 已没有这个操作';
  }

  @override
  String outFailed(String device) {
    return '在 $device 上没有成功';
  }

  @override
  String outFailedCode(String name, int code) {
    return '“$name”在那里结束，返回代码 $code。';
  }

  @override
  String outCancelled(String device) {
    return '已在 $device 上取消';
  }

  @override
  String outTimedOut(String name, String device) {
    return '“$name”在 $device 上运行太久';
  }

  @override
  String get outTimedOutDetail => '已在那里停止。';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许你的设备在$_temp0上运行操作';
  }

  @override
  String get settingsEnabledBody => '睡眠、重新启动、关机、音量，以及你自己的操作。每台设备第一次会在这里询问。';

  @override
  String get settingsPerDevice => '设备无需询问就能做什么，可在它的页面里设置。';

  @override
  String get yourActionsTitle => '你的操作';

  @override
  String get yourActionsEmpty => '把你自己的命令、脚本或快捷指令起个名字放在这里。你的设备只会看到名字。';

  @override
  String get addAction => '添加操作';

  @override
  String get editAction => '编辑';

  @override
  String get editNewTitle => '新操作';

  @override
  String get editTitle => '编辑操作';

  @override
  String get editName => '名称';

  @override
  String get editNameHint => '晚安';

  @override
  String get editCommand => '命令、脚本或快捷指令';

  @override
  String editCommandHelp(int seconds) {
    return '它以你的身份运行，不经过 shell：不能用管道，也不能用 &&。请把这些写进脚本，再填脚本的路径。运行 $seconds 秒后会被停止。';
  }

  @override
  String get editCommandChanged => '命令更改后，每台设备都会重新询问。';

  @override
  String get save => '保存';

  @override
  String get remove => '移除';

  @override
  String get historyTitle => '在这里运行的操作';

  @override
  String get historyEmpty => '还没有运行过任何操作。';

  @override
  String get clearHistory => '清除记录';

  @override
  String get summaryOff => '关闭';

  @override
  String get summaryOn => '先询问';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你自己的 $count 个',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '一键锁定$_temp0';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '无需询问就让$_temp0进入睡眠';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '无需询问就重新启动$_temp0';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '无需询问就关闭$_temp0';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '无需询问就调节$_temp0的音量';
  }

  @override
  String permissionCustom(String name) {
    return '无需询问就运行“$name”';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个操作',
    );
    return '$_temp0。$device 第一次会询问。';
  }

  @override
  String healthRemoteOff(String device) {
    return '$device 上的操作已关闭';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return '请在 $device 上打开设置 → 控制，然后打开“电脑操作”。';
  }

  @override
  String get healthHostAsks => '第一次会在这里询问你';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0上的操作已关闭';
  }

  @override
  String get healthHostOffHelp => '请在设置 → 控制中打开“电脑操作”。';

  @override
  String get leaveTitle => '手机离开时锁屏';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 离开时锁定$_temp0';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: ' $minutes 分钟',
    );
    return '当 $device 断开 Wi-Fi，并且持续$_temp0没有回来时。';
  }

  @override
  String get leaveAfter => '离开多久后锁屏';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      '它会等到键盘和鼠标有一分钟没人动过，再给你 10 秒钟取消。它绝不会解锁。在手机上暂停 Ferret 不算离开。';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '配对一部 Android 手机，它离开时就能锁定$_temp0。iPhone 做不到：iOS 会在后台停掉 Ferret，看起来就像一直不在。';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    String _temp1 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0后锁定$_temp1';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device 离开了。如果你还在，请取消。';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '正在锁定$_temp0：$device 离开了';
  }

  @override
  String get leaveNoticeBody => '取消即可保持不锁定。';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '已锁定$_temp0：$device 离开了';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: ' $minutes 分钟',
    );
    return '已离开$_temp0，键盘前没有人';
  }

  @override
  String leaveCancelled(String device) {
    return '$device 离开后没有锁屏';
  }

  @override
  String get leaveCancelledDetail => '你取消了锁屏';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 离开后，无法锁定$_temp0';
  }

  @override
  String get leaveFailedDetail => '系统拒绝了请求。请手动锁屏。';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: ' $minutes 分钟',
    );
    return '离开$_temp0后，且键盘前没有人时';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class ActionsLocalizationsZhHant extends ActionsLocalizationsZh {
  ActionsLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '電腦動作';

  @override
  String get dismiss => '關閉';

  @override
  String get cancel => '取消';

  @override
  String get allowOnce => '允許一次';

  @override
  String get allowAlways => '一律允許';

  @override
  String get dontAllow => '不允許';

  @override
  String get actionLock => '鎖定';

  @override
  String get actionSleep => '睡眠';

  @override
  String get actionRestart => '重新啟動';

  @override
  String get actionShutDown => '關機';

  @override
  String get actionMute => '靜音或取消靜音';

  @override
  String get actionVolumeUp => '調高音量';

  @override
  String get actionVolumeDown => '調低音量';

  @override
  String get actionVolume => '音量';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」讓$_temp0進入睡眠嗎？';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」重新啟動$_temp0嗎？';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」關閉$_temp0嗎？';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」調整$_temp0的音量嗎？';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」在$_temp0上執行「$name」嗎？';
  }

  @override
  String consentBody(String device) {
    return '選擇「一律允許」後，下次「$device」不會再詢問就直接執行。你隨時可以在它的頁面收回。';
  }

  @override
  String get consentCountsDown => '執行前有 10 秒可以取消。';

  @override
  String get consentCommandLabel => '實際執行的內容：';

  @override
  String consentCommandNotice(String command) {
    return '執行：$command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$seconds 秒後重新啟動$_temp0';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$seconds 秒後關閉$_temp0';
  }

  @override
  String countdownBody(String device) {
    return '這是「$device」的要求。請先儲存你的工作，或取消。';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」正在重新啟動$_temp0';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」正在關閉$_temp0';
  }

  @override
  String get countdownNoticeBody => '10 秒後執行。取消即可停止。';

  @override
  String recordTitle(String action, String device) {
    return '$action，由「$device」要求';
  }

  @override
  String get recordDone => '完成';

  @override
  String get recordDenied => '你拒絕了。';

  @override
  String get recordNotAnswered => '這裡沒有人回應。';

  @override
  String get recordCancelled => '已在這裡取消。';

  @override
  String get recordFailed => '沒有成功。';

  @override
  String recordExitCode(int code) {
    return '已結束，代碼 $code。';
  }

  @override
  String recordTimedOut(int seconds) {
    return '已停止：執行超過 $seconds 秒。';
  }

  @override
  String get recordNotStarted => '無法啟動。請到「設定」檢查指令。';

  @override
  String get groupTitle => '電源與音量';

  @override
  String groupHint(String device) {
    return '第一次使用時，「$device」會在自己的畫面上詢問。';
  }

  @override
  String get groupYourActions => '你的動作';

  @override
  String get restartEllipsis => '重新啟動…';

  @override
  String get shutDownEllipsis => '關機…';

  @override
  String confirmRestartTitle(String device) {
    return '要重新啟動「$device」嗎？';
  }

  @override
  String confirmRestartBody(String device) {
    return '會先倒數 10 秒，「$device」前的人都可以取消。重新開機後，Ferret 會自動重新連線。';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '要關閉「$device」嗎？';
  }

  @override
  String confirmShutDownBody(String device) {
    return '會先倒數 10 秒，「$device」前的人都可以取消。關機後，要有人開機，Ferret 才能再連到它。';
  }

  @override
  String outAsking(String device, String action) {
    return '正在詢問「$device」：$action…';
  }

  @override
  String outAskingDetail(String device) {
    return '如果它詢問，請在「$device」上回答。';
  }

  @override
  String outCountingDown(String device) {
    return '「$device」會先倒數 10 秒。';
  }

  @override
  String outSleep(String device) {
    return '「$device」正在進入睡眠';
  }

  @override
  String outRestart(String device) {
    return '「$device」正在重新啟動';
  }

  @override
  String outShutDown(String device) {
    return '「$device」正在關機';
  }

  @override
  String outCustom(String device, String name) {
    return '「$device」已執行「$name」';
  }

  @override
  String outDenied(String device) {
    return '「$device」拒絕了';
  }

  @override
  String outNotAnswered(String device) {
    return '「$device」上沒有人回應';
  }

  @override
  String get outNotAnsweredDetail => '詢問會在它的畫面上停留一分鐘。等有人在時再試一次。';

  @override
  String outBusy(String device) {
    return '「$device」正在處理另一個要求';
  }

  @override
  String outTurnedOff(String device) {
    return '「$device」已關閉動作功能';
  }

  @override
  String get outTurnedOffDetail => '請在那台裝置開啟：設定 → 控制。';

  @override
  String outUnknown(String device) {
    return '「$device」已沒有這個動作';
  }

  @override
  String outFailed(String device) {
    return '在「$device」上沒有成功';
  }

  @override
  String outFailedCode(String name, int code) {
    return '「$name」在那裡已結束，代碼 $code。';
  }

  @override
  String outCancelled(String device) {
    return '已在「$device」上取消';
  }

  @override
  String outTimedOut(String name, String device) {
    return '「$name」在「$device」上執行太久';
  }

  @override
  String get outTimedOutDetail => '已在那裡停止。';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '讓你的裝置在$_temp0上執行動作';
  }

  @override
  String get settingsEnabledBody => '睡眠、重新啟動、關機、音量，以及你自己的動作。每台裝置第一次會在這裡詢問。';

  @override
  String get settingsPerDevice => '裝置不必詢問就能做的事，在它自己的頁面設定。';

  @override
  String get yourActionsTitle => '你的動作';

  @override
  String get yourActionsEmpty => '你自己的指令、腳本或捷徑，取個名字就行。你的裝置只會看到名字。';

  @override
  String get addAction => '新增動作';

  @override
  String get editAction => '編輯';

  @override
  String get editNewTitle => '新動作';

  @override
  String get editTitle => '編輯動作';

  @override
  String get editName => '名稱';

  @override
  String get editNameHint => '晚安';

  @override
  String get editCommand => '指令、腳本或捷徑';

  @override
  String editCommandHelp(int seconds) {
    return '以你的身分執行，不經過 shell：不能用管線或 &&。這些請放進腳本，再填腳本的路徑。執行 $seconds 秒後會停止。';
  }

  @override
  String get editCommandChanged => '指令變更後，每台裝置都會重新詢問。';

  @override
  String get save => '儲存';

  @override
  String get remove => '移除';

  @override
  String get historyTitle => '在這裡執行過的動作';

  @override
  String get historyEmpty => '還沒有執行過任何動作。';

  @override
  String get clearHistory => '清除紀錄';

  @override
  String get summaryOff => '關閉';

  @override
  String get summaryOn => '先詢問';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個自訂動作',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '一鍵鎖定$_temp0';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '不必詢問就讓$_temp0進入睡眠';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '不必詢問就重新啟動$_temp0';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '不必詢問就關閉$_temp0';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '不必詢問就調整$_temp0的音量';
  }

  @override
  String permissionCustom(String name) {
    return '不必詢問就執行「$name」';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個動作',
    );
    return '$_temp0。第一次會由「$device」詢問。';
  }

  @override
  String healthRemoteOff(String device) {
    return '「$device」已關閉動作功能';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return '請在「$device」開啟「設定」→「控制」，再開啟「電腦動作」。';
  }

  @override
  String get healthHostAsks => '第一次會在這裡詢問你';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$_temp0已關閉動作功能';
  }

  @override
  String get healthHostOffHelp => '請在「設定」→「控制」開啟「電腦動作」。';

  @override
  String get leaveTitle => '手機離開時鎖定';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」離開時鎖定$_temp0';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '當「$device」離開 Wi-Fi，並且 $_temp0都沒回來。';
  }

  @override
  String get leaveAfter => '多久後鎖定';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      '會等到一分鐘內沒有人碰鍵盤或滑鼠，再給你 10 秒可以取消。它絕不會解鎖。在手機上暫停 Ferret 不算離開。';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '配對 Android 手機後，手機離開時就能鎖定$_temp0。iPhone 做不到：iOS 會讓 Ferret 在背景停止運作，看起來會一直不在。';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$seconds 秒後鎖定$_temp0';
  }

  @override
  String leaveCountdownBody(String device) {
    return '「$device」離開了。如果你還在，請取消。';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '即將鎖定$_temp0：「$device」離開了';
  }

  @override
  String get leaveNoticeBody => '取消即可保持解鎖。';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '已鎖定$_temp0：「$device」離開了';
  }

  @override
  String leaveLockedDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '已離開 $_temp0，鍵盤前也沒有人';
  }

  @override
  String leaveCancelled(String device) {
    return '「$device」離開後，沒有鎖定';
  }

  @override
  String get leaveCancelledDetail => '你取消了鎖定';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」離開後，無法鎖定$_temp0';
  }

  @override
  String get leaveFailedDetail => '系統拒絕了。請手動鎖定。';

  @override
  String leavePermissionDetail(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '離開 $_temp0後，鍵盤前也沒有人時';
  }
}
