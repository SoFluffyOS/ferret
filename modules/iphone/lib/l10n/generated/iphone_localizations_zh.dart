// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class IphoneLocalizationsZh extends IphoneLocalizations {
  IphoneLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return '正在 $device 上播放';
  }

  @override
  String pausedOn(String device) {
    return '$device 上已暂停';
  }

  @override
  String get play => '播放';

  @override
  String get pause => '暂停';

  @override
  String get next => '下一首';

  @override
  String get previous => '上一首';

  @override
  String get volumeUp => '调高音量';

  @override
  String get volumeDown => '调低音量';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 没有回应。请让它靠近$_temp0，然后重试。';
  }

  @override
  String get problemBluetoothOffTitle => '蓝牙已关闭';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '请打开$_temp0上的蓝牙，才能在这里接收 iPhone 的通知和媒体。';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret 无法使用蓝牙';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '请在$_temp0的隐私设置里允许 Ferret 使用蓝牙，然后重试。';
  }

  @override
  String get problemNoDeviceTitle => '选择你的 iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '先把它与$_temp0配对，然后在 Ferret 里选择它。';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 没有与$_temp0共享';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '请在 $device 上打开“设置”→“蓝牙”，轻点$_temp0旁边的 ⓘ，然后打开“共享系统通知”。列表里没有？请重新配对。';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => '蓝牙设置';

  @override
  String get openFailed => '无法打开蓝牙设置。请从系统设置里打开。';

  @override
  String get setUp => '设置';

  @override
  String get tryAgain => '重试';

  @override
  String get settingsEnable => '连接 iPhone';

  @override
  String get settingsEnableBody => '通过蓝牙显示它的通知和正在播放的内容。iPhone 上无需安装任何东西。';

  @override
  String get worksTitle => 'iPhone 能做什么';

  @override
  String get worksBody =>
      '通知会即时显示，并可以“清除”、“接听”和“拒接”。可以播放、暂停、切歌，以及调节 iPhone 正在播放内容的音量。';

  @override
  String get limitsTitle => '暂时还不行';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在$_temp0上读取和发送短信（短信和 iMessage 信息）以及接听电话。文件、剪贴板和接力只有 Apple 自己的设备才能用。';
  }

  @override
  String get macNoteTitle => 'Mac 上的 Beta 功能';

  @override
  String get macNote =>
      '只有在 macOS 本身通过蓝牙连着 iPhone 时才能用，而且 macOS 可能会把 iPhone 的通知留给自己。';

  @override
  String get statusUnsupported => '这台电脑没有蓝牙低功耗（Bluetooth LE），而连接 iPhone 需要它。';

  @override
  String get statusNotConfigured => '这个版本的 Ferret 不允许使用蓝牙。';

  @override
  String statusConnecting(String device) {
    return '正在连接 $device…';
  }

  @override
  String statusConnected(String device) {
    return '已连接到 $device';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device 不在范围内。它回来后 Ferret 会重新连接。';
  }

  @override
  String statusFailed(String device) {
    return '无法与 $device 通信。稍后会再试。';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0上不可用';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device 不在范围内';
  }

  @override
  String summaryNotShared(String device) {
    return '$device 没有共享';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 没有共享它的通知。请在 $device 上打开“设置”→“蓝牙”，轻点$_temp0旁边的 ⓘ，然后打开“共享系统通知”。';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 没有与$_temp0共享它正在播放的内容。';
  }

  @override
  String get setupTitle => '配对你的 iPhone';

  @override
  String get setupStepUnlock => '在 iPhone 上：解锁后打开“设置”→“蓝牙”，并保持这个界面不要关闭。';

  @override
  String get setupStepPairWindows =>
      '在这台电脑上打开蓝牙设置，依次选择“添加设备”→“蓝牙”，再选择 iPhone。确认两边显示的代码一致。';

  @override
  String get setupStepPairMac =>
      '让 iPhone 保持登录，并靠近这台 Mac，同时打开蓝牙，这样 macOS 才能连上它。';

  @override
  String get setupStepPairLinux =>
      '这台电脑现在会显示在 iPhone 的“其他设备”下。请在 iPhone 上轻点它，并确认两边显示的代码一致。';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return 'iPhone 询问时，请允许它在$_temp0上显示通知。';
  }

  @override
  String get setupStepChoose => '请在下方选择 iPhone。';

  @override
  String get devicesTitle => '已配对的设备';

  @override
  String get devicesEmpty => '还没有找到已配对的 iPhone。';

  @override
  String get devicesRefresh => '重新查找';

  @override
  String get deviceUse => '使用';

  @override
  String get deviceConnected => '已连接';

  @override
  String get deviceUnnamed => '未命名的设备';

  @override
  String get forget => '改用另一部 iPhone';

  @override
  String get settingsNotifications => '显示通知';

  @override
  String get settingsNotificationsBody => '只显示新的通知。iPhone 上已有的通知仍留在那里。';

  @override
  String get settingsMedia => '媒体控制';

  @override
  String get settingsMediaBody => '一张显示 iPhone 正在播放内容的卡片，并带有控制按钮。';

  @override
  String get settingsHidePreviews => '隐藏通知内容';

  @override
  String get settingsHidePreviewsBody => '只显示是哪个应用，适合别人看得到你屏幕的时候。';

  @override
  String noticeTitle(String app, String title) {
    return '$app：$title';
  }

  @override
  String get noticeHidden => '新通知';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => '清除';

  @override
  String get actionAnswer => '接听';

  @override
  String get actionDecline => '拒接';

  @override
  String get actionCallBack => '回拨';

  @override
  String get actionAccept => '接受';

  @override
  String actionFailedTitle(String device) {
    return '$device 没有回应';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '没有送达 $device。请让它靠近$_temp0，然后重试。';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class IphoneLocalizationsZhHant extends IphoneLocalizationsZh {
  IphoneLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return '正在「$device」上播放';
  }

  @override
  String pausedOn(String device) {
    return '已在「$device」上暫停';
  }

  @override
  String get play => '播放';

  @override
  String get pause => '暫停';

  @override
  String get next => '下一首';

  @override
  String get previous => '上一首';

  @override
  String get volumeUp => '調高音量';

  @override
  String get volumeDown => '調低音量';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」沒有回應。請讓它靠近$_temp0，再試一次。';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth 已關閉';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在$_temp0開啟 Bluetooth，才能在這裡看到 iPhone 的通知和媒體。';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret 無法使用 Bluetooth';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請在$_temp0的隱私權設定中，允許 Ferret 使用 Bluetooth，再試一次。';
  }

  @override
  String get problemNoDeviceTitle => '選擇你的 iPhone';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '請先與$_temp0配對，再在 Ferret 中選擇它。';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」沒有與$_temp0共享';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在「$device」上：「設定」→「藍牙」，輕觸$_temp0旁的 ⓘ，再開啟「共享系統通知」。清單裡沒有嗎？請重新配對。';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Bluetooth 設定';

  @override
  String get openFailed => '無法開啟 Bluetooth 設定。請從系統設定開啟。';

  @override
  String get setUp => '設定';

  @override
  String get tryAgain => '再試一次';

  @override
  String get settingsEnable => '連接 iPhone';

  @override
  String get settingsEnableBody =>
      '透過 Bluetooth 顯示它的通知和正在播放的內容。iPhone 上不用安裝任何東西。';

  @override
  String get worksTitle => 'iPhone 可以做什麼';

  @override
  String get worksBody => '即時顯示通知，並可清除、接聽或拒接。可播放、暫停、跳過，以及調整 iPhone 正在播放內容的音量。';

  @override
  String get limitsTitle => '目前還不行';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在$_temp0上讀取和傳送簡訊（SMS 和 iMessage），以及接聽電話。檔案、剪貼簿和 Handoff 只限 Apple 自家裝置使用。';
  }

  @override
  String get macNoteTitle => 'Mac 上的 Beta';

  @override
  String get macNote =>
      '只有在 macOS 本身已透過 Bluetooth 連上 iPhone 時才能使用，而且 macOS 可能會把 iPhone 的通知留給自己。';

  @override
  String get statusUnsupported => '這台電腦沒有 Bluetooth LE，而 iPhone 連線需要它。';

  @override
  String get statusNotConfigured => '這個版本的 Ferret 不允許使用 Bluetooth。';

  @override
  String statusConnecting(String device) {
    return '正在連線到「$device」…';
  }

  @override
  String statusConnected(String device) {
    return '已連線到「$device」';
  }

  @override
  String statusOutOfReach(String device) {
    return '「$device」不在範圍內。它回來後，Ferret 會重新連線。';
  }

  @override
  String statusFailed(String device) {
    return '無法與「$device」通訊。稍後會再試一次。';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$_temp0上無法使用';
  }

  @override
  String summaryOutOfReach(String device) {
    return '「$device」不在範圍內';
  }

  @override
  String summaryNotShared(String device) {
    return '「$device」沒有共享';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」沒有共享它的通知。在「$device」上：「設定」→「藍牙」，輕觸$_temp0旁的 ⓘ，再開啟「共享系統通知」。';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」沒有與$_temp0共享它正在播放的內容。';
  }

  @override
  String get setupTitle => '配對你的 iPhone';

  @override
  String get setupStepUnlock => '在 iPhone 上：解鎖後開啟「設定」→「藍牙」。請保持在這個畫面。';

  @override
  String get setupStepPairWindows =>
      '在這台電腦上，開啟 Bluetooth 設定，選擇「新增裝置」→「Bluetooth」，再選擇 iPhone。並在兩邊確認代碼。';

  @override
  String get setupStepPairMac =>
      '請讓 iPhone 保持登入、靠近這台 Mac，並開啟 Bluetooth，讓 macOS 連上它。';

  @override
  String get setupStepPairLinux =>
      '這台電腦現在會顯示在 iPhone 的「其他裝置」下。請在 iPhone 上輕觸它，並在兩邊確認代碼。';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '當 iPhone 詢問時，請允許它在$_temp0上顯示通知。';
  }

  @override
  String get setupStepChoose => '請在下方選擇 iPhone。';

  @override
  String get devicesTitle => '已配對的裝置';

  @override
  String get devicesEmpty => '還沒有找到已配對的 iPhone。';

  @override
  String get devicesRefresh => '重新尋找';

  @override
  String get deviceUse => '使用';

  @override
  String get deviceConnected => '已連線';

  @override
  String get deviceUnnamed => '未命名的裝置';

  @override
  String get forget => '改用其他 iPhone';

  @override
  String get settingsNotifications => '顯示通知';

  @override
  String get settingsNotificationsBody => '只顯示新的通知。iPhone 上原本就有的不會顯示。';

  @override
  String get settingsMedia => '媒體控制';

  @override
  String get settingsMediaBody => '顯示 iPhone 正在播放內容的卡片和控制按鈕。';

  @override
  String get settingsHidePreviews => '隱藏通知內容';

  @override
  String get settingsHidePreviewsBody => '只顯示是哪個 App，適合別人看得到你螢幕時使用。';

  @override
  String noticeTitle(String app, String title) {
    return '$app：$title';
  }

  @override
  String get noticeHidden => '新通知';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => '清除';

  @override
  String get actionAnswer => '接聽';

  @override
  String get actionDecline => '拒接';

  @override
  String get actionCallBack => '回撥';

  @override
  String get actionAccept => '接受';

  @override
  String actionFailedTitle(String device) {
    return '「$device」沒有回應';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '沒有傳到「$device」。請讓它靠近$_temp0，再試一次。';
  }
}
