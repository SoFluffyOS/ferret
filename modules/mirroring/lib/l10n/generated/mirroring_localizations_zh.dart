// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class MirroringLocalizationsZh extends MirroringLocalizations {
  MirroringLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '屏幕';

  @override
  String get showScreen => '查看屏幕';

  @override
  String windowTitle(String device) {
    return '$device — 屏幕';
  }

  @override
  String inWindowTitle(String device) {
    return '$device 的屏幕在单独的窗口中';
  }

  @override
  String get bringToFront => '移到最前';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在$_temp0上查看 $device 的屏幕';
  }

  @override
  String launcherBody(String device) {
    return '$device 每次都会先问你，除非它用的是你已允许的数据线。';
  }

  @override
  String get stop => '停止';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '重试';

  @override
  String get back => '返回';

  @override
  String get dismiss => '关闭';

  @override
  String get fullScreen => '全屏';

  @override
  String get exitFullScreen => '退出全屏';

  @override
  String requestingTitle(String device) {
    return '正在询问 $device…';
  }

  @override
  String waitingTitle(String device) {
    return '请在 $device 上回答';
  }

  @override
  String waitingBody(String device) {
    return '在 $device 上，选择共享整个屏幕，然后点按“开始”。';
  }

  @override
  String startingTitle(String device) {
    return '$device 同意了';
  }

  @override
  String get startingBody => '正在等待第一帧画面…';

  @override
  String screenOffTitle(String device) {
    return '$device 的屏幕已关闭';
  }

  @override
  String screenOffBody(String device) {
    return '唤醒 $device 即可再次查看。';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device 拒绝了';
  }

  @override
  String endDeniedBody(String device) {
    return '有人在 $device 上点按了“取消”。';
  }

  @override
  String endTimedOutTitle(String device) {
    return '$device 上没有人回应';
  }

  @override
  String endTimedOutBody(String device) {
    return '这个询问会在 $device 上保留一分钟。请唤醒 $device，然后再询问一次。';
  }

  @override
  String endBusyTitle(String device) {
    return '$device 正在共享屏幕';
  }

  @override
  String get endBusyBody => '一部手机同一时间只能向一台设备共享屏幕。请先停止另一个。';

  @override
  String endUnsupportedTitle(String device) {
    return '$device 无法共享屏幕';
  }

  @override
  String get endUnsupportedBody => '查看屏幕需要装有 Ferret 的 Android 手机。';

  @override
  String endTurnedOffTitle(String device) {
    return '$device 上的屏幕共享已关闭';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在 $device 上：打开 Ferret →“设置”→“发送到电脑”，然后打开“允许我的电脑请求查看这个屏幕”。接着在那台设备上打开$_temp0，确认它可以发出请求。';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device 无法显示询问';
  }

  @override
  String endCannotAskBody(String device) {
    return '在 $device 上：打开 Ferret，或者允许它发送通知。然后再询问一次。';
  }

  @override
  String endVersionTitle(String device) {
    return '$device 需要更新 Ferret';
  }

  @override
  String endVersionBody(String device) {
    return '请先更新 $device 上的 Ferret，然后重试。';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 发不出$_temp0能显示的画面';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '请更新 $device 和$_temp0上的 Ferret，然后重试。';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device 未连接';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在 $device 上：打开 Ferret。它和$_temp0在同一个 Wi-Fi 下吗？';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device 没有回应';
  }

  @override
  String endNoAnswerBody(String device) {
    return '在 $device 上：打开 Ferret，然后重试。';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return '已在 $device 上停止';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return '有人在 $device 上点按了“停止”。';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device 停止了共享';
  }

  @override
  String endSystemEndedBody(String device) {
    return '$device 锁屏时，或者有人从状态栏停止时，Android 就会停止共享。请解锁 $device，然后重新查看。';
  }

  @override
  String endLostConnectionTitle(String device) {
    return '与 $device 的连接断开了';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '请检查 $device 是否已开机，并且和$_temp0在同一个 Wi-Fi 下。';
  }

  @override
  String get endFailedTitle => '画面停止了';

  @override
  String endFailedBody(String device) {
    return '$device 无法捕获它的屏幕。';
  }

  @override
  String get endDecoderFailedTitle => '这台电脑无法显示画面';

  @override
  String endDecoderFailedBody(String device) {
    return '来自 $device 的视频无法在这里播放。';
  }

  @override
  String get endDecoderMissingTitle => '这台电脑暂时无法播放视频';

  @override
  String endDecoderMissingBody(String device, String package) {
    return '要在这里显示 $device，请安装 $package，然后重试。';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return '要在这里显示 $device，Windows 需要 Media Feature Pack。Windows 11：设置 → 系统 → 可选功能 → 查看功能。Windows 10：设置 → 应用 → 应用和功能 → 可选功能 → 添加功能。安装后重启电脑，然后重试。';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds 毫秒';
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
      other: '丢弃 $count 帧',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return '正在查看 $device 的屏幕';
  }

  @override
  String sharingTitle(String device) {
    return '正在向 $device 共享屏幕';
  }

  @override
  String sharingBody(String time) {
    return '这个屏幕上的所有内容，对方都能看到。自 $time 起。';
  }

  @override
  String askingTitle(String device) {
    return '$device 想查看这个屏幕';
  }

  @override
  String get askingBody => '请回答 Android 的提示。如果没看到，请点按 Ferret 发出的通知。';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '$time，$device 查看了$_temp0屏幕，时长 $duration';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return '$time，你查看了 $device 的屏幕，时长 $duration';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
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
  String get noticeAskBody => '点按即可回答';

  @override
  String get noticeAskChannel => '屏幕共享请求';

  @override
  String get noticeSharingBody => '这个屏幕上的所有内容，对方都能看到';

  @override
  String get noticeSharingChannel => '屏幕共享';

  @override
  String get settingsAllow => '允许我的电脑请求查看这个屏幕';

  @override
  String get settingsAllowBody => 'Android 每次都会问你。你同意之前，什么都不会共享。';

  @override
  String sharingTitleSound(String device) {
    return '正在向 $device 共享屏幕和声音';
  }

  @override
  String sharingBodySound(String time) {
    return '这个屏幕上的所有内容，对方都能看到，也能听到声音。自 $time 起。';
  }

  @override
  String get noticeSharingBodySound => '这个屏幕上的所有内容，对方都能看到，也能听到声音';

  @override
  String get settingsSendSound => '同时发送声音';

  @override
  String get settingsSendSoundBody =>
      '查看这个屏幕的电脑也能听到它播放的声音：音乐、视频、游戏。只在共享屏幕时发送，绝不会发送麦克风。有些应用会阻止这样做，这时就没有声音。';

  @override
  String get settingsSendSoundPermission =>
      'Android 把这项权限叫作“录音”，归在“麦克风”下。Ferret 只会捕获手机播放的声音。';

  @override
  String get settingsSendSoundDenied =>
      'Android 没有允许。要更改的话，请在 Android 的应用设置中打开 Ferret，然后进入“权限”→“麦克风”。';

  @override
  String get settingsSendSoundUnsupported => '发送声音需要 Android 10 或更新的版本。';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0无法捕获屏幕';
  }

  @override
  String get settingsHistoryTitle => '记录';

  @override
  String get settingsHistoryEmptyShared => '还没有人查看过这个屏幕。';

  @override
  String get clearHistory => '清除记录';

  @override
  String get settingsPerDevice => '如果想让某台电脑不再询问，请在“主页”中打开它。';

  @override
  String get summaryOff => '已关闭';

  @override
  String get summaryAsks => '每次都询问';

  @override
  String get summaryCantCapture => '无法捕获';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '请求查看$_temp0屏幕';
  }

  @override
  String get permissionAskOff => '所有电脑的屏幕共享都已关闭。请在“设置”→“发送到电脑”中打开。';

  @override
  String healthAsks(String device) {
    return '每次都在 $device 上询问';
  }

  @override
  String get healthTryAgainHelp => '选择“查看屏幕”即可重试。';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0上已关闭';
  }

  @override
  String get healthShareOffHelp => '打开“设置”→“发送到电脑”，然后打开“允许我的电脑请求查看这个屏幕”。';

  @override
  String healthShareBlocked(String device) {
    return '$device 已关闭';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '请在本页下方，为 $device 打开“请求查看$_temp0屏幕”。';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '正在查看$_temp0屏幕';
  }

  @override
  String get healthShareAsks => '每次都会询问你';

  @override
  String get healthViewing => '它的屏幕正显示在这里';

  @override
  String healthTurnedOff(String device) {
    return '$device 上已关闭';
  }

  @override
  String healthUnsupported(String device) {
    return '$device 无法共享屏幕';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device 无法显示询问';
  }

  @override
  String healthFailed(String device) {
    return '$device 无法捕获它的屏幕';
  }

  @override
  String get healthDecoderFailed => '这台电脑无法显示画面';

  @override
  String get healthDecoderMissing => '这台电脑需要先安装视频解码器';

  @override
  String get targetCable => '数据线';

  @override
  String get targetWireless => '无线调试';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '请在$_temp0上安装 Android 平台工具（其中包含 adb）。本页会自动继续。';
  }

  @override
  String get setupDownloadToolTitle => '获取 Android 辅助工具';

  @override
  String get setupDownloadToolBody =>
      'Ferret 会从 Google 下载 Android 平台工具，约 16 MB，只需下载一次。';

  @override
  String get download => '下载';

  @override
  String get downloading => '正在下载…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac 的',
        'windows': '这台电脑的',
        'other': '这台电脑的',
      },
    );
    return '下载没有完成。请检查$_temp0网络连接，然后重试。';
  }

  @override
  String get setupStartToolTitle => '启动 Android 辅助工具';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return 'Ferret 无法在$_temp0上启动 adb。请打开 Android Studio，或者在“终端”中运行 adb start-server。本页会自动继续。';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return 'Ferret 需要你在$_temp0上同意';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac 的',
        'windows': '这台电脑的',
        'other': '这台电脑的',
      },
    );
    return '请在$_temp0隐私设置里，允许 Ferret 使用“本地网络”。';
  }

  @override
  String get buttonBack => '返回';

  @override
  String get buttonHome => '主屏幕';

  @override
  String get buttonRecents => '最近任务';

  @override
  String get receiverAirplayTitle => '在这里显示 iPhone 和 iPad 的屏幕';

  @override
  String get receiverAirplayBody =>
      '这台电脑会出现在 iPhone 控制中心的“屏幕镜像”中。显示任何内容之前都会先问你。';

  @override
  String get receiverOtherTitle => '允许其他设备把屏幕发送到这里';

  @override
  String get receiverOtherBody => '显示任何内容之前都会先问你。';

  @override
  String allowTitle(String device) {
    return '$device 想把它的屏幕显示在这里';
  }

  @override
  String get allow => '显示';

  @override
  String get dontAllow => '不允许';

  @override
  String get close => '关闭';

  @override
  String get showAgain => '再次显示';

  @override
  String get askAgain => '再次询问';

  @override
  String askAgainIn(String time) {
    return '$time后可以再次询问。';
  }

  @override
  String get how => '怎么做';

  @override
  String get why => '为什么？';

  @override
  String get wake => '唤醒';

  @override
  String get notMine => '不是我的';

  @override
  String get showIt => '显示';

  @override
  String startingCableTitle(String device) {
    return '正在显示 $device…';
  }

  @override
  String waitingNothing(String device) {
    return '$device 上没有任何提示？请打开 Ferret 发出的通知。';
  }

  @override
  String get waitingWhy => 'Android 每次都会询问。Ferret 无法跳过，也不会跳过。';

  @override
  String timeLeft(String time) {
    return '剩余 $time';
  }

  @override
  String reconnectingTitle(String device) {
    return '正在重新连接 $device…';
  }

  @override
  String lostTitle(String device) {
    return '已与 $device 断开';
  }

  @override
  String lostBody(String device) {
    return '$device 回来后会自动继续。';
  }

  @override
  String lostCableBody(String device) {
    return '请把 $device 重新插好。画面会自动恢复。';
  }

  @override
  String notConnectedWaits(String device) {
    return '$device 连接后会自动开始。';
  }

  @override
  String get orDivider => '或';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '把 $device 插到$_temp0上';
  }

  @override
  String get plugInBody => '你也可以在上面点击和输入。';

  @override
  String get buttonRotate => '旋转';

  @override
  String get buttonKeyboard => '键盘';

  @override
  String get buttonScreenshot => '截图';

  @override
  String screenshotSaved(String folder) {
    return '已保存到 $folder';
  }

  @override
  String get screenshotFailed => '无法保存截图。';

  @override
  String get showInFinder => '在访达中显示';

  @override
  String get showInFolder => '在文件夹中显示';

  @override
  String get buttonNotifications => '通知面板';

  @override
  String get buttonVolumeUp => '调高音量';

  @override
  String get buttonVolumeDown => '调低音量';

  @override
  String get buttonPower => '电源';

  @override
  String get more => '更多';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name（$key）';
  }

  @override
  String get keyRightClick => '右键点击';

  @override
  String get keyMiddleClick => '中键点击';

  @override
  String get viewOnly => '仅查看';

  @override
  String viewOnlyBody(String device) {
    return '$device 只共享画面，不共享控制。想点击和输入，请用数据线连接。';
  }

  @override
  String get viewOnlyAirplayBody => 'iPhone 或 iPad 只共享画面，不共享控制。';

  @override
  String get controlWithCable => '用数据线控制';

  @override
  String get viewOnlyToast => '仅查看。';

  @override
  String get keepToolbar => '始终显示工具栏';

  @override
  String get phoneScreenOff => '关闭手机屏幕';

  @override
  String get soundTitle => '声音';

  @override
  String get soundDetailHere => '在这里';

  @override
  String get soundDetailThere => '在手机上';

  @override
  String get soundDetailNone => '无';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在$_temp0上';
  }

  @override
  String soundThere(String device) {
    return '在 $device 上';
  }

  @override
  String get soundVolume => '音量';

  @override
  String soundMovesNote(String device) {
    return '声音在这里播放时，$device 会安静下来。';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device 也会继续播放：把它的音量调低，就只在这里听到。会阻止捕获的应用（例如部分视频应用）没有声音。';
  }

  @override
  String soundNextTime(String device) {
    return '$device 需要再次同意，所以声音会在下次开始时发送。';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device 没有发送声音。请在手机上打开 Ferret，进入“设置”→“屏幕”，然后打开“同时发送声音”。';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device 无法发送声音。这需要 Android 11 或更新的版本，并且画面开始时屏幕要处于解锁状态。';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device 无法发送声音。这需要 Android 10 或更新的版本，并且装有最新的 Ferret。';
  }

  @override
  String soundFailed(String device) {
    return '$device 无法捕获声音。请先停止，然后重新查看屏幕。';
  }

  @override
  String get soundNoOutput => '这台电脑无法播放声音。请检查它的声音输出。';

  @override
  String get soundAirplay => 'AirPlay 暂时还不支持声音。声音会留在 iPhone 上。';

  @override
  String get soundWaiting => '正在等待声音…';

  @override
  String get qualityGood => '良好';

  @override
  String get qualitySlow => '较慢';

  @override
  String get qualityPoor => '较差';

  @override
  String get pictureTitle => '画质';

  @override
  String pictureTooltip(String quality) {
    return '画质：$quality';
  }

  @override
  String get presetAuto => '自动';

  @override
  String get presetAutoBody => 'Ferret 自动调整';

  @override
  String get presetSharp => '清晰';

  @override
  String get presetSharpBody => '原始大小';

  @override
  String get presetFast => '流畅';

  @override
  String get presetFastBody => '更小，更顺畅';

  @override
  String get presetRestarts => '更改后画面会重新开始。';

  @override
  String presetNextTime(String device) {
    return '$device 需要再次同意才能更改，所以会在下次生效。';
  }

  @override
  String get presetAirplay => '画质由 iPhone 决定。';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0暂时使用基础画面（每秒约 10 帧）。';
  }

  @override
  String get details => '详情';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => '数据线';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => '改为通过数据线显示。';

  @override
  String noticeCableNoAsk(String device) {
    return '通过数据线连接时，$device 不会每次都询问。请只对你自己的手机这样做。';
  }

  @override
  String noticeSlow(String device) {
    return '与 $device 的连接较慢。';
  }

  @override
  String noticeSlowHelp(String device) {
    return '与 $device 的连接较慢。请靠近 Wi-Fi，或者用数据线连接。';
  }

  @override
  String get useFast => '使用“流畅”';

  @override
  String get textFieldHint => '输入或粘贴，然后按回车键';

  @override
  String get send => '发送';

  @override
  String replaceTitle(String current, String next) {
    return '停止显示$current，改为显示$next吗？';
  }

  @override
  String replaceConfirm(String device) {
    return '显示 $device';
  }

  @override
  String leaveTitle(String device) {
    return '停止显示 $device？';
  }

  @override
  String get leaveBody => '离开本页会同时停止两台设备上的共享。';

  @override
  String get keepShowing => '继续显示';

  @override
  String setupTitle(String device) {
    return '用数据线显示 $device';
  }

  @override
  String get setupSubtitle => '手机上不需要安装应用。';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '把手机插到$_temp0上';
  }

  @override
  String get stepDebugging => '打开 USB 调试';

  @override
  String get stepDebuggingOn => '在手机上：';

  @override
  String get stepDebugging1 => '设置 → 关于手机';

  @override
  String get stepDebugging2 => '连续点按“版本号”7 次';

  @override
  String get stepDebugging3 => '设置 → 系统 → 开发者选项 → USB 调试';

  @override
  String get brandsToggle => '三星、小米等';

  @override
  String get brandsBody =>
      '三星：“版本号”在“关于手机”→“软件信息”里。\n小米：点按 OS 版本，而不是“版本号”，并且还要打开“USB 调试（安全设置）”，否则无法点击。\n其他手机：在它的“设置”里搜索“版本号”。';

  @override
  String get stepAllow => '在手机上点按“允许”';

  @override
  String stepAllowNamed(String device) {
    return '在 $device 上：点按“允许”，并勾选“始终允许使用这台计算机调试”。';
  }

  @override
  String get setupWaiting => '正在等待手机…';

  @override
  String get setupCables => '很多数据线只能充电。请换一根试试。';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许之后，$_temp0不用询问就能查看和控制这部手机。请只对你自己的手机这样做。';
  }

  @override
  String get setupUnsupported => '这台电脑无法通过数据线显示手机。';

  @override
  String airplayOn(String device) {
    return '在 $device 上：';
  }

  @override
  String get airplayStep1 => '打开控制中心（从右上角向下滑动）';

  @override
  String get airplayStep2 => '点按“屏幕镜像”';

  @override
  String airplayStep3(String computer) {
    return '选择“$computer”';
  }

  @override
  String airplayListeningLeft(String time) {
    return '正在监听… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote => '仅查看，没有声音。Beta：iOS 更新可能会让它失效。';

  @override
  String get airplayMacTitle => 'Mac 本来就能做到';

  @override
  String airplayMacBody(String device) {
    return '在 $device 上，在“屏幕镜像”中选择这台 Mac，或者使用“iPhone 镜像”。';
  }

  @override
  String get useFerretAnyway => '仍然使用 Ferret';

  @override
  String airplayConnecting(String device) {
    return '$device 正在连接';
  }

  @override
  String get airplayConnectingBody => '这个名称是设备给自己起的。只有它是你的设备时才选择同意。';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '没有人选择$_temp0';
  }

  @override
  String get airplayTimedOutBody => 'Ferret 监听了两分钟，然后停止了。';

  @override
  String get listenAgain => '再次监听';

  @override
  String viewingDetail(String time, String way) {
    return '自 $time 起 · $way';
  }

  @override
  String viewingAsking(String device) {
    return '正在询问 $device…';
  }

  @override
  String get lookForCableTitle => '查找用数据线连接的手机';

  @override
  String get lookForCableBody => '显示所有已插上并打开 USB 调试的 Android 手机。';

  @override
  String get summaryCable => '正在查找数据线';

  @override
  String sharingReconnecting(String device) {
    return '$device 掉线了。请稍等，等它回来。';
  }

  @override
  String get endStoppedHereTitle => '已停止';

  @override
  String endStoppedHereBody(String device) {
    return '$device 不再共享屏幕。';
  }

  @override
  String get allowNoticeBody => '只有它是你的设备时才选择同意。';

  @override
  String get controlAsk => '控制';

  @override
  String get controlAsking => '正在询问…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在 $device 上，点按“仅这次”或“始终”，让$_temp0可以在上面点击和输入。';
  }

  @override
  String noticeControlAllowed(String device) {
    return '现在你可以在 $device 上点击和输入了。';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device 拒绝了控制。你仍然可以观看。';
  }

  @override
  String noticeControlTimedOut(String device) {
    return '$device 上没有人回应。点击“控制”可再次询问。';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device 停止了控制。你仍然可以观看。';
  }

  @override
  String viewOnlySetupBody(String device) {
    return '要通过 Wi-Fi 点击和输入，请在 $device 上打开 Ferret 控制：在那里打开 Ferret，然后进入“设置”→“发送到电脑”。';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return '在查看 $phone 的屏幕时，允许 $computer 控制它吗？';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return '允许 $computer 控制 $phone 吗？';
  }

  @override
  String controlAskBody(String computer) {
    return '在它查看这个屏幕期间，$computer 可以在这里点按、滑动和输入，直到你停止。';
  }

  @override
  String get controlAlways => '始终';

  @override
  String get controlOnce => '仅这次';

  @override
  String get controlNo => '不允许';

  @override
  String controlledTitle(String computer) {
    return '正被 $computer 控制';
  }

  @override
  String get controlledBody => '它查看这个屏幕时，可以在这里点按和输入。';

  @override
  String get controlStop => '停止控制';

  @override
  String get controlStopSharing => '停止共享';

  @override
  String get noticeControlChannel => '来自电脑的控制';

  @override
  String get settingsControlTitle => '来自电脑的控制';

  @override
  String get settingsControlPowerUps => '查看这个屏幕的电脑可以通过增强功能在这里点按和输入。它会先问你。';

  @override
  String get settingsControlService =>
      'Ferret 控制已打开。查看这个屏幕的电脑在询问你之后，可以在这里点按和输入。';

  @override
  String get settingsControlOff =>
      '要让查看这个屏幕的电脑在这里点按和输入，请在 Android 的“无障碍”设置中打开 Ferret 控制。';

  @override
  String get settingsControlTurnOn => '打开 Ferret 控制…';

  @override
  String get settingsControlTurnOnShort => '打开控制…';

  @override
  String get settingsControlOpen => '无障碍设置';

  @override
  String get settingsControlOpenShort => '打开设置';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 台电脑',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0不用询问就能控制$_temp1。';
  }

  @override
  String get settingsControlAskAgain => '每次都询问';

  @override
  String get controlDisclosureTitle => '打开 Ferret 控制？';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return 'Ferret 控制是一项 Android 无障碍服务。有了它，你配对过的电脑可以在$_temp0上点按、滑动、按“返回”和“主屏幕”键，以及输入文字。\n\n只有当你向那台电脑显示这个屏幕，并且同意了控制时，它才会操作。这期间会一直有通知提醒，并带有“停止”按钮。\n\n输入时，它会读取你正在输入的文本框。其他内容一概不读，不保存，也不发送到任何地方。';
  }

  @override
  String get controlDisclosureSteps => '接下来，在“无障碍”中点按“Ferret 控制”并打开它。';

  @override
  String get controlDisclosureOpen => '打开设置';

  @override
  String get notNow => '以后再说';

  @override
  String useCamera(String device) {
    return '使用 $device 的相机';
  }

  @override
  String get useCameraShort => '使用相机';

  @override
  String cameraWindowTitle(String device) {
    return '$device — 相机';
  }

  @override
  String get cameraSavePicture => '保存照片';

  @override
  String get cameraSwitch => '切换相机';

  @override
  String get cameraUseAgain => '再次使用';

  @override
  String get cameraPictureNote => '720p，每秒 30 帧，和网络摄像头一样。';

  @override
  String cameraWaitingBody(String device) {
    return '在 $device 上，点按“仅这次”或“始终”来打开它的相机。';
  }

  @override
  String cameraWaitingNothing(String device) {
    return '$device 上没有任何提示？请在那里打开 Ferret。';
  }

  @override
  String cameraDeniedBody(String device) {
    return '有人在 $device 上点按了“不允许”。';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device 正忙';
  }

  @override
  String get cameraBusyBody => '它的屏幕或相机已经在为一台设备使用。请先停止那一个。';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device 无法共享相机';
  }

  @override
  String get cameraUnsupportedBody => '使用手机的相机，需要装有最新 Ferret 的 Android 手机。';

  @override
  String cameraTurnedOffTitle(String device) {
    return '$device 上的相机已关闭';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在 $device 上：打开 Ferret →“设置”→“发送到电脑”，然后打开“允许我的电脑请求使用这个相机”。接着在那台设备上打开$_temp0，确认它可以发出请求。';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device 无法打开相机';
  }

  @override
  String cameraCannotStartBody(String device) {
    return '在 $device 上：打开 Ferret 并允许使用相机。然后再询问一次。';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return '$device 的相机已关闭。';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device 关闭了相机';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android 关闭了相机，或者被其他应用占用了。等 $device 准备好后再使用。';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device 无法启动相机。';
  }

  @override
  String cameraViewingTitle(String device) {
    return '正在使用 $device 的相机';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return '$time，你使用了 $device 的相机，时长 $duration';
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
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '$time，$device 使用了$_temp0相机，时长 $duration';
  }

  @override
  String cameraLeaveTitle(String device) {
    return '停止使用 $device 的相机？';
  }

  @override
  String get cameraLeaveBody => '离开本页会关闭相机。';

  @override
  String get cameraKeep => '保持打开';

  @override
  String cameraAskTitle(String computer) {
    return '$computer 想使用你的相机';
  }

  @override
  String get cameraAskBody => '它能通过相机看到画面、通过麦克风听到声音，直到你停止。';

  @override
  String cameraOnTitle(String computer) {
    return '已为 $computer 打开相机';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '它能通过$_temp0看到和听到。自 $time 起。';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '它能通过$_temp0相机看到画面。麦克风已关闭。自 $time 起。';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '它能通过$_temp0看到和听到';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '它能通过$_temp0相机看到画面';
  }

  @override
  String get noticeCameraChannel => '供电脑使用的相机';

  @override
  String get settingsCameraTitle => '供电脑使用的相机';

  @override
  String get settingsCameraAllow => '允许我的电脑请求使用这个相机';

  @override
  String get settingsCameraAllowBody =>
      '你可以回答“仅这次”“始终”或“不允许”。相机打开期间，会一直有带“停止”按钮的通知。';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 台电脑不用询问就能使用这个相机。',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板的',
        'other': '这部手机的',
      },
    );
    return '请求使用$_temp0相机';
  }

  @override
  String get permissionCameraAskOff => '所有电脑的相机都已关闭。请在“设置”→“发送到电脑”中打开。';

  @override
  String get cameraTitle => '相机';

  @override
  String displayUse(String device) {
    return '把 $device 用作显示器';
  }

  @override
  String displayStopUsing(String device) {
    return '停止把 $device 用作显示器';
  }

  @override
  String get displayUseShort => '用作显示器';

  @override
  String get displayStopShort => '停止显示';

  @override
  String displayAskingTitle(String device) {
    return '正在请求 $device 充当显示器…';
  }

  @override
  String displayAskingBody(String device) {
    return '需要有人在 $device 上点同意。';
  }

  @override
  String displayStartingTitle(String device) {
    return '正在为 $device 创建显示器…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 是$_temp0的显示器';
  }

  @override
  String displayExtendingDetail(String time) {
    return '自 $time 起 · 可在“系统设置”→“显示器”中排列';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device 拒绝充当显示器',
        'timedOut': '$device 上没有人回应',
        'busy': '$device 已经是另一台电脑的显示器',
        'unsupported': '$device 暂时无法充当显示器。请更新那里的 Ferret。',
        'notConnected': '$device 未连接',
        'noAnswer': '$device 没有回应',
        'cannotExtend': '这台 Mac 无法创建扩展显示器。需要 macOS 12.3 或更新的版本。',
        'needsScreenRecording': '请在“屏幕录制”中允许 Ferret，才能把 $device 用作显示器',
        'stoppedHere': '已停止把 $device 用作显示器',
        'stoppedThere': '$device 不再充当显示器',
        'lostConnection': '已与 $device 断开，所以它的显示器消失了',
        'systemEnded': 'macOS 结束了 $device 上的显示器',
        'other': '$device 上的显示器停止工作了',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      '系统设置 → 隐私和安全 → 屏幕录制。打开 Ferret，然后退出并重新打开它。开关是灰色的？如果是工作用的 Mac，需要由你的 IT 团队决定。';

  @override
  String get displayOpenSettings => '打开设置';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'android': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$device 想把$_temp0用作显示器';
  }

  @override
  String get displayAllowBody => '你的鼠标和键盘可以在它的桌面上使用。只有它是你的设备时才选择允许。';

  @override
  String get displayAllow => '允许';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'android': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0是 $device 的显示器';
  }

  @override
  String displayShowingDetail(String time) {
    return '自 $time 起 · 按 Esc 退出全屏';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — 显示器';
  }

  @override
  String displayConnectingTitle(String device) {
    return '正在连接 $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device 正在创建一个和这个屏幕一样大的显示器。';
  }

  @override
  String displayBarTitle(String device) {
    return '$device 的显示器';
  }

  @override
  String get displayEscHint => '按 Esc 退出全屏';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'android': '这部手机',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device 不再把$_temp0用作显示器',
        'stoppedHere': '已不再作为 $device 的显示器',
        'lostConnection': '已与 $device 断开',
        'noAnswer': '$device 没有发送它的显示器',
        'denied': '$device 收回了它的邀请',
        'other': '$device 的显示器停止工作了',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device 暂时无法接收你的点击：请在那里的“无障碍”中允许 Ferret。';
  }

  @override
  String get displayAllowBodyTouch => '你的手指会当作它的鼠标使用。只有它是你的设备时才选择允许。';

  @override
  String displayShowingSince(String time) {
    return '自 $time 起';
  }

  @override
  String get displayTouchHint => '轻点即点击 · 按住即右键点击 · 双指滚动';

  @override
  String displayHandleLabel(String device) {
    return '显示 $device 的显示器工具栏';
  }

  @override
  String displayStopTitle(String device) {
    return '不再作为 $device 的显示器？';
  }

  @override
  String displayStopBody(String device) {
    return '它在这个屏幕上的窗口会回到 $device。';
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
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0是 $device 的显示器';
  }

  @override
  String get displayingBody => '点按即可再次查看。放在后台 10 分钟后会自动停止。';

  @override
  String get desktop => '桌面';

  @override
  String get openAppShort => '打开应用';

  @override
  String openAppOn(String device) {
    return '在窗口中打开 $device 上的应用';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — 桌面';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '按 $key 退出全屏';
  }

  @override
  String desktopSearchHint(String device) {
    return '搜索 $device 的应用';
  }

  @override
  String desktopOnPhone(String device) {
    return '在 $device 上打开的应用';
  }

  @override
  String get appKeepOnTop => '保持置顶';

  @override
  String appMoveToPhone(String device) {
    return '移回 $device';
  }

  @override
  String get appOpenOwnWindow => '在单独的窗口中打开';

  @override
  String get appMoveToDesktop => '移到桌面';

  @override
  String get desktopFavourites => '收藏';

  @override
  String get desktopRecent => '最近';

  @override
  String get desktopAllApps => '所有应用';

  @override
  String desktopNoResults(String query) {
    return '没有与“$query”匹配的应用';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent%';
  }

  @override
  String get desktopSettings => '设置';

  @override
  String get desktopSettingsApp => '桌面设置';

  @override
  String get desktopWallpaperTracks => '足迹';

  @override
  String get desktopWallpaperPaws => '爪印';

  @override
  String get desktopWallpaperRelay => '接力';

  @override
  String get desktopWallpaperOled => '纯黑（OLED）';

  @override
  String get desktopPhoneApps => '手机应用';

  @override
  String get desktopAppSize => '应用大小';

  @override
  String get desktopAppSizeKeywords => '缩放 放大 缩小 更大 更小 文字';

  @override
  String get desktopAppSizeNote => '从现在起打开的应用将使用新的大小。';

  @override
  String get desktopPictures => '图片';

  @override
  String get desktopAddFavourite => '添加到收藏';

  @override
  String get desktopRemoveFavourite => '从收藏中移除';

  @override
  String desktopLoading(String device) {
    return '正在查看 $device 的应用…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return '连接 $device';
  }

  @override
  String get desktopNeedsCableBody =>
      '桌面通过 adb 打开手机上的应用：开启 USB 调试的 USB 数据线，或同一 Wi-Fi 下的无线调试。';

  @override
  String get desktopNeedsAndroidTitle => '桌面需要 Android 10 或更高版本';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device 运行的是 Android $version。';
  }

  @override
  String get desktopNoAppsTitle => '未找到应用';

  @override
  String desktopNoAppsBody(String device) {
    return '请解锁 $device 后重试。';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device 无法同时发送更多应用';
  }

  @override
  String desktopLimitBody(String app) {
    return '关闭它的一个窗口即可打开 $app。';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app 已回到 $device';
  }

  @override
  String get desktopLeftBehindBody => 'Ferret 无法将其切换到前台。请从手机的最近应用中打开它。';

  @override
  String desktopWelcomeTitle(String device) {
    return '$device 的应用在程序坞中';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return '点按一个应用即可在窗口中打开，或按 $keys 搜索所有应用。';
  }

  @override
  String get desktopWelcomeBodyNoKeys => '点按一个应用即可在窗口中打开，或用放大镜搜索所有应用。';

  @override
  String appOpening(String app) {
    return '正在打开 $app…';
  }

  @override
  String appMoving(String app, String device) {
    return '正在从 $device 移动 $app…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app 留在了 $device 上';
  }

  @override
  String get appStayedBody => '有些应用只能在手机自己的屏幕上打开。正在分屏？退出分屏后再试。';

  @override
  String appLockedTitle(String device) {
    return '解锁 $device';
  }

  @override
  String appLockedBody(String app) {
    return '解锁后，$app 会立即在这里打开。';
  }

  @override
  String get endPhoneLockedBody => '请解锁后重试。';

  @override
  String appFailedTitle(String device, String app) {
    return '$device 无法发送 $app';
  }

  @override
  String get appFailedBody => '请重试，或重启手机。';

  @override
  String appDisconnectedTitle(String device) {
    return '$device 已断开连接';
  }

  @override
  String appDisconnectedBody(String app) {
    return '重新连接后，再打开 $app。';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return '无法查看 $device 的应用';
  }

  @override
  String dropHoverTitle(String device) {
    return '松开即可发送到 $device';
  }

  @override
  String get dropHoverAdb => '应用（.apk）会被安装，其他文件会放进“下载”。';

  @override
  String get dropHoverFerret => '文件会放到 Ferret 保存收到内容的位置。要安装应用，请连接数据线或打开无线调试。';

  @override
  String filesCopying(String file, String device, int percent) {
    return '正在将 $file 复制到 $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在将 $count 个文件复制到 $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return '正在将 $file 发送到 $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在将 $count 个文件发送到 $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return '正在将 $app 复制到 $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return '正在安装 $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return '正在安装 $app（$index/$total）…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return '正在安装 $app… 请看看 $device，它可能在询问你。';
  }

  @override
  String appInstalled(String app) {
    return '已安装 $app。';
  }

  @override
  String appUpdated(String app) {
    return '已更新 $app。';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已安装 $count 个应用。',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '已安装 $installed 个应用',
    );
    return '$_temp0，$failed 个未安装。';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device 上已有较新版本的 $app。它的数据可能无法用于这个旧版本。';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device 保留了较新的 $app。Android 只允许测试版本退回到旧版本。';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$device 上的 $app 来自其他开发者。请先在那里卸载它，再安装这个。卸载会删除它的数据，请先备份。';
  }

  @override
  String appNoSpace(String device, String app) {
    return '$device 空间不足，无法安装 $app。';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app 不适用于 $device。';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app 需要更新版本的 Android。';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device 阻止了来自电脑的安装。';
  }

  @override
  String appCouldNotInstall(String app) {
    return '无法安装 $app。';
  }

  @override
  String appFailureCode(String code) {
    return 'Android 返回：$code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file 在 $device 的“下载”中。';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件在 $device 的“下载”中。',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret 暂时无法安装 .$extension 文件。它在 $device 的“下载”中。';
  }

  @override
  String get foldersNotYet => '暂时无法发送文件夹。';

  @override
  String filesCouldNotSend(String file, String device) {
    return '无法将 $file 发送到 $device。';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '无法将 $count 个文件发送到 $device。',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file 已在 $device 上。要从这里安装，请连接数据线或打开无线调试。';
  }

  @override
  String filesSent(String file, String device) {
    return '已将 $file 发送到 $device。';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个文件发送到 $device。',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => '仍然尝试';

  @override
  String get openApp => '打开';

  @override
  String get showDetails => '详情';

  @override
  String get showFailed => '查看';

  @override
  String get sendFile => '发送文件…';

  @override
  String closeAppTitle(String app) {
    return '要关闭 $app 吗？';
  }

  @override
  String closeAppBody(String device) {
    return '它在 $device 上也会关闭。';
  }

  @override
  String closeAppNamed(String app) {
    return '关闭 $app';
  }

  @override
  String get dontAskAgain => '不再询问';

  @override
  String get forceStop => '强行停止';

  @override
  String forceStopTitle(String app) {
    return '要强行停止 $app 吗？';
  }

  @override
  String forceStopBody(String device) {
    return '它在 $device 上的所有操作都会停止，包括后台运行。未保存的内容可能会丢失。';
  }

  @override
  String get desktopAskBeforeClosing => '关闭应用前询问';

  @override
  String get desktopAskBeforeClosingKeywords => '关闭 退出 停止 确认 窗口';

  @override
  String get desktopOpenInWindow => '在窗口中打开';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class MirroringLocalizationsZhHant extends MirroringLocalizationsZh {
  MirroringLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '螢幕';

  @override
  String get showScreen => '顯示畫面';

  @override
  String windowTitle(String device) {
    return '$device — 螢幕';
  }

  @override
  String inWindowTitle(String device) {
    return '$device 的畫面在自己的視窗中';
  }

  @override
  String get bringToFront => '移到最上層';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在$_temp0上查看 $device 的畫面';
  }

  @override
  String launcherBody(String device) {
    return '$device 每次都會詢問你，除非它是接在你允許過的傳輸線上。';
  }

  @override
  String get stop => '停止';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '再試一次';

  @override
  String get back => '返回';

  @override
  String get dismiss => '關閉';

  @override
  String get fullScreen => '全螢幕';

  @override
  String get exitFullScreen => '結束全螢幕';

  @override
  String requestingTitle(String device) {
    return '正在詢問 $device…';
  }

  @override
  String waitingTitle(String device) {
    return '請在 $device 上回答';
  }

  @override
  String waitingBody(String device) {
    return '在 $device 上，選擇分享整個螢幕，然後輕觸「開始」。';
  }

  @override
  String startingTitle(String device) {
    return '$device 同意了';
  }

  @override
  String get startingBody => '正在等第一個畫面…';

  @override
  String screenOffTitle(String device) {
    return '$device 的螢幕已關閉';
  }

  @override
  String screenOffBody(String device) {
    return '喚醒 $device 就能再次看到。';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device 拒絕了';
  }

  @override
  String endDeniedBody(String device) {
    return '有人在 $device 上輕觸了「取消」。';
  }

  @override
  String endTimedOutTitle(String device) {
    return '$device 上沒有人回應';
  }

  @override
  String endTimedOutBody(String device) {
    return '這個詢問會在 $device 上保留 1 分鐘。請喚醒 $device，然後再問一次。';
  }

  @override
  String endBusyTitle(String device) {
    return '$device 正在分享螢幕';
  }

  @override
  String get endBusyBody => '手機一次只能把螢幕分享給一台裝置。請先停止另一個。';

  @override
  String endUnsupportedTitle(String device) {
    return '$device 無法分享螢幕';
  }

  @override
  String get endUnsupportedBody => '顯示畫面需要安裝 Ferret 的 Android 手機。';

  @override
  String endTurnedOffTitle(String device) {
    return '$device 上的螢幕分享已關閉';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在 $device 上開啟 Ferret →「設定」→「傳到電腦」，然後開啟「讓我的電腦詢問是否查看這個螢幕」。接著到那裡開啟$_temp0，確認它可以詢問。';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device 無法顯示詢問';
  }

  @override
  String endCannotAskBody(String device) {
    return '請在 $device 上開啟 Ferret，或允許它的通知。然後再問一次。';
  }

  @override
  String endVersionTitle(String device) {
    return '$device 需要較新的 Ferret';
  }

  @override
  String endVersionBody(String device) {
    return '請更新 $device 上的 Ferret，再試一次。';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$device 無法傳送$_temp0能顯示的畫面';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請更新 $device 和$_temp0上的 Ferret，再試一次。';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device 未連線';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在 $device 上開啟 Ferret。它和$_temp0在同一個 Wi-Fi 上嗎？';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device 沒有回應';
  }

  @override
  String endNoAnswerBody(String device) {
    return '請在 $device 上開啟 Ferret，然後再試一次。';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return '已在 $device 上停止';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return '有人在 $device 上輕觸了「停止」。';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device 停止了分享';
  }

  @override
  String endSystemEndedBody(String device) {
    return '$device 鎖定時，或有人從狀態列停止時，Android 會停止分享。請解鎖 $device，再顯示一次。';
  }

  @override
  String endLostConnectionTitle(String device) {
    return '與 $device 的連線中斷了';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請確認 $device 已開機，而且和$_temp0在同一個 Wi-Fi 上。';
  }

  @override
  String get endFailedTitle => '畫面停止了';

  @override
  String endFailedBody(String device) {
    return '$device 無法擷取它的螢幕。';
  }

  @override
  String get endDecoderFailedTitle => '這台電腦無法顯示畫面';

  @override
  String endDecoderFailedBody(String device) {
    return '來自 $device 的影片無法在這裡播放。';
  }

  @override
  String get endDecoderMissingTitle => '這台電腦暫時無法播放影片';

  @override
  String endDecoderMissingBody(String device, String package) {
    return '要在這裡顯示 $device，請安裝 $package，然後再試一次。';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return '要在這裡顯示 $device，Windows 需要 Media Feature Pack。Windows 11：設定 → 系統 → 選用功能 → 檢視功能。Windows 10：設定 → 應用程式 → 應用程式與功能 → 選用功能 → 新增功能。安裝後重新啟動電腦，然後再試一次。';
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
      other: '捨棄 $count 格',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return '正在顯示 $device 的畫面';
  }

  @override
  String sharingTitle(String device) {
    return '正在把螢幕分享給 $device';
  }

  @override
  String sharingBody(String time) {
    return '這個螢幕上的一切，對方都看得到。從 $time 開始。';
  }

  @override
  String askingTitle(String device) {
    return '$device 想查看這個螢幕';
  }

  @override
  String get askingBody => '請回答 Android 的提示。如果沒看到，請輕觸 Ferret 的通知。';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$time，$device 查看了$_temp0的螢幕，時間長度 $duration';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return '$time，你查看了 $device 的螢幕，時間長度 $duration';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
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
  String get noticeAskBody => '輕觸即可回答';

  @override
  String get noticeAskChannel => '螢幕分享要求';

  @override
  String get noticeSharingBody => '這個螢幕上的一切，對方都看得到';

  @override
  String get noticeSharingChannel => '螢幕分享';

  @override
  String get settingsAllow => '讓我的電腦詢問是否查看這個螢幕';

  @override
  String get settingsAllowBody => 'Android 每次都會詢問你。你同意之前，什麼都不會分享。';

  @override
  String sharingTitleSound(String device) {
    return '正在把螢幕和聲音分享給 $device';
  }

  @override
  String sharingBodySound(String time) {
    return '這個螢幕上的一切，對方都看得到，也聽得到聲音。從 $time 開始。';
  }

  @override
  String get noticeSharingBodySound => '這個螢幕上的一切，對方都看得到，也聽得到聲音';

  @override
  String get settingsSendSound => '同時傳送聲音';

  @override
  String get settingsSendSoundBody =>
      '顯示這個螢幕的電腦也會聽到它播放的聲音，像是音樂、影片和遊戲。只在螢幕分享期間才會傳送，而且絕不會傳送麥克風。有些 App 會阻擋這項功能，所以沒有聲音。';

  @override
  String get settingsSendSoundPermission =>
      'Android 把這項權限稱為「錄音」，並歸在「麥克風」底下。Ferret 只會擷取手機播放的聲音。';

  @override
  String get settingsSendSoundDenied =>
      'Android 沒有允許。如要變更，請在 Android 的 App 設定中開啟 Ferret，然後選擇「權限」→「麥克風」。';

  @override
  String get settingsSendSoundUnsupported => '傳送聲音需要 Android 10 以上版本。';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0無法擷取螢幕';
  }

  @override
  String get settingsHistoryTitle => '紀錄';

  @override
  String get settingsHistoryEmptyShared => '還沒有人看過這個螢幕。';

  @override
  String get clearHistory => '清除紀錄';

  @override
  String get settingsPerDevice => '如果要讓某台電腦不再詢問，請從首頁開啟它。';

  @override
  String get summaryOff => '已關閉';

  @override
  String get summaryAsks => '每次都詢問';

  @override
  String get summaryCantCapture => '無法擷取';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '詢問是否查看$_temp0的螢幕';
  }

  @override
  String get permissionAskOff => '所有電腦的螢幕功能都已關閉。請在「設定」→「傳到電腦」中開啟。';

  @override
  String healthAsks(String device) {
    return '每次都會在 $device 上詢問';
  }

  @override
  String get healthTryAgainHelp => '選擇「顯示畫面」再試一次。';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0上已關閉';
  }

  @override
  String get healthShareOffHelp => '請開啟「設定」→「傳到電腦」，然後開啟「讓我的電腦詢問是否查看這個螢幕」。';

  @override
  String healthShareBlocked(String device) {
    return '已對 $device 關閉';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '請在這個頁面往下找，對 $device 開啟「詢問是否查看$_temp0的螢幕」。';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '正在查看$_temp0的螢幕';
  }

  @override
  String get healthShareAsks => '每次都會詢問你';

  @override
  String get healthViewing => '正在這裡顯示它的畫面';

  @override
  String healthTurnedOff(String device) {
    return '$device 上已關閉';
  }

  @override
  String healthUnsupported(String device) {
    return '$device 無法分享螢幕';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device 無法顯示詢問';
  }

  @override
  String healthFailed(String device) {
    return '$device 無法擷取螢幕';
  }

  @override
  String get healthDecoderFailed => '這台電腦無法顯示畫面';

  @override
  String get healthDecoderMissing => '這台電腦需要先安裝影片解碼器';

  @override
  String get targetCable => '傳輸線';

  @override
  String get targetWireless => '無線偵錯';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在$_temp0上安裝 Android 的平台工具（內含 adb）。這個頁面會自動往下一步。';
  }

  @override
  String get setupDownloadToolTitle => '取得 Android 的輔助工具';

  @override
  String get setupDownloadToolBody =>
      'Ferret 會從 Google 下載 Android 的平台工具，約 16 MB，只需下載一次。';

  @override
  String get download => '下載';

  @override
  String get downloading => '正在下載…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '下載沒有完成。請檢查$_temp0的網際網路連線，然後再試一次。';
  }

  @override
  String get setupStartToolTitle => '啟動 Android 的輔助工具';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return 'Ferret 無法在$_temp0上啟動 adb。請開啟 Android Studio，或在「終端機」中執行 adb start-server。這個頁面會自動往下一步。';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return 'Ferret 需要你在$_temp0上同意';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在$_temp0的隱私權設定中，於「本機網路」下允許 Ferret。';
  }

  @override
  String get buttonBack => '返回';

  @override
  String get buttonHome => '主畫面';

  @override
  String get buttonRecents => '最近使用';

  @override
  String get receiverAirplayTitle => '在這裡顯示 iPhone 和 iPad 的畫面';

  @override
  String get receiverAirplayBody =>
      '這台電腦會出現在 iPhone 控制中心的「螢幕鏡像輸出」中。任何畫面顯示之前，都會先詢問你。';

  @override
  String get receiverOtherTitle => '讓其他裝置把畫面傳到這裡';

  @override
  String get receiverOtherBody => '任何畫面顯示之前，都會先詢問你。';

  @override
  String allowTitle(String device) {
    return '$device 想在這裡顯示它的畫面';
  }

  @override
  String get allow => '顯示';

  @override
  String get dontAllow => '不允許';

  @override
  String get close => '關閉';

  @override
  String get showAgain => '再顯示一次';

  @override
  String get askAgain => '再問一次';

  @override
  String askAgainIn(String time) {
    return '你可以在 $time 後再問一次。';
  }

  @override
  String get how => '怎麼做';

  @override
  String get why => '為什麼？';

  @override
  String get wake => '喚醒';

  @override
  String get notMine => '不是我的';

  @override
  String get showIt => '顯示';

  @override
  String startingCableTitle(String device) {
    return '正在顯示 $device…';
  }

  @override
  String waitingNothing(String device) {
    return '$device 上沒有任何畫面？請開啟 Ferret 的通知。';
  }

  @override
  String get waitingWhy => 'Android 每次都會詢問。Ferret 無法略過，也不會這麼做。';

  @override
  String timeLeft(String time) {
    return '剩下 $time';
  }

  @override
  String reconnectingTitle(String device) {
    return '正在重新連線到 $device…';
  }

  @override
  String lostTitle(String device) {
    return '與 $device 失去連線';
  }

  @override
  String lostBody(String device) {
    return '$device 回來後，就會自動繼續。';
  }

  @override
  String lostCableBody(String device) {
    return '請把 $device 重新插上。畫面會自動繼續。';
  }

  @override
  String notConnectedWaits(String device) {
    return '$device 連線後，就會自動開始。';
  }

  @override
  String get orDivider => '或';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '把 $device 接上$_temp0';
  }

  @override
  String get plugInBody => '你也可以在上面按一下和輸入文字。';

  @override
  String get buttonRotate => '旋轉';

  @override
  String get buttonKeyboard => '鍵盤';

  @override
  String get buttonScreenshot => '螢幕截圖';

  @override
  String screenshotSaved(String folder) {
    return '已儲存到 $folder';
  }

  @override
  String get screenshotFailed => '無法儲存螢幕截圖。';

  @override
  String get showInFinder => '在 Finder 中顯示';

  @override
  String get showInFolder => '在資料夾中顯示';

  @override
  String get buttonNotifications => '通知面板';

  @override
  String get buttonVolumeUp => '調高音量';

  @override
  String get buttonVolumeDown => '調低音量';

  @override
  String get buttonPower => '電源';

  @override
  String get more => '更多';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => '按右鍵';

  @override
  String get keyMiddleClick => '按中鍵';

  @override
  String get viewOnly => '僅供檢視';

  @override
  String viewOnlyBody(String device) {
    return '$device 只分享畫面，不分享控制。如要按一下和輸入文字，請接上傳輸線。';
  }

  @override
  String get viewOnlyAirplayBody => 'iPhone 或 iPad 只分享畫面，不分享控制。';

  @override
  String get controlWithCable => '用傳輸線控制';

  @override
  String get viewOnlyToast => '僅供檢視。';

  @override
  String get keepToolbar => '一直顯示工具列';

  @override
  String get phoneScreenOff => '關閉手機螢幕';

  @override
  String get soundTitle => '聲音';

  @override
  String get soundDetailHere => '這裡';

  @override
  String get soundDetailThere => '在手機上';

  @override
  String get soundDetailNone => '無';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在$_temp0上';
  }

  @override
  String soundThere(String device) {
    return '在 $device 上';
  }

  @override
  String get soundVolume => '音量';

  @override
  String soundMovesNote(String device) {
    return '聲音在這裡播放時，$device 會安靜下來。';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device 也會繼續播放：調低它的音量，就只會在這裡聽到。阻擋擷取的 App，例如部分影片 App，會沒有聲音。';
  }

  @override
  String soundNextTime(String device) {
    return '$device 需要再同意一次，所以聲音會在下次開始。';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device 沒有傳送聲音。請在手機上開啟 Ferret，然後選擇「設定」→「螢幕」，並開啟「同時傳送聲音」。';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device 無法傳送聲音。這需要 Android 11 以上版本，而且畫面開始時螢幕必須是解鎖的。';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device 無法傳送聲音。這需要 Android 10 以上版本，而且要安裝最新的 Ferret。';
  }

  @override
  String soundFailed(String device) {
    return '$device 無法擷取聲音。請停止，然後再顯示一次螢幕。';
  }

  @override
  String get soundNoOutput => '這台電腦無法播放聲音。請檢查它的聲音輸出。';

  @override
  String get soundAirplay => 'AirPlay 還不支援聲音。聲音會留在 iPhone 上。';

  @override
  String get soundWaiting => '正在等聲音…';

  @override
  String get qualityGood => '良好';

  @override
  String get qualitySlow => '偏慢';

  @override
  String get qualityPoor => '不佳';

  @override
  String get pictureTitle => '畫質';

  @override
  String pictureTooltip(String quality) {
    return '畫質：$quality';
  }

  @override
  String get presetAuto => '自動';

  @override
  String get presetAutoBody => 'Ferret 自動調整';

  @override
  String get presetSharp => '清晰';

  @override
  String get presetSharpBody => '完整尺寸';

  @override
  String get presetFast => '流暢';

  @override
  String get presetFastBody => '較小、較順';

  @override
  String get presetRestarts => '變更後會重新啟動畫面。';

  @override
  String presetNextTime(String device) {
    return '$device 需要再同意一次才能變更，所以會在下次套用。';
  }

  @override
  String get presetAirplay => '畫質由 iPhone 決定。';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '目前$_temp0上是基本畫質（每秒約 10 格）。';
  }

  @override
  String get details => '詳細資料';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => '傳輸線';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => '改用傳輸線顯示。';

  @override
  String noticeCableNoAsk(String device) {
    return '透過傳輸線時，$device 不會每次都詢問。請只對你自己的手機這麼做。';
  }

  @override
  String noticeSlow(String device) {
    return '與 $device 的連線偏慢。';
  }

  @override
  String noticeSlowHelp(String device) {
    return '與 $device 的連線偏慢。請靠近 Wi-Fi 基地台，或接上傳輸線。';
  }

  @override
  String get useFast => '使用「流暢」';

  @override
  String get textFieldHint => '輸入或貼上，然後按 Enter';

  @override
  String get send => '傳送';

  @override
  String replaceTitle(String current, String next) {
    return '要停止顯示 $current，改為顯示 $next 嗎？';
  }

  @override
  String replaceConfirm(String device) {
    return '顯示 $device';
  }

  @override
  String leaveTitle(String device) {
    return '要停止顯示 $device 嗎？';
  }

  @override
  String get leaveBody => '離開這個頁面會讓兩台裝置都停止分享。';

  @override
  String get keepShowing => '繼續顯示';

  @override
  String setupTitle(String device) {
    return '用傳輸線顯示 $device';
  }

  @override
  String get setupSubtitle => '手機上不需要安裝 App。';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '把手機接上$_temp0';
  }

  @override
  String get stepDebugging => '開啟 USB 偵錯';

  @override
  String get stepDebuggingOn => '在手機上：';

  @override
  String get stepDebugging1 => '「設定」→「關於手機」';

  @override
  String get stepDebugging2 => '連續輕觸「版本號碼」7 次';

  @override
  String get stepDebugging3 => '「設定」→「系統」→「開發人員選項」→「USB 偵錯」';

  @override
  String get brandsToggle => 'Samsung、小米、其他';

  @override
  String get brandsBody =>
      'Samsung：「版本號碼」在「關於手機」→「軟體資訊」裡。\n小米：改點系統版本，而不是版本號碼，另外也要開啟 USB 偵錯（安全性設定），否則按一下沒有作用。\n其他手機：在「設定」中搜尋「版本號碼」。';

  @override
  String get stepAllow => '在手機上輕觸「允許」';

  @override
  String stepAllowNamed(String device) {
    return '在 $device 上：輕觸「允許」。勾選「一律允許這台電腦」。';
  }

  @override
  String get setupWaiting => '正在等手機…';

  @override
  String get setupCables => '很多傳輸線只能充電。請換一條試試。';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '允許之後，$_temp0就能不用詢問，直接查看和控制這支手機。請只對你自己的手機這麼做。';
  }

  @override
  String get setupUnsupported => '這台電腦無法透過傳輸線顯示手機。';

  @override
  String airplayOn(String device) {
    return '在 $device 上：';
  }

  @override
  String get airplayStep1 => '開啟控制中心（從右上角往下滑）';

  @override
  String get airplayStep2 => '輕觸「螢幕鏡像輸出」';

  @override
  String airplayStep3(String computer) {
    return '選擇「$computer」';
  }

  @override
  String airplayListeningLeft(String time) {
    return '正在聆聽… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote => '僅供檢視，沒有聲音。Beta：iOS 更新可能會讓它無法使用。';

  @override
  String get airplayMacTitle => 'Mac 本來就能這樣做';

  @override
  String airplayMacBody(String device) {
    return '在 $device 上，從「螢幕鏡像輸出」選擇這台 Mac，或使用 iPhone 鏡像輸出。';
  }

  @override
  String get useFerretAnyway => '還是用 Ferret';

  @override
  String airplayConnecting(String device) {
    return '$device 正在連線';
  }

  @override
  String get airplayConnectingBody => '這是裝置自己取的名稱。只有確定是你的裝置，才選擇同意。';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '沒有人選擇$_temp0';
  }

  @override
  String get airplayTimedOutBody => 'Ferret 聆聽了 2 分鐘，然後停止了。';

  @override
  String get listenAgain => '再聆聽一次';

  @override
  String viewingDetail(String time, String way) {
    return '從 $time 開始 · $way';
  }

  @override
  String viewingAsking(String device) {
    return '正在詢問 $device…';
  }

  @override
  String get lookForCableTitle => '尋找接上傳輸線的手機';

  @override
  String get lookForCableBody => '顯示所有已接上並開啟 USB 偵錯的 Android 手機。';

  @override
  String get summaryCable => '尋找傳輸線';

  @override
  String sharingReconnecting(String device) {
    return '$device 斷線了。請稍等一下，等它回來。';
  }

  @override
  String get endStoppedHereTitle => '已停止';

  @override
  String endStoppedHereBody(String device) {
    return '$device 不再分享螢幕。';
  }

  @override
  String get allowNoticeBody => '只有確定是你的裝置，才選擇同意。';

  @override
  String get controlAsk => '控制';

  @override
  String get controlAsking => '正在詢問…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在 $device 上輕觸「一次」或「一律」，讓$_temp0在上面按一下和輸入文字。';
  }

  @override
  String noticeControlAllowed(String device) {
    return '你現在可以在 $device 上按一下和輸入文字了。';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device 拒絕了控制。你還是可以觀看。';
  }

  @override
  String noticeControlTimedOut(String device) {
    return '$device 上沒有人回應。按一下「控制」再問一次。';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device 停止了控制。你還是可以觀看。';
  }

  @override
  String viewOnlySetupBody(String device) {
    return '如要透過 Wi-Fi 按一下和輸入文字，請在 $device 上開啟 Ferret 控制：在那裡開啟 Ferret，然後選擇「設定」→「傳到電腦」。';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return '要讓「$computer」在顯示螢幕時控制「$phone」嗎？';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return '要讓「$computer」控制「$phone」嗎？';
  }

  @override
  String controlAskBody(String computer) {
    return '顯示這個螢幕期間，$computer 可以在這裡輕觸、滑動和輸入文字，直到你停止。';
  }

  @override
  String get controlAlways => '一律';

  @override
  String get controlOnce => '一次';

  @override
  String get controlNo => '不要';

  @override
  String controlledTitle(String computer) {
    return '正在被 $computer 控制';
  }

  @override
  String get controlledBody => '它顯示這個螢幕期間，可以在這裡輕觸和輸入文字。';

  @override
  String get controlStop => '停止控制';

  @override
  String get controlStopSharing => '停止分享';

  @override
  String get noticeControlChannel => '來自電腦的控制';

  @override
  String get settingsControlTitle => '來自電腦的控制';

  @override
  String get settingsControlPowerUps =>
      '顯示這個螢幕的電腦，可以透過「加強功能」在這裡輕觸和輸入文字。它會先詢問你。';

  @override
  String get settingsControlService =>
      'Ferret 控制已開啟。顯示這個螢幕的電腦，在詢問你之後，就可以在這裡輕觸和輸入文字。';

  @override
  String get settingsControlOff =>
      '如要讓顯示這個螢幕的電腦在這裡輕觸和輸入文字，請在 Android 的「無障礙」設定中開啟 Ferret 控制。';

  @override
  String get settingsControlTurnOn => '開啟 Ferret 控制…';

  @override
  String get settingsControlTurnOnShort => '開啟控制…';

  @override
  String get settingsControlOpen => '無障礙設定';

  @override
  String get settingsControlOpenShort => '開啟設定';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台電腦',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0不用詢問就能控制$_temp1。';
  }

  @override
  String get settingsControlAskAgain => '每次都詢問';

  @override
  String get controlDisclosureTitle => '要開啟 Ferret 控制嗎？';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return 'Ferret 控制是 Android 的無障礙服務。有了它，你配對過的電腦就能在$_temp0上輕觸、滑動、按「返回」和「主畫面」，以及輸入文字。\n\n只有在你把這個螢幕顯示給那台電腦，而且同意控制時，它才會動作。整段期間都會有通知告訴你，還有「停止」按鈕。\n\n為了輸入文字，它會讀取你正在輸入的文字欄位。它不會讀取其他內容、不會保存任何資料，也不會把任何資料傳到別處。';
  }

  @override
  String get controlDisclosureSteps => '接著在「無障礙」中，輕觸「Ferret 控制」並開啟它。';

  @override
  String get controlDisclosureOpen => '開啟設定';

  @override
  String get notNow => '稍後再說';

  @override
  String useCamera(String device) {
    return '使用 $device 的相機';
  }

  @override
  String get useCameraShort => '使用相機';

  @override
  String cameraWindowTitle(String device) {
    return '$device — 相機';
  }

  @override
  String get cameraSavePicture => '儲存照片';

  @override
  String get cameraSwitch => '切換相機';

  @override
  String get cameraUseAgain => '再次使用';

  @override
  String get cameraPictureNote => '720p，每秒 30 格，和網路攝影機一樣。';

  @override
  String cameraWaitingBody(String device) {
    return '請在 $device 上輕觸「一次」或「一律」來開啟相機。';
  }

  @override
  String cameraWaitingNothing(String device) {
    return '$device 上沒有任何畫面？請在那裡開啟 Ferret。';
  }

  @override
  String cameraDeniedBody(String device) {
    return '有人在 $device 上輕觸了「不要」。';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device 忙碌中';
  }

  @override
  String get cameraBusyBody => '它的螢幕或相機已經在為某台裝置使用。請先停止那一個。';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device 無法分享相機';
  }

  @override
  String get cameraUnsupportedBody => '使用手機的相機，需要安裝最新 Ferret 的 Android 手機。';

  @override
  String cameraTurnedOffTitle(String device) {
    return '$device 上的相機已關閉';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在 $device 上開啟 Ferret →「設定」→「傳到電腦」，然後開啟「讓我的電腦詢問是否使用這個相機」。接著到那裡開啟$_temp0，確認它可以詢問。';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device 無法開啟相機';
  }

  @override
  String cameraCannotStartBody(String device) {
    return '請在 $device 上開啟 Ferret 並允許相機。然後再問一次。';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return '$device 的相機已關閉。';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device 關閉了相機';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android 關閉了相機，或是被其他 App 佔用。等 $device 準備好後，再使用一次。';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device 無法啟動相機。';
  }

  @override
  String cameraViewingTitle(String device) {
    return '正在使用 $device 的相機';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return '$time，你使用了 $device 的相機，時間長度 $duration';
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
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$time，$device 使用了$_temp0的相機，時間長度 $duration';
  }

  @override
  String cameraLeaveTitle(String device) {
    return '要停止使用 $device 的相機嗎？';
  }

  @override
  String get cameraLeaveBody => '離開這個頁面會關閉相機。';

  @override
  String get cameraKeep => '保持開啟';

  @override
  String cameraAskTitle(String computer) {
    return '$computer 想使用你的相機';
  }

  @override
  String get cameraAskBody => '在你停止之前，它可以透過相機看到畫面，也可以透過麥克風聽到聲音。';

  @override
  String cameraOnTitle(String computer) {
    return '已為 $computer 開啟相機';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '它可以透過$_temp0看到和聽到。從 $time 開始。';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '它可以透過$_temp0的相機看到畫面。麥克風已關閉。從 $time 開始。';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '它可以透過$_temp0看到和聽到';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '它可以透過$_temp0的相機看到畫面';
  }

  @override
  String get noticeCameraChannel => '給電腦用的相機';

  @override
  String get settingsCameraTitle => '給電腦用的相機';

  @override
  String get settingsCameraAllow => '讓我的電腦詢問是否使用這個相機';

  @override
  String get settingsCameraAllowBody =>
      '你可以回答「一次」、「一律」或「不要」。相機開啟期間，會一直顯示附有「停止」的通知。';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台電腦不用詢問就能使用這個相機。',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '詢問是否使用$_temp0的相機';
  }

  @override
  String get permissionCameraAskOff => '所有電腦的相機都已關閉。請在「設定」→「傳到電腦」中開啟。';

  @override
  String get cameraTitle => '相機';

  @override
  String displayUse(String device) {
    return '用 $device 當作螢幕';
  }

  @override
  String displayStopUsing(String device) {
    return '停止用 $device 當作螢幕';
  }

  @override
  String get displayUseShort => '當作螢幕';

  @override
  String get displayStopShort => '停止延伸';

  @override
  String displayAskingTitle(String device) {
    return '正在詢問 $device 能否當作螢幕…';
  }

  @override
  String displayAskingBody(String device) {
    return '$device 上的人必須在那裡同意。';
  }

  @override
  String displayStartingTitle(String device) {
    return '正在為 $device 建立螢幕…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$device 是$_temp0的螢幕';
  }

  @override
  String displayExtendingDetail(String time) {
    return '從 $time 開始 · 請在「系統設定」→「顯示器」中排列';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device 拒絕當作螢幕',
        'timedOut': '$device 上沒有人回應',
        'busy': '$device 已經是另一台電腦的螢幕',
        'unsupported': '$device 還不能當作螢幕。請更新那裡的 Ferret。',
        'notConnected': '$device 未連線',
        'noAnswer': '$device 沒有回應',
        'cannotExtend': '這台 Mac 無法建立額外的螢幕。需要 macOS 12.3 以上版本。',
        'needsScreenRecording': '請在「螢幕錄製」中允許 Ferret，才能用 $device 當作螢幕',
        'stoppedHere': '已停止用 $device 當作螢幕',
        'stoppedThere': '$device 已停止當作螢幕',
        'lostConnection': '與 $device 失去連線，所以它的螢幕消失了',
        'systemEnded': 'macOS 結束了 $device 上的螢幕',
        'other': '$device 上的螢幕已停止運作',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      '「系統設定」→「隱私權和安全性」→「螢幕錄製」。開啟 Ferret，然後結束並重新開啟它。開關是灰色的？如果是公司的 Mac，由你的 IT 團隊決定。';

  @override
  String get displayOpenSettings => '開啟設定';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'android': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$device 想把$_temp0當作螢幕';
  }

  @override
  String get displayAllowBody => '你的滑鼠和鍵盤可以在它的桌面上使用。只有確定是你的裝置，才選擇允許。';

  @override
  String get displayAllow => '允許';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'android': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0是 $device 的螢幕';
  }

  @override
  String displayShowingDetail(String time) {
    return '從 $time 開始 · 按 Esc 結束全螢幕';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — 螢幕';
  }

  @override
  String displayConnectingTitle(String device) {
    return '正在連線到 $device…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device 正在建立和這個螢幕一樣大的螢幕。';
  }

  @override
  String displayBarTitle(String device) {
    return '$device 的螢幕';
  }

  @override
  String get displayEscHint => '按 Esc 結束全螢幕';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'android': '這支手機',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device 停止把$_temp0當作螢幕',
        'stoppedHere': '已停止當作 $device 的螢幕',
        'lostConnection': '與 $device 失去連線',
        'noAnswer': '$device 沒有傳送它的螢幕',
        'denied': '$device 收回了邀請',
        'other': '$device 的螢幕已停止運作',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device 還不能接受你的點按：請在那裡允許 Ferret 使用輔助使用。';
  }

  @override
  String get displayAllowBodyTouch => '你的手指會當作它的滑鼠。只有確定是你的裝置，才選擇允許。';

  @override
  String displayShowingSince(String time) {
    return '從 $time 開始';
  }

  @override
  String get displayTouchHint => '輕點是按一下 · 按住是按右鍵 · 兩指捲動';

  @override
  String displayHandleLabel(String device) {
    return '顯示 $device 螢幕的工具列';
  }

  @override
  String displayStopTitle(String device) {
    return '要停止當作 $device 的螢幕嗎？';
  }

  @override
  String displayStopBody(String device) {
    return '它在這個螢幕上的視窗會回到 $device。';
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
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0是 $device 的螢幕';
  }

  @override
  String get displayingBody => '輕觸即可再次查看。在背景執行 10 分鐘後，會自動停止。';

  @override
  String get desktop => '桌面';

  @override
  String get openAppShort => '打開 App';

  @override
  String openAppOn(String device) {
    return '在視窗中打開 $device 上的 App';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — 桌面';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '按 $key 結束全螢幕';
  }

  @override
  String desktopSearchHint(String device) {
    return '搜尋 $device 的應用程式';
  }

  @override
  String desktopOnPhone(String device) {
    return '在 $device 上開啟的應用程式';
  }

  @override
  String get appKeepOnTop => '保持置頂';

  @override
  String appMoveToPhone(String device) {
    return '移回 $device';
  }

  @override
  String get appOpenOwnWindow => '在獨立視窗中開啟';

  @override
  String get appMoveToDesktop => '移到桌面';

  @override
  String get desktopFavourites => '我的最愛';

  @override
  String get desktopRecent => '最近';

  @override
  String get desktopAllApps => '所有應用程式';

  @override
  String desktopNoResults(String query) {
    return '沒有符合「$query」的應用程式';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent%';
  }

  @override
  String get desktopSettings => '設定';

  @override
  String get desktopSettingsApp => '桌面設定';

  @override
  String get desktopWallpaperTracks => '足跡';

  @override
  String get desktopWallpaperPaws => '爪印';

  @override
  String get desktopWallpaperRelay => '接力';

  @override
  String get desktopWallpaperOled => '純黑（OLED）';

  @override
  String get desktopPhoneApps => '手機 App';

  @override
  String get desktopAppSize => 'App 大小';

  @override
  String get desktopAppSizeKeywords => '縮放 放大 縮小 更大 更小 文字';

  @override
  String get desktopAppSizeNote => '從現在起開啟的 App 會使用新的大小。';

  @override
  String get desktopPictures => '圖片';

  @override
  String get desktopAddFavourite => '加入我的最愛';

  @override
  String get desktopRemoveFavourite => '從我的最愛移除';

  @override
  String desktopLoading(String device) {
    return '正在查看 $device 的應用程式…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return '連接 $device';
  }

  @override
  String get desktopNeedsCableBody =>
      '桌面會透過 adb 開啟手機上的 App：開啟 USB 偵錯的 USB 傳輸線，或同一個 Wi-Fi 下的無線偵錯。';

  @override
  String get desktopNeedsAndroidTitle => '桌面需要 Android 10 或以上版本';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device 執行的是 Android $version。';
  }

  @override
  String get desktopNoAppsTitle => '找不到應用程式';

  @override
  String desktopNoAppsBody(String device) {
    return '請解鎖 $device 後再試一次。';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device 無法同時傳送更多應用程式';
  }

  @override
  String desktopLimitBody(String app) {
    return '關閉它的一個視窗即可開啟 $app。';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app 已回到 $device';
  }

  @override
  String get desktopLeftBehindBody => 'Ferret 無法將其切換到前景。請從手機的最近使用的應用程式中開啟它。';

  @override
  String desktopWelcomeTitle(String device) {
    return '$device 的 App 在 Dock 中';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return '按一下 App 即可在視窗中打開，或按 $keys 搜尋所有 App。';
  }

  @override
  String get desktopWelcomeBodyNoKeys => '按一下 App 即可在視窗中打開，或用放大鏡搜尋所有 App。';

  @override
  String appOpening(String app) {
    return '正在開啟 $app…';
  }

  @override
  String appMoving(String app, String device) {
    return '正在從 $device 移動 $app…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app 留在了 $device 上';
  }

  @override
  String get appStayedBody => '有些 App 只能在手機自己的螢幕上開啟。正在分割畫面？離開分割畫面後再試一次。';

  @override
  String appLockedTitle(String device) {
    return '解鎖 $device';
  }

  @override
  String appLockedBody(String app) {
    return '解鎖後，$app 會立即在這裡開啟。';
  }

  @override
  String get endPhoneLockedBody => '請解鎖後再試一次。';

  @override
  String appFailedTitle(String device, String app) {
    return '$device 無法傳送 $app';
  }

  @override
  String get appFailedBody => '請再試一次，或重新啟動手機。';

  @override
  String appDisconnectedTitle(String device) {
    return '$device 已中斷連線';
  }

  @override
  String appDisconnectedBody(String app) {
    return '重新連接後，再開啟 $app。';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return '無法查看 $device 的應用程式';
  }

  @override
  String dropHoverTitle(String device) {
    return '放開即可傳送到 $device';
  }

  @override
  String get dropHoverAdb => '應用程式（.apk）會被安裝，其他檔案會放進「下載」。';

  @override
  String get dropHoverFerret =>
      '檔案會放到 Ferret 儲存收到內容的位置。如要安裝應用程式，請接上傳輸線或開啟無線偵錯。';

  @override
  String filesCopying(String file, String device, int percent) {
    return '正在將 $file 複製到 $device… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在將 $count 個檔案複製到 $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return '正在將 $file 傳送到 $device… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在將 $count 個檔案傳送到 $device… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return '正在將 $app 複製到 $device… $percent%';
  }

  @override
  String appInstalling(String app) {
    return '正在安裝 $app…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return '正在安裝 $app（$index/$total）…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return '正在安裝 $app… 請看看 $device，它可能正在詢問你。';
  }

  @override
  String appInstalled(String app) {
    return '已安裝 $app。';
  }

  @override
  String appUpdated(String app) {
    return '已更新 $app。';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已安裝 $count 個應用程式。',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '已安裝 $installed 個應用程式',
    );
    return '$_temp0，$failed 個未安裝。';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device 上已有較新版本的 $app。它的資料可能無法用於這個舊版本。';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device 保留了較新的 $app。Android 只允許測試版本退回舊版本。';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$device 上的 $app 來自其他開發者。請先在那裡解除安裝，再安裝這個。解除安裝會刪除它的資料，請先備份。';
  }

  @override
  String appNoSpace(String device, String app) {
    return '$device 空間不足，無法安裝 $app。';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app 不適用於 $device。';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app 需要較新版本的 Android。';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device 封鎖了來自電腦的安裝。';
  }

  @override
  String appCouldNotInstall(String app) {
    return '無法安裝 $app。';
  }

  @override
  String appFailureCode(String code) {
    return 'Android 回報：$code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file 在 $device 的「下載」中。';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個檔案在 $device 的「下載」中。',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret 暫時無法安裝 .$extension 檔案。它在 $device 的「下載」中。';
  }

  @override
  String get foldersNotYet => '暫時無法傳送資料夾。';

  @override
  String filesCouldNotSend(String file, String device) {
    return '無法將 $file 傳送到 $device。';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '無法將 $count 個檔案傳送到 $device。',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file 已在 $device 上。如要從這裡安裝，請接上傳輸線或開啟無線偵錯。';
  }

  @override
  String filesSent(String file, String device) {
    return '已將 $file 傳送到 $device。';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已將 $count 個檔案傳送到 $device。',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => '仍然嘗試';

  @override
  String get openApp => '開啟';

  @override
  String get showDetails => '詳細資料';

  @override
  String get showFailed => '顯示';

  @override
  String get sendFile => '傳送檔案…';

  @override
  String closeAppTitle(String app) {
    return '要關閉 $app 嗎？';
  }

  @override
  String closeAppBody(String device) {
    return '它在 $device 上也會關閉。';
  }

  @override
  String closeAppNamed(String app) {
    return '關閉 $app';
  }

  @override
  String get dontAskAgain => '不再詢問';

  @override
  String get forceStop => '強制停止';

  @override
  String forceStopTitle(String app) {
    return '要強制停止 $app 嗎？';
  }

  @override
  String forceStopBody(String device) {
    return '它在 $device 上的所有動作都會停止，包括背景執行。未儲存的內容可能會遺失。';
  }

  @override
  String get desktopAskBeforeClosing => '關閉應用程式前詢問';

  @override
  String get desktopAskBeforeClosingKeywords => '關閉 退出 停止 確認 視窗';

  @override
  String get desktopOpenInWindow => '在視窗中開啟';
}
