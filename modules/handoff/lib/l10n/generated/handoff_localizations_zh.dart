// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class HandoffLocalizationsZh extends HandoffLocalizations {
  HandoffLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '接续';

  @override
  String get cardTitle => '接续';

  @override
  String continueFrom(String title, String device) {
    return '在这里接续 $device 上的“$title”';
  }

  @override
  String get open => '打开';

  @override
  String get dismiss => '关闭';

  @override
  String get cancel => '取消';

  @override
  String get openFailed => '这台设备打不开它。可能需要安装一个这里没有的应用。';

  @override
  String get openDeferred => '打开 Ferret 即可接续。';

  @override
  String get actionSendLink => '发送链接…';

  @override
  String get actionSendCurrentPage => '发送当前页面';

  @override
  String sendLinkTitle(String device) {
    return '发送到 $device';
  }

  @override
  String get sendLinkLabel => '链接或文字';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => '发送';

  @override
  String get sendEmpty => '没有可发送的内容。请粘贴链接或文字。';

  @override
  String sendOpened(String device) {
    return '已在 $device 上打开';
  }

  @override
  String sendSuggested(String device) {
    return '请在 $device 上点按通知来打开它。';
  }

  @override
  String sendFailed(String device) {
    return '$device 打不开它。可能需要安装一个那边没有的应用。';
  }

  @override
  String sendUnreachable(String device) {
    return '无法连接 $device。请检查它是否已开机，并连接同一个 Wi-Fi。';
  }

  @override
  String get currentPageNone =>
      '没有找到浏览器页面。请在 Safari 或 Chromium 内核浏览器中打开一个页面，然后重试。';

  @override
  String get currentPageDenied =>
      'macOS 阻止了 Ferret 读取你的浏览器。请在“系统设置”的“隐私和安全”→“自动化”里允许。';

  @override
  String get currentPageFailed => '无法读取浏览器页面。请重试，或者用“发送链接…”发送。';

  @override
  String get settingsPassive => '推荐我正在做的事';

  @override
  String get settingsPassiveBody => '你的其他设备会悄悄提示可以接续你正在看的页面。推荐 5 分钟后消失。';

  @override
  String get settingsOpenAutomatically => '立即打开发来的链接';

  @override
  String get settingsOpenAutomaticallyBody => '关闭后，发到这里的内容会留在通知里，等你自己打开。';

  @override
  String get settingsBrowserTab => '读取当前浏览器页面';

  @override
  String get settingsBrowserTabBody =>
      '会添加“发送当前页面”，并推荐你刚离开的页面。macOS 会对每个浏览器询问一次。';

  @override
  String get settingsAssistantTitle => '在任何应用里接续';

  @override
  String get settingsAssistantBody =>
      '把 Ferret 设为你的数字助理，然后在任何界面长按主屏幕键（或从底部角落向上滑动），就能把它发送到另一台设备。请在同一个设置页里打开“使用屏幕上的文字”。';

  @override
  String get settingsAssistantOn => 'Ferret 是你的助理';

  @override
  String get settingsAssistantOff => 'Ferret 还不是你的助理';

  @override
  String get settingsAssistantOpen => '助理设置';

  @override
  String get settingsShareHint => '你也可以把任何链接分享到“用 Ferret 发送”，然后选择“在其他设备上打开”。';

  @override
  String get summaryPassive => '推荐你正在看的页面';

  @override
  String get summarySendsOnly => '仅限你发送的内容';

  @override
  String get summaryBrowserOff => '关闭';

  @override
  String get summaryNoBrowser => '还没有浏览器';

  @override
  String healthUnsupported(String name) {
    return '$name 上的 Ferret 需要更新';
  }

  @override
  String healthOpensRightAway(String name) {
    return '$name 发来的链接会立即打开';
  }

  @override
  String healthWaits(String name) {
    return '$name 发来的链接会留在通知里等待';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name 没有收到你最近发送的链接';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return '请在 $name 上打开 Ferret，然后重新发送链接。';
  }

  @override
  String noticeTitle(String title) {
    return '接续“$title”';
  }

  @override
  String noticeFrom(String device) {
    return '来自 $device';
  }

  @override
  String noticeTextCopied(String device) {
    return '已复制 $device 发来的文字';
  }

  @override
  String noticeSent(String device) {
    return '已发送到 $device';
  }

  @override
  String noticeNotSent(String device) {
    return '无法发送到 $device';
  }

  @override
  String get noticeNotSentBody => '请检查它是否已开机，并连接同一个 Wi-Fi，然后再分享一次。';

  @override
  String get noticeNothingToSend => '你分享的内容里没有可以接续的东西。';

  @override
  String get pickDeviceTitle => '在哪里接续';

  @override
  String get pickDeviceEmpty => '现在没有已连接的设备。请在同一个 Wi-Fi 下打开你另一台设备上的 Ferret。';

  @override
  String get back => '返回';

  @override
  String browserPairTitle(String browser) {
    return '允许 $browser 使用 Ferret 吗？';
  }

  @override
  String browserPairBody(String code) {
    return '请确认你的浏览器显示的是 $code。之后它就能把标签页发送到你的设备，也能打开设备发来的页面。';
  }

  @override
  String get browserPairAllow => '允许';

  @override
  String get browserPairDeny => '不允许';

  @override
  String noticeBrowserPairBody(String code) {
    return '代码 $code。打开 Ferret 来允许。';
  }

  @override
  String get settingsBrowserBridge => '浏览器扩展';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '让 Chrome、Edge、Brave 或 Firefox 里的 Ferret 扩展可以发送标签页，并打开你设备发来的页面。它只在$_temp0上监听。';
  }

  @override
  String get browserBridgeListening => '要添加另一个浏览器，请在扩展的设置页面里配对。';

  @override
  String get browserBridgeFailed =>
      'Ferret 无法启动浏览器连接。可能已经有另一个 Ferret 在运行：请先退出它，然后重试。';

  @override
  String get browserBridgeRetry => '重试';

  @override
  String get browserClientsEmpty => '还没有浏览器。请安装扩展，打开它的设置，然后选择“与 Ferret 配对”。';

  @override
  String get browserClientConnected => '已连接';

  @override
  String get browserClientOffline => '未连接';

  @override
  String get browserClientRemove => '移除';

  @override
  String continueUntitledFrom(String device) {
    return '接续 $device 上的内容';
  }

  @override
  String get settingsHistory => '记录';

  @override
  String get settingsHistoryBody => '你在设备之间接续过的内容，在这台设备上最多保留 30 天。';

  @override
  String get settingsHistoryClear => '清除';

  @override
  String healthLastOpenFailed(String name) {
    return '$name 打不开你最近发送的链接';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return '它留在 $name 的“活动”里，可以选择“复制”或“打开”。';
  }

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制';

  @override
  String activityReceived(String device) {
    return '来自 $device';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return '无法打开 $device 发来的内容';
  }

  @override
  String activitySent(String device) {
    return '已发送到 $device';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device 打不开它';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return '无法打开“$title”';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class HandoffLocalizationsZhHant extends HandoffLocalizationsZh {
  HandoffLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '接續';

  @override
  String get cardTitle => '接續';

  @override
  String continueFrom(String title, String device) {
    return '從「$device」接續「$title」';
  }

  @override
  String get open => '開啟';

  @override
  String get dismiss => '關閉';

  @override
  String get cancel => '取消';

  @override
  String get openFailed => '這台裝置無法開啟它。可能需要安裝這裡沒有的 App。';

  @override
  String get openDeferred => '請開啟 Ferret 來接續。';

  @override
  String get actionSendLink => '傳送連結…';

  @override
  String get actionSendCurrentPage => '傳送目前的網頁';

  @override
  String sendLinkTitle(String device) {
    return '傳送到「$device」';
  }

  @override
  String get sendLinkLabel => '連結或文字';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => '傳送';

  @override
  String get sendEmpty => '沒有東西可傳送。請貼上連結或文字。';

  @override
  String sendOpened(String device) {
    return '已在「$device」上開啟';
  }

  @override
  String sendSuggested(String device) {
    return '在「$device」上：輕觸通知即可開啟。';
  }

  @override
  String sendFailed(String device) {
    return '「$device」無法開啟。可能需要安裝那裡沒有的 App。';
  }

  @override
  String sendUnreachable(String device) {
    return '無法連到「$device」。請確認它已開機並連上同一個 Wi-Fi。';
  }

  @override
  String get currentPageNone => '找不到瀏覽器網頁。請在 Safari 或 Chromium 瀏覽器中開啟網頁，再試一次。';

  @override
  String get currentPageDenied =>
      'macOS 擋住了 Ferret 讀取瀏覽器。請到「系統設定」→「隱私權和安全性」→「自動化」允許。';

  @override
  String get currentPageFailed => '無法讀取瀏覽器網頁。請再試一次，或用「傳送連結…」傳送連結。';

  @override
  String get settingsPassive => '建議我正在做的事';

  @override
  String get settingsPassiveBody => '你的其他裝置會悄悄提示，讓你接續目前的網頁。建議會在 5 分鐘後消失。';

  @override
  String get settingsOpenAutomatically => '立即開啟傳來的連結';

  @override
  String get settingsOpenAutomaticallyBody => '關閉時，傳到這裡的內容會留在通知中，等你開啟。';

  @override
  String get settingsBrowserTab => '讀取目前的瀏覽器網頁';

  @override
  String get settingsBrowserTabBody =>
      '新增「傳送目前的網頁」，並建議你剛離開的網頁。macOS 會對每個瀏覽器詢問一次。';

  @override
  String get settingsAssistantTitle => '從任何 App 接續';

  @override
  String get settingsAssistantBody =>
      '把 Ferret 設為你的數位助理，然後在任何畫面長按主畫面按鈕（或從底部角落向上滑動），就能傳送到另一台裝置。請在同一個設定頁面開啟「使用畫面上的文字」。';

  @override
  String get settingsAssistantOn => 'Ferret 是你的助理';

  @override
  String get settingsAssistantOff => 'Ferret 還不是你的助理';

  @override
  String get settingsAssistantOpen => '助理設定';

  @override
  String get settingsShareHint => '你也可以把任何連結分享到「透過 Ferret 傳送」，再選擇「在…上開啟」。';

  @override
  String get summaryPassive => '提示你目前的網頁';

  @override
  String get summarySendsOnly => '只傳送你指定的內容';

  @override
  String get summaryBrowserOff => '關閉';

  @override
  String get summaryNoBrowser => '還沒有瀏覽器';

  @override
  String healthUnsupported(String name) {
    return '「$name」上的 Ferret 需要更新';
  }

  @override
  String healthOpensRightAway(String name) {
    return '來自「$name」的連結會立即開啟';
  }

  @override
  String healthWaits(String name) {
    return '來自「$name」的連結會留在通知中等你';
  }

  @override
  String healthLastSendFailed(String name) {
    return '「$name」沒有收到你最後傳送的連結';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return '在「$name」上：開啟 Ferret，再重新傳送連結。';
  }

  @override
  String noticeTitle(String title) {
    return '接續「$title」';
  }

  @override
  String noticeFrom(String device) {
    return '來自「$device」';
  }

  @override
  String noticeTextCopied(String device) {
    return '已複製來自「$device」的文字';
  }

  @override
  String noticeSent(String device) {
    return '已傳送到「$device」';
  }

  @override
  String noticeNotSent(String device) {
    return '無法傳送到「$device」';
  }

  @override
  String get noticeNotSentBody => '請確認它已開機並連上同一個 Wi-Fi，再分享一次。';

  @override
  String get noticeNothingToSend => '你分享的內容中沒有可接續的東西。';

  @override
  String get pickDeviceTitle => '接續到';

  @override
  String get pickDeviceEmpty => '目前沒有連線的裝置。請在同一個 Wi-Fi 下，於另一台裝置開啟 Ferret。';

  @override
  String get back => '返回';

  @override
  String browserPairTitle(String browser) {
    return '要允許 $browser 使用 Ferret 嗎？';
  }

  @override
  String browserPairBody(String code) {
    return '請確認你的瀏覽器顯示 $code。允許後，它可以把分頁傳送到你的裝置，也能開啟裝置傳來的網頁。';
  }

  @override
  String get browserPairAllow => '允許';

  @override
  String get browserPairDeny => '不允許';

  @override
  String noticeBrowserPairBody(String code) {
    return '代碼 $code。請開啟 Ferret 來允許。';
  }

  @override
  String get settingsBrowserBridge => '瀏覽器擴充功能';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '讓 Chrome、Edge、Brave 或 Firefox 中的 Ferret 擴充功能傳送分頁，並開啟你裝置傳來的網頁。它只會在$_temp0上監聽。';
  }

  @override
  String get browserBridgeListening => '若要新增其他瀏覽器，請在擴充功能的設定頁面進行配對。';

  @override
  String get browserBridgeFailed =>
      'Ferret 無法啟動瀏覽器連線。可能有另一個 Ferret 正在執行：請先結束它，再試一次。';

  @override
  String get browserBridgeRetry => '再試一次';

  @override
  String get browserClientsEmpty => '還沒有瀏覽器。請安裝擴充功能，開啟它的設定，再選擇「與 Ferret 配對」。';

  @override
  String get browserClientConnected => '已連線';

  @override
  String get browserClientOffline => '未連線';

  @override
  String get browserClientRemove => '移除';

  @override
  String continueUntitledFrom(String device) {
    return '從「$device」接續';
  }

  @override
  String get settingsHistory => '紀錄';

  @override
  String get settingsHistoryBody => '你在裝置之間接續過的內容，最多在這台裝置上保留 30 天。';

  @override
  String get settingsHistoryClear => '清除';

  @override
  String healthLastOpenFailed(String name) {
    return '「$name」無法開啟你最後傳送的連結';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return '它會留在「$name」的「活動」中，並提供「複製」和「開啟」。';
  }

  @override
  String get copy => '複製';

  @override
  String get copied => '已複製';

  @override
  String activityReceived(String device) {
    return '來自「$device」';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return '無法開啟「$device」傳來的內容';
  }

  @override
  String activitySent(String device) {
    return '已傳送到「$device」';
  }

  @override
  String activitySentNotOpened(String device) {
    return '「$device」無法開啟';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return '無法開啟「$title」';
  }
}
