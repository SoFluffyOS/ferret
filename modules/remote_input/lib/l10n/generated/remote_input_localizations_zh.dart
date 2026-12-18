// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class RemoteInputLocalizationsZh extends RemoteInputLocalizations {
  RemoteInputLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '控制';

  @override
  String get useAsTouchpad => '控制';

  @override
  String get back => '返回';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 控制$_temp0吗？';
  }

  @override
  String consentBody(String device) {
    return '在你停止之前，$device 可以在这里移动指针、点击和输入。整个过程你都能看到。';
  }

  @override
  String get allowOnce => '允许一次';

  @override
  String get allowAlways => '始终允许';

  @override
  String get dontAllow => '不允许';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return '从 $time 开始。它可以移动指针和输入。';
  }

  @override
  String get stop => '停止控制';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 正在控制$_temp0';
  }

  @override
  String get activityStop => '停止';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 控制过$_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
      zero: '不到 1 分钟',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '点按“停止控制”，即可夺回$_temp0。';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 暂时无法控制$_temp0';
  }

  @override
  String permissionBody(String device) {
    return '请在“无障碍”设置中允许 Ferret，然后在 $device 上重试。';
  }

  @override
  String get openSettings => '打开设置';

  @override
  String get dismiss => '关闭';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
      zero: '不到 1 分钟',
    );
    return '$time，$device 控制了$_temp0 $_temp1';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许我的设备控制$_temp0';
  }

  @override
  String get settingsEnabledBody => '手机可以变成触控板和键盘，另一台电脑也可以借出它自己的。每次都会先问你。';

  @override
  String get statusReadyQuartz => '已打开。使用无障碍权限。';

  @override
  String get statusReadySendInput => '已打开。无法控制以管理员身份运行的应用。';

  @override
  String get statusReadyUinput => '已打开。使用虚拟输入设备。';

  @override
  String get statusReadyXdotool => '已打开。使用 xdotool，仅适用于 X11。';

  @override
  String get statusReadyYdotool => '已打开。使用 ydotool。';

  @override
  String get statusNeedsPermission => '无障碍权限已关闭';

  @override
  String get statusNeedsPermissionBody =>
      'macOS 会先询问，才允许应用移动指针或输入。请在列表中打开 Ferret，然后回来。开关是灰色的？如果是工作用的 Mac，需要由你的 IT 团队决定。';

  @override
  String get allowAccess => '允许访问';

  @override
  String get statusNoLinuxBackend => '暂时无法控制这台电脑';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret 需要 /dev/uinput 的写入权限，或者 xdotool（X11）、ydotool（Wayland）。请用包管理器安装其中一个，然后再检查一次。';

  @override
  String get statusYdotoolNotRunning => '已安装 ydotool，但它的服务没有运行';

  @override
  String get statusYdotoolNotRunningBody => '请启动 ydotoold 服务，然后再检查一次。';

  @override
  String get statusFailed => '还没有检查';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return 'Ferret 还不知道能否控制$_temp0。请再检查一次。';
  }

  @override
  String get checkAgain => '再检查一次';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '如果想让某部手机或某台电脑不用询问就能控制$_temp0，请在“主页”中打开它。';
  }

  @override
  String get settingsHostTitle => '指针和键盘';

  @override
  String get settingsTouchpadTitle => '触控板';

  @override
  String get summaryOn => '已打开';

  @override
  String get summaryOff => '已关闭';

  @override
  String get summaryNeedsAccess => '需要权限';

  @override
  String get summaryUnavailable => '暂不可用';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '不用询问就能控制$_temp0';
  }

  @override
  String get permissionAlwaysDetail => '你依然全程看得到，还可以随时点“停止控制”。';

  @override
  String get permissionAlwaysOff => '控制已关闭。请在“设置”→“控制”中打开。';

  @override
  String get settingsHistoryTitle => '谁控制过';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '还没有设备控制过$_temp0。';
  }

  @override
  String get clearHistory => '清除记录';

  @override
  String get settingsSpeed => '触控板速度';

  @override
  String get settingsSpeedBody => '手指移动同样的距离，指针移动多远。';

  @override
  String get settingsNaturalScroll => '自然滚动';

  @override
  String get settingsNaturalScrollBody => '两指向上移动，页面向下滚动，和手机屏幕一样。';

  @override
  String requesting(String device) {
    return '正在询问 $device…';
  }

  @override
  String waitingTitle(String device) {
    return '正在等待 $device';
  }

  @override
  String waitingBody(String device) {
    return '在 $device 上：点按“允许一次”。选择“始终允许”后就不会再询问。';
  }

  @override
  String get cancel => '取消';

  @override
  String get touchpadHint => '单指移动。轻点是点击，按住是右键点击。双指滚动。轻点后再滑动即可拖动。';

  @override
  String get leftButton => '左键点击';

  @override
  String get rightButton => '右键点击';

  @override
  String get keyboardHint => '在这里输入';

  @override
  String get showKeyboard => '键盘';

  @override
  String get hideKeyboard => '隐藏键盘';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => '回车';

  @override
  String get keyBackspace => '退格';

  @override
  String get keyLeft => '左';

  @override
  String get keyRight => '右';

  @override
  String get keyUp => '上';

  @override
  String get keyDown => '下';

  @override
  String get mediaPrevious => '上一个';

  @override
  String get mediaPlayPause => '播放或暂停';

  @override
  String get mediaNext => '下一个';

  @override
  String get volumeDown => '调低音量';

  @override
  String get volumeMute => '静音';

  @override
  String get volumeUp => '调高音量';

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
    return '$device 拒绝了。';
  }

  @override
  String deniedTimeout(String device) {
    return '$device 上没有人回应。';
  }

  @override
  String deniedBusy(String device) {
    return '另一台设备正在控制 $device。';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device 需要先获得无障碍权限。请在 $device 上：打开 Ferret 并允许。',
        'linux':
            '$device 需要先获得 /dev/uinput 的写入权限，或者 xdotool、ydotool。请在 $device 上：打开 Ferret →“设置”→“控制”，查看需要什么。',
        'other':
            '$device 需要先获得移动指针和输入的权限。请在 $device 上：打开 Ferret →“设置”→“控制”，然后点击“允许访问”。',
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
            '暂时无法控制 $device。它需要 /dev/uinput 的写入权限，或者 xdotool、ydotool。请在 $device 上：打开 Ferret →“设置”→“控制”，查看是哪一个。',
        'other': '暂时无法控制 $device。请在 $device 上：打开 Ferret →“设置”→“控制”，查看原因。',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return '$device 上的控制已关闭。请在 $device 上：打开 Ferret →“设置”→“控制”，然后打开它。';
  }

  @override
  String deniedVersion(String device) {
    return '$device 上的 Ferret 版本较旧。请先更新 $device 上的 Ferret，然后重试。';
  }

  @override
  String stoppedOnHost(String device) {
    return '有人在 $device 上停止了控制。';
  }

  @override
  String get stoppedIdle => '长时间没有输入，已停止。';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$device 不再允许$_temp0控制它。';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device 无法再移动指针或输入。请在 $device 上：检查无障碍权限。',
        'linux':
            '$device 无法再移动指针或输入。请在 $device 上：打开 Ferret →“设置”→“控制”，检查 /dev/uinput、xdotool 或 ydotool。',
        'other': '$device 无法再移动指针或输入。请在 $device 上：打开 Ferret →“设置”→“控制”，查看原因。',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return '与 $device 的连接断开了。';
  }

  @override
  String unreachable(String device) {
    return '$device 没有回应。请在 $device 上：打开 Ferret。';
  }

  @override
  String get tryAgain => '重试';

  @override
  String healthAsksFirst(String device) {
    return '先在 $device 上询问';
  }

  @override
  String healthAlways(String device) {
    return '已在 $device 上设为不用询问';
  }

  @override
  String healthControlling(String device) {
    return '正在控制 $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '在 $device 上：打开 Ferret →“设置”→“控制”，然后点击“允许访问”。';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return '在 $device 上：打开 Ferret →“设置”→“控制”，查看需要什么。';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在 $device 上：打开 Ferret →“设置”→“控制”，然后打开“允许我的设备控制$_temp0”。';
  }

  @override
  String healthVersion(String device) {
    return '$device 上的 Ferret 需要更新';
  }

  @override
  String healthVersionHelp(String device) {
    return '在 $device 上：更新 Ferret。';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device 上次没有回应';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return '在 $device 上：打开 Ferret。';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '控制$_temp0前会先询问';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '不用询问就能控制$_temp0';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '正在控制$_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0上已关闭';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '打开“设置”→“控制”，然后打开“允许我的设备控制$_temp0”。';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac 需要无障碍权限',
        'windows': '这台电脑需要权限',
        'other': '这台电脑需要权限',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp => '打开“设置”→“控制”，然后点击“允许访问”。';

  @override
  String get healthHostUnavailable => '暂时无法控制';

  @override
  String get healthHostUnavailableHelp => '打开“设置”→“控制”，查看需要什么。';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device 需要无障碍权限',
        'linux': '$device 需要 uinput、xdotool 或 ydotool',
        'other': '$device 需要权限',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '无法控制 $device';
  }

  @override
  String healthTurnedOff(String device) {
    return '$device 上已关闭';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 锁定$_temp0吗？';
  }

  @override
  String lockConsentBody(String device) {
    return '$device 请求立即锁屏。选择“始终允许”，下次会直接锁定。';
  }

  @override
  String lockDevice(String device) {
    return '锁定 $device';
  }

  @override
  String get lockShort => '锁屏';

  @override
  String lockAsking(String device) {
    return '正在锁定 $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return '如果它询问，请在 $device 上回答。';
  }

  @override
  String lockLocked(String device) {
    return '已锁定 $device';
  }

  @override
  String lockDenied(String device) {
    return '$device 拒绝了锁定';
  }

  @override
  String lockTimedOut(String device) {
    return '$device 没有回应';
  }

  @override
  String get lockTimedOutDetail => '没有人及时在它上面同意，或者它已离线。';

  @override
  String lockBusy(String device) {
    return '$device 正在询问另一台设备';
  }

  @override
  String lockTurnedOff(String device) {
    return '$device 上的控制已关闭';
  }

  @override
  String get lockTurnedOffDetail => '请在那台设备的“设置”→“控制”中打开。';

  @override
  String lockFailed(String device) {
    return '$device 无法锁定';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '不用询问就能锁定$_temp0';
  }

  @override
  String get permissionLockDetail => '从手机锁定，这里不会再询问。';

  @override
  String presentOn(String device) {
    return '在 $device 上演示';
  }

  @override
  String get presentShort => '演示';

  @override
  String get presentTitle => '演示';

  @override
  String get presentNext => '下一页';

  @override
  String get presentPrevious => '上一页';

  @override
  String get presentBlackScreen => '黑屏';

  @override
  String get presentShowSlides => '显示幻灯片';

  @override
  String get presentTimerHint => '计时从第一张幻灯片开始';

  @override
  String get presentRestartTimer => '点按时间即可重新开始';

  @override
  String get presentWorksWith =>
      '像翻页笔一样，可在全屏模式下用于 PowerPoint、Keynote、Google Slides 和 PDF。';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许 $device 用它的键盘和鼠标使用$_temp0吗？';
  }

  @override
  String screenConsentBody(String device) {
    return '当你在 $device 上切换过来后，在你停止之前，它的键盘和鼠标可以在这里移动指针、点击和输入。整个过程你都能看到。';
  }

  @override
  String get settingsScreenTitle => '共用一套键盘和鼠标';

  @override
  String get shortcutScreenNext => '把键盘和鼠标切到下一台电脑';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '把键盘和鼠标切回$_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac 的',
        'windows': '这台电脑的',
        'other': '这台电脑的',
      },
    );
    return '在我的其他电脑上使用$_temp0键盘和鼠标';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next 会把它们送到下一台已连接的电脑，$home 会把它们带回来。每台电脑第一次都会询问。';
  }

  @override
  String get settingsScreenSwapMac => '在 PC 或 Linux 电脑上 ⌘ 当作 Ctrl';

  @override
  String get settingsScreenSwapPc => '在 Mac 上 Ctrl 当作 ⌘';

  @override
  String get settingsScreenSwapBody =>
      '两边的复制和粘贴用法一样。如果已在 macOS 设置中互换了 Ctrl 和 ⌘，请关闭此项。';

  @override
  String settingsScreenNext(String names, String next) {
    return '已打开。$next 会切到 $names。';
  }

  @override
  String get settingsScreenNoTarget => '已打开。暂时没有可切换的电脑：请在你的另一台电脑上打开 Ferret。';

  @override
  String get settingsScreenAccess => '需要“输入监控”和“无障碍”权限';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac 的',
        'windows': '这台电脑的',
        'other': '这台电脑的',
      },
    );
    return '这样当$_temp0按键和指针在另一台电脑上时，Ferret 才能接管它们。如果两项都允许后这里仍然提示，请退出并重新打开 Ferret。';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return '有其他应用占用了 $next 或 $home，Ferret 收不到这两个按键。';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next 切到下一台电脑，$home 切回这里';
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
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在$_temp0上按 $next，会把它的键盘和鼠标送到下一台已连接的电脑，顺序按名称排列。继续按，直到切到 $device。$home 会把它们带回来。$device 第一次会询问。';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac 的',
        'windows': '这台电脑的',
        'other': '这台电脑的',
      },
    );
    return '打开“设置”→“控制”，然后打开“在我的其他电脑上使用$_temp0键盘和鼠标”。';
  }

  @override
  String activityScreenAway(String device) {
    return '键盘和鼠标在 $device 上';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home 可以带回来';
  }

  @override
  String activityScreenAsking(String device) {
    return '正在等待 $device 允许使用你的键盘和鼠标';
  }

  @override
  String get screenBringBack => '切回来';

  @override
  String get screenNoComputer => '没有可切换的电脑';

  @override
  String get screenNoComputerBody => '请先用 Ferret 连接一台 Mac、PC 或 Linux 电脑。';

  @override
  String get screenNeedsAccess => 'Ferret 需要两项权限';

  @override
  String get screenNeedsAccessBody =>
      '请在“系统设置”→“隐私和安全”中允许“输入监控”和“无障碍”，然后再按一次 ⌃⌥→。开关是灰色的？如果是工作用的 Mac，需要由你的 IT 团队决定。';

  @override
  String get settingsScreenAccessLinux => '需要读取键盘和鼠标';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret 从 /dev/input 读取它们，这需要 input 组。在终端中运行 sudo usermod -aG input \$USER，然后注销并重新登录。';

  @override
  String get screenNeedsAccessLinux => 'Ferret 无法读取键盘和鼠标';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return '在终端中运行 sudo usermod -aG input \$USER，注销并重新登录，然后再次按 $next。';
  }

  @override
  String get screenSecureInput => '有密码输入框处于打开状态';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '请先完成或关闭它，然后再按一次 ⌃⌥→。它打开时，macOS 不让 Ferret 看到你的输入，所以按键会留在$_temp0上。';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app 占用了你的按键';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return '请退出 $app 或关闭它的密码输入框，然后再按一次 ⌃⌥→。它打开了 macOS 的安全输入，导致 Ferret 看不到你的输入。';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac 的',
        'windows': '这台电脑的',
        'other': '这台电脑的',
      },
    );
    return '无法接管$_temp0键盘和鼠标';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '你的键盘和鼠标已回到$_temp0。';
  }

  @override
  String screenDenied(String device) {
    return '$device 没有接受你的键盘和鼠标';
  }

  @override
  String screenLost(String device) {
    return '已与 $device 断开';
  }

  @override
  String screenStopped(String device) {
    return '$device 停止了';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip => '在我们的测试中可用，但还没在足够多的真实设备上试过';

  @override
  String inBeta(String text) {
    return '$text（Beta）';
  }

  @override
  String controlWithTouchpad(String device) {
    return '用触控板和键盘控制 $device';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class RemoteInputLocalizationsZhHant extends RemoteInputLocalizationsZh {
  RemoteInputLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '控制';

  @override
  String get useAsTouchpad => '控制';

  @override
  String get back => '返回';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」控制$_temp0嗎？';
  }

  @override
  String consentBody(String device) {
    return '在你停止之前，$device 可以在這裡移動指標、按一下和輸入文字。整段期間你都看得到。';
  }

  @override
  String get allowOnce => '允許一次';

  @override
  String get allowAlways => '一律允許';

  @override
  String get dontAllow => '不允許';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return '從 $time 開始。它可以移動指標和輸入文字。';
  }

  @override
  String get stop => '停止控制';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$device 正在控制$_temp0';
  }

  @override
  String get activityStop => '停止';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$device 控制過$_temp0';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
      zero: '不到 1 分鐘',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '輕觸「停止控制」，就能拿回$_temp0。';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$device 還不能控制$_temp0';
  }

  @override
  String permissionBody(String device) {
    return '請在輔助使用設定中允許 Ferret，然後在 $device 上再試一次。';
  }

  @override
  String get openSettings => '開啟設定';

  @override
  String get dismiss => '關閉';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
      zero: '不到 1 分鐘',
    );
    return '$device 在 $time 控制了$_temp0，共 $_temp1';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '讓我的裝置控制$_temp0';
  }

  @override
  String get settingsEnabledBody => '手機可以變成觸控板和鍵盤，另一台電腦也可以借出自己的。每一台都會先詢問你。';

  @override
  String get statusReadyQuartz => '已開啟。使用輔助使用權限。';

  @override
  String get statusReadySendInput => '已開啟。以系統管理員身分執行的 App 無法控制。';

  @override
  String get statusReadyUinput => '已開啟。使用虛擬輸入裝置。';

  @override
  String get statusReadyXdotool => '已開啟。使用 xdotool，僅支援 X11。';

  @override
  String get statusReadyYdotool => '已開啟。使用 ydotool。';

  @override
  String get statusNeedsPermission => '輔助使用權限未開啟';

  @override
  String get statusNeedsPermissionBody =>
      'macOS 會先詢問，才允許 App 移動指標或輸入文字。請在清單中開啟 Ferret，再回來。開關是灰色的？如果是公司的 Mac，由你的 IT 團隊決定。';

  @override
  String get allowAccess => '允許存取';

  @override
  String get statusNoLinuxBackend => '這台電腦還不能被控制';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret 需要 /dev/uinput 的寫入權限，或 xdotool (X11) 或 ydotool (Wayland)。請用套件管理員安裝其中一個，再檢查一次。';

  @override
  String get statusYdotoolNotRunning => '已安裝 ydotool，但它的服務沒有執行';

  @override
  String get statusYdotoolNotRunningBody => '請啟動 ydotoold 服務，再檢查一次。';

  @override
  String get statusFailed => '尚未檢查';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return 'Ferret 還不知道能不能控制$_temp0。請再檢查一次。';
  }

  @override
  String get checkAgain => '再檢查一次';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '如果要讓某支手機或某台電腦不用詢問就能控制$_temp0，請從首頁開啟該裝置。';
  }

  @override
  String get settingsHostTitle => '指標和鍵盤';

  @override
  String get settingsTouchpadTitle => '觸控板';

  @override
  String get summaryOn => '已開啟';

  @override
  String get summaryOff => '已關閉';

  @override
  String get summaryNeedsAccess => '需要權限';

  @override
  String get summaryUnavailable => '尚無法使用';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '不用詢問就能控制$_temp0';
  }

  @override
  String get permissionAlwaysDetail => '你還是隨時看得到，也可以按「停止控制」。';

  @override
  String get permissionAlwaysOff => '控制已關閉。請在「設定」→「控制」中開啟。';

  @override
  String get settingsHistoryTitle => '誰控制過';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '還沒有裝置控制過$_temp0。';
  }

  @override
  String get clearHistory => '清除紀錄';

  @override
  String get settingsSpeed => '觸控板速度';

  @override
  String get settingsSpeedBody => '手指移動相同距離時，指標移動多遠。';

  @override
  String get settingsNaturalScroll => '自然捲動';

  @override
  String get settingsNaturalScrollBody => '兩指向上滑就是向下捲動，和手機螢幕一樣。';

  @override
  String requesting(String device) {
    return '正在詢問 $device…';
  }

  @override
  String waitingTitle(String device) {
    return '等待 $device';
  }

  @override
  String waitingBody(String device) {
    return '在 $device 上：按一下「允許一次」。選擇「一律允許」就不會再詢問。';
  }

  @override
  String get cancel => '取消';

  @override
  String get touchpadHint => '一指移動。輕點是按一下，按住是按右鍵。兩指捲動。輕點後滑動可拖曳。';

  @override
  String get leftButton => '按左鍵';

  @override
  String get rightButton => '按右鍵';

  @override
  String get keyboardHint => '在這裡輸入';

  @override
  String get showKeyboard => '鍵盤';

  @override
  String get hideKeyboard => '隱藏鍵盤';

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
  String get mediaPrevious => '上一首';

  @override
  String get mediaPlayPause => '播放或暫停';

  @override
  String get mediaNext => '下一首';

  @override
  String get volumeDown => '調低音量';

  @override
  String get volumeMute => '靜音';

  @override
  String get volumeUp => '調高音量';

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
    return '$device 拒絕了。';
  }

  @override
  String deniedTimeout(String device) {
    return '$device 上沒有人回應。';
  }

  @override
  String deniedBusy(String device) {
    return '$device 目前正被另一台裝置控制。';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device 需要先取得輔助使用權限。請在 $device 上開啟 Ferret 並允許。',
        'linux':
            '$device 需要先取得 /dev/uinput 的寫入權限，或 xdotool、ydotool。請在 $device 上開啟 Ferret →「設定」→「控制」，看看需要什麼。',
        'other':
            '$device 需要先取得移動指標和輸入文字的權限。請在 $device 上開啟 Ferret →「設定」→「控制」，然後按一下「允許存取」。',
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
            '$device 還不能被控制。它需要 /dev/uinput 的寫入權限，或 xdotool、ydotool。請在 $device 上開啟 Ferret →「設定」→「控制」，看看是哪一個。',
        'other': '$device 還不能被控制。請在 $device 上開啟 Ferret →「設定」→「控制」，看看原因。',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return '$device 上的控制已關閉。請在 $device 上開啟 Ferret →「設定」→「控制」並開啟。';
  }

  @override
  String deniedVersion(String device) {
    return '$device 上的 Ferret 版本較舊。請先更新 $device 上的 Ferret，再試一次。';
  }

  @override
  String stoppedOnHost(String device) {
    return '有人在 $device 上停止了。';
  }

  @override
  String get stoppedIdle => '太久沒有輸入，已停止。';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$device 不再讓$_temp0控制它。';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device 無法再移動指標或輸入文字。請在 $device 上檢查輔助使用權限。',
        'linux':
            '$device 無法再移動指標或輸入文字。請在 $device 上開啟 Ferret →「設定」→「控制」，檢查 /dev/uinput、xdotool 或 ydotool。',
        'other': '$device 無法再移動指標或輸入文字。請在 $device 上開啟 Ferret →「設定」→「控制」，看看原因。',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return '與 $device 的連線中斷了。';
  }

  @override
  String unreachable(String device) {
    return '$device 沒有回應。請在 $device 上開啟 Ferret。';
  }

  @override
  String get tryAgain => '再試一次';

  @override
  String healthAsksFirst(String device) {
    return '會先在 $device 上詢問';
  }

  @override
  String healthAlways(String device) {
    return '已允許在 $device 上不用詢問';
  }

  @override
  String healthControlling(String device) {
    return '正在控制 $device';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '請在 $device 上開啟 Ferret →「設定」→「控制」，然後按一下「允許存取」。';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return '請在 $device 上開啟 Ferret →「設定」→「控制」，看看需要什麼。';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在 $device 上開啟 Ferret →「設定」→「控制」，然後開啟「讓我的裝置控制$_temp0」。';
  }

  @override
  String healthVersion(String device) {
    return '$device 上的 Ferret 需要更新';
  }

  @override
  String healthVersionHelp(String device) {
    return '請更新 $device 上的 Ferret。';
  }

  @override
  String healthNotAnswering(String device) {
    return '$device 上次沒有回應';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return '請在 $device 上開啟 Ferret。';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '控制$_temp0前會先詢問';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '可以不用詢問就控制$_temp0';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '正在控制$_temp0';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$_temp0上已關閉';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請開啟「設定」→「控制」，然後開啟「讓我的裝置控制$_temp0」。';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac 需要輔助使用權限',
        'windows': '這台電腦需要權限',
        'other': '這台電腦需要權限',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp => '請開啟「設定」→「控制」，然後按一下「允許存取」。';

  @override
  String get healthHostUnavailable => '還不能被控制';

  @override
  String get healthHostUnavailableHelp => '請開啟「設定」→「控制」，看看需要什麼。';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device 需要輔助使用權限',
        'linux': '$device 需要 uinput、xdotool 或 ydotool',
        'other': '$device 需要權限',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device 無法被控制';
  }

  @override
  String healthTurnedOff(String device) {
    return '$device 上已關閉';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」鎖定$_temp0嗎？';
  }

  @override
  String lockConsentBody(String device) {
    return '$device 要求立即鎖定螢幕。選擇「一律允許」，下次就會直接鎖定。';
  }

  @override
  String lockDevice(String device) {
    return '鎖定 $device';
  }

  @override
  String get lockShort => '鎖定';

  @override
  String lockAsking(String device) {
    return '正在鎖定 $device…';
  }

  @override
  String lockAskingDetail(String device) {
    return '如果它詢問，請在 $device 上回答。';
  }

  @override
  String lockLocked(String device) {
    return '已鎖定 $device';
  }

  @override
  String lockDenied(String device) {
    return '$device 拒絕鎖定';
  }

  @override
  String lockTimedOut(String device) {
    return '$device 沒有回應';
  }

  @override
  String get lockTimedOutDetail => '沒有人及時在上面按同意，或是它已離線。';

  @override
  String lockBusy(String device) {
    return '$device 正在詢問另一台裝置';
  }

  @override
  String lockTurnedOff(String device) {
    return '$device 上的控制已關閉';
  }

  @override
  String get lockTurnedOffDetail => '請到該裝置的「設定」→「控制」中開啟。';

  @override
  String lockFailed(String device) {
    return '$device 無法鎖定';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '不用詢問就能鎖定$_temp0';
  }

  @override
  String get permissionLockDetail => '從手機鎖定，這裡不會再詢問。';

  @override
  String presentOn(String device) {
    return '在 $device 上簡報';
  }

  @override
  String get presentShort => '簡報';

  @override
  String get presentTitle => '簡報';

  @override
  String get presentNext => '下一頁';

  @override
  String get presentPrevious => '上一頁';

  @override
  String get presentBlackScreen => '黑畫面';

  @override
  String get presentShowSlides => '顯示投影片';

  @override
  String get presentTimerHint => '計時會從第一張投影片開始';

  @override
  String get presentRestartTimer => '輕觸時間即可重新計時';

  @override
  String get presentWorksWith =>
      '支援全螢幕的 PowerPoint、Keynote、Google 簡報和 PDF，就像簡報遙控器。';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '要讓「$device」用它的鍵盤和滑鼠操作$_temp0嗎？';
  }

  @override
  String screenConsentBody(String device) {
    return '當你在 $device 上切換過去，它的鍵盤和滑鼠就會在這裡移動指標、按一下和輸入文字，直到你停止。整段期間你都看得到。';
  }

  @override
  String get settingsScreenTitle => '一組鍵盤和滑鼠';

  @override
  String get shortcutScreenNext => '將鍵盤和滑鼠切換到下一台電腦';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '將鍵盤和滑鼠切回$_temp0';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在我的其他電腦上使用$_temp0的鍵盤和滑鼠';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '按 $next 會把它們送到下一台已連線的電腦，按 $home 會帶回來。每台電腦第一次都會詢問。';
  }

  @override
  String get settingsScreenSwapMac => '在 PC 或 Linux 電腦上 ⌘ 當作 Ctrl';

  @override
  String get settingsScreenSwapPc => '在 Mac 上 Ctrl 當作 ⌘';

  @override
  String get settingsScreenSwapBody =>
      '兩邊的拷貝和貼上用法一樣。如果已在 macOS 設定中互換了 Ctrl 和 ⌘，請關閉此項。';

  @override
  String settingsScreenNext(String names, String next) {
    return '已開啟。按 $next 會切換到 $names。';
  }

  @override
  String get settingsScreenNoTarget => '已開啟。還沒有可以切換的電腦：請在你的另一台電腦上開啟 Ferret。';

  @override
  String get settingsScreenAccess => '需要輸入監控和輔助使用權限';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '這樣當$_temp0的按鍵和指標在另一台電腦上時，Ferret 才能接管。如果兩個都允許後仍顯示這則訊息，請結束並重新開啟 Ferret。';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return '另一個 App 正在使用 $next 或 $home，所以 Ferret 收不到。';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '按 $next 切到下一台電腦，按 $home 切回這裡';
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
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在$_temp0上按 $next，會依名稱順序，把鍵盤和滑鼠送到下一台已連線的電腦。一直按到切換至 $device 為止。按 $home 會帶回來。$device 第一次會詢問。';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請開啟「設定」→「控制」，然後開啟「在我的其他電腦上使用$_temp0的鍵盤和滑鼠」。';
  }

  @override
  String activityScreenAway(String device) {
    return '鍵盤和滑鼠在 $device 上';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '按 $home 帶回來';
  }

  @override
  String activityScreenAsking(String device) {
    return '正在等 $device 允許使用你的鍵盤和滑鼠';
  }

  @override
  String get screenBringBack => '帶回來';

  @override
  String get screenNoComputer => '沒有可以切換的電腦';

  @override
  String get screenNoComputerBody => '請先用 Ferret 連線 Mac、Windows 電腦或 Linux 電腦。';

  @override
  String get screenNeedsAccess => 'Ferret 需要兩項權限';

  @override
  String get screenNeedsAccessBody =>
      '請在「系統設定」→「隱私權和安全性」中允許「輸入監控」和「輔助使用」，然後再按一次 ⌃⌥→。開關是灰色的？如果是公司的 Mac，由你的 IT 團隊決定。';

  @override
  String get settingsScreenAccessLinux => '需要讀取鍵盤和滑鼠';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret 從 /dev/input 讀取它們，這需要 input 群組。在終端機中執行 sudo usermod -aG input \$USER，然後登出並重新登入。';

  @override
  String get screenNeedsAccessLinux => 'Ferret 無法讀取鍵盤和滑鼠';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return '在終端機中執行 sudo usermod -aG input \$USER，登出並重新登入，然後再按一次 $next。';
  }

  @override
  String get screenSecureInput => '密碼欄位已開啟';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請先完成或關閉它，然後再按一次 ⌃⌥→。它開啟時，macOS 會對 Ferret 隱藏你輸入的內容，所以按鍵會留在$_temp0上。';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app 正在佔用你的按鍵';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return '請結束 $app 或關閉它的密碼欄位，然後再按一次 ⌃⌥→。它開啟了 macOS 安全輸入，會對 Ferret 隱藏你輸入的內容。';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '無法接管$_temp0的鍵盤和滑鼠';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '你的鍵盤和滑鼠已回到$_temp0。';
  }

  @override
  String screenDenied(String device) {
    return '$device 沒有接受你的鍵盤和滑鼠';
  }

  @override
  String screenLost(String device) {
    return '與 $device 失去連線';
  }

  @override
  String screenStopped(String device) {
    return '$device 停止了';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip => '在我們的測試中可以運作，但還沒有在足夠多的真實裝置上試過';

  @override
  String inBeta(String text) {
    return '$text (Beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return '用觸控板和鍵盤控制 $device';
  }
}
