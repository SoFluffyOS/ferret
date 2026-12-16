// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class ScriptingLocalizationsZh extends ScriptingLocalizations {
  ScriptingLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '脚本';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return '来自 $device 上脚本的通知';
  }

  @override
  String permissionLabel(String device) {
    return '允许 $device 上的脚本在这里显示通知';
  }

  @override
  String get permissionDetail => '用于 ferret-cli notify。打开之前保持关闭。';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$_temp0上的脚本可以用 ferret-cli watch 关注 Ferret 的动作，并用钩子做出反应：在下面的文件夹里放一个以事件命名的可执行文件，例如 device.connected。';
  }

  @override
  String get hooksFolder => '钩子文件夹';

  @override
  String get hooksNone => '还没有钩子。';

  @override
  String hooksActive(String events) {
    return '会运行的钩子：$events';
  }

  @override
  String get hooksPrivacy => '钩子拿不到复制的文字和通知的文字；当那台设备关闭了预览时，也拿不到名称。';

  @override
  String get copyPath => '复制路径';

  @override
  String get checkAgain => '重新检查';

  @override
  String failureTitle(String source) {
    return '$source 没能完成';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret 无法连接 $device';
  }

  @override
  String failureNotConnected(String device) {
    return '$device 现在未连接。';
  }

  @override
  String failureUnknownDevice(String device) {
    return '没有名为 $device 的已配对设备。';
  }

  @override
  String failureAmbiguous(String device) {
    return '有好几台设备都符合 $device。请多写一些它的名称。';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device 还不接收这里脚本发来的通知。';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device 没有这个名称的操作。';
  }

  @override
  String failureNothingPlaying(String device) {
    return '$device 上没有在播放任何内容。';
  }

  @override
  String failureLockOff(String device) {
    return '$device 不允许这部手机锁定它。';
  }

  @override
  String get failurePaused => 'Ferret 已暂停。';

  @override
  String failureBusy(String device) {
    return '$device 正忙。请稍后重试。';
  }

  @override
  String failureNotSupported(String device) {
    return '$device 做不到。';
  }

  @override
  String get failureOther => '没有成功。请检查这个操作的设置。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class ScriptingLocalizationsZhHant extends ScriptingLocalizationsZh {
  ScriptingLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '腳本';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return '來自「$device」上腳本的通知';
  }

  @override
  String permissionLabel(String device) {
    return '讓「$device」上的腳本在這裡顯示通知';
  }

  @override
  String get permissionDetail => '供 ferret-cli notify 使用。在你開啟前都是關閉的。';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '$_temp0上的腳本可以用 ferret-cli watch 追蹤 Ferret 的動作，並用 hook 做出反應：在下方資料夾中，放一個以事件命名（例如 device.connected）的可執行檔。';
  }

  @override
  String get hooksFolder => 'Hook 資料夾';

  @override
  String get hooksNone => '還沒有 hook。';

  @override
  String hooksActive(String events) {
    return '會執行的 hook：$events';
  }

  @override
  String get hooksPrivacy => 'Hook 不會取得複製的文字或通知文字；該裝置關閉預覽時，也不會取得名稱。';

  @override
  String get copyPath => '複製路徑';

  @override
  String get checkAgain => '重新檢查';

  @override
  String failureTitle(String source) {
    return '$source 無法完成';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret 無法連到「$device」';
  }

  @override
  String failureNotConnected(String device) {
    return '「$device」目前沒有連線。';
  }

  @override
  String failureUnknownDevice(String device) {
    return '沒有名為「$device」的已配對裝置。';
  }

  @override
  String failureAmbiguous(String device) {
    return '有好幾台裝置符合「$device」。請輸入更完整的名稱。';
  }

  @override
  String failureNotAllowed(String device) {
    return '「$device」還不接受這裡腳本傳來的通知。';
  }

  @override
  String failureUnknownAction(String device) {
    return '「$device」沒有這個名稱的動作。';
  }

  @override
  String failureNothingPlaying(String device) {
    return '「$device」目前沒有播放任何內容。';
  }

  @override
  String failureLockOff(String device) {
    return '「$device」不允許這支手機鎖定它。';
  }

  @override
  String get failurePaused => 'Ferret 已暫停。';

  @override
  String failureBusy(String device) {
    return '「$device」正忙。請稍後再試。';
  }

  @override
  String failureNotSupported(String device) {
    return '「$device」無法執行。';
  }

  @override
  String get failureOther => '沒有成功。請檢查動作的設定。';
}
