// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class PowerLocalizationsZh extends PowerLocalizations {
  PowerLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '增强功能';

  @override
  String get back => '返回';

  @override
  String get settingsUnsupported => '增强功能是 Android 手机的额外能力。这里没有需要设置的内容。';

  @override
  String get settingsSummaryStandard =>
      'Ferret 作为普通应用运行。有了 Shizuku 或 root，它还能在后台发送你的剪贴板。';

  @override
  String get settingsSummaryShizuku => 'Shizuku 已打开。Ferret 可以在后台发送你的剪贴板。';

  @override
  String get settingsSummaryRoot => 'Root 已打开。Ferret 可以在后台发送你的剪贴板，重新启动后也一样。';

  @override
  String get settingsOpen => '打开增强功能';

  @override
  String get settingsShortStandard => '关闭';

  @override
  String get settingsShortShizuku => 'Shizuku 已开';

  @override
  String get settingsShortRoot => 'Root 已开';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0让 Ferret 能做什么';
  }

  @override
  String get rungBasic => '基础';

  @override
  String get rungNotifications => '+ 通知';

  @override
  String get rungMessagesAndCalls => '+ 短信和通话';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => '已开';

  @override
  String get rungOff => '还没打开';

  @override
  String get perkFiles => '发送和接收文件';

  @override
  String get perkClipboardTap => '点按一下就能发送剪贴板';

  @override
  String get perkHandoff => '在另一台设备上接续网页';

  @override
  String get perkMedia => '控制正在播放的内容';

  @override
  String get perkFind => '让丢失的设备响铃';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '在你的其他设备上查看$_temp0的通知';
  }

  @override
  String get perkReplies => '直接在那里回复和关闭通知';

  @override
  String get perkMessages => '在电脑上阅读并回复短信';

  @override
  String get perkCalls => '查看谁来电，并接听或拒接';

  @override
  String get perkClipboardBackground => '自动发送你复制的内容，后台也一样';

  @override
  String get perkOneTapSetup => '一键打开通知使用权和后台运行';

  @override
  String get perkSameAsShizuku => 'Shizuku 带来的一切';

  @override
  String get perkSurvivesRestart => '手机重新启动后仍然有效';

  @override
  String get notificationsOpenSettings => '打开通知使用权';

  @override
  String get notificationsOpenShort => '打开设置';

  @override
  String get notificationsTurnOnNow => '立即打开';

  @override
  String get notificationsRestricted =>
      '如果 Android 提示这项设置受限，请打开“应用信息”，点按右上角的三个点，选择“允许受限设置”，然后重试。';

  @override
  String get appInfo => '应用信息';

  @override
  String get messagesHint => '打开“短信”或“通话”时，Ferret 会请求这些权限。不小心拒绝了？请在“应用信息”里更改。';

  @override
  String get shizukuTitle => '设置 Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku 是一款免费的开源应用。它让 Ferret 无需 root 你的手机，就能做几件 Android 只留给系统的事。';

  @override
  String get stepInstallTitle => '1. 安装 Shizuku';

  @override
  String get stepInstallBody => '从它的网站获取。F-Droid 上也有。';

  @override
  String get stepInstallButton => '获取 Shizuku';

  @override
  String get stepStartTitle => '2. 启动 Shizuku';

  @override
  String get stepStartBody => '打开 Shizuku，按它的启动步骤操作，然后回到这里。你回来时 Ferret 会重新检查。';

  @override
  String get stepStartButton => '打开 Shizuku';

  @override
  String get stepAllowTitle => '3. 允许 Ferret';

  @override
  String get stepAllowBody => 'Shizuku 会询问是否允许 Ferret 使用它。请选择“始终允许”。';

  @override
  String get stepAllowButton => '允许 Ferret';

  @override
  String get shizukuOn => 'Shizuku 已打开。';

  @override
  String get shizukuOnBody =>
      '下一步：在设置 → 剪贴板中打开“在后台自动发送”。手机重新启动后 Shizuku 会停止，请从它的应用里再次启动。';

  @override
  String get stopUsingShizuku => '停止使用 Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku 拒绝了。请打开 Shizuku，在它的应用列表里允许 Ferret，然后重试。';

  @override
  String get noticeShizukuNotOpened => '无法打开 Shizuku。请检查它是否已安装。';

  @override
  String get noticeLinkFailed => '无法打开浏览器。请在 F-Droid 或 GitHub 上搜索 Shizuku。';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return 'Android 没有接受这项更改。请重试，或者在$_temp0的设置里打开它。';
  }

  @override
  String get noticeRootRefused => 'Root 权限被拒绝。请在你的 root 管理器里允许 Ferret，然后重试。';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '无法打开$_temp0的设置。请打开设置，再依次点按“应用”、Ferret。';
  }

  @override
  String get batteryTitle => '让 Ferret 在后台保持运行';

  @override
  String get batteryBody => '防止 Android 让 Ferret 休眠，你的设备就能保持连接。';

  @override
  String get batteryOn => 'Ferret 可以在后台运行。';

  @override
  String get turnOn => '打开';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0没有 root，也不需要：Shizuku 提供同样的功能。';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '在$_temp0上发现了 root。';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '在$_temp0上发现了 root（$manager）。';
  }

  @override
  String get rootWarning =>
      'Root 会让应用完全控制你的手机。只有在你自己 root 了手机时才打开它。Ferret 只会把 root 用于上面列出的功能，别无他用，而且只在这个开关打开时使用。';

  @override
  String get useRoot => '使用 root';

  @override
  String get rootPromptHint => '你的 root 管理器会请你确认。';

  @override
  String get rootOn => 'Root 已打开。';

  @override
  String get stopUsingRoot => '停止使用 root';

  @override
  String get cardStartShizuku => '启动 Shizuku，Ferret 就会自动发送你复制的内容。';

  @override
  String get cardAllowShizuku => '允许 Shizuku，Ferret 就会自动发送你复制的内容。';

  @override
  String get cardShizukuStopped =>
      'Shizuku 已停止，所以后台剪贴板已暂停。手机每次重新启动它都会停止。请再次启动。';

  @override
  String get cardShizukuRevoked => 'Shizuku 不再允许 Ferret，所以后台剪贴板已暂停。';

  @override
  String get cardUseRoot => '使用 root，Ferret 就会自动发送你复制的内容。';

  @override
  String get cardRootLost => 'Root 权限被收回了，所以后台剪贴板已暂停。';

  @override
  String get cardSetUp => '打开增强功能';

  @override
  String get cardAskAgain => '再次询问';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class PowerLocalizationsZhHant extends PowerLocalizationsZh {
  PowerLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '加強功能';

  @override
  String get back => '返回';

  @override
  String get settingsUnsupported => '加強功能是 Android 手機的額外能力。這裡沒有要設定的東西。';

  @override
  String get settingsSummaryStandard =>
      'Ferret 以一般 App 的方式執行。有了 Shizuku 或 root，它還能在背景傳送你的剪貼簿。';

  @override
  String get settingsSummaryShizuku => 'Shizuku 已開啟。Ferret 可以在背景傳送你的剪貼簿。';

  @override
  String get settingsSummaryRoot => 'Root 已開啟。Ferret 可以在背景傳送你的剪貼簿，重新開機後也一樣。';

  @override
  String get settingsOpen => '開啟加強功能';

  @override
  String get settingsShortStandard => '關閉';

  @override
  String get settingsShortShizuku => 'Shizuku 已開啟';

  @override
  String get settingsShortRoot => 'Root 已開啟';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0讓 Ferret 能做什麼';
  }

  @override
  String get rungBasic => '基本';

  @override
  String get rungNotifications => '+ 通知';

  @override
  String get rungMessagesAndCalls => '+ 簡訊和通話';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ Root';

  @override
  String get rungOn => '已開啟';

  @override
  String get rungOff => '尚未開啟';

  @override
  String get perkFiles => '傳送和接收檔案';

  @override
  String get perkClipboardTap => '一鍵傳送你的剪貼簿';

  @override
  String get perkHandoff => '在另一台裝置上接續網頁';

  @override
  String get perkMedia => '控制正在播放的內容';

  @override
  String get perkFind => '讓遺失的裝置響鈴';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板的',
        'other': '這支手機的',
      },
    );
    return '在你的其他裝置上查看$_temp0通知';
  }

  @override
  String get perkReplies => '直接在那裡回覆或關閉通知';

  @override
  String get perkMessages => '在電腦上閱讀並回覆簡訊';

  @override
  String get perkCalls => '看看是誰來電，並接聽或拒接';

  @override
  String get perkClipboardBackground => '自動傳送你複製的內容，在背景也一樣';

  @override
  String get perkOneTapSetup => '一鍵開啟通知存取權和背景執行';

  @override
  String get perkSameAsShizuku => 'Shizuku 增加的所有功能';

  @override
  String get perkSurvivesRestart => '手機重新開機後仍可使用';

  @override
  String get notificationsOpenSettings => '開啟通知存取權';

  @override
  String get notificationsOpenShort => '開啟設定';

  @override
  String get notificationsTurnOnNow => '立即開啟';

  @override
  String get notificationsRestricted =>
      '如果 Android 說這項設定受到限制，請開啟「應用程式資訊」，輕觸右上角的三個點，再選擇「允許受限制的設定」。然後再試一次。';

  @override
  String get appInfo => '應用程式資訊';

  @override
  String get messagesHint =>
      '你開啟「訊息」或「通話」時，Ferret 會要求這些權限。不小心拒絕了嗎？請到「應用程式資訊」更改。';

  @override
  String get shizukuTitle => '設定 Shizuku';

  @override
  String get shizukuIntro =>
      'Shizuku 是免費的開放原始碼 App。它讓 Ferret 不必 root 你的手機，就能做幾件 Android 只留給系統的事。';

  @override
  String get stepInstallTitle => '1. 安裝 Shizuku';

  @override
  String get stepInstallBody => '從它的網站取得。F-Droid 上也有。';

  @override
  String get stepInstallButton => '取得 Shizuku';

  @override
  String get stepStartTitle => '2. 啟動 Shizuku';

  @override
  String get stepStartBody => '開啟 Shizuku，依照它的啟動步驟操作，再回到這裡。你回來後，Ferret 會重新檢查。';

  @override
  String get stepStartButton => '開啟 Shizuku';

  @override
  String get stepAllowTitle => '3. 允許 Ferret';

  @override
  String get stepAllowBody => 'Shizuku 會詢問是否讓 Ferret 使用它。請選擇「一律允許」。';

  @override
  String get stepAllowButton => '允許 Ferret';

  @override
  String get shizukuOn => 'Shizuku 已開啟。';

  @override
  String get shizukuOnBody =>
      '接下來：到「設定」→「剪貼簿」開啟「在背景自動傳送」。手機重新開機後 Shizuku 會停止，請從它的 App 再啟動一次。';

  @override
  String get stopUsingShizuku => '停止使用 Shizuku';

  @override
  String get noticeShizukuRefused =>
      'Shizuku 拒絕了。請開啟 Shizuku，在它的 App 清單中允許 Ferret，再試一次。';

  @override
  String get noticeShizukuNotOpened => '無法開啟 Shizuku。請確認已安裝。';

  @override
  String get noticeLinkFailed => '無法開啟瀏覽器。請到 F-Droid 或 GitHub 搜尋 Shizuku。';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板的',
        'other': '這支手機的',
      },
    );
    return 'Android 沒有接受這項變更。請再試一次，或到$_temp0「設定」中開啟。';
  }

  @override
  String get noticeRootRefused => 'Root 存取被拒絕。請在你的 root 管理工具中允許 Ferret，再試一次。';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板的',
        'other': '這支手機的',
      },
    );
    return '無法開啟$_temp0「設定」。請開啟「設定」，再選擇「應用程式」和 Ferret。';
  }

  @override
  String get batteryTitle => '讓 Ferret 在背景持續執行';

  @override
  String get batteryBody => '避免 Android 讓 Ferret 進入休眠，這樣你的裝置才能保持連線。';

  @override
  String get batteryOn => 'Ferret 可以在背景執行。';

  @override
  String get turnOn => '開啟';

  @override
  String get rootTitle => 'Root';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0沒有 root，也不需要：Shizuku 提供相同的功能。';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '在$_temp0上找到 root。';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '在$_temp0上找到 root（$manager）。';
  }

  @override
  String get rootWarning =>
      'Root 會讓 App 完全控制你的手機。只有在你自己 root 了手機時才開啟。Ferret 只會把 root 用在上面列出的功能，不會用在別的地方，而且只在這個開關開啟時才使用。';

  @override
  String get useRoot => '使用 root';

  @override
  String get rootPromptHint => '你的 root 管理工具會要求你確認。';

  @override
  String get rootOn => 'Root 已開啟。';

  @override
  String get stopUsingRoot => '停止使用 root';

  @override
  String get cardStartShizuku => '啟動 Shizuku，Ferret 就會自動傳送你複製的內容。';

  @override
  String get cardAllowShizuku => '允許 Shizuku，Ferret 就會自動傳送你複製的內容。';

  @override
  String get cardShizukuStopped =>
      'Shizuku 已停止，所以背景剪貼簿已暫停。手機每次重新開機它都會停止。請再啟動一次。';

  @override
  String get cardShizukuRevoked => 'Shizuku 已不再允許 Ferret，所以背景剪貼簿已暫停。';

  @override
  String get cardUseRoot => '使用 root，Ferret 就會自動傳送你複製的內容。';

  @override
  String get cardRootLost => 'Root 存取權已被收回，所以背景剪貼簿已暫停。';

  @override
  String get cardSetUp => '開啟加強功能';

  @override
  String get cardAskAgain => '再問一次';
}
