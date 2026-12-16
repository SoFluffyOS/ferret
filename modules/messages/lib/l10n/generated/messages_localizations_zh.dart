// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class MessagesLocalizationsZh extends MessagesLocalizations {
  MessagesLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '短信';

  @override
  String cardTitle(String phone) {
    return '短信 · $phone';
  }

  @override
  String get back => '返回';

  @override
  String get explainer => '在电脑上阅读并回复你的短信。';

  @override
  String get explainerDetail =>
      'Ferret 会读取这部手机上的短信，只在你自己的电脑上显示。内容不会离开你的网络。它还会读取联系人，给对话配上姓名和照片。';

  @override
  String get rcsNote =>
      'Google 信息里的聊天（RCS，就是带输入中小圆点的那种）其他应用读不到。它们仍会作为通知发到你的电脑上，你可以在电脑上回复。';

  @override
  String get turnOn => '打开';

  @override
  String get turnOff => '关闭';

  @override
  String get noTelephony => '这台设备不能收发短信，所以没有可共享的内容。';

  @override
  String get accessOff => '短信权限已关闭';

  @override
  String get accessStillOff => '仍未打开。请允许“短信”权限，Ferret 才能读取你的短信。';

  @override
  String get accessHowTo => 'Ferret 需要“短信”权限来读取和发送短信，需要“联系人”权限来显示姓名。';

  @override
  String get allowAccess => '允许访问';

  @override
  String get accessBlocked =>
      'Android 不会再次询问。请打开 Ferret 的设置，点按“权限”，然后允许“短信”和“联系人”。';

  @override
  String get openAppSettings => '打开设置';

  @override
  String get openSettingsFailed =>
      '无法打开设置。请自己打开 Android 设置 → 应用 → Ferret → 权限。';

  @override
  String get accessOn => '你的电脑可以阅读并回复你的短信';

  @override
  String get contactsOff => '联系人权限已关闭，所以对话里显示的是号码，而不是姓名。';

  @override
  String get sendOff => '发送功能已关闭，所以你在电脑上的回复发不出去。';

  @override
  String get offerDescription => '在电脑上阅读并回复短信。';

  @override
  String get phoneCardNeedsAccess => '短信已打开，但 Ferret 还不能读取这部手机的短信。';

  @override
  String get fix => '修复';

  @override
  String get setUp => '设置';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条未读短信',
      zero: '没有未读短信',
    );
    return '$_temp0';
  }

  @override
  String get open => '打开';

  @override
  String get conversationsEmpty => '还没有对话。';

  @override
  String statusOffline(String name) {
    return '$name 已离线。你可以阅读已保存的短信，它回来后就能回复。';
  }

  @override
  String statusChecking(String name) {
    return '正在连接 $name…';
  }

  @override
  String statusOff(String name) {
    return '$name 上的短信已关闭。请在 $name 上打开：Ferret → 更多功能 → 短信。';
  }

  @override
  String statusNoAccess(String name) {
    return '$name 上的 Ferret 还不能读取短信。请在 $name 上打开 Ferret，并允许“短信”权限。';
  }

  @override
  String statusUnreachable(String name) {
    return '$name 没有回应。请在 $name 上打开 Ferret，然后重试。';
  }

  @override
  String get healthOk => '接收短信并回复';

  @override
  String healthOff(String name) {
    return '$name 上已关闭';
  }

  @override
  String get healthNoAccess => 'Android 关闭了 Ferret 的访问权限';

  @override
  String get healthChecking => '正在检查…';

  @override
  String healthOffHelp(String name) {
    return '请在 $name 上打开：Ferret → 更多功能 → 短信。';
  }

  @override
  String healthNoAccessHelp(String name) {
    return '请在 $name 上打开 Ferret，并允许“短信”权限。';
  }

  @override
  String get healthOffThisPhone => '这部手机上已关闭';

  @override
  String get healthOffThisPhoneHelp => '请在这部手机上打开：设置 → 发送到电脑 → 短信。';

  @override
  String get settingsNeedsAccess => '需要权限';

  @override
  String settingsNeedsAccessOn(String name) {
    return '$name 需要权限';
  }

  @override
  String healthUnreachable(String name) {
    return '$name 没有回应';
  }

  @override
  String get retry => '重试';

  @override
  String get syncing => '正在同步最近的对话…';

  @override
  String get loadingOlder => '正在加载更早的短信…';

  @override
  String loadFailed(String name) {
    return '无法加载 $name 的短信。';
  }

  @override
  String get pickConversation => '选择一个对话';

  @override
  String get composerHint => '短信';

  @override
  String get send => '发送';

  @override
  String composerOffline(String name) {
    return '等 $name 回来后再回复。';
  }

  @override
  String composerGroup(String name) {
    return '群发短信需要彩信（MMS），只有 $name 上的短信应用才能发送。请在 $name 上回复。';
  }

  @override
  String composerNoSend(String name) {
    return '$name 上的发送功能已关闭。请在 $name 上打开 Ferret，并允许“短信”权限，才能在这里回复。';
  }

  @override
  String get sending => '正在发送…';

  @override
  String notSentBecause(String reason) {
    return '未发送。$reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name 未连接。';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret 无权在 $name 上发送短信。请在 $name 上打开 Ferret，并允许“短信”权限。';
  }

  @override
  String get outcomeNoRecipient => '这个对话没有可发送的对象。';

  @override
  String outcomeGroup(String name) {
    return '群发短信只能在 $name 上发送。';
  }

  @override
  String outcomeNoService(String name) {
    return '$name 没有信号。';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name 没有及时确认。再次发送前，请先在 $name 上查看这个对话。';
  }

  @override
  String outcomeFailed(String name) {
    return '$name 没能发送。请重新发送，或者直接在 $name 上发送。';
  }

  @override
  String get retrySend => '重新发送';

  @override
  String get discard => '放弃';

  @override
  String get kindFailed => '未送达';

  @override
  String get kindQueued => '等待发送';

  @override
  String get kindOutbox => '正在发送…';

  @override
  String get photo => '照片';

  @override
  String get video => '视频';

  @override
  String get audio => '音频';

  @override
  String get contactCard => '联系人';

  @override
  String get attachment => '附件';

  @override
  String attachmentFrom(String name) {
    return '$name：附件';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name：$text';
  }

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get you => '你';

  @override
  String imageFailed(String name) {
    return '无法加载 $name 发来的图片。';
  }

  @override
  String get rcsComputerNote => 'RCS 聊天不会显示在这里。它们会随手机的通知一起到达，你可以在通知里回复。';

  @override
  String get replyAction => '回复';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return '$device 上有新短信';
  }

  @override
  String get markReadAction => '标为已读';

  @override
  String get replyFailedTitle => '回复未发送';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条新短信',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender：$text';
  }

  @override
  String get notifySetting => '以通知显示新短信';

  @override
  String get notifyDetail => '带有“回复”按钮，除非这里已经打开了该对话。';

  @override
  String get forgetHistory => '清除已保存的短信';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return 'Ferret 会在$_temp0上保留最近的短信，这样手机离线时也能查看。';
  }

  @override
  String get forgetConfirmTitle => '清除已保存的短信？';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '这会删除保存在$_temp0上的短信。你的手机里仍保留着全部短信。';
  }

  @override
  String get forgetConfirm => '清除';

  @override
  String get cancel => '取消';

  @override
  String get searchHint => '搜索姓名、号码和短信';

  @override
  String get searchNoMatch => '没有匹配的对话。';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已在这台电脑上查找了 $count 个对话。',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => '查找更早的内容';

  @override
  String get copyCode => '复制验证码';

  @override
  String get codeCopied => '已复制';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class MessagesLocalizationsZhHant extends MessagesLocalizationsZh {
  MessagesLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '訊息';

  @override
  String cardTitle(String phone) {
    return '訊息 · $phone';
  }

  @override
  String get back => '返回';

  @override
  String get explainer => '在電腦上閱讀並回覆你的簡訊。';

  @override
  String get explainerDetail =>
      'Ferret 會讀取這支手機上的簡訊，並只顯示在你自己的電腦上。內容不會離開你的網路。有了聯絡人，對話就會顯示姓名和照片。';

  @override
  String get rcsNote =>
      'Google 訊息中的聊天（RCS，也就是有輸入中小圓點的那種）無法被其他 App 讀取。它們仍會以通知形式送到你的電腦，你也可以在那裡回覆。';

  @override
  String get turnOn => '開啟';

  @override
  String get turnOff => '關閉';

  @override
  String get noTelephony => '這台裝置無法傳送或接收簡訊，所以沒有東西可以分享。';

  @override
  String get accessOff => '簡訊存取權已關閉';

  @override
  String get accessStillOff => '仍未開啟。請允許「簡訊」，Ferret 才能讀取你的簡訊。';

  @override
  String get accessHowTo => 'Ferret 需要「簡訊」權限來讀取和傳送簡訊，並需要「聯絡人」權限來顯示姓名。';

  @override
  String get allowAccess => '允許存取';

  @override
  String get accessBlocked =>
      'Android 不會再詢問。請開啟 Ferret 的設定，輕觸「權限」，再允許「簡訊」和「聯絡人」。';

  @override
  String get openAppSettings => '開啟設定';

  @override
  String get openSettingsFailed =>
      '無法開啟設定。請自行開啟 Android「設定」→「應用程式」→ Ferret →「權限」。';

  @override
  String get accessOn => '你的電腦可以閱讀並回覆你的簡訊';

  @override
  String get contactsOff => '「聯絡人」已關閉，所以對話會顯示號碼而不是姓名。';

  @override
  String get sendOff => '傳送功能已關閉，所以你從電腦回覆的內容不會送出。';

  @override
  String get offerDescription => '在電腦上閱讀並回覆簡訊。';

  @override
  String get phoneCardNeedsAccess => '訊息功能已開啟，但 Ferret 還讀取不到這支手機的簡訊。';

  @override
  String get fix => '修復';

  @override
  String get setUp => '設定';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 則未讀簡訊',
      zero: '沒有未讀簡訊',
    );
    return '$_temp0';
  }

  @override
  String get open => '開啟';

  @override
  String get conversationsEmpty => '還沒有對話。';

  @override
  String statusOffline(String name) {
    return '「$name」已離線。你可以閱讀已儲存的簡訊，等它回來後再回覆。';
  }

  @override
  String statusChecking(String name) {
    return '正在連線到「$name」…';
  }

  @override
  String statusOff(String name) {
    return '「$name」已關閉訊息功能。請在「$name」開啟：Ferret →「更多功能」→「訊息」。';
  }

  @override
  String statusNoAccess(String name) {
    return '「$name」上的 Ferret 還讀取不到簡訊。請在「$name」開啟 Ferret 並允許「簡訊」。';
  }

  @override
  String statusUnreachable(String name) {
    return '「$name」沒有回應。請在「$name」開啟 Ferret，再試一次。';
  }

  @override
  String get healthOk => '簡訊與回覆';

  @override
  String healthOff(String name) {
    return '「$name」上已關閉';
  }

  @override
  String get healthNoAccess => 'Android 已關閉 Ferret 的存取權';

  @override
  String get healthChecking => '正在檢查…';

  @override
  String healthOffHelp(String name) {
    return '在「$name」上：Ferret →「更多功能」→「訊息」。';
  }

  @override
  String healthNoAccessHelp(String name) {
    return '在「$name」上：開啟 Ferret 並允許「簡訊」。';
  }

  @override
  String get healthOffThisPhone => '這支手機上已關閉';

  @override
  String get healthOffThisPhoneHelp => '在這支手機上：「設定」→「傳到電腦」→「訊息」。';

  @override
  String get settingsNeedsAccess => '需要存取權';

  @override
  String settingsNeedsAccessOn(String name) {
    return '「$name」需要存取權';
  }

  @override
  String healthUnreachable(String name) {
    return '「$name」沒有回應';
  }

  @override
  String get retry => '再試一次';

  @override
  String get syncing => '正在同步最近的對話…';

  @override
  String get loadingOlder => '正在載入較早的簡訊…';

  @override
  String loadFailed(String name) {
    return '無法從「$name」載入簡訊。';
  }

  @override
  String get pickConversation => '選擇一則對話';

  @override
  String get composerHint => '簡訊';

  @override
  String get send => '傳送';

  @override
  String composerOffline(String name) {
    return '等「$name」回來後再回覆。';
  }

  @override
  String composerGroup(String name) {
    return '群組簡訊需要 MMS，只有「$name」的訊息 App 才能傳送。請在「$name」上回覆。';
  }

  @override
  String composerNoSend(String name) {
    return '「$name」已關閉傳送功能。請在「$name」開啟 Ferret 並允許「簡訊」，才能從這裡回覆。';
  }

  @override
  String get sending => '正在傳送…';

  @override
  String notSentBecause(String reason) {
    return '未傳送。$reason';
  }

  @override
  String outcomeOffline(String name) {
    return '「$name」沒有連線。';
  }

  @override
  String outcomeNoAccess(String name) {
    return 'Ferret 不被允許在「$name」上傳送簡訊。請在「$name」開啟 Ferret 並允許「簡訊」。';
  }

  @override
  String get outcomeNoRecipient => '這則對話沒有可傳送的對象。';

  @override
  String outcomeGroup(String name) {
    return '群組簡訊只能從「$name」傳送。';
  }

  @override
  String outcomeNoService(String name) {
    return '「$name」沒有訊號。';
  }

  @override
  String outcomeTimeout(String name) {
    return '「$name」沒有及時確認。再次傳送前，請先在「$name」查看這則對話。';
  }

  @override
  String outcomeFailed(String name) {
    return '「$name」無法傳送。請再傳送一次，或直接在「$name」上傳送。';
  }

  @override
  String get retrySend => '再傳送一次';

  @override
  String get discard => '捨棄';

  @override
  String get kindFailed => '未送達';

  @override
  String get kindQueued => '等待傳送';

  @override
  String get kindOutbox => '正在傳送…';

  @override
  String get photo => '照片';

  @override
  String get video => '影片';

  @override
  String get audio => '音訊';

  @override
  String get contactCard => '聯絡人';

  @override
  String get attachment => '附件';

  @override
  String attachmentFrom(String name) {
    return '$name：附件';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name：$text';
  }

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get you => '你';

  @override
  String imageFailed(String name) {
    return '無法從「$name」載入圖片。';
  }

  @override
  String get rcsComputerNote => 'RCS 聊天不會顯示在這裡。它們會隨著手機的通知送來，你可以在通知上回覆。';

  @override
  String get replyAction => '回覆';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return '「$device」上有新簡訊';
  }

  @override
  String get markReadAction => '標示為已讀';

  @override
  String get replyFailedTitle => '回覆未傳送';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 則新訊息',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender：$text';
  }

  @override
  String get notifySetting => '以通知顯示新簡訊';

  @override
  String get notifyDetail => '附有「回覆」，但這裡已開啟該對話時除外。';

  @override
  String get forgetHistory => '清除已儲存的簡訊';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return 'Ferret 會在$_temp0上保留最近的簡訊，讓手機離線時也能看到。';
  }

  @override
  String get forgetConfirmTitle => '要清除已儲存的簡訊嗎？';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '這會刪除儲存在$_temp0上的簡訊。你的手機仍會保留全部簡訊。';
  }

  @override
  String get forgetConfirm => '清除';

  @override
  String get cancel => '取消';

  @override
  String get searchHint => '搜尋姓名、號碼和簡訊';

  @override
  String get searchNoMatch => '沒有符合的對話。';

  @override
  String searchLookedThrough(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已搜尋這台電腦上的 $count 則對話。',
    );
    return '$_temp0';
  }

  @override
  String get searchFurther => '搜尋更早的內容';

  @override
  String get copyCode => '複製驗證碼';

  @override
  String get codeCopied => '已複製';
}
