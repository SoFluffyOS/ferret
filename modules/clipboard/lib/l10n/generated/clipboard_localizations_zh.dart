// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class ClipboardLocalizationsZh extends ClipboardLocalizations {
  ClipboardLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '剪贴板';

  @override
  String sentTo(String devices) {
    return '已发送到 $devices';
  }

  @override
  String get sentNowhere => '已在这里复制，没有连接的设备';

  @override
  String get sentWaiting => '等待设备连接';

  @override
  String sentWhenBack(String devices) {
    return '$devices 回来后已发送';
  }

  @override
  String get skippedSensitive => '未同步：已标记为隐私内容';

  @override
  String get skippedImagesOff => '未同步：图片同步已关闭';

  @override
  String get skippedTooLarge => '未同步：内容太大';

  @override
  String writeFailed(String device) {
    return '来自 $device，还没有放进这里的剪贴板。请点按“复制”。';
  }

  @override
  String activityCopiedOn(String device) {
    return '已在 $device 上复制';
  }

  @override
  String get activityNotSent => '剪贴板未发送';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => '图片';

  @override
  String get privateCleared => '隐私内容，已从内存中清除';

  @override
  String get privateHidden => '隐私内容';

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制';

  @override
  String get sendClipboard => '发送剪贴板';

  @override
  String get offerBackgroundSend => '自动发送你复制的内容，后台也一样。';

  @override
  String get offerTurnOn => '打开';

  @override
  String get offerTile => '在“快捷设置”里点按 Ferret 图块，一键发送剪贴板。';

  @override
  String get offerAddTile => '添加图块';

  @override
  String get resultSent => '已发送。';

  @override
  String get resultNothingToSend => '剪贴板是空的，或者里面不是文字或图片。';

  @override
  String get resultDuplicate => '已经发送过了。';

  @override
  String get resultSensitive =>
      '未发送：你复制内容的应用把它标记为隐私内容。要发送这类内容，请在设置 → 剪贴板中打开“包含密码”。';

  @override
  String get resultImagesOff => '未发送：图片同步已关闭。要发送图片，请在设置 → 剪贴板中打开“图片”。';

  @override
  String get resultTooLarge => '未发送：内容超过了大小限制。';

  @override
  String get resultNoDevices => '没有已连接的设备。请在同一个 Wi-Fi 下打开你另一台设备上的 Ferret。';

  @override
  String get resultFailed => '无法连接到你的设备。请确认它们在同一个 Wi-Fi 下，然后重试。';

  @override
  String get summarySyncs => '自动同步';

  @override
  String get summarySends => '自动发送';

  @override
  String get summaryByHand => '手动发送';

  @override
  String get healthSyncs => '自动同步';

  @override
  String get healthByHand => '手动发送';

  @override
  String healthOnlyHereSends(String name) {
    return '这里自动发送。$name 手动发送。';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name 自动发送。在这里手动发送。';
  }

  @override
  String healthUnsupported(String name) {
    return '$name 上的 Ferret 需要更新';
  }

  @override
  String get settingsBackgroundSendLost =>
      '后台发送已停止：Shizuku 或 root 已不再开启。请在设置 → 控制 → 增强功能中重新设置。';

  @override
  String get settingsAutoSend => '自动发送';

  @override
  String get settingsAutoSendBody => '把你在这里复制的内容发送到已连接的设备。';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0只允许自动发送在 Ferret 内复制的内容。其余内容请用“发送剪贴板”。';
  }

  @override
  String get settingsBackgroundSend => '在后台自动发送';

  @override
  String get settingsBackgroundSendBody =>
      '在任何应用里复制的文字都会发送，Ferret 关闭时也一样。使用你的增强功能（Shizuku 或 root）。图片仍需使用“发送剪贴板”。';

  @override
  String get settingsWhyManual => '为什么要“发送剪贴板”？';

  @override
  String get settingsWhyManualAndroid =>
      'Android 不允许应用在后台读取你的剪贴板。复制后，请在 Ferret 里、它的通知里或“快捷设置”图块里点按“发送剪贴板”。';

  @override
  String get settingsWhyManualIos => 'iPhone 只允许应用在你操作时读取剪贴板。复制后，请轻点“发送剪贴板”。';

  @override
  String get settingsBackgroundSendLocked =>
      '需要 Shizuku 或 root。请在设置 → 控制 → 增强功能中设置其中一个。';

  @override
  String get settingsAutoReceive => '自动接收';

  @override
  String get settingsAutoReceiveBody =>
      '把你的设备发来的内容直接放进这里的剪贴板。关闭后，请点按收到内容旁边的“复制”。';

  @override
  String get settingsImages => '图片';

  @override
  String settingsImagesBody(int megabytes) {
    return '同步复制的图片，最大 $megabytes MB。';
  }

  @override
  String get settingsSensitive => '包含密码';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: ' $minutes 分钟',
    );
    return '默认关闭：复制的密码会被跳过。打开后，密码会同步，并在$_temp0后清除。';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '记录中有 $count 项，仅保存在内存中。',
      zero: '记录是空的。记录只保存在内存中，绝不写入磁盘。',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => '清除记录';

  @override
  String get settingsWhyManualWayland =>
      '在 Wayland 上，只有最前面的窗口会知道有新的复制内容。GNOME 对此没有办法，所以 Ferret 会在它的窗口回到最前面时发送你复制的内容，或者当你在设备上或托盘里选择“发送剪贴板”时发送。在 KDE Plasma 和 Sway 上，请安装 wl-clipboard（Plasma 6.5 及更新版本需要 2.3 或更新版本），Ferret 就能自己监视剪贴板。';

  @override
  String get settingsAutoSendBodyWayland =>
      '在这个桌面上，Ferret 的窗口位于最前面时才会发送复制的内容。其余内容请用“发送剪贴板”。';

  @override
  String get recentClips => '最近复制的内容';

  @override
  String get recentClipsMenu => '最近复制的内容…';

  @override
  String get recentClipsEmpty => '还没有复制过内容。你在这里或在设备上复制的内容会显示在这里。';

  @override
  String get recentClipsNote => '最近 20 项，保存在内存中，直到 Ferret 退出。隐私内容不会显示在这里。';

  @override
  String recentClipsKeys(String keys) {
    return '在任何应用中按 $keys 即可打开。';
  }

  @override
  String recentFrom(String device) {
    return '来自 $device';
  }

  @override
  String get recentCopiedHere => '已在这里复制';

  @override
  String get recentHidden => '这里隐藏了这台设备的预览。复制仍然可用。';

  @override
  String get recentClipsDrag => '把其中一项拖动到任何应用里，就能放进去。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class ClipboardLocalizationsZhHant extends ClipboardLocalizationsZh {
  ClipboardLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '剪貼簿';

  @override
  String sentTo(String devices) {
    return '已傳送給 $devices';
  }

  @override
  String get sentNowhere => '已複製到這裡，沒有連線的裝置';

  @override
  String get sentWaiting => '正在等待裝置連線';

  @override
  String sentWhenBack(String devices) {
    return '已在 $devices 回來時傳送';
  }

  @override
  String get skippedSensitive => '未同步：已標示為私密';

  @override
  String get skippedImagesOff => '未同步：圖片同步已關閉';

  @override
  String get skippedTooLarge => '未同步：太大了';

  @override
  String writeFailed(String device) {
    return '來自「$device」，還沒放進這裡的剪貼簿。請輕觸「複製」。';
  }

  @override
  String activityCopiedOn(String device) {
    return '在「$device」上複製';
  }

  @override
  String get activityNotSent => '剪貼簿未傳送';

  @override
  String activityQuote(String text) {
    return '「$text」';
  }

  @override
  String get imageLabel => '圖片';

  @override
  String get privateCleared => '私密項目，已從記憶體清除';

  @override
  String get privateHidden => '私密項目';

  @override
  String get copy => '複製';

  @override
  String get copied => '已複製';

  @override
  String get sendClipboard => '傳送剪貼簿';

  @override
  String get offerBackgroundSend => '你複製的內容會自動傳送，在背景也一樣。';

  @override
  String get offerTurnOn => '開啟';

  @override
  String get offerTile => '用「快速設定」裡的 Ferret 設定方塊，一鍵傳送剪貼簿。';

  @override
  String get offerAddTile => '新增設定方塊';

  @override
  String get resultSent => '已傳送。';

  @override
  String get resultNothingToSend => '剪貼簿是空的，或內容不是文字或圖片。';

  @override
  String get resultDuplicate => '已經傳送過了。';

  @override
  String get resultSensitive =>
      '未傳送：你複製的 App 把它標示為私密。若要傳送這類內容，請到「設定」→「剪貼簿」開啟「包含密碼」。';

  @override
  String get resultImagesOff => '未傳送：圖片同步已關閉。若要傳送圖片，請到「設定」→「剪貼簿」開啟「圖片」。';

  @override
  String get resultTooLarge => '未傳送：超過大小上限。';

  @override
  String get resultNoDevices => '沒有連線的裝置。請在同一個 Wi-Fi 下，於另一台裝置開啟 Ferret。';

  @override
  String get resultFailed => '無法連到你的裝置。請確認它們在同一個 Wi-Fi 下，再試一次。';

  @override
  String get summarySyncs => '自動同步';

  @override
  String get summarySends => '自動傳送';

  @override
  String get summaryByHand => '手動傳送';

  @override
  String get healthSyncs => '自動同步';

  @override
  String get healthByHand => '手動傳送';

  @override
  String healthOnlyHereSends(String name) {
    return '這裡會自動傳送，$name 要手動傳送。';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name 會自動傳送，這裡要手動傳送。';
  }

  @override
  String healthUnsupported(String name) {
    return '$name 上的 Ferret 需要更新';
  }

  @override
  String get settingsBackgroundSendLost =>
      '背景傳送已停止：Shizuku 或 root 已不再開啟。請到「設定」→「控制」→「加強功能」重新設定。';

  @override
  String get settingsAutoSend => '自動傳送';

  @override
  String get settingsAutoSendBody => '把你在這裡複製的內容傳送給已連線的裝置。';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0只允許在 Ferret 裡複製的內容自動傳送。其他內容請用「傳送剪貼簿」。';
  }

  @override
  String get settingsBackgroundSend => '在背景自動傳送';

  @override
  String get settingsBackgroundSendBody =>
      '在任何 App 複製的文字都會傳送，Ferret 關閉時也一樣。會使用你的加強功能（Shizuku 或 root）。圖片仍需使用「傳送剪貼簿」。';

  @override
  String get settingsWhyManual => '為什麼要傳送剪貼簿？';

  @override
  String get settingsWhyManualAndroid =>
      'Android 不允許 App 在背景讀取剪貼簿。請先複製，再到 Ferret、它的通知或「快速設定」設定方塊中輕觸「傳送剪貼簿」。';

  @override
  String get settingsWhyManualIos =>
      'iPhone 只允許 App 在你要求時讀取剪貼簿。請先複製，再輕觸「傳送剪貼簿」。';

  @override
  String get settingsBackgroundSendLocked =>
      '需要 Shizuku 或 root。請到「設定」→「控制」→「加強功能」設定其中一種。';

  @override
  String get settingsAutoReceive => '自動接收';

  @override
  String get settingsAutoReceiveBody =>
      '裝置傳來的內容會直接放進這裡的剪貼簿。關閉後，請在收到的內容旁輕觸「複製」。';

  @override
  String get settingsImages => '圖片';

  @override
  String settingsImagesBody(int megabytes) {
    return '同步複製的圖片，大小上限 $megabytes MB。';
  }

  @override
  String get settingsSensitive => '包含密碼';

  @override
  String settingsSensitiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '預設為關閉：複製的密碼會略過。開啟後會同步，並在 $_temp0後清除。';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '紀錄中有 $count 個項目，只存在記憶體。',
      one: '紀錄中有 1 個項目，只存在記憶體。',
      zero: '沒有紀錄。紀錄只存在記憶體，不會寫入磁碟。',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => '清除紀錄';

  @override
  String get settingsWhyManualWayland =>
      '在 Wayland 上，只有最前面的視窗會得知新的複製。GNOME 沒有辦法繞過這點，所以 Ferret 會在視窗回到最前面時，或你在裝置或系統匣選擇「傳送剪貼簿」時，傳送你複製的內容。在 KDE Plasma 和 Sway 上，安裝 wl-clipboard（Plasma 6.5 以上需要 2.3 以上版本）後，Ferret 就能自己監看。';

  @override
  String get settingsAutoSendBodyWayland =>
      '在這個桌面上，Ferret 視窗在最前面時才會傳送複製的內容。其他內容請用「傳送剪貼簿」。';

  @override
  String get recentClips => '最近複製的內容';

  @override
  String get recentClipsMenu => '最近複製的內容…';

  @override
  String get recentClipsEmpty => '還沒有複製任何內容。你在這裡或裝置上複製的內容會顯示在這裡。';

  @override
  String get recentClipsNote => '最近 20 項，會保留在記憶體中，直到 Ferret 結束。私密項目不會顯示在這裡。';

  @override
  String recentClipsKeys(String keys) {
    return '在任何 App 中按 $keys 即可開啟。';
  }

  @override
  String recentFrom(String device) {
    return '來自「$device」';
  }

  @override
  String get recentCopiedHere => '在這裡複製';

  @override
  String get recentHidden => '這裡已隱藏來自這台裝置的預覽。仍可複製。';

  @override
  String get recentClipsDrag => '拖曳到任何 App，就能直接放進去。';
}
