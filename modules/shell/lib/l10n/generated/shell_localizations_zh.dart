// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class ShellLocalizationsZh extends ShellLocalizations {
  ShellLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => '你的设备';

  @override
  String get homeNearby => '附近';

  @override
  String get homePairDevice => '添加设备';

  @override
  String get deviceConnected => '已连接';

  @override
  String get deviceOffline => '未连接';

  @override
  String get deviceReconnecting => '正在重新连接…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device：$status';
  }

  @override
  String get deviceWeak => '已连接 · 连接较弱';

  @override
  String get deviceNeedsAttention => '已连接，需要处理';

  @override
  String get spokenOk => '正常';

  @override
  String get spokenOff => '已关闭';

  @override
  String get spokenWarning => '需要处理';

  @override
  String get spokenProblem => '有问题';

  @override
  String get spokenChecking => '正在检查';

  @override
  String get deviceConnectsWhenOpen => '在它上面打开 Ferret 后会连接';

  @override
  String get pairTitle => '添加设备';

  @override
  String get pairShowCode => '用二维码配对';

  @override
  String get pairShowCodeShort => '用二维码';

  @override
  String get pairEnterCode => '其他方式';

  @override
  String get pairIphoneBody =>
      '两台设备都打开 Ferret 后，你的电脑会出现在“附近”中。没看到？请在电脑上打开 Ferret，点击 +，然后选择“用二维码配对”。在这里扫描，或者用“相机”扫描。';

  @override
  String get pairShowCodeBody => '请在手机上打开 Ferret，点按 +，然后选择“用二维码配对”。';

  @override
  String get pairCopyLink => '复制链接';

  @override
  String get pairLinkCopied => '已复制';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$_temp0后失效';
  }

  @override
  String get pairNewCode => '新二维码';

  @override
  String get pairLinkLabel => '粘贴链接';

  @override
  String get pairLinkHint => '粘贴 ferret://pair 链接';

  @override
  String get pairLinkInvalid => '这不是 Ferret 配对链接。';

  @override
  String get pairAddressLabel => '另一台设备的地址';

  @override
  String get pairAddressHint => '例如 192.168.1.20:47640';

  @override
  String get pairCompareTitle => '请确认另一台设备上显示的是这个验证码，然后在那里点按“配对”。';

  @override
  String get pairWaiting => '正在等待另一台设备…';

  @override
  String pairSuccess(String device) {
    return '已与 $device 配对';
  }

  @override
  String get pairFailedUnreachable => '无法连到那台设备。请让两台设备连上同一个 Wi-Fi，然后重试。';

  @override
  String get pairFailedUnreachableIphone =>
      '无法连到那台电脑。请确认两台设备在同一个 Wi-Fi 下，并且已在“设置”中允许 Ferret 使用本地网络。';

  @override
  String get pairFailedRejected => '另一台设备选择了“以后再说”。';

  @override
  String get pairFailedExpired => '二维码已失效。请在电脑上点击“新二维码”，然后再扫描一次。';

  @override
  String get pairFailedBadProof => '验证码不一致，所以没有配对。请靠近另一台设备，再试一次。';

  @override
  String get pairFailedWrongDevice => '回应的是另一台设备。为了保护你的安全，配对已停止。';

  @override
  String get pairFailedTimedOut => '另一台设备没有回应。';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name 上的 Ferret 版本更新。请先更新这里的 Ferret，然后再扫描。';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name 需要更新 Ferret。请先在那里更新，然后重新显示二维码。';
  }

  @override
  String get pairFailedProtocol => '配对没有完成就停止了。请重试。';

  @override
  String pairCodeSpoken(String digits) {
    return '验证码：$digits';
  }

  @override
  String promptTitle(String device) {
    return '与 $device 配对？';
  }

  @override
  String promptBody(String device) {
    return '只有 $device 显示的验证码相同时才配对。';
  }

  @override
  String get promptAccept => '配对';

  @override
  String get promptReject => '以后再说';

  @override
  String deviceIdLine(String id) {
    return '设备 ID $id';
  }

  @override
  String get deviceActions => '操作';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsThisDevice => '这台设备';

  @override
  String get settingsPrivacy => '隐私';

  @override
  String get settingsPrivacyBody =>
      '你分享的内容只会直接通过你的网络发送给已配对的设备，并且经过端到端加密。没有账号，没有云端，没有遥测。';

  @override
  String get settingsQuit => '退出 Ferret';

  @override
  String get settingsClose => '关闭 Ferret';

  @override
  String get settingsCloseTip => '只会关闭这个界面。Ferret 会继续在后台运行，所以你的设备保持连接。';

  @override
  String get back => '返回';

  @override
  String get cancel => '取消';

  @override
  String get menuOpen => '打开 Ferret';

  @override
  String get menuOpenWindow => '打开 Ferret 窗口';

  @override
  String get homeOpenWindow => '打开 Ferret 窗口';

  @override
  String get settingsDock => '程序坞';

  @override
  String get settingsAlwaysInDock => '始终在程序坞中显示';

  @override
  String get settingsAlwaysInDockBody => '关闭后，只有 Ferret 的窗口打开时，它才会出现在程序坞中。';

  @override
  String get menuPair => '添加设备…';

  @override
  String get menuSettings => '设置…';

  @override
  String get menuQuit => '退出 Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · 已连接到 $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已连接 $count 台设备',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · 没有已连接的设备';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · 正在发送到 $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · 正在接收来自 $device 的内容';
  }

  @override
  String get menubarTipSending => 'Ferret · 正在发送';

  @override
  String get menubarTipReceiving => 'Ferret · 正在接收';

  @override
  String get menubarTipDone => 'Ferret · 完成';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device 想配对';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device 想发送内容给你';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个请求在等你处理',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · 已暂停';

  @override
  String get welcomeTitle => '你的设备，协同工作';

  @override
  String get welcomePrivacy => '没有账号。没有云端。数据只在你的网络里。';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => '刚刚在线';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '上次在线：$_temp0前';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小时',
    );
    return '上次在线：$_temp0前';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天',
    );
    return '上次在线：$_temp0前';
  }

  @override
  String get resume => '继续';

  @override
  String get pause => '暂停';

  @override
  String get pauseOneHour => '暂停同步 1 小时';

  @override
  String get pauseUntilTomorrow => '暂停同步到明天';

  @override
  String get pauseUntilResume => '暂停同步，直到我继续';

  @override
  String get doctorTitle => '修复连接';

  @override
  String doctorIntro(String device) {
    return '正在检查 $device 为什么没有连接。';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac 已连上 Wi-Fi 或网线',
        'windows': '这台电脑已连上 Wi-Fi 或网线',
        'phone': '这部手机已连上 Wi-Fi',
        'tablet': '这台平板已连上 Wi-Fi',
        'other': '这台电脑已连上 Wi-Fi 或网线',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0没有连上网络。请连接 Wi-Fi 或以太网。';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0正在使用蜂窝数据，而 Ferret 需要 Wi-Fi 才能找到你的设备。请连上和它们相同的 Wi-Fi。';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0正在使用蜂窝数据，而 Ferret 需要 Wi-Fi 才能找到 $device。请连上相同的 Wi-Fi，或者通过你自己的 VPN 连接 $device。';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0正在使用蜂窝数据。Ferret 会尝试通过你的 VPN 连接 $device。';
  }

  @override
  String doctorVpn(String name) {
    return 'VPN 已打开（$name）。它可能会让你 Wi-Fi 中的设备看不到彼此。请在 VPN 应用中允许访问本地网络，或者把它关掉。如果是工作用的电脑，请询问你的 IT 团队。';
  }

  @override
  String doctorPort(String port) {
    return '常用的端口被占用了，所以 Ferret 正在使用端口 $port。这没有问题。';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '上次 $device 和$_temp0在同一个 Wi-Fi 下';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '上次看到 $device 时，它在另一个网络（$address）上。请让 $device 和$_temp0连上同一个 Wi-Fi。';
  }

  @override
  String doctorReachableRunning(String device) {
    return '正在联系 $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device 已回应';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device 没有回应。';
  }

  @override
  String get doctorAcceptedRunning => '正在连接…';

  @override
  String get doctorAcceptedOk => '已连接，一切正常。';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$device 有回应，但已经不认识$_temp0了。它可能被重置或重新安装过。请重新配对。';
  }

  @override
  String get doctorFixTryAgain => '重试';

  @override
  String get doctorFixConnectByAddress => '用地址连接';

  @override
  String get doctorFixPairAgain => '重新配对';

  @override
  String get doctorFixCopy => '复制详情，请人帮忙';

  @override
  String get connectTitle => '用地址连接';

  @override
  String get connectBody => '在另一台设备上，打开 Ferret，然后进入“设置”和“高级”。输入它显示的地址。';

  @override
  String get stayTitle => '保持连接';

  @override
  String get stayBody => '为了省电，Android 会停止后台应用。以下步骤可以让 Ferret 保持连接。它每天大约耗电 1%。';

  @override
  String get stayNotifications => '允许 Ferret 发送通知，这样 Android 才会让它继续运行。';

  @override
  String get stayNotificationsFix => '允许';

  @override
  String get stayBattery => 'Android 可能会在后台停止 Ferret。请让它保持运行。';

  @override
  String get stayBatteryFix => '修复';

  @override
  String get stayRestricted =>
      'Ferret 的电池使用设置为“受限”，所以你每次离开应用，Android 都会停止 Ferret。';

  @override
  String get stayRestrictedSteps => '打开“应用电池用量”，然后选择“不受限制”。';

  @override
  String get stayRestrictedFix => '修复';

  @override
  String get stayStepsXiaomi =>
      '设置 → 应用 → 应用管理 → Ferret：打开“自启动”，并把“省电策略”设为“无限制”。';

  @override
  String get stayStepsSamsung => '设置 → 电池 → 后台使用限制 → 永不休眠的应用：添加 Ferret。';

  @override
  String get stayStepsOneplus =>
      '设置 → 应用 → Ferret → 电池使用情况：打开“允许后台活动”。然后在最近任务中锁定 Ferret。';

  @override
  String get stayStepsHuawei =>
      '设置 → 电池 → 应用启动管理 → Ferret：关闭“自动管理”，并保持三个开关都打开。';

  @override
  String get stayStepsOppo => '设置 → 应用 → Ferret → 电池使用情况：打开“允许后台活动”和“允许自动启动”。';

  @override
  String get stayStepsVivo =>
      '设置 → 电池 → 后台耗电管理 → Ferret：选择允许。同时也为 Ferret 打开“自启动”。';

  @override
  String stayMaker(String maker) {
    return '你的 $maker 手机也有自己的省电功能。请在那里允许 Ferret。';
  }

  @override
  String get stayMakerFix => '打开设置';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '今天 Android 已停止 Ferret $_temp0。';
  }

  @override
  String stayBootAsk(String device) {
    return '$device 重启后要启动 Ferret 吗？否则只有你打开它时才会重新连接。';
  }

  @override
  String get stayBootYes => '是';

  @override
  String get stayBootNotNow => '以后再说';

  @override
  String get settingsBackground => '后台';

  @override
  String get settingsKeepRunning => '在后台保持运行';

  @override
  String get settingsKeepRunningBody => '关闭 Ferret 后仍保持连接。会显示一条不打扰你的通知。';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '平板',
        'other': '手机',
      },
    );
    return '$_temp0开机时自动启动';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '发送 $count 个文件到…',
      zero: '发送文件到…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => '拖到这里发送';

  @override
  String get dropTilePick => '发送到这里';

  @override
  String get dropTileOffline => '离线';

  @override
  String get dropAllDevices => '我的所有设备';

  @override
  String get dropNobody => '没有可发送的设备';

  @override
  String get dropNobodyDetail => '请先在你的另一台设备上打开 Ferret。';

  @override
  String dropSendingTo(String name) {
    return '正在发送到 $name';
  }

  @override
  String dropSentTo(String name) {
    return '已发送到 $name';
  }

  @override
  String dropFailedTo(String name) {
    return '无法发送到 $name';
  }

  @override
  String get dropFailedDetail => '文件没有发出。请稍后重试。';

  @override
  String get dropAllDevicesName => '我的所有设备';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件夹',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files和$folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => '发送文本到…';

  @override
  String get dropTitleLink => '在以下设备上打开链接…';

  @override
  String get dropKindText => '文本，放入它的剪贴板';

  @override
  String get dropKindLink => '链接，在那里打开';

  @override
  String get dropTryAgain => '重试';

  @override
  String get dropResume => '继续';

  @override
  String get dropClose => '关闭';

  @override
  String get dropCancel => '取消';

  @override
  String get dropHide => '隐藏';

  @override
  String dropSendTo(String name) {
    return '发送到 $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台设备',
    );
    return '发送到全部 $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return '拖到这里，发送到 $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name 已离线';
  }

  @override
  String get scanTitle => '扫描二维码';

  @override
  String get scanBody => '请在电脑上打开 Ferret，选择“用二维码配对”。然后用相机对准它。';

  @override
  String get scanButton => '扫描电脑上的二维码';

  @override
  String get scanButtonShort => '扫描二维码';

  @override
  String get scanNotFerret =>
      '这不是 Ferret 的二维码。请在电脑上打开 Ferret，点击 +，然后选择“用二维码配对”。';

  @override
  String get scanCameraOff => 'Ferret 无法使用相机。请在“设置”中允许，然后回到这里。';

  @override
  String get offersTitle => '更多功能';

  @override
  String get offersSubtitle => '可以打开的附加功能。都是可选的。';

  @override
  String get offersNotNow => '以后再说';

  @override
  String get offersNotNowTooltip => '以后再说。“更多功能”会保留在“设置”中。';

  @override
  String get offersAllOn => '这里的功能都已打开。有新功能时会显示在这里。';

  @override
  String get onboardNameLabel => '设备名称';

  @override
  String get settingsRename => '重命名';

  @override
  String get settingsRenameTitle => '给这台设备命名';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0上的其他账户也在使用 Ferret。每个账户都有各自的设备。';
  }

  @override
  String get thisDeviceOnlyMe => '只有我';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '只有我使用$_temp0。除非你为某台设备关闭了预览，否则预览会重新显示，名称也会去掉账户。如果 Ferret 在这里又发现了其他账户，就会再次视为共用。';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return '正在监听端口 $port：另一个账户占用了 $usual。';
  }

  @override
  String get privateCoverBody => '打开 Ferret 查看。';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在$_temp0上已隐藏';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在$_temp0上显示预览';
  }

  @override
  String previewsBody(String device) {
    return '来自 $device 的通知、短信、来电者和复制的文本会显示在这个屏幕上。关闭后，Ferret 只会告诉你有内容到达。屏幕锁定或另一个账户在前台时，始终会隐藏。';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '这里一开始是关闭的，因为$_temp0上的其他账户也在使用 Ferret。';
  }

  @override
  String settingsAddress(String address) {
    return '地址：$address';
  }

  @override
  String get settingsAddressHint =>
      '如果其他设备找不到这台设备：请在那台设备上打开“添加设备”，选择“其他方式”，然后输入这个地址。';

  @override
  String get deviceWhyLong => '为什么连不上？';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': '请打开这部手机的热点，然后在另一台设备上连上它。',
        'other': '试试用手机的热点。',
      },
    );
    return '这个 Wi-Fi 似乎会把设备彼此隔开。$_temp0';
  }

  @override
  String get deviceWhyShort => '修复连接';

  @override
  String deviceWhatWorks(String device) {
    return '$device 可以使用什么';
  }

  @override
  String get deviceDetails => '详情';

  @override
  String deviceForget(String device) {
    return '忘记 $device';
  }

  @override
  String get deviceForgetShort => '忘记';

  @override
  String deviceForgetConfirmTitle(String device) {
    return '忘记 $device？';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$device 和$_temp0会互相忘记。你可以随时重新配对。';
  }

  @override
  String get doctorTryAgainPrimary => '重试';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '请这样试试：\n1. 在 $device 上打开 Ferret。\n2. 让 $device 和$_temp0连上同一个 Wi-Fi。\n3. 访客 Wi-Fi 和办公室 Wi-Fi 常常会把设备隔开。试试家里的 Wi-Fi 或手机热点。';
  }

  @override
  String get nearbyLooking => '正在查找你的另一台设备…';

  @override
  String get nearbyNone => '还没有找到设备。';

  @override
  String get nearbyLookAgain => '重新查找';

  @override
  String get nearbyPair => '配对';

  @override
  String nearbyPairWith(String name) {
    return '与 $name 配对';
  }

  @override
  String nearbyConnecting(String device) {
    return '正在连接 $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return '请确认 $device 上显示的是这个验证码。';
  }

  @override
  String get nearbyTheyMatch => '一致';

  @override
  String nearbyTapThere(String device) {
    return '在 $device 上，点按“配对”。';
  }

  @override
  String nearbyWaiting(String device) {
    return '正在等待 $device…';
  }

  @override
  String get nearbyTryAgain => '重试';

  @override
  String nearbyNoAnswer(String device) {
    return '$device 没有回应。';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device 选择了“以后再说”。';
  }

  @override
  String nearbyUnreachable(String device) {
    return '无法连到 $device。两台设备在同一个 Wi-Fi 下吗？';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret 无法查找你的设备';

  @override
  String get nearbyBlockedBody => '系统需要你同意。请在“隐私和安全”的“本地网络”中允许 Ferret。';

  @override
  String get nearbyOpenSettings => '打开设置';

  @override
  String get pairCantSeeSteps =>
      '1. 在另一台设备上打开 Ferret。\n2. 让两台设备连上同一个 Wi-Fi。\n3. 还是没有？点击“检查我的网络”，它会告诉你原因。';

  @override
  String promptAlsoOne(String first) {
    return '你还会连接到 $first。';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return '你还会连接到 $first 和 $second。';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台',
    );
    return '你还会连接到 $first、$second，以及另外 $_temp0。';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '还剩 $seconds 秒',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device 想配对';
  }

  @override
  String get promptNoticeBody => '打开 Ferret 核对验证码。';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker 想把 $device 添加到你的设备中';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '它将获得 $asker 在这里可以使用的权限。选择“以后再说”，就不会把它添加到$_temp0。';
  }

  @override
  String get groupJoinAdd => '添加';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '把 $device 添加到$_temp0';
  }

  @override
  String get groupJoinNotNow => '以后再说';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '不把 $device 添加到$_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$asker 想把 $device 从$_temp0中移除';
  }

  @override
  String get groupRemoveAskDetail => '它已在那里从你所有的设备中移除。选择“保留”，它在这里仍保持配对。';

  @override
  String get groupRemove => '移除';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '把 $device 从$_temp0中移除';
  }

  @override
  String get groupKeep => '保留';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '让 $device 继续与$_temp0保持配对';
  }

  @override
  String get groupRequestNoticeBody => '打开 Ferret 来回答。';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 项设备变更需要你处理',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return '通过 $device 配对';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device 也连接着你的其他设备。';
  }

  @override
  String get deviceForgetEverywhere => '从我的所有设备中移除';

  @override
  String get deviceForgetEverywhereShort => '全部移除';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '仅在$_temp0上忘记';
  }

  @override
  String get deviceForgetHereShort => '仅在这里忘记';

  @override
  String get settingsSharePairings => '配对一次，所有设备通用';

  @override
  String get settingsSharePairingsBody =>
      '你在这里配对的设备，也会加入你的其他设备。当其中一台添加或移除设备时，这里的 Ferret 会先问你。';

  @override
  String get settingsAlwaysVisible => '始终可见';

  @override
  String get settingsAlwaysVisibleBody =>
      '在每个 Wi-Fi 下都显示这台设备。关闭后，它只会在以前遇到过你的设备的地方，或者你添加设备时才显示。在其他地方它只会监听，你的设备仍然能找到它。';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '这个 Wi-Fi 会把设备彼此隔开，所以$_temp0连不到 $device。咖啡馆、酒店和访客 Wi-Fi 经常这样。请让两台设备连上家里的 Wi-Fi 或手机热点。';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret 没有在这个网络上发现任何其他设备。如果另一台设备也在同一个 Wi-Fi 下，这个网络可能会把设备隔开，咖啡馆、酒店和访客 Wi-Fi 经常这样。请让两台设备连上手机热点或家庭网络。';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0上看起来一切正常。请在 $device 上打开 Ferret。';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '正在检查$_temp0上的网络。';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0上看起来一切正常。请在你的另一台设备上打开 Ferret，并连上同一个 Wi-Fi。';
  }

  @override
  String get connectAction => '试试这个地址';

  @override
  String get settingsGroupClipboard => '剪贴板';

  @override
  String get settingsGroupFiles => '文件';

  @override
  String get settingsGroupContinue => '接续和媒体';

  @override
  String get settingsGroupFromPhone => '来自你的手机';

  @override
  String get settingsGroupToComputer => '发送到电脑';

  @override
  String get settingsGroupControl => '控制';

  @override
  String get settingsGroupOtherApps => '其他应用';

  @override
  String get settingsOn => '已打开';

  @override
  String get settingsOff => '已关闭';

  @override
  String settingsCountOn(int on, int total) {
    return '已打开 $on/$total 项';
  }

  @override
  String settingsNamedOn(String names) {
    return '已打开：$names';
  }

  @override
  String get settingsNeedsAttention => '需要处理';

  @override
  String get settingsAdvanced => '高级';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '与系统相同';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '菜单、菜单栏图标和通知会在下次启动 Ferret 时切换。',
        'other': '菜单、托盘图标和通知会在下次启动 Ferret 时切换。',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => '关于 · 隐私';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense => '自由软件，采用 GPL-3.0 许可。协议也是开放的，采用 MIT 许可。';

  @override
  String get settingsSponsor => '赞助 Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret 是免费的。如果它帮你节省了时间，你可以在 GitHub 上赞助它的开发。';

  @override
  String get settingsDeviceIdLabel => '设备 ID';

  @override
  String get settingsAddressLabel => '地址';

  @override
  String get settingsCheckNetwork => '检查我的网络';

  @override
  String get settingsNothingHere => '这里暂时没有可设置的内容。请先配对一台设备。';

  @override
  String get settingsShortcutTitle => '随时随地打开 Ferret';

  @override
  String get settingsClipsShortcutTitle => '随时查看最近复制的内容';

  @override
  String get settingsClipsShortcutBody => '在任何应用中按下这些键，就能看到你在任意设备上最近复制的内容。';

  @override
  String get settingsShortcutBody => '在任何应用中按下这些键，就能打开或关闭 Ferret 的菜单。';

  @override
  String get settingsShortcutOff => '已关闭';

  @override
  String get settingsShortcutChange => '更改';

  @override
  String get settingsShortcutTurnOff => '关闭';

  @override
  String get settingsShortcutTurnOn => '打开';

  @override
  String get settingsShortcutRecording => '请按下新的按键。按 Esc 取消。';

  @override
  String get settingsShortcutTaken => 'macOS 没有接受这些按键。请换一组试试。';

  @override
  String deviceMay(String device) {
    return '$device 可以';
  }

  @override
  String deviceMayFolded(String device) {
    return '$device 可以做什么';
  }

  @override
  String get deviceMayChange => '更改';

  @override
  String get deviceHow => '怎么做？';

  @override
  String get deviceFix => '修复';

  @override
  String activityActionFor(String action, String subject) {
    return '$action：$subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return '配对于 $date';
  }

  @override
  String deviceNothingWorks(String device) {
    return '暂时没有可显示的内容。请保持 $device 上的 Ferret 打开。';
  }

  @override
  String get addDontSee => '没看到？';

  @override
  String addShowsAs(String name) {
    return '显示为 $name';
  }

  @override
  String get qrScanEnough => '用 Ferret 或手机相机扫描就够了。不需要核对验证码。';

  @override
  String get qrWaiting => '正在等待你的手机…';

  @override
  String get otherShowQr => '显示二维码';

  @override
  String get otherLinkTitle => '用链接';

  @override
  String get otherLinkBody => '复制这台设备的链接并在另一台设备上打开，或者把另一台设备的链接粘贴到这里。';

  @override
  String get otherAddressTitle => '用地址';

  @override
  String get otherAddressBody => '适用于会让设备彼此看不到的网络。地址在另一台设备的 Ferret“设置”中的“高级”里。';

  @override
  String get otherPairLink => '用链接配对';

  @override
  String get otherPairAddress => '用地址配对';

  @override
  String get homeMore => '更多';

  @override
  String get homeStatusPaused => '已暂停';

  @override
  String deviceAttention(String feature) {
    return '已连接 · $feature：需要处理';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台离线',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => '显示';

  @override
  String get devicesPin => '置顶';

  @override
  String get devicesUnpin => '取消置顶';

  @override
  String get devicePinned => '已置顶';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台超过 30 天未出现',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => '移除…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '把 $names 从$_temp0中移除？';
  }

  @override
  String get devicesStaleConfirmBody => '已超过 30 天未出现。你的其他设备仍会保留它们，你也可以随时重新配对。';

  @override
  String get devicesStaleRemove => '移除';

  @override
  String get deviceRename => '重命名…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '在$_temp0上的名称';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '只有$_temp0使用这个名称。$device 仍保留它自己的名称。';
  }

  @override
  String get deviceRenameSave => '保存';

  @override
  String get deviceRenameReset => '使用它自己的名称';

  @override
  String deviceSameName(String name) {
    return '你的另一台设备也叫 $name。请给这台设备起一个你好认的名字。';
  }

  @override
  String deviceOwnName(String name) {
    return '它自称 $name';
  }

  @override
  String get activityFilterAll => '全部';

  @override
  String get sidebarFind => '查找设备';

  @override
  String sidebarNoMatch(String query) {
    return '没有名为“$query”的设备';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台离线',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      '也请在你的另一台设备上安装 Ferret 并打开它。两台设备在同一个 Wi-Fi 下时，它就会显示在这里。';

  @override
  String get emptyBodyIphone =>
      '也请在你的电脑上安装 Ferret 并打开它。两台设备在同一个 Wi-Fi 下时，它就会显示在这里。';

  @override
  String get emptyCantSee => '没看到？';

  @override
  String get emptyGetForComputer => '获取电脑版 Ferret';

  @override
  String get welcomeNearbyBody => '点按另一台设备旁边的“配对”。只需要做一次。';

  @override
  String get nearbyNotTheOne => '不是你要的那台？请在你的另一台设备上打开 Ferret。';

  @override
  String get activityTitle => '活动';

  @override
  String get activitySeeAll => '查看全部';

  @override
  String get activityDismiss => '关闭';

  @override
  String get activityQuickLook => '快速查看';

  @override
  String get needsYouTitle => '待你处理';

  @override
  String get activityEmpty => '还没有内容。复制些东西，或者发送一个文件吧。';

  @override
  String get activityNow => '刚刚';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟前',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小时前',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => '把文件拖到设备上即可发送';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return '请保持 Ferret 打开以同步。否则 $_temp0 会把它暂停。';
  }

  @override
  String get footerNobody => '当前没有连接。请在你的另一台设备上打开 Ferret，并连上同一个 Wi-Fi。';

  @override
  String footerPausedUntil(String time) {
    return '已暂停，直到 $time';
  }

  @override
  String get footerPaused => '已暂停，直到你继续';

  @override
  String tipCopyHere(String device) {
    return '试试看：在这里复制点东西，然后在 $device 上粘贴。';
  }

  @override
  String tipCopyThere(String device) {
    return '试试看：在 $device 上复制点东西，然后在这里粘贴。';
  }

  @override
  String get tipDone => '就是这样。';

  @override
  String get tipDrag => '把文件拖到菜单栏里的 Ferret 图标上即可发送。';

  @override
  String get tipDismiss => '知道了';

  @override
  String get tipPaste => '不想再被问“允许粘贴”？设置 → Ferret → 从其他 App 粘贴 → 允许';

  @override
  String get tipPasteOpen => '打开设置';

  @override
  String get doctorFirewall =>
      'Windows 防火墙可能拦截了 Ferret。\n1. 点击“允许通过防火墙”，Windows 询问时点击“是”。\n2. 重试。\n或者点击“打开 Windows 防火墙”，然后点击“更改设置”，勾选 Ferret。';

  @override
  String get doctorFixOpenFirewall => '打开 Windows 防火墙';

  @override
  String get sidebarHide => '隐藏边栏';

  @override
  String get sidebarShow => '显示边栏';

  @override
  String get activityPaneHide => '隐藏活动';

  @override
  String get activityPaneShow => '显示活动';

  @override
  String get sectionOverview => '概览';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => '文件';

  @override
  String get menuView => '显示';

  @override
  String get menuDevice => '设备';

  @override
  String get menuWindow => '窗口';

  @override
  String get menuSendFiles => '发送文件…';

  @override
  String get menuSendClipboard => '发送剪贴板';

  @override
  String get menuTakePhoto => '拍照';

  @override
  String menuTakePhotoWith(String device) {
    return '用 $device 拍照';
  }

  @override
  String get menuCloseWindow => '关闭窗口';

  @override
  String get menuShowSidebar => '显示边栏';

  @override
  String get menuHideSidebar => '隐藏边栏';

  @override
  String get menuBack => '返回';

  @override
  String get menuNextDevice => '下一台设备';

  @override
  String get menuPreviousDevice => '上一台设备';

  @override
  String get menuFixConnection => '修复连接…';

  @override
  String get activityPaneNow => '现在';

  @override
  String activityPaneRecent(String device) {
    return '最近与 $device 的往来';
  }

  @override
  String activityPaneEmpty(String device) {
    return '你与 $device 收发的内容会显示在这里。';
  }

  @override
  String get menuShowActivityPane => '显示活动栏';

  @override
  String get menuHideActivityPane => '隐藏活动栏';

  @override
  String get menuForgetDevice => '忘记此设备…';

  @override
  String get activityOpen => '打开';

  @override
  String sectionOffline(String device, String time) {
    return '$device 已离线。最后更新于 $time。';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device 已离线。这是上次留在这里的内容。';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall 已开启，在你放行之前，它会拦截 Ferret。\n1. 点击“复制命令”。\n2. 把它粘贴到终端中，并输入你的密码。\n3. 重试。';
  }

  @override
  String get doctorFixCopyFirewallCommand => '复制命令';

  @override
  String get doctorFirewallAllowed =>
      'Windows 防火墙允许 Ferret 在专用网络上通信。仍然看不到？请确认这个网络设置为“专用”：设置 → 网络和 Internet → 你的 Wi-Fi。';

  @override
  String get doctorFixAllowFirewall => '允许通过防火墙';

  @override
  String get traySendClipboard => '把剪贴板发送到我的设备';

  @override
  String get trayStillRunningTitle => 'Ferret 仍在运行';

  @override
  String get trayStillRunningBody => '它在时钟旁边的系统托盘里。请从它的菜单中退出。';

  @override
  String get noticeChannelTransfers => '传输';

  @override
  String get noticeChannelIncoming => '来自你的设备';

  @override
  String get noticeChannelSuggestions => '接续建议';

  @override
  String get noticeChannelFind => '查找';

  @override
  String get noticeChannelProblems => '连接问题';

  @override
  String get settingsStartAtLoginDenied =>
      '你的桌面拒绝了。请在系统设置中允许 Ferret 在后台运行，然后再打开这个选项。';

  @override
  String get settingsStartAtLogin => '登录时启动 Ferret';

  @override
  String get settingsStartAtLoginNoTray =>
      '登录时会打开它的窗口，因为这个桌面没有系统托盘。你的设备会在你需要之前就连接好。';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '它会在菜单栏中启动，所以你的设备会在你需要之前就连接好。',
        'other': '它会在系统托盘中启动，所以你的设备会在你需要之前就连接好。',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => '帮助';

  @override
  String get menuKeyboardShortcuts => '键盘快捷键';

  @override
  String get menuCheckNetwork => '检查我的网络…';

  @override
  String get menuSponsor => '赞助 Ferret…';

  @override
  String get shortcutsTitle => '键盘快捷键';

  @override
  String get shortcutSections => '所选设备的各个部分';

  @override
  String get shortcutSidebar => '显示或隐藏设备列表';

  @override
  String get shortcutActivityPane => '显示或隐藏活动栏';

  @override
  String get shortcutsInWindow => '在窗口中';

  @override
  String get shortcutsAnyApp => '在任何应用中';

  @override
  String get shortcutRecentClips => '最近复制的内容';

  @override
  String accessTitle(String device) {
    return '$device 可以使用什么';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$device 只能通过这里打开的功能，直接通过你的网络访问$_temp0。关闭某一项，它会立刻在两台设备上停止。';
  }

  @override
  String accessOffline(String device) {
    return '$device 已离线。你所做的更改会在它再次使用任何功能之前生效。';
  }

  @override
  String get accessSummaryAll => '全部已打开';

  @override
  String get accessSummaryNone => '全部已关闭';

  @override
  String accessSummarySome(int off, int total) {
    return '已关闭 $off/$total 项';
  }

  @override
  String get accessTurnAllOff => '全部关闭';

  @override
  String get accessTurnAllOn => '全部重新打开';

  @override
  String accessForgetHint(String device) {
    return '全部关闭后，$device 仍保持配对。如果想让它完全无法连接，请在它页面底部选择“忘记”。';
  }

  @override
  String get accessClipboard => '你复制的内容，双向';

  @override
  String get accessDrop => '你发送的文件和链接，双向';

  @override
  String get accessNotifications => '手机的通知，以及你发回的回复和操作';

  @override
  String get accessMessages => '手机的短信和联系人姓名，以及你从电脑发出的短信';

  @override
  String get accessCalls => '谁在来电、最近通话、接听和拨打电话';

  @override
  String get accessHandoff => '你正在看的页面或内容，用于在另一台设备上接续';

  @override
  String get accessMedia => '正在播放的内容，以及从另一台设备播放、暂停和切歌';

  @override
  String get accessMirroring => '显示手机的屏幕，每次都要手机同意之后才会显示';

  @override
  String get accessRemoteInput => '移动指针和输入，只有在你允许之后才可以';

  @override
  String get accessFind => '让设备响铃以便找到它';

  @override
  String get accessActions => '睡眠、重启、关机、音量和你自己的操作，每一项都只有在你允许之后才可以';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 正在控制$_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device 可以看到这个屏幕';
  }

  @override
  String get deviceUpdateThere => '需要更新 Ferret';

  @override
  String get deviceUpdateHere => '请更新这里的 Ferret 以连接';

  @override
  String updateThereTitle(String name) {
    return '请更新 $name 上的 Ferret';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$name 上的 Ferret 版本较旧（$version），$_temp0已无法与它通信。请在你安装它的地方更新，然后打开一次。它们会自动重新连接。';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '请更新$_temp0上的 Ferret';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$name 上的 Ferret 版本更新，$_temp0暂时还无法与它通信。请更新这里的 Ferret，它们会自动重新连接。';
  }

  @override
  String get updateGet => '获取更新';

  @override
  String replaceTitle(String name) {
    return '这是你的新 $name 吗？';
  }

  @override
  String replaceBody(String old) {
    return '此后一直没有看到 $old。替换它，它就会从你所有的设备中移除，而这台设备会保留它的名称、置顶和权限。';
  }

  @override
  String get replaceAction => '替换旧设备';

  @override
  String get replaceKeepBoth => '都保留';

  @override
  String whatsNewLine(String version) {
    return '已更新到 Ferret $version';
  }

  @override
  String get whatsNewAction => '新功能';

  @override
  String get settingsTipsAgain => '再次显示提示';

  @override
  String get settingsTipsAgainDetail => 'Ferret 顶部的简短提示，比如如何跨设备复制。';

  @override
  String get settingsTipsAgainDone => '提示回来了，每次显示一条。';

  @override
  String get settingsPrivacyPerDevice => '想选择某台设备可以使用什么，请打开那台设备，在“它可以使用什么”下查看。';

  @override
  String get deviceAway => '已连接 · 已锁屏';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '没有共同的 Wi-Fi？请打开 $phone 的热点，然后在$_temp0上连上它。Ferret 可以通过它工作，你的设备之间传输的内容不会用到蜂窝数据。';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '你的另一台设备',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '没有共同的 Wi-Fi？请打开你手机的热点，然后在$_temp0上连上它。Ferret 可以通过它工作，你的设备之间传输的内容不会用到蜂窝数据。';
  }

  @override
  String doctorHotspotHere(String device) {
    return '没有共同的 Wi-Fi？请打开这部手机的热点，然后在 $device 上连上它。Ferret 可以通过它工作，你的设备之间传输的内容不会用到蜂窝数据。';
  }

  @override
  String webcamRow(String device) {
    return '把 $device 用作网络摄像头';
  }

  @override
  String webcamTitle(String device) {
    return '把 $device 用作网络摄像头';
  }

  @override
  String get webcamIntro =>
      '许多搭载 Android 14 或更新版本的 Android 手机，自己就能当 USB 网络摄像头。不需要应用，也不需要驱动。';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '1. 用 USB 数据线把 $device 连到$_temp0。\n2. 在 $device 上，从顶部下拉，点按 USB 通知。\n3. 选择“网络摄像头”。\n4. 在你的视频应用中，选择这部手机作为相机。';
  }

  @override
  String webcamMissing(String device) {
    return '列表里没有“网络摄像头”？说明 $device 还不支持。Pixel 6 及之后的 Pixel 手机支持。';
  }

  @override
  String webcamOverWifi(String device) {
    return '没有数据线？“使用 $device 的相机”会通过 Wi-Fi 把画面发送到 Ferret 窗口中。视频应用暂时还不能从那里选择它。';
  }

  @override
  String batteryLevel(String percent) {
    return '电量 $percent';
  }

  @override
  String batteryCharging(String percent) {
    return '电量 $percent，正在充电';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device 电量剩 $percent%';
  }

  @override
  String get lowBatteryBody => '请尽快充电，以保持连接。';

  @override
  String get settingsLowBattery => '低电量通知';

  @override
  String get settingsLowBatteryBody => '当你的某台设备电量降到 15% 时，提醒一次。';

  @override
  String get vpnRow => '外出时也能连接';

  @override
  String vpnTitle(String device) {
    return '外出时也能连接 $device';
  }

  @override
  String vpnIntro(String device) {
    return '不在同一个 Wi-Fi 下？如果 $device 和这台设备都连着你自己的 VPN，比如 Tailscale、ZeroTier 或 WireGuard，Ferret 就能通过它连到对方。没有 Ferret 账号，也没有 Ferret 服务器：VPN 是你自己的。';
  }

  @override
  String vpnSwitch(String device) {
    return '同时通过我的 VPN 连接 $device';
  }

  @override
  String get vpnSwitchHint => 'Ferret 每次都会先尝试你的本地网络。关闭后，它绝不会离开本地网络。';

  @override
  String get vpnReachAt => '连接地址';

  @override
  String get vpnReachAtHint => '100.101.102.103 或 pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => '保存地址';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device 分享了它的 VPN 地址：$addresses。上面的地址是可选的。';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device 还没有分享它的 VPN 地址。如果它连着 VPN，下次连接时就会分享。你也可以在上面输入它的地址。';
  }

  @override
  String get vpnData =>
      '不在 Wi-Fi 下时，通过 VPN 传输的内容会占用接入 VPN 的每一端的蜂窝数据。显示屏幕用得最多。如果两端都在使用蜂窝数据，VPN 可能会中转：仍然是加密的，只是会慢一些。回到同一个 Wi-Fi 后，Ferret 会自动切换过去。';

  @override
  String vpnDataUsed(String megabytes) {
    return '自连接以来，通过你的 VPN 用了：$megabytes MB';
  }

  @override
  String get vpnSlow => '大文件可能比在家里花更长的时间。';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac 的',
        'windows': '这台电脑的',
        'phone': '这部手机的',
        'tablet': '这台平板的',
        'other': '这台电脑的',
      },
    );
    return '这会向 $device 请求它的 VPN 地址。$_temp0地址只会发送给为它打开了这个开关的设备。';
  }

  @override
  String get deviceReachedOverVpn => '通过你的 VPN 连接';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret 也会尝试通过你的 VPN 连接 $device。请确认两台设备上的 VPN 都已打开。';
  }

  @override
  String doctorVpnReachOff(String device) {
    return '在外面？如果 $device 也连着你的 VPN，Ferret 就能通过它连到对方。';
  }

  @override
  String get doctorFixReachOverVpn => '通过我的 VPN 连接';

  @override
  String get iconDropChoose => '选择一台设备';

  @override
  String get iconDropShelf => '放入暂存区';

  @override
  String get iconDropKept => '在暂存区';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在发送 $count 个文件到 $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => '撤销';

  @override
  String get localNetworkTitle => '查找你的设备';

  @override
  String get localNetworkBody =>
      'Ferret 会在这个 Wi-Fi 下查找并连接你自己的设备。Android 会先询问，应用才能这样做，所以 Ferret 需要你的同意。任何内容都不会离开你的网络。';

  @override
  String get localNetworkAllow => '允许';

  @override
  String get localNetworkAllowTooltip => '允许 Ferret 连接这个 Wi-Fi 下的设备';

  @override
  String get localNetworkBlocked =>
      'Android 不会再询问了。请在“设置”中打开“权限”，然后选择“附近的设备”，并选择“允许”。';

  @override
  String get localNetworkOpenSettings => '打开设置';

  @override
  String get localNetworkOpenSettingsTooltip => '在 Android 设置中打开 Ferret 的页面';

  @override
  String get doctorLocalNetwork =>
      'Ferret 还没有获准使用这个 Wi-Fi，所以无法找到或连接你的设备。Android 会先询问，应用才能这样做。';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret 没有获准使用这个 Wi-Fi，而且 Android 不会再询问了。请在“设置”中打开“权限”，然后选择“附近的设备”，并选择“允许”。';

  @override
  String get doctorLocalNetworkMac =>
      'macOS 正在阻止 Ferret 使用本地网络，所以它无法找到或连接你的设备。请打开“系统设置”，然后依次进入“隐私和安全”和“本地网络”，打开 Ferret。';

  @override
  String get doctorFixAllowLocalNetwork => '在这个 Wi-Fi 上允许';

  @override
  String get localNetworkAskTitle => '在这个 Wi-Fi 下查找你的设备';

  @override
  String get localNetworkAskBody => 'Ferret 会在这个 Wi-Fi 下查找你的设备。iOS 只会询问一次。';

  @override
  String get localNetworkAskDetail => '任何内容都不会离开你的网络，而且 Ferret 只在打开时才查找。';

  @override
  String get localNetworkAskContinue => '继续';

  @override
  String get localNetworkAskNotNow => '以后再说';

  @override
  String get localNetworkDeniedTitle => '已对 Ferret 关闭“本地网络”';

  @override
  String get localNetworkDeniedBody =>
      '所以 Ferret 无法找到或连接你的设备。请在“设置”中打开 Ferret，然后打开“本地网络”。';

  @override
  String get doctorLocalNetworkIphone =>
      '已对 Ferret 关闭“本地网络”，所以它无法找到或连接你的设备。请在“设置”中打开 Ferret，然后打开“本地网络”。';

  @override
  String doctorVpnRoute(String name, String device) {
    return '你的 VPN（$name）接管了所有流量，连近在咫尺、要发给 $device 的内容也不例外，所以 Ferret 连不到它。请在 VPN 应用中允许访问本地网络（通常叫“允许访问本地局域网”）。如果是工作用的电脑，请向你的 IT 团队申请。';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows 没有添加防火墙规则。这需要管理员权限。如果是工作用的电脑，请让你的 IT 团队允许 Ferret 在专用网络上通信：TCP 47640 和 47642–47649，UDP 47641 和 5353。';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows 把这个网络归为“公用”，所以会对你的其他设备隐藏这台电脑。在咖啡馆里这样很好。在家里或公司：\n1. 点击“打开网络设置”，然后点击“属性”。\n2. 选择“专用网络”。\n3. 重试。';

  @override
  String get doctorFirewallBlocked =>
      '有一条 Windows 防火墙规则在拦截 Ferret。当有人在 Windows 询问网络访问权限时点击了“取消”，Windows 就会添加这样一条规则。\n1. 点击“允许通过防火墙”，Windows 询问时点击“是”。\n2. 重试。';

  @override
  String get doctorFixOpenNetworkSettings => '打开网络设置';

  @override
  String get bootStarting => '正在启动 Ferret…';

  @override
  String get bootFailedTitle => 'Ferret 无法启动';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'linux': '这台电脑',
        'other': '这台设备',
      },
    );
    return '准备过程中出了点问题。请重试。如果一直这样，请重启$_temp0。';
  }

  @override
  String get bootRetry => '重试';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0现在是一台新设备';
  }

  @override
  String movedBody(String names) {
    return 'Ferret 是从另一台电脑带过来的。为了避免你的设备把这两台弄混，请重新配对：$names。';
  }

  @override
  String get movedReplaceHint => '旧的那台不在了？那么每台设备会提供“替换旧设备”，并保留它的设置。';

  @override
  String get movedDismiss => '知道了';

  @override
  String get doctorWsl =>
      'Ferret 在这里运行于 WSL 内。即使其他一切看起来都正常，WSL 的网络也会让你的设备互相找不到。请从你的另一台设备发起配对，或者在 WSL 中打开镜像网络模式。';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return '已连接 · $feature：$reason';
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
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'phone': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0也叫 $name。请重命名，以便区分。';
  }

  @override
  String get activityClear => '清空';

  @override
  String get activityUndo => '撤销';

  @override
  String get activityClearHint => '移除所有已结束的内容。进行中的通话和传输会保留。';

  @override
  String get settingsActivityShow => '显示活动';

  @override
  String get settingsActivityShowBody =>
      '你的设备最近发生了什么，显示在设备下方。关闭后，只显示正在进行的内容，比如传输。';

  @override
  String get lockTitle => 'Ferret 已锁定';

  @override
  String get lockBody => '输入你的 Ferret PIN 码。';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '从菜单栏打开 Ferret 即可解锁。',
        'other': '从系统托盘打开 Ferret 即可解锁。',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN 码';

  @override
  String get lockKeypadDelete => '删除';

  @override
  String get lockUnlock => '解锁';

  @override
  String get lockUnlocking => '正在解锁…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN 码错误。再错 $count 次就需要等待。',
      one: 'PIN 码错误。再错 1 次就需要等待。',
      zero: 'PIN 码错误。',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return '尝试次数过多。请在 $time 后重试。';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '尝试次数过多。请在 $seconds 秒后重试。',
      one: '尝试次数过多。请在 1 秒后重试。',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '尝试次数过多。请在 $minutes 分钟后重试。',
      one: '尝试次数过多。请在 1 分钟后重试。',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => '立即锁定';

  @override
  String get menuUnlock => '解锁 Ferret';

  @override
  String get lockedNoticeTitle => '有新内容';

  @override
  String get lockedNoticeBody => '解锁 Ferret 即可查看。';

  @override
  String get appLockSection => '隐私';

  @override
  String get appLockTitle => '用 PIN 码锁定 Ferret';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': '拿到你手机的人',
        'iOS': '拿到你设备的人',
        'other': '坐到你桌前的人',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': '只有手机本身的剪贴板仍可发送。',
        'iOS': '只有设备本身的剪贴板仍可发送。',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': '手机的锁屏',
        'iOS': '你的密码',
        'macOS': '你的 Mac 密码',
        'windows': '你的 Windows 登录',
        'other': '你的电脑密码',
      },
    );
    return 'Ferret 会在启动时和每次锁定时要求输入它自己的 PIN 码，这样$_temp0就无法查看或发送任何内容。$_temp1它和$_temp2是分开的。';
  }

  @override
  String get appLockChange => '更改 PIN 码';

  @override
  String get appLockPinSaved => 'PIN 码已保存';

  @override
  String get appLockPinChanged => 'PIN 码已更改';

  @override
  String get appLockHidden => '隐藏时锁定';

  @override
  String get appLockHiddenTooltip => 'Ferret 隐藏多久后会锁定';

  @override
  String get appLockNever => '永不';

  @override
  String get appLockRightAway => '立即';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => '设置 PIN 码';

  @override
  String get pinChooseBody => '4 到 6 位数字，仅用于 Ferret。';

  @override
  String get pinAgainTitle => '再次输入 PIN 码';

  @override
  String get pinMismatch => '两次输入的 PIN 码不一致。请重新设置。';

  @override
  String get pinFormat => '请使用 4 到 6 位数字。';

  @override
  String get pinCurrentTitle => '输入当前 PIN 码';

  @override
  String get pinNewTitle => '设置新 PIN 码';

  @override
  String get pinOffTitle => '输入 PIN 码以关闭锁定';

  @override
  String get pinNext => '下一步';

  @override
  String get pinSave => '保存';

  @override
  String get pinSaveFailed => '无法保存 PIN 码。请重试。';

  @override
  String get lockForgot => '忘记 PIN 码？';

  @override
  String get lockBroken => '无法读取 Ferret 的 PIN 码。使用“忘记 PIN 码？”重新开始。';

  @override
  String get lockStoreUnavailable => 'Ferret 暂时无法读取你的 PIN 码。';

  @override
  String get lockTryAgain => '重试';

  @override
  String get lockStoreError => '无法检查 PIN 码。请重试。';

  @override
  String get forgotStartOverFailed => '无法重新开始。请重试。';

  @override
  String get forgotTitle => '忘记所有设备并重新开始';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': '这部手机',
        'iOS': '这台设备',
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '附近没有手机或平板？重新开始吧。Ferret 会取消与所有设备的配对，并清除$_temp0上的短信、通知、剪贴板历史、活动和暂存区。它的名称和设置会保留。之后再重新配对你的设备。';
  }

  @override
  String get forgotAction => '重新开始';

  @override
  String get forgotStarting => '正在重新开始…';

  @override
  String get forgotConfirmTitle => '忘记所有设备？';

  @override
  String get forgotConfirmBody =>
      '会取消与所有设备的配对，并清除这里的短信、通知、剪贴板历史、活动和暂存区。此操作无法撤销。';

  @override
  String get forgotPageTitle => '忘记 PIN 码了？';

  @override
  String get resetApproveBody =>
      '在你的手机或平板上批准后，这里的 PIN 码就会移除。你的设备和 Ferret 保存的所有内容都会保留。';

  @override
  String get forgotNoApprover => '在已配对的手机或平板上打开 Ferret，在那里批准。';

  @override
  String resetApproveOn(String device) {
    return '在 $device 上批准';
  }

  @override
  String resetWaiting(String device) {
    return '查看 $device，然后点按“批准”。';
  }

  @override
  String resetExpiresIn(String time) {
    return '$time 后过期';
  }

  @override
  String resetDeclined(String device) {
    return '$device 拒绝了。';
  }

  @override
  String resetExpired(String device) {
    return '$device 没有及时回应。';
  }

  @override
  String resetUnreachable(String device) {
    return '$device 未连接。';
  }

  @override
  String resetCoolingDown(String time) {
    return '请在 $time 后重试。';
  }

  @override
  String get resetChooseBody => 'Ferret 已解锁。设置新的 PIN 码，或取消以保持锁定关闭。';

  @override
  String get resetLockOff => 'PIN 码重置后，锁定已关闭。请在设置中重新开启。';

  @override
  String resetAskTitle(String device) {
    return '要重置 $device 上的 Ferret PIN 码吗？';
  }

  @override
  String get resetAskBody => '那边有人说忘记了 Ferret 的 PIN 码。只有是你本人时才批准。';

  @override
  String get resetApprove => '批准';

  @override
  String get resetDecline => '拒绝';

  @override
  String resetNoticeTitle(String device) {
    return '$device 请求重置 Ferret PIN 码';
  }

  @override
  String get resetNoticeBody => '打开 Ferret 来回应。';

  @override
  String resetDoneNotice(String device) {
    return '$device 上的 Ferret 已解锁';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': '触控 ID ',
        'faceId': '面容 ID ',
        'hello': 'Windows Hello ',
        'other': '面容或指纹',
      },
    );
    return '使用$_temp0解锁';
  }

  @override
  String get appLockBiometricsBody => 'PIN 码也始终可用。Ferret 启动后，会先要求输入一次 PIN 码。';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': '触控 ID',
        'faceId': '面容 ID',
        'hello': ' Windows Hello',
        'other': '面容或指纹',
      },
    );
    return '使用$_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': '触控 ID ',
        'faceId': '面容 ID ',
        'hello': 'Windows Hello ',
        'other': '面容或指纹',
      },
    );
    return '输入一次 PIN 码后，$_temp0就能再次使用。';
  }

  @override
  String get biometricReason => '解锁 Ferret';

  @override
  String resetAuthReason(String device) {
    return '批准解锁 $device 上的 Ferret';
  }

  @override
  String get resetPinTitle => '输入这台设备的 Ferret PIN 码以批准';

  @override
  String get resetCannotTitle => '先设置锁定';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '平板',
        'other': '手机',
      },
    );
    return '要批准，这台$_temp0需要设置 Ferret PIN 码或它自己的锁屏，这样只有你能同意。';
  }

  @override
  String get resetCannotOk => '好';

  @override
  String resetTooOften(String device) {
    return '$device 请求重置 Ferret PIN 码的次数太多了。它的请求要先等一会儿。';
  }

  @override
  String get appLockHelloPin => '你的 Windows Hello PIN 码也可以用。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class ShellLocalizationsZhHant extends ShellLocalizationsZh {
  ShellLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => '你的裝置';

  @override
  String get homeNearby => '附近';

  @override
  String get homePairDevice => '新增裝置';

  @override
  String get deviceConnected => '已連線';

  @override
  String get deviceOffline => '未連線';

  @override
  String get deviceReconnecting => '正在重新連線…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device：$status';
  }

  @override
  String get deviceWeak => '已連線 · 連線不穩';

  @override
  String get deviceNeedsAttention => '已連線，需要處理';

  @override
  String get spokenOk => '正常';

  @override
  String get spokenOff => '已關閉';

  @override
  String get spokenWarning => '需要處理';

  @override
  String get spokenProblem => '有問題';

  @override
  String get spokenChecking => '檢查中';

  @override
  String get deviceConnectsWhenOpen => '在它上面開啟 Ferret 時才會連線';

  @override
  String get pairTitle => '新增裝置';

  @override
  String get pairShowCode => '用 QR code 配對';

  @override
  String get pairShowCodeShort => '使用 QR code';

  @override
  String get pairEnterCode => '其他方式';

  @override
  String get pairIphoneBody =>
      '兩台裝置都開啟 Ferret 時，你的電腦會出現在「附近」。沒看到嗎？請在電腦上開啟 Ferret，按一下 +，再選擇「用 QR code 配對」。在這裡或用「相機」App 掃描即可。';

  @override
  String get pairShowCodeBody => '請在手機上開啟 Ferret 並輕觸 +，然後選擇「用 QR code 配對」。';

  @override
  String get pairCopyLink => '複製連結';

  @override
  String get pairLinkCopied => '已複製';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘後失效',
    );
    return '$_temp0';
  }

  @override
  String get pairNewCode => '新的代碼';

  @override
  String get pairLinkLabel => '貼上連結';

  @override
  String get pairLinkHint => '貼上 ferret://pair 連結';

  @override
  String get pairLinkInvalid => '這不是 Ferret 配對連結。';

  @override
  String get pairAddressLabel => '另一台裝置的位址';

  @override
  String get pairAddressHint => '例如 192.168.1.20:47640';

  @override
  String get pairCompareTitle => '請確認你的另一台裝置顯示相同的代碼，然後在那裡輕觸「配對」。';

  @override
  String get pairWaiting => '正在等你的另一台裝置…';

  @override
  String pairSuccess(String device) {
    return '已與 $device 配對';
  }

  @override
  String get pairFailedUnreachable => '無法連到那台裝置。請讓兩台裝置連上同一個 Wi-Fi，然後再試一次。';

  @override
  String get pairFailedUnreachableIphone =>
      '無法連到那台電腦。請確認兩台都連上同一個 Wi-Fi，而且 Ferret 在「設定」中可以使用本機網路。';

  @override
  String get pairFailedRejected => '你的另一台裝置選擇了「稍後再說」。';

  @override
  String get pairFailedExpired => '那個代碼已失效。請在電腦上按一下「新的代碼」，然後再掃描一次。';

  @override
  String get pairFailedBadProof => '兩邊的代碼不一致，所以沒有配對。請靠近另一台裝置，再試一次。';

  @override
  String get pairFailedWrongDevice => '有另一台裝置回應了。為了保護你，配對已停止。';

  @override
  String get pairFailedTimedOut => '你的另一台裝置沒有回應。';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name 的 Ferret 版本較新。請更新這裡的 Ferret，然後再掃描一次。';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name 需要較新的 Ferret。請在那裡更新，然後再顯示一次代碼。';
  }

  @override
  String get pairFailedProtocol => '配對在完成前就停止了。請再試一次。';

  @override
  String pairCodeSpoken(String digits) {
    return '代碼：$digits';
  }

  @override
  String promptTitle(String device) {
    return '要與 $device 配對嗎？';
  }

  @override
  String promptBody(String device) {
    return '只有在 $device 顯示相同的代碼時，才進行配對。';
  }

  @override
  String get promptAccept => '配對';

  @override
  String get promptReject => '稍後再說';

  @override
  String deviceIdLine(String id) {
    return '裝置 ID $id';
  }

  @override
  String get deviceActions => '動作';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsThisDevice => '這台裝置';

  @override
  String get settingsPrivacy => '隱私權';

  @override
  String get settingsPrivacyBody =>
      '你分享的內容只會直接透過你的網路，傳給你配對過的裝置，而且有端對端加密。沒有帳號、沒有雲端、沒有遙測。';

  @override
  String get settingsQuit => '結束 Ferret';

  @override
  String get settingsClose => '關閉 Ferret';

  @override
  String get settingsCloseTip => '只會關閉這個畫面。Ferret 會繼續在背景執行，所以你的裝置會保持連線。';

  @override
  String get back => '返回';

  @override
  String get cancel => '取消';

  @override
  String get menuOpen => '開啟 Ferret';

  @override
  String get menuOpenWindow => '開啟 Ferret 視窗';

  @override
  String get homeOpenWindow => '開啟 Ferret 視窗';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => '一律顯示在 Dock 中';

  @override
  String get settingsAlwaysInDockBody => '關閉時，Ferret 只會在視窗開啟期間出現在 Dock 中。';

  @override
  String get menuPair => '新增裝置…';

  @override
  String get menuSettings => '設定…';

  @override
  String get menuQuit => '結束 Ferret';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · 已連線到 $device';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台裝置已連線',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · 沒有裝置連線';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · 正在傳送給 $device';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · 正在從 $device 接收';
  }

  @override
  String get menubarTipSending => 'Ferret · 正在傳送';

  @override
  String get menubarTipReceiving => 'Ferret · 正在接收';

  @override
  String get menubarTipDone => 'Ferret · 完成';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device 想配對';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device 想傳送東西給你';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個要求在等你',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · 已暫停';

  @override
  String get welcomeTitle => '你的裝置，一起運作';

  @override
  String get welcomePrivacy => '沒有帳號。沒有雲端。資料只留在你的網路中。';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => '剛剛才上線';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '上次上線：$minutes 分鐘前',
    );
    return '$_temp0';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '上次上線：$hours 小時前',
    );
    return '$_temp0';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '上次上線：$days 天前',
    );
    return '$_temp0';
  }

  @override
  String get resume => '繼續';

  @override
  String get pause => '暫停';

  @override
  String get pauseOneHour => '暫停同步 1 小時';

  @override
  String get pauseUntilTomorrow => '暫停同步到明天';

  @override
  String get pauseUntilResume => '暫停同步，直到我繼續';

  @override
  String get doctorTitle => '修復連線';

  @override
  String doctorIntro(String device) {
    return '正在檢查 $device 為什麼沒有連線。';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac 已連上 Wi-Fi 或網路線',
        'windows': '這台電腦已連上 Wi-Fi 或網路線',
        'phone': '這支手機已連上 Wi-Fi',
        'tablet': '這台平板已連上 Wi-Fi',
        'other': '這台電腦已連上 Wi-Fi 或網路線',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0沒有連上網路。請連上 Wi-Fi 或乙太網路。';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0正在使用行動數據，而 Ferret 需要 Wi-Fi 才能找到你的裝置。請連上和它們相同的 Wi-Fi。';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0正在使用行動數據，而 Ferret 需要 Wi-Fi 才能找到 $device。請連上相同的 Wi-Fi，或透過你自己的 VPN 連到 $device。';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0正在使用行動數據。Ferret 會試著透過你的 VPN 連到 $device。';
  }

  @override
  String doctorVpn(String name) {
    return 'VPN 已開啟（$name）。它可能會讓你 Wi-Fi 上的裝置看不到彼此。請在 VPN App 中允許本機網路存取，或把它關閉。如果是公司的電腦，請詢問你的 IT 團隊。';
  }

  @override
  String doctorPort(String port) {
    return '因為常用的連接埠被佔用了，Ferret 改用連接埠 $port。這樣沒有問題。';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '上次 $device 和$_temp0在同一個 Wi-Fi 上';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '上次看到 $device 是在另一個網路上（$address）。請讓 $device 和$_temp0連上同一個 Wi-Fi。';
  }

  @override
  String doctorReachableRunning(String device) {
    return '正在呼叫 $device…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device 回應了';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device 沒有回應。';
  }

  @override
  String get doctorAcceptedRunning => '正在連線…';

  @override
  String get doctorAcceptedOk => '已連線。一切正常。';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$device 有回應，但已經不認得$_temp0了。它可能被重置或重新安裝過。請再配對一次。';
  }

  @override
  String get doctorFixTryAgain => '再試一次';

  @override
  String get doctorFixConnectByAddress => '用位址連線';

  @override
  String get doctorFixPairAgain => '重新配對';

  @override
  String get doctorFixCopy => '複製詳細資料給協助的人';

  @override
  String get connectTitle => '用位址連線';

  @override
  String get connectBody => '請在另一台裝置上開啟 Ferret，然後選擇「設定」和「進階」。輸入它顯示的位址。';

  @override
  String get stayTitle => '保持連線';

  @override
  String get stayBody =>
      '為了省電，Android 會停止背景中的 App。以下步驟可以讓 Ferret 保持連線。每天大約只用 1% 的電量。';

  @override
  String get stayNotifications => '請允許 Ferret 的通知，這樣 Android 才會讓它繼續執行。';

  @override
  String get stayNotificationsFix => '允許';

  @override
  String get stayBattery => 'Android 可能會在背景中停止 Ferret。請讓它繼續執行。';

  @override
  String get stayBatteryFix => '修復';

  @override
  String get stayRestricted =>
      'Ferret 的電池用量設為「受限制」，所以每次你離開 App，Android 就會停止 Ferret。';

  @override
  String get stayRestrictedSteps => '開啟「應用程式電池用量」，然後選擇「無限制」。';

  @override
  String get stayRestrictedFix => '修復';

  @override
  String get stayStepsXiaomi =>
      '「設定」→「應用程式」→「應用程式管理」→ Ferret：開啟「自動啟動」，並將「省電策略」設為「無限制」。';

  @override
  String get stayStepsSamsung => '「設定」→「電池」→「背景使用限制」→「從不休眠的應用程式」：加入 Ferret。';

  @override
  String get stayStepsOneplus =>
      '「設定」→「應用程式」→ Ferret →「電池用量」：開啟「允許背景活動」。然後在最近使用的 App 畫面中鎖定 Ferret。';

  @override
  String get stayStepsHuawei =>
      '「設定」→「電池」→「應用程式啟動管理」→ Ferret：關閉「自動管理」，並讓三個開關都保持開啟。';

  @override
  String get stayStepsOppo =>
      '「設定」→「應用程式」→ Ferret →「電池用量」：開啟「允許背景活動」和「允許自動啟動」。';

  @override
  String get stayStepsVivo =>
      '「設定」→「電池」→「背景耗電管理」→ Ferret：允許它。也請開啟 Ferret 的「自動啟動」。';

  @override
  String stayMaker(String maker) {
    return '你的 $maker 手機也有自己的省電功能。請在那裡允許 Ferret。';
  }

  @override
  String get stayMakerFix => '開啟設定';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '今天 Android 已停止 Ferret $_temp0。';
  }

  @override
  String stayBootAsk(String device) {
    return '要在 $device 重新開機時啟動 Ferret 嗎？否則要等你開啟它，才會重新連線。';
  }

  @override
  String get stayBootYes => '好';

  @override
  String get stayBootNotNow => '稍後再說';

  @override
  String get settingsBackground => '背景';

  @override
  String get settingsKeepRunning => '在背景中持續執行';

  @override
  String get settingsKeepRunningBody => 'Ferret 關閉後仍保持連線。會顯示一則不打擾的通知。';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '平板',
        'other': '手機',
      },
    );
    return '$_temp0開機時啟動';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '傳送 $count 個檔案到…',
      zero: '傳送檔案到…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => '放開即可傳送';

  @override
  String get dropTilePick => '傳送到這裡';

  @override
  String get dropTileOffline => '離線';

  @override
  String get dropAllDevices => '我所有的裝置';

  @override
  String get dropNobody => '沒有可傳送的裝置';

  @override
  String get dropNobodyDetail => '請先在你的另一台裝置上開啟 Ferret。';

  @override
  String dropSendingTo(String name) {
    return '正在傳送給 $name';
  }

  @override
  String dropSentTo(String name) {
    return '已傳送給 $name';
  }

  @override
  String dropFailedTo(String name) {
    return '無法傳送給 $name';
  }

  @override
  String get dropFailedDetail => '檔案沒有傳送出去。請稍後再試一次。';

  @override
  String get dropAllDevicesName => '我所有的裝置';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個資料夾',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files和 $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => '傳送文字到…';

  @override
  String get dropTitleLink => '在以下裝置開啟連結…';

  @override
  String get dropKindText => '文字，放到它的剪貼簿';

  @override
  String get dropKindLink => '連結，在那裡開啟';

  @override
  String get dropTryAgain => '再試一次';

  @override
  String get dropResume => '繼續';

  @override
  String get dropClose => '關閉';

  @override
  String get dropCancel => '取消';

  @override
  String get dropHide => '隱藏';

  @override
  String dropSendTo(String name) {
    return '傳送給 $name';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台裝置',
    );
    return '傳送給全部 $_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return '放開即可傳送給 $name';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name 已離線';
  }

  @override
  String get scanTitle => '掃描代碼';

  @override
  String get scanBody => '請在電腦上開啟 Ferret，並選擇「用 QR code 配對」。然後用相機對準它。';

  @override
  String get scanButton => '掃描電腦上的代碼';

  @override
  String get scanButtonShort => '掃描代碼';

  @override
  String get scanNotFerret =>
      '這不是 Ferret 的代碼。請在電腦上開啟 Ferret，按一下 +，再選擇「用 QR code 配對」。';

  @override
  String get scanCameraOff => 'Ferret 無法使用相機。請在「設定」中允許，然後回到這裡。';

  @override
  String get offersTitle => '更多功能';

  @override
  String get offersSubtitle => '可以開啟的額外功能，全部都是選用的。';

  @override
  String get offersNotNow => '稍後再說';

  @override
  String get offersNotNowTooltip => '稍後再說。「更多功能」會保留在「設定」中。';

  @override
  String get offersAllOn => '這裡的功能都已開啟。有新的額外功能時會顯示在這裡。';

  @override
  String get onboardNameLabel => '裝置名稱';

  @override
  String get settingsRename => '重新命名';

  @override
  String get settingsRenameTitle => '為這台裝置命名';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$_temp0上的其他帳號也在使用 Ferret。每個帳號都有自己的裝置。';
  }

  @override
  String get thisDeviceOnlyMe => '只有我';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '只有我在使用$_temp0。除非你已對某台裝置關閉預覽，否則預覽會再次顯示，而且名稱不再帶有帳號。如果 Ferret 在這裡偵測到其他帳號，會再次視為共用。';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return '正在連接埠 $port 上監聽：另一個帳號使用了 $usual。';
  }

  @override
  String get privateCoverBody => '開啟 Ferret 即可查看。';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在$_temp0上已隱藏';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在$_temp0上顯示預覽';
  }

  @override
  String previewsBody(String device) {
    return '來自 $device 的通知、簡訊、來電者和複製的文字，會顯示在這個螢幕上。關閉時，Ferret 只會告訴你有東西傳來。螢幕鎖定或前景是另一個帳號時，一律會隱藏。';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '這裡一開始是關閉的，因為$_temp0上的其他帳號也在使用 Ferret。';
  }

  @override
  String settingsAddress(String address) {
    return '位址：$address';
  }

  @override
  String get settingsAddressHint =>
      '如果另一台裝置找不到這一台：請在那台裝置上開啟「新增裝置」，選擇「其他方式」，然後輸入這個位址。';

  @override
  String get deviceWhyLong => '為什麼連不上？';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': '請開啟這支手機的熱點，並從另一台裝置連上它。',
        'other': '請試試你手機的熱點。',
      },
    );
    return '這個 Wi-Fi 似乎會讓裝置彼此隔離。$_temp0';
  }

  @override
  String get deviceWhyShort => '修復連線';

  @override
  String deviceWhatWorks(String device) {
    return '可以和 $device 一起使用的功能';
  }

  @override
  String get deviceDetails => '詳細資料';

  @override
  String deviceForget(String device) {
    return '移除 $device';
  }

  @override
  String get deviceForgetShort => '移除';

  @override
  String deviceForgetConfirmTitle(String device) {
    return '要移除 $device 嗎？';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$device 和$_temp0會互相移除。你隨時可以再配對。';
  }

  @override
  String get doctorTryAgainPrimary => '再試一次';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '請試試看：\n1. 在 $device 上開啟 Ferret。\n2. 讓 $device 和$_temp0連上同一個 Wi-Fi。\n3. 訪客和辦公室的 Wi-Fi 常會讓裝置彼此隔離。請試試你家的 Wi-Fi 或手機熱點。';
  }

  @override
  String get nearbyLooking => '正在尋找你的另一台裝置…';

  @override
  String get nearbyNone => '還沒有找到裝置。';

  @override
  String get nearbyLookAgain => '再找一次';

  @override
  String get nearbyPair => '配對';

  @override
  String nearbyPairWith(String name) {
    return '與 $name 配對';
  }

  @override
  String nearbyConnecting(String device) {
    return '正在連線到 $device…';
  }

  @override
  String nearbyCheckCode(String device) {
    return '請確認 $device 顯示這個代碼。';
  }

  @override
  String get nearbyTheyMatch => '一致';

  @override
  String nearbyTapThere(String device) {
    return '請在 $device 上輕觸「配對」。';
  }

  @override
  String nearbyWaiting(String device) {
    return '正在等 $device…';
  }

  @override
  String get nearbyTryAgain => '再試一次';

  @override
  String nearbyNoAnswer(String device) {
    return '$device 沒有回應。';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device 選擇了「稍後再說」。';
  }

  @override
  String nearbyUnreachable(String device) {
    return '無法連到 $device。兩台都連上同一個 Wi-Fi 了嗎？';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret 無法尋找你的裝置';

  @override
  String get nearbyBlockedBody => '你的系統需要你同意。請在「隱私權和安全性」的「本機網路」中允許 Ferret。';

  @override
  String get nearbyOpenSettings => '開啟設定';

  @override
  String get pairCantSeeSteps =>
      '1. 在另一台裝置上開啟 Ferret。\n2. 讓兩台都連上同一個 Wi-Fi。\n3. 還是沒有嗎？請選擇「檢查我的網路」，它會告訴你原因。';

  @override
  String promptAlsoOne(String first) {
    return '你也會連線到 $first。';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return '你也會連線到 $first 和 $second。';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台',
    );
    return '你也會連線到 $first、$second，以及另外 $_temp0。';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '還剩 $seconds 秒',
    );
    return '$_temp0';
  }

  @override
  String promptNotice(String device) {
    return '$device 想配對';
  }

  @override
  String get promptNoticeBody => '開啟 Ferret 來核對代碼。';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker 想把 $device 加入你的裝置';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '它會取得 $asker 在這裡可以使用的功能。選擇「稍後再說」會讓它不加入$_temp0。';
  }

  @override
  String get groupJoinAdd => '加入';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '把 $device 加入$_temp0';
  }

  @override
  String get groupJoinNotNow => '稍後再說';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '不要讓 $device 加入$_temp0';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$asker 想把 $device 從$_temp0移除';
  }

  @override
  String get groupRemoveAskDetail => '它已在那裡從你所有的裝置中移除。選擇「保留」會讓它繼續和這裡配對。';

  @override
  String get groupRemove => '移除';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '把 $device 從$_temp0移除';
  }

  @override
  String get groupKeep => '保留';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '保留 $device 與$_temp0的配對';
  }

  @override
  String get groupRequestNoticeBody => '開啟 Ferret 來回答。';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 項裝置變更需要你處理',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return '透過 $device 配對';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device 也連線到你的其他裝置。';
  }

  @override
  String get deviceForgetEverywhere => '從我所有的裝置中移除';

  @override
  String get deviceForgetEverywhereShort => '全部移除';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '只在$_temp0上移除';
  }

  @override
  String get deviceForgetHereShort => '只在這裡移除';

  @override
  String get settingsSharePairings => '配對一次，我所有的裝置都適用';

  @override
  String get settingsSharePairingsBody =>
      '你在這裡配對的裝置，也會加入你的其他裝置。當其中一台新增或移除裝置時，這裡的 Ferret 會先詢問你。';

  @override
  String get settingsAlwaysVisible => '一律可見';

  @override
  String get settingsAlwaysVisibleBody =>
      '在每個 Wi-Fi 上都顯示這台裝置。關閉時，它只會在曾經遇過你的裝置的地方，或你新增裝置期間顯示自己。在其他地方它只會聆聽，你的裝置仍然找得到它。';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '這個 Wi-Fi 會讓裝置彼此隔離，所以$_temp0連不到 $device。咖啡廳、飯店和訪客 Wi-Fi 常會這樣。請讓兩台都連上你家的 Wi-Fi 或手機熱點。';
  }

  @override
  String get doctorIsolatedMaybe =>
      'Ferret 在這個網路上沒有聽到其他裝置。如果另一台裝置也在同一個 Wi-Fi 上，這個網路可能會讓裝置彼此隔離，咖啡廳、飯店和訪客 Wi-Fi 常會這樣。請讓兩台都連上手機熱點或家中的網路。';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0上看起來一切正常。請在 $device 上開啟 Ferret。';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '正在檢查$_temp0上的網路。';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0上看起來一切正常。請在你的另一台裝置上開啟 Ferret，並連上同一個 Wi-Fi。';
  }

  @override
  String get connectAction => '試試這個位址';

  @override
  String get settingsGroupClipboard => '剪貼簿';

  @override
  String get settingsGroupFiles => '檔案';

  @override
  String get settingsGroupContinue => '接續和媒體';

  @override
  String get settingsGroupFromPhone => '來自你的手機';

  @override
  String get settingsGroupToComputer => '傳到電腦';

  @override
  String get settingsGroupControl => '控制';

  @override
  String get settingsGroupOtherApps => '其他 App';

  @override
  String get settingsOn => '已開啟';

  @override
  String get settingsOff => '已關閉';

  @override
  String settingsCountOn(int on, int total) {
    return '已開啟 $on 項，共 $total 項';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names已開啟';
  }

  @override
  String get settingsNeedsAttention => '需要處理';

  @override
  String get settingsAdvanced => '進階';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageSystem => '與系統相同';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '選單、選單列圖示和通知會在下次啟動 Ferret 時切換。',
        'other': '選單、系統匣圖示和通知會在下次啟動 Ferret 時切換。',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => '關於 · 隱私權';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense => '依 GPL-3.0 授權的自由軟體。通訊協定也是開放的，採用 MIT 授權。';

  @override
  String get settingsSponsor => '贊助 Ferret';

  @override
  String get settingsSponsorDetail =>
      'Ferret 是免費的。如果它幫你省下時間，歡迎在 GitHub 上贊助它的開發。';

  @override
  String get settingsDeviceIdLabel => '裝置 ID';

  @override
  String get settingsAddressLabel => '位址';

  @override
  String get settingsCheckNetwork => '檢查我的網路';

  @override
  String get settingsNothingHere => '這裡還沒有可以設定的項目。請先配對一台裝置。';

  @override
  String get settingsShortcutTitle => '隨時開啟 Ferret';

  @override
  String get settingsClipsShortcutTitle => '隨時查看最近複製的內容';

  @override
  String get settingsClipsShortcutBody => '在任何 App 中按這些按鍵，就能看到你在任何裝置上最近複製的內容。';

  @override
  String get settingsShortcutBody => '在任何 App 中按這些按鍵，就能開啟或關閉 Ferret 的選單。';

  @override
  String get settingsShortcutOff => '已關閉';

  @override
  String get settingsShortcutChange => '變更';

  @override
  String get settingsShortcutTurnOff => '關閉';

  @override
  String get settingsShortcutTurnOn => '開啟';

  @override
  String get settingsShortcutRecording => '請按下新的按鍵。按 Esc 可取消。';

  @override
  String get settingsShortcutTaken => 'macOS 沒有接受這些按鍵。請換別的試試。';

  @override
  String deviceMay(String device) {
    return '$device 可以';
  }

  @override
  String deviceMayFolded(String device) {
    return '$device 可以做什麼';
  }

  @override
  String get deviceMayChange => '變更';

  @override
  String get deviceHow => '怎麼做？';

  @override
  String get deviceFix => '修復';

  @override
  String activityActionFor(String action, String subject) {
    return '$action：$subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return '配對日期：$date';
  }

  @override
  String deviceNothingWorks(String device) {
    return '還沒有可以顯示的內容。請讓 Ferret 在 $device 上保持開啟。';
  }

  @override
  String get addDontSee => '沒看到嗎？';

  @override
  String addShowsAs(String name) {
    return '顯示為 $name';
  }

  @override
  String get qrScanEnough => '用 Ferret 或手機的相機掃描就夠了。不需要核對代碼。';

  @override
  String get qrWaiting => '正在等你的手機…';

  @override
  String get otherShowQr => '顯示 QR code';

  @override
  String get otherLinkTitle => '用連結';

  @override
  String get otherLinkBody => '複製這台裝置的連結，然後在另一台上開啟，或在這裡貼上另一台的連結。';

  @override
  String get otherAddressTitle => '用位址';

  @override
  String get otherAddressBody => '適用於會讓裝置彼此隔離的網路。位址在另一台裝置的 Ferret「設定」→「進階」中。';

  @override
  String get otherPairLink => '用連結配對';

  @override
  String get otherPairAddress => '用位址配對';

  @override
  String get homeMore => '更多';

  @override
  String get homeStatusPaused => '已暫停';

  @override
  String deviceAttention(String feature) {
    return '已連線 · $feature：需要處理';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台離線',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => '顯示';

  @override
  String get devicesPin => '置頂';

  @override
  String get devicesUnpin => '取消置頂';

  @override
  String get devicePinned => '已置頂';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台超過 30 天沒上線',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => '移除…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '要從$_temp0移除 $names 嗎？';
  }

  @override
  String get devicesStaleConfirmBody => '超過 30 天沒上線。你的其他裝置會保留它們，你隨時可以再配對。';

  @override
  String get devicesStaleRemove => '移除';

  @override
  String get deviceRename => '重新命名…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '在$_temp0上的名稱';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '只有$_temp0會使用這個名稱。$device 仍保留它自己的名稱。';
  }

  @override
  String get deviceRenameSave => '儲存';

  @override
  String get deviceRenameReset => '使用它自己的名稱';

  @override
  String deviceSameName(String name) {
    return '你的另一台裝置也叫 $name。請為這台取一個你認得出來的名稱。';
  }

  @override
  String deviceOwnName(String name) {
    return '自稱 $name';
  }

  @override
  String get activityFilterAll => '全部';

  @override
  String get sidebarFind => '尋找裝置';

  @override
  String sidebarNoMatch(String query) {
    return '沒有名為「$query」的裝置';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台離線',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      '請在你的另一台裝置上也安裝 Ferret 並開啟它。兩台都連上同一個 Wi-Fi 時，它就會出現在這裡。';

  @override
  String get emptyBodyIphone =>
      '請在你的電腦上也安裝 Ferret 並開啟它。兩台都連上同一個 Wi-Fi 時，它就會出現在這裡。';

  @override
  String get emptyCantSee => '沒看到嗎？';

  @override
  String get emptyGetForComputer => '取得電腦版 Ferret';

  @override
  String get welcomeNearbyBody => '請輕觸另一台裝置旁邊的「配對」。只需要做一次。';

  @override
  String get nearbyNotTheOne => '不是你要的那台嗎？請在你的另一台裝置上開啟 Ferret。';

  @override
  String get activityTitle => '活動';

  @override
  String get activitySeeAll => '查看全部';

  @override
  String get activityDismiss => '關閉';

  @override
  String get activityQuickLook => '快速查看';

  @override
  String get needsYouTitle => '需要你處理';

  @override
  String get activityEmpty => '目前沒有內容。複製一些東西，或傳送一個檔案吧。';

  @override
  String get activityNow => '現在';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分鐘前',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小時前',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => '把檔案拖曳到裝置上即可傳送';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return '請讓 Ferret 保持開啟才能同步。否則 $_temp0 會暫停它。';
  }

  @override
  String get footerNobody => '目前沒有連線。請在你的另一台裝置上開啟 Ferret，並連上同一個 Wi-Fi。';

  @override
  String footerPausedUntil(String time) {
    return '已暫停到 $time';
  }

  @override
  String get footerPaused => '已暫停，直到你繼續';

  @override
  String tipCopyHere(String device) {
    return '試試看：在這裡複製一些東西，然後在 $device 上貼上。';
  }

  @override
  String tipCopyThere(String device) {
    return '試試看：在 $device 上複製一些東西，然後在這裡貼上。';
  }

  @override
  String get tipDone => '就是這樣。';

  @override
  String get tipDrag => '把檔案拖曳到選單列的 Ferret 圖示上即可傳送。';

  @override
  String get tipDismiss => '知道了';

  @override
  String get tipPaste => '不想再看到「允許貼上」的詢問嗎？「設定」→「Ferret」→「從其他 App 貼上」→「允許」';

  @override
  String get tipPasteOpen => '開啟設定';

  @override
  String get doctorFirewall =>
      'Windows 防火牆可能擋住了 Ferret。\n1. 按一下「允許通過防火牆」，Windows 詢問時選擇「是」。\n2. 再試一次。\n或者按一下「開啟 Windows 防火牆」，再按「變更設定」，然後勾選 Ferret。';

  @override
  String get doctorFixOpenFirewall => '開啟 Windows 防火牆';

  @override
  String get sidebarHide => '隱藏側邊欄';

  @override
  String get sidebarShow => '顯示側邊欄';

  @override
  String get activityPaneHide => '隱藏活動';

  @override
  String get activityPaneShow => '顯示活動';

  @override
  String get sectionOverview => '總覽';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => '檔案';

  @override
  String get menuView => '檢視';

  @override
  String get menuDevice => '裝置';

  @override
  String get menuWindow => '視窗';

  @override
  String get menuSendFiles => '傳送檔案…';

  @override
  String get menuSendClipboard => '傳送剪貼簿';

  @override
  String get menuTakePhoto => '拍照';

  @override
  String menuTakePhotoWith(String device) {
    return '用 $device 拍照';
  }

  @override
  String get menuCloseWindow => '關閉視窗';

  @override
  String get menuShowSidebar => '顯示側邊欄';

  @override
  String get menuHideSidebar => '隱藏側邊欄';

  @override
  String get menuBack => '返回';

  @override
  String get menuNextDevice => '下一台裝置';

  @override
  String get menuPreviousDevice => '上一台裝置';

  @override
  String get menuFixConnection => '修復連線…';

  @override
  String get activityPaneNow => '現在';

  @override
  String activityPaneRecent(String device) {
    return '最近與 $device 的往來';
  }

  @override
  String activityPaneEmpty(String device) {
    return '你與 $device 之間傳送和接收的內容會顯示在這裡。';
  }

  @override
  String get menuShowActivityPane => '顯示活動窗格';

  @override
  String get menuHideActivityPane => '隱藏活動窗格';

  @override
  String get menuForgetDevice => '移除這台裝置…';

  @override
  String get activityOpen => '開啟';

  @override
  String sectionOffline(String device, String time) {
    return '$device 已離線。最後更新時間：$time。';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device 已離線。這是上次留在這裡的內容。';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '$firewall 已開啟，在你放行之前，它會擋住 Ferret。\n1. 按一下「複製指令」。\n2. 貼到終端機中，並輸入你的密碼。\n3. 再試一次。';
  }

  @override
  String get doctorFixCopyFirewallCommand => '複製指令';

  @override
  String get doctorFirewallAllowed =>
      'Windows 防火牆已讓 Ferret 在私人網路上通過。還是看不到嗎？請確認這個網路設為「私人」：「設定」→「網路與網際網路」→ 你的 Wi-Fi。';

  @override
  String get doctorFixAllowFirewall => '允許通過防火牆';

  @override
  String get traySendClipboard => '把剪貼簿傳送給我的裝置';

  @override
  String get trayStillRunningTitle => 'Ferret 仍在執行';

  @override
  String get trayStillRunningBody => '你可以在時鐘旁邊的系統匣中找到它。請從它的選單結束。';

  @override
  String get noticeChannelTransfers => '傳輸';

  @override
  String get noticeChannelIncoming => '來自你的裝置';

  @override
  String get noticeChannelSuggestions => '接續建議';

  @override
  String get noticeChannelFind => '尋找';

  @override
  String get noticeChannelProblems => '連線問題';

  @override
  String get settingsStartAtLoginDenied =>
      '你的桌面環境拒絕了。請在系統設定中允許 Ferret 在背景執行，然後再開啟這個選項。';

  @override
  String get settingsStartAtLogin => '登入時啟動 Ferret';

  @override
  String get settingsStartAtLoginNoTray =>
      '登入時會開啟它的視窗，因為這個桌面環境沒有系統匣。你的裝置會在你需要之前就連線。';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '它會在選單列中啟動，所以你的裝置會在你需要之前就連線。',
        'other': '它會在系統匣中啟動，所以你的裝置會在你需要之前就連線。',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => '說明';

  @override
  String get menuKeyboardShortcuts => '鍵盤快速鍵';

  @override
  String get menuCheckNetwork => '檢查我的網路…';

  @override
  String get menuSponsor => '贊助 Ferret…';

  @override
  String get shortcutsTitle => '鍵盤快速鍵';

  @override
  String get shortcutSections => '所選裝置的各個區段';

  @override
  String get shortcutSidebar => '顯示或隱藏裝置清單';

  @override
  String get shortcutActivityPane => '顯示或隱藏活動窗格';

  @override
  String get shortcutsInWindow => '在視窗中';

  @override
  String get shortcutsAnyApp => '在任何 App 中';

  @override
  String get shortcutRecentClips => '最近複製的內容';

  @override
  String accessTitle(String device) {
    return '$device 可以使用的功能';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$device 只能透過這裡開啟的功能，直接經由你的網路連到$_temp0。關閉其中一項，兩台裝置上都會立即停止。';
  }

  @override
  String accessOffline(String device) {
    return '$device 已離線。你所做的變更，會在它再次使用任何功能之前生效。';
  }

  @override
  String get accessSummaryAll => '全部已開啟';

  @override
  String get accessSummaryNone => '全部已關閉';

  @override
  String accessSummarySome(int off, int total) {
    return '已關閉 $off 項，共 $total 項';
  }

  @override
  String get accessTurnAllOff => '全部關閉';

  @override
  String get accessTurnAllOn => '全部重新開啟';

  @override
  String accessForgetHint(String device) {
    return '全部關閉後，$device 仍保持配對。如果要讓它完全無法連線，請在它頁面底部移除它。';
  }

  @override
  String get accessClipboard => '你複製的內容，雙向';

  @override
  String get accessDrop => '你傳送的檔案和連結，雙向';

  @override
  String get accessNotifications => '手機的通知，以及你傳回的回覆和動作';

  @override
  String get accessMessages => '手機的簡訊和聯絡人姓名，以及你從電腦傳送的簡訊';

  @override
  String get accessCalls => '來電者、最近通話、接聽和撥打電話';

  @override
  String get accessHandoff => '你正在看的頁面或內容，可在另一台裝置上接續';

  @override
  String get accessMedia => '正在播放的內容，以及從另一台裝置播放、暫停和跳過';

  @override
  String get accessMirroring => '顯示手機的螢幕，每次都要等手機同意';

  @override
  String get accessRemoteInput => '移動指標和輸入文字，只有在你允許之後才能使用';

  @override
  String get accessFind => '讓裝置響鈴以便找到它';

  @override
  String get accessActions => '睡眠、重新啟動、關機、音量和你自己的動作，每一項都要在你允許之後才能使用';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$device 正在控制$_temp0';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device 可以看到這個螢幕';
  }

  @override
  String get deviceUpdateThere => '需要較新的 Ferret';

  @override
  String get deviceUpdateHere => '請更新這裡的 Ferret 才能連線';

  @override
  String updateThereTitle(String name) {
    return '請更新 $name 上的 Ferret';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$name 的 Ferret 版本較舊（$version），$_temp0已經無法和它溝通了。請從你安裝它的地方更新，然後開啟一次。它們會自動重新連線。';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '請更新$_temp0上的 Ferret';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$name 的 Ferret 版本較新，$_temp0還無法和它溝通。請更新這裡的 Ferret，它們就會自動重新連線。';
  }

  @override
  String get updateGet => '取得更新';

  @override
  String replaceTitle(String name) {
    return '這是你新的 $name 嗎？';
  }

  @override
  String replaceBody(String old) {
    return '之後就沒有再看到 $old。取代它之後，它會從你所有的裝置中移除，而這一台會保留它的名稱、置頂狀態和可使用的功能。';
  }

  @override
  String get replaceAction => '取代舊的';

  @override
  String get replaceKeepBoth => '兩台都保留';

  @override
  String whatsNewLine(String version) {
    return '已更新到 Ferret $version';
  }

  @override
  String get whatsNewAction => '新功能';

  @override
  String get settingsTipsAgain => '再次顯示提示';

  @override
  String get settingsTipsAgainDetail => 'Ferret 最上方的簡短提示，例如如何跨裝置複製。';

  @override
  String get settingsTipsAgainDone => '提示已恢復，會一次顯示一則。';

  @override
  String get settingsPrivacyPerDevice =>
      '如果要選擇某台裝置可以使用什麼，請開啟那台裝置，並查看「可以使用的功能」。';

  @override
  String get deviceAway => '已連線 · 已鎖定';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '沒有共用的 Wi-Fi 嗎？請開啟 $phone 的熱點，並讓$_temp0連上它。Ferret 可以透過它運作，而且你的裝置之間傳送的內容不會用到行動數據。';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '你的另一台裝置',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '沒有共用的 Wi-Fi 嗎？請開啟你手機的熱點，並讓$_temp0連上它。Ferret 可以透過它運作，而且你的裝置之間傳送的內容不會用到行動數據。';
  }

  @override
  String doctorHotspotHere(String device) {
    return '沒有共用的 Wi-Fi 嗎？請開啟這支手機的熱點，並讓 $device 連上它。Ferret 可以透過它運作，而且你的裝置之間傳送的內容不會用到行動數據。';
  }

  @override
  String webcamRow(String device) {
    return '把 $device 當作網路攝影機';
  }

  @override
  String webcamTitle(String device) {
    return '把 $device 當作網路攝影機';
  }

  @override
  String get webcamIntro =>
      '許多 Android 14 以上版本的 Android 手機，自己就能變成 USB 網路攝影機。不需要 App，也不需要驅動程式。';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '1. 用 USB 傳輸線把 $device 接上$_temp0。\n2. 在 $device 上從頂端往下拉，輕觸 USB 通知。\n3. 選擇「網路攝影機」。\n4. 在你的視訊 App 中，選擇這支手機當作相機。';
  }

  @override
  String webcamMissing(String device) {
    return '清單中沒有「網路攝影機」嗎？表示 $device 還沒有這項功能。從 Pixel 6 開始的 Pixel 手機都有。';
  }

  @override
  String webcamOverWifi(String device) {
    return '沒有傳輸線嗎？「使用 $device 的相機」會透過 Wi-Fi 傳送，並顯示在 Ferret 視窗中。視訊 App 目前還無法從那裡選用。';
  }

  @override
  String batteryLevel(String percent) {
    return '電量 $percent';
  }

  @override
  String batteryCharging(String percent) {
    return '電量 $percent，充電中';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device 的電量剩 $percent%';
  }

  @override
  String get lowBatteryBody => '請盡快接上電源，才能保持連線。';

  @override
  String get settingsLowBattery => '低電量通知';

  @override
  String get settingsLowBatteryBody => '當你的其中一台裝置降到 15% 時，只會通知一次。';

  @override
  String get vpnRow => '外出也能連線';

  @override
  String vpnTitle(String device) {
    return '外出也能連到 $device';
  }

  @override
  String vpnIntro(String device) {
    return '不在同一個 Wi-Fi 上嗎？如果 $device 和這台裝置都連上你自己的 VPN，例如 Tailscale、ZeroTier 或 WireGuard，Ferret 就能在那裡連到它。沒有 Ferret 帳號，也沒有 Ferret 伺服器：VPN 是你自己的。';
  }

  @override
  String vpnSwitch(String device) {
    return '也透過我的 VPN 連到 $device';
  }

  @override
  String get vpnSwitchHint => 'Ferret 每次都會先試你的本機網路。關閉時，它絕不會離開本機網路。';

  @override
  String get vpnReachAt => '連線位址';

  @override
  String get vpnReachAtHint => '100.101.102.103 或 pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => '儲存位址';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device 分享了它的 VPN 位址：$addresses。上面的位址是選填的。';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device 還沒有分享它的 VPN 位址。如果它連上了 VPN，下次連線時就會分享。你也可以在上方輸入它的位址。';
  }

  @override
  String get vpnData =>
      '離開 Wi-Fi 後，透過你的 VPN 傳送的內容，會用到兩端各自連上 VPN 的那一台的行動數據。顯示螢幕用得最多。如果兩台都使用行動數據，VPN 可能會轉送：仍然有加密，只是比較慢。回到同一個 Wi-Fi 後，Ferret 會自動切換過去。';

  @override
  String vpnDataUsed(String megabytes) {
    return '連線後透過你的 VPN 用掉的流量：$megabytes MB';
  }

  @override
  String get vpnSlow => '大型檔案可能會比在家時花更多時間。';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '這會向 $device 要求它的 VPN 位址。$_temp0自己的位址，只會傳給已為它開啟這個開關的裝置。';
  }

  @override
  String get deviceReachedOverVpn => '透過你的 VPN 連線';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret 也會透過你的 VPN 試著連到 $device。請確認兩台裝置的 VPN 都已開啟。';
  }

  @override
  String doctorVpnReachOff(String device) {
    return '不在家嗎？如果 $device 也連上你的 VPN，Ferret 就能在那裡連到它。';
  }

  @override
  String get doctorFixReachOverVpn => '透過我的 VPN 連線';

  @override
  String get iconDropChoose => '選擇裝置';

  @override
  String get iconDropShelf => '放到暫存區';

  @override
  String get iconDropKept => '在暫存區';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在傳送 $count 個檔案給 $name',
      one: '正在傳送給 $name',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => '復原';

  @override
  String get localNetworkTitle => '尋找你的裝置';

  @override
  String get localNetworkBody =>
      'Ferret 會在這個 Wi-Fi 上尋找你自己的裝置，並與它們溝通。Android 會先詢問才允許 App 這麼做，所以 Ferret 需要你同意。任何內容都不會離開你的網路。';

  @override
  String get localNetworkAllow => '允許';

  @override
  String get localNetworkAllowTooltip => '讓 Ferret 連到這個 Wi-Fi 上的裝置';

  @override
  String get localNetworkBlocked =>
      'Android 不會再詢問了。請在「設定」中開啟「權限」，然後選擇「鄰近裝置」，再選擇「允許」。';

  @override
  String get localNetworkOpenSettings => '開啟設定';

  @override
  String get localNetworkOpenSettingsTooltip => '開啟 Android 設定中 Ferret 的頁面';

  @override
  String get doctorLocalNetwork =>
      'Ferret 還不能使用這個 Wi-Fi，所以找不到也連不到你的裝置。Android 會先詢問才允許 App 這麼做。';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret 不能使用這個 Wi-Fi，而且 Android 不會再詢問了。請在「設定」中開啟「權限」，然後選擇「鄰近裝置」，再選擇「允許」。';

  @override
  String get doctorLocalNetworkMac =>
      'macOS 擋住了 Ferret 使用本機網路，所以它找不到也連不到你的裝置。請開啟「系統設定」，選擇「隱私權和安全性」，再選擇「本機網路」，然後開啟 Ferret。';

  @override
  String get doctorFixAllowLocalNetwork => '允許使用這個 Wi-Fi';

  @override
  String get localNetworkAskTitle => '在這個 Wi-Fi 上尋找你的裝置';

  @override
  String get localNetworkAskBody => 'Ferret 會在這個 Wi-Fi 上尋找你的裝置。iOS 只會詢問一次。';

  @override
  String get localNetworkAskDetail => '任何內容都不會離開你的網路，而且 Ferret 只在開啟時才會尋找。';

  @override
  String get localNetworkAskContinue => '繼續';

  @override
  String get localNetworkAskNotNow => '稍後再說';

  @override
  String get localNetworkDeniedTitle => '已對 Ferret 關閉「本機網路」';

  @override
  String get localNetworkDeniedBody =>
      '所以 Ferret 找不到也連不到你的裝置。請在「設定」中開啟 Ferret，然後開啟「本機網路」。';

  @override
  String get doctorLocalNetworkIphone =>
      '已對 Ferret 關閉「本機網路」，所以它找不到也連不到你的裝置。請在「設定」中開啟 Ferret，然後開啟「本機網路」。';

  @override
  String doctorVpnRoute(String name, String device) {
    return '你的 VPN（$name）接管了所有流量，連要傳到近在這裡的 $device 也不例外，所以 Ferret 連不到它。請在 VPN App 中允許本機網路存取（通常稱為「允許區域網路存取」）。如果是公司的電腦，請向你的 IT 團隊申請。';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows 沒有新增防火牆規則。這需要系統管理員權限。如果是公司的電腦，請 IT 團隊在私人網路上允許 Ferret：TCP 47640 和 47642–47649，UDP 47641 和 5353。';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows 把這個網路視為「公用」，所以會讓這台電腦對你的其他裝置隱藏。在咖啡廳這樣很好。在家裡或公司：\n1. 按一下「開啟網路設定」，再按「內容」。\n2. 選擇「私人網路」。\n3. 再試一次。';

  @override
  String get doctorFirewallBlocked =>
      '有一條 Windows 防火牆規則擋住了 Ferret。當有人對 Windows 詢問網路存取的問題按下「取消」時，Windows 就會新增這條規則。\n1. 按一下「允許通過防火牆」，Windows 詢問時選擇「是」。\n2. 再試一次。';

  @override
  String get doctorFixOpenNetworkSettings => '開啟網路設定';

  @override
  String get bootStarting => '正在啟動 Ferret…';

  @override
  String get bootFailedTitle => 'Ferret 無法啟動';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'linux': '這台電腦',
        'other': '這台裝置',
      },
    );
    return '它在準備時發生了問題。請再試一次。如果一直發生，請重新啟動$_temp0。';
  }

  @override
  String get bootRetry => '再試一次';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0現在是一台新裝置';
  }

  @override
  String movedBody(String names) {
    return 'Ferret 是從另一台電腦帶過來的。為了避免你的裝置把兩者搞混，請重新配對：$names。';
  }

  @override
  String get movedReplaceHint => '舊的已經不在了嗎？每台裝置之後都會提供「取代舊的」，並保留它的設定。';

  @override
  String get movedDismiss => '知道了';

  @override
  String get doctorWsl =>
      'Ferret 在這裡是在 WSL 中執行。即使其他一切看起來都正常，WSL 的網路仍會讓你的裝置彼此找不到。請從你的另一台裝置配對，或在 WSL 中開啟鏡像網路模式。';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return '已連線 · $feature：$reason';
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
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'phone': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0也叫 $name。請重新命名來區分它們。';
  }

  @override
  String get activityClear => '清除';

  @override
  String get activityUndo => '復原';

  @override
  String get activityClearHint => '移除所有已結束的項目。進行中的通話和傳輸會保留。';

  @override
  String get settingsActivityShow => '顯示活動';

  @override
  String get settingsActivityShowBody =>
      '你的裝置最近發生了什麼，顯示在裝置下方。關閉後，只顯示正在進行的項目，例如傳輸。';

  @override
  String get lockTitle => 'Ferret 已鎖定';

  @override
  String get lockBody => '輸入你的 Ferret PIN 碼。';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '從選單列打開 Ferret 即可解鎖。',
        'other': '從系統匣打開 Ferret 即可解鎖。',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN 碼';

  @override
  String get lockKeypadDelete => '刪除';

  @override
  String get lockUnlock => '解鎖';

  @override
  String get lockUnlocking => '正在解鎖…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN 碼錯誤。再錯 $count 次就需要等待。',
      one: 'PIN 碼錯誤。再錯 1 次就需要等待。',
      zero: 'PIN 碼錯誤。',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return '嘗試次數過多。請在 $time 後再試一次。';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '嘗試次數過多。請在 $seconds 秒後再試一次。',
      one: '嘗試次數過多。請在 1 秒後再試一次。',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '嘗試次數過多。請在 $minutes 分鐘後再試一次。',
      one: '嘗試次數過多。請在 1 分鐘後再試一次。',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => '立即鎖定';

  @override
  String get menuUnlock => '解鎖 Ferret';

  @override
  String get lockedNoticeTitle => '有新內容';

  @override
  String get lockedNoticeBody => '解鎖 Ferret 即可查看。';

  @override
  String get appLockSection => '隱私權';

  @override
  String get appLockTitle => '使用 PIN 碼鎖定 Ferret';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': '拿到你手機的人',
        'iOS': '拿到你裝置的人',
        'other': '坐到你桌前的人',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': '只有手機本身的剪貼簿仍可傳送。',
        'iOS': '只有裝置本身的剪貼簿仍可傳送。',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': '手機的螢幕鎖定',
        'iOS': '你的密碼',
        'macOS': '你的 Mac 密碼',
        'windows': '你的 Windows 登入',
        'other': '你的電腦密碼',
      },
    );
    return 'Ferret 會在啟動時和每次鎖定時要求輸入它自己的 PIN 碼，這樣$_temp0就無法查看或傳送任何內容。$_temp1它和$_temp2是分開的。';
  }

  @override
  String get appLockChange => '更改 PIN 碼';

  @override
  String get appLockPinSaved => 'PIN 碼已儲存';

  @override
  String get appLockPinChanged => 'PIN 碼已更改';

  @override
  String get appLockHidden => '隱藏時鎖定';

  @override
  String get appLockHiddenTooltip => 'Ferret 隱藏多久後會鎖定';

  @override
  String get appLockNever => '永不';

  @override
  String get appLockRightAway => '立即';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => '設定 PIN 碼';

  @override
  String get pinChooseBody => '4 到 6 位數字，只用於 Ferret。';

  @override
  String get pinAgainTitle => '再次輸入 PIN 碼';

  @override
  String get pinMismatch => '兩次輸入的 PIN 碼不一致。請重新設定。';

  @override
  String get pinFormat => '請使用 4 到 6 位數字。';

  @override
  String get pinCurrentTitle => '輸入目前的 PIN 碼';

  @override
  String get pinNewTitle => '設定新的 PIN 碼';

  @override
  String get pinOffTitle => '輸入 PIN 碼以關閉鎖定';

  @override
  String get pinNext => '下一步';

  @override
  String get pinSave => '儲存';

  @override
  String get pinSaveFailed => '無法儲存 PIN 碼。請再試一次。';

  @override
  String get lockForgot => '忘記 PIN 碼？';

  @override
  String get lockBroken => '無法讀取 Ferret 的 PIN 碼。使用「忘記 PIN 碼？」重新開始。';

  @override
  String get lockStoreUnavailable => 'Ferret 暫時無法讀取你的 PIN 碼。';

  @override
  String get lockTryAgain => '再試一次';

  @override
  String get lockStoreError => '無法檢查 PIN 碼。請再試一次。';

  @override
  String get forgotStartOverFailed => '無法重新開始。請再試一次。';

  @override
  String get forgotTitle => '移除所有裝置並重新開始';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': '這支手機',
        'iOS': '這台裝置',
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '附近沒有手機或平板？重新開始吧。Ferret 會移除所有配對的裝置，並清除$_temp0上的簡訊、通知、剪貼簿記錄、活動和暫存區。名稱和設定會保留。之後再重新配對你的裝置。';
  }

  @override
  String get forgotAction => '重新開始';

  @override
  String get forgotStarting => '正在重新開始…';

  @override
  String get forgotConfirmTitle => '要移除所有裝置嗎？';

  @override
  String get forgotConfirmBody =>
      '會取消所有裝置的配對，並清除這裡的簡訊、通知、剪貼簿記錄、活動和暫存區。這個動作無法復原。';

  @override
  String get forgotPageTitle => '忘記 PIN 碼了嗎？';

  @override
  String get resetApproveBody =>
      '在你的手機或平板上核准後，這裡的 PIN 碼就會移除。你的裝置和 Ferret 保存的所有內容都會保留。';

  @override
  String get forgotNoApprover => '在已配對的手機或平板上打開 Ferret，在那裡核准。';

  @override
  String resetApproveOn(String device) {
    return '在 $device 上核准';
  }

  @override
  String resetWaiting(String device) {
    return '查看 $device，然後點一下「核准」。';
  }

  @override
  String resetExpiresIn(String time) {
    return '$time 後過期';
  }

  @override
  String resetDeclined(String device) {
    return '$device 拒絕了。';
  }

  @override
  String resetExpired(String device) {
    return '$device 沒有及時回應。';
  }

  @override
  String resetUnreachable(String device) {
    return '$device 未連線。';
  }

  @override
  String resetCoolingDown(String time) {
    return '請在 $time 後再試一次。';
  }

  @override
  String get resetChooseBody => 'Ferret 已解鎖。設定新的 PIN 碼，或取消以維持鎖定關閉。';

  @override
  String get resetLockOff => 'PIN 碼重置後，鎖定已關閉。請在設定中重新開啟。';

  @override
  String resetAskTitle(String device) {
    return '要重設 $device 上的 Ferret PIN 碼嗎？';
  }

  @override
  String get resetAskBody => '那邊有人說忘記了 Ferret 的 PIN 碼。只有是你本人時才核准。';

  @override
  String get resetApprove => '核准';

  @override
  String get resetDecline => '拒絕';

  @override
  String resetNoticeTitle(String device) {
    return '$device 要求重設 Ferret PIN 碼';
  }

  @override
  String get resetNoticeBody => '開啟 Ferret 來回應。';

  @override
  String resetDoneNotice(String device) {
    return '$device 上的 Ferret 已解鎖';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID ',
        'faceId': 'Face ID ',
        'hello': 'Windows Hello ',
        'other': '臉孔或指紋',
      },
    );
    return '使用$_temp0解鎖';
  }

  @override
  String get appLockBiometricsBody => 'PIN 碼也一直可以使用。Ferret 啟動後，會先要求輸入一次 PIN 碼。';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': ' Touch ID',
        'faceId': ' Face ID',
        'hello': ' Windows Hello',
        'other': '臉孔或指紋',
      },
    );
    return '使用$_temp0';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID ',
        'faceId': 'Face ID ',
        'hello': 'Windows Hello ',
        'other': '臉孔或指紋',
      },
    );
    return '輸入一次 PIN 碼後，$_temp0就能再次使用。';
  }

  @override
  String get biometricReason => '解鎖 Ferret';

  @override
  String resetAuthReason(String device) {
    return '核准解鎖 $device 上的 Ferret';
  }

  @override
  String get resetPinTitle => '輸入這台裝置的 Ferret PIN 碼以核准';

  @override
  String get resetCannotTitle => '先設定鎖定';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '平板電腦',
        'other': '手機',
      },
    );
    return '要核准，這台$_temp0需要設定 Ferret PIN 碼或它自己的螢幕鎖定，這樣只有你能同意。';
  }

  @override
  String get resetCannotOk => '好';

  @override
  String resetTooOften(String device) {
    return '$device 要求重設 Ferret PIN 碼的次數太多了。它的要求要先等一會兒。';
  }

  @override
  String get appLockHelloPin => '你的 Windows Hello PIN 碼也可以用。';
}
