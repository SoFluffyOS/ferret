// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class UpdatesLocalizationsZh extends UpdatesLocalizations {
  UpdatesLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '更新';

  @override
  String get checkSwitch => '检查更新';

  @override
  String get checkSwitchBody => 'Ferret 每天会向 GitHub 询问一次最新版本，不会发送任何关于你或你设备的信息。';

  @override
  String get betaSwitch => '接收 Beta 版';

  @override
  String get betaSwitchBody => '抢先体验下一个版本。Beta 版可能还有不完善的地方。';

  @override
  String get checkNow => '立即检查';

  @override
  String get checkNowTooltip => '立即向 GitHub 询问 Ferret 的最新版本';

  @override
  String get checking => '正在检查…';

  @override
  String upToDate(String version) {
    return 'Ferret $version 已是最新版本。';
  }

  @override
  String get checkFailed => '无法连接 GitHub。请稍后重试。在工作网络里，可能是代理或防火墙拦住了它。';

  @override
  String statusOff(String version) {
    return 'Ferret 不会检查更新。你现在的版本是 $version。';
  }

  @override
  String ready(String version) {
    return 'Ferret $version 可以更新了';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version 已发布';
  }

  @override
  String youHave(String version) {
    return '你现在的版本是 $version';
  }

  @override
  String get packageManager => '请用你的包管理器或软件中心来更新。';

  @override
  String get manualInstall => '请从网站下载来安装。';

  @override
  String get install => '安装';

  @override
  String installTooltip(String version) {
    return '下载、检查并安装 Ferret $version，然后重新启动';
  }

  @override
  String get whatsNew => '新功能';

  @override
  String whatsNewTitle(String version) {
    return 'Ferret $version 的新功能';
  }

  @override
  String get noNotes => '这个版本没有附带说明。';

  @override
  String get later => '以后再说';

  @override
  String get close => '关闭';

  @override
  String get downloadPage => '下载页面';

  @override
  String get downloadPageTooltip => '在浏览器中打开 Ferret 的下载页面';

  @override
  String downloading(int percent) {
    return '正在下载… $percent%';
  }

  @override
  String get downloadingNoSize => '正在下载…';

  @override
  String get verifying => '正在检查下载内容…';

  @override
  String get installing => '正在安装…';

  @override
  String get restarting => 'Ferret 马上就会重新启动。';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '重试';

  @override
  String get notInstalled => '更新未安装';

  @override
  String get downloadFailed => '下载没有完成。请检查网络连接，然后重试。';

  @override
  String get noFile => '这个版本还没有适用于这个系统的文件。';

  @override
  String get checksumMissing => '这个版本没有列出该文件的校验和，所以 Ferret 无法检查。没有安装任何内容。';

  @override
  String get checksumMismatch => '下载的内容与 GitHub 上的校验和不一致，可能已损坏或被改动。没有安装任何内容。';

  @override
  String get notSigned => '下载的内容没有正确签名。没有安装任何内容。';

  @override
  String get wrongPublisher => '下载的内容不是由 Ferret 的开发者签名的。没有安装任何内容。';

  @override
  String get notNotarized => 'Apple 没有检查过这个下载内容（它没有经过公证）。没有安装任何内容。';

  @override
  String get unsignedHere => '这个 Ferret 没有签名，所以无法确认更新是谁制作的。请从下载页面安装。';

  @override
  String get installFailed => 'Ferret 无法安装更新。请从下载页面安装。';

  @override
  String get permissionTitle => '允许 Ferret 安装它自己的更新';

  @override
  String get permissionBody => 'Android 只会询问一次。Ferret 只安装它自己的更新，并且会先检查。';

  @override
  String get openSettings => '打开设置';

  @override
  String get openSettingsTooltip => '打开 Android 中 Ferret 的“安装未知应用”开关';

  @override
  String get confirmOnPhone => '请在 Android 的提示里确认更新。';

  @override
  String get showPrompt => '显示提示';

  @override
  String get showPromptTooltip => '再次显示 Android 的安装提示';

  @override
  String get dragTitle => '把 Ferret 拖动到“应用程序”';

  @override
  String get dragBody => '没有管理员权限，Ferret 无法替换那个文件夹里的自己，所以已在访达中打开检查过的更新。';

  @override
  String get openPlayStore => '打开 Play 商店';

  @override
  String get openPlayStoreTooltip => '在 Play 商店更新 Ferret';

  @override
  String get playStoreInstall => '请通过 Google Play 更新。可能要一天后才会在那里出现。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class UpdatesLocalizationsZhHant extends UpdatesLocalizationsZh {
  UpdatesLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '更新';

  @override
  String get checkSwitch => '檢查更新';

  @override
  String get checkSwitchBody => 'Ferret 每天會向 GitHub 詢問一次最新版本。不會傳送任何關於你或你裝置的資料。';

  @override
  String get betaSwitch => '包含 Beta 版';

  @override
  String get betaSwitchBody => '搶先試用接下來的功能。Beta 版可能還有不完善的地方。';

  @override
  String get checkNow => '立即檢查';

  @override
  String get checkNowTooltip => '現在就向 GitHub 詢問 Ferret 的最新版本';

  @override
  String get checking => '正在檢查…';

  @override
  String upToDate(String version) {
    return 'Ferret $version 是最新版本。';
  }

  @override
  String get checkFailed => '無法連到 GitHub。請稍後再試。在公司網路上，可能是 Proxy 或防火牆擋住了。';

  @override
  String statusOff(String version) {
    return 'Ferret 不會檢查更新。你目前使用 $version。';
  }

  @override
  String ready(String version) {
    return 'Ferret $version 已就緒';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version 已推出';
  }

  @override
  String youHave(String version) {
    return '你目前使用 $version';
  }

  @override
  String get packageManager => '請用你的套件管理員或軟體中心更新。';

  @override
  String get manualInstall => '請從網站下載來安裝。';

  @override
  String get install => '安裝';

  @override
  String installTooltip(String version) {
    return '下載、檢查並安裝 Ferret $version，然後重新啟動';
  }

  @override
  String get whatsNew => '新功能';

  @override
  String whatsNewTitle(String version) {
    return 'Ferret $version 的新功能';
  }

  @override
  String get noNotes => '這個版本沒有附上說明。';

  @override
  String get later => '稍後';

  @override
  String get close => '關閉';

  @override
  String get downloadPage => '下載頁面';

  @override
  String get downloadPageTooltip => '在瀏覽器中開啟 Ferret 的下載頁面';

  @override
  String downloading(int percent) {
    return '正在下載… $percent%';
  }

  @override
  String get downloadingNoSize => '正在下載…';

  @override
  String get verifying => '正在檢查下載的檔案…';

  @override
  String get installing => '正在安裝…';

  @override
  String get restarting => 'Ferret 即將重新啟動。';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '再試一次';

  @override
  String get notInstalled => '更新未安裝';

  @override
  String get downloadFailed => '下載沒有完成。請檢查網路連線，再試一次。';

  @override
  String get noFile => '這個版本還沒有適用於這個系統的檔案。';

  @override
  String get checksumMissing => '這個版本沒有列出檔案的檢查碼，所以 Ferret 無法檢查。沒有安裝任何東西。';

  @override
  String get checksumMismatch => '下載的檔案與 GitHub 上的檢查碼不符，可能已損毀或被更改。沒有安裝任何東西。';

  @override
  String get notSigned => '下載的檔案沒有正確簽署。沒有安裝任何東西。';

  @override
  String get wrongPublisher => '下載的檔案不是由 Ferret 的開發者簽署。沒有安裝任何東西。';

  @override
  String get notNotarized => 'Apple 尚未檢查這個下載檔案（未經公證）。沒有安裝任何東西。';

  @override
  String get unsignedHere => '這份 Ferret 沒有簽署，所以無法確認更新是誰製作的。請從下載頁面安裝。';

  @override
  String get installFailed => 'Ferret 無法安裝這個更新。請從下載頁面安裝。';

  @override
  String get permissionTitle => '允許 Ferret 安裝它的更新';

  @override
  String get permissionBody => 'Android 只會詢問一次。Ferret 只會安裝自己的更新，而且會先檢查。';

  @override
  String get openSettings => '開啟設定';

  @override
  String get openSettingsTooltip => '開啟 Android 中 Ferret 的「安裝不明應用程式」開關';

  @override
  String get confirmOnPhone => '請在 Android 的提示中確認更新。';

  @override
  String get showPrompt => '顯示提示';

  @override
  String get showPromptTooltip => '再次顯示 Android 的安裝提示';

  @override
  String get dragTitle => '把 Ferret 拖曳到「應用程式」';

  @override
  String get dragBody => 'Ferret 沒有管理員權限，無法取代那個資料夾中的自己，所以已在 Finder 中開啟檢查過的更新。';

  @override
  String get openPlayStore => '開啟 Play 商店';

  @override
  String get openPlayStoreTooltip => '在 Play 商店更新 Ferret';

  @override
  String get playStoreInstall => '請透過 Google Play 更新。可能要一天後才會在那裡出現。';
}
