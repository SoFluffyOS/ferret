// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class FindLocalizationsZh extends FindLocalizations {
  FindLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '查找';

  @override
  String get ring => '响铃';

  @override
  String get foundIt => '找到了';

  @override
  String get stop => '停止';

  @override
  String get ringAgain => '再响一次';

  @override
  String get dismiss => '关闭';

  @override
  String get done => '完成';

  @override
  String get ringingTitle => 'Ferret 正在响铃';

  @override
  String ringingBody(String name) {
    return '$name 正在找这台设备。';
  }

  @override
  String get ringingMuted => '这台设备处于静音状态，所以只会震动。';

  @override
  String get ringingHere => '这台设备正在响铃';

  @override
  String findDevice(String name) {
    return '查找 $name';
  }

  @override
  String outgoingRequesting(String name) {
    return '正在请 $name 响铃…';
  }

  @override
  String outgoingRinging(String name) {
    return '$name 正在响铃…';
  }

  @override
  String get outgoingRingingDetail => '最多响 2 分钟，或者直到有人点按“找到了”。';

  @override
  String outgoingRingingMuted(String name) {
    return '$name 处于静音状态，所以只会震动。请在 $name 上打开 Ferret → 设置 → 控制，然后打开“静音时也响铃”。';
  }

  @override
  String outgoingFound(String name) {
    return '已找到 $name。';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name 已自动停止响铃。';
  }

  @override
  String outgoingStoppedHere(String name) {
    return '已停止 $name 的响铃。';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$name 已在另一台设备上停止响铃。';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name 无法播放声音。';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return '请检查 $name 的声音是否正常，然后再响铃一次。';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name 没有回应。';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return '请确认 $name 已开机，并连接同一个 Wi-Fi，然后再响铃一次。';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name 还不能响铃。';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return '请更新 $name 上的 Ferret，然后再响铃一次。';
  }

  @override
  String outgoingLostConnection(String name) {
    return '与 $name 的连接断开了。';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name 会继续响铃，最多 2 分钟，或者直到有人在那边点按“找到了”。';
  }

  @override
  String get settingsRingOnSilent => '静音时也响铃';

  @override
  String get settingsRingOnSilentAndroid => '以最大音量响铃，即使在静音或勿扰模式下。响铃结束后音量会恢复。';

  @override
  String get settingsRingOnSilentMac => '响铃时调高音量并取消静音，结束后再恢复。';

  @override
  String get settingsFlashTorch => '闪烁手电筒';

  @override
  String get settingsFlashTorchBody => '响铃时闪烁手电筒，在黑暗中更容易找到。';

  @override
  String get settingsDndOn => '勿扰模式下也会响铃。';

  @override
  String get settingsDndOff => '勿扰模式的访问权限已关闭';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '没有这个权限，$_temp0在静音时会响铃，但在勿扰模式下不会出声。请点按“在设置中允许”，在列表里找到 Ferret 并打开。';
  }

  @override
  String get settingsDndStillOff => '仍未打开。请在列表里找到 Ferret，打开后再回来。';

  @override
  String get settingsAllow => '在设置中允许';

  @override
  String get settingsOpenFailed =>
      '无法打开设置。请打开设置，再依次点按“通知”、“勿扰模式访问权限”，然后打开 Ferret。';

  @override
  String get settingsFullScreenOff => '响铃界面无法显示在锁屏上方';

  @override
  String get settingsFullScreenHowTo => '你仍然能听到声音并收到通知。允许全屏通知后，就能立刻看到“找到了”。';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台 iPad',
        'other': '这部 iPhone',
      },
    );
    return '$_temp0只有在 Ferret 打开时才会响铃，静音时也一样。应用离开屏幕后不久，iOS 就会把它停掉。';
  }

  @override
  String get settingsLimitDesktop => '以当前音量响铃。请保持声音开启，才能听到。';

  @override
  String get settingsLimitNoPlayer =>
      '没有找到声音播放器，所以这台电脑无法响铃。请安装 pw-play、paplay 或 aplay。';

  @override
  String get settingsTestRing => '测试响铃';

  @override
  String get settingsTestRingBody => '让这台设备响铃 5 秒。';

  @override
  String get summaryOnSilent => '静音时也响铃';

  @override
  String get summaryQuietOnSilent => '静音时不响';

  @override
  String get summaryQuietInDnd => '勿扰模式下不响';

  @override
  String get summaryCurrentVolume => '以当前音量响铃';

  @override
  String get summaryWhileOpen => 'Ferret 打开时才响铃';

  @override
  String get summaryCantRing => '还不能响铃';

  @override
  String healthChecking(String name) {
    return '正在检查 $name…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return '请在 $name 上打开 Ferret → 设置 → 控制，然后点按“静音时也响铃”下的“在设置中允许”。';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return '请更新 $name 上的 Ferret。';
  }

  @override
  String healthLoud(String name) {
    return '会响铃，静音时也一样';
  }

  @override
  String healthFollowsSilent(String name) {
    return '会响铃，静音时不响';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return '只有 $name 上的 Ferret 打开时才会响铃';
  }

  @override
  String healthNeedsPermission(String name) {
    return '勿扰模式让 $name 保持安静';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name 没有回应上次的响铃';
  }

  @override
  String healthNoSound(String name) {
    return '$name 上次无法播放声音';
  }

  @override
  String healthUnsupported(String name) {
    return '$name 上的 Ferret 需要更新';
  }

  @override
  String ringToFind(String name) {
    return '让 $name 响铃来找到它';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class FindLocalizationsZhHant extends FindLocalizationsZh {
  FindLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '尋找';

  @override
  String get ring => '響鈴';

  @override
  String get foundIt => '找到了';

  @override
  String get stop => '停止';

  @override
  String get ringAgain => '再響一次';

  @override
  String get dismiss => '關閉';

  @override
  String get done => '完成';

  @override
  String get ringingTitle => 'Ferret 正在響鈴';

  @override
  String ringingBody(String name) {
    return '$name 正在尋找這台裝置。';
  }

  @override
  String get ringingMuted => '這台裝置是靜音狀態，所以只會震動。';

  @override
  String get ringingHere => '這台裝置正在響鈴';

  @override
  String findDevice(String name) {
    return '尋找「$name」';
  }

  @override
  String outgoingRequesting(String name) {
    return '正在請「$name」響鈴…';
  }

  @override
  String outgoingRinging(String name) {
    return '「$name」正在響鈴…';
  }

  @override
  String get outgoingRingingDetail => '最多會響 2 分鐘，或等有人按下「找到了」為止。';

  @override
  String outgoingRingingMuted(String name) {
    return '「$name」是靜音狀態，所以只會震動。請在「$name」開啟 Ferret →「設定」→「控制」，再開啟「靜音時也響鈴」。';
  }

  @override
  String outgoingFound(String name) {
    return '已找到「$name」。';
  }

  @override
  String outgoingTimedOut(String name) {
    return '「$name」已自行停止響鈴。';
  }

  @override
  String outgoingStoppedHere(String name) {
    return '已停止「$name」響鈴。';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '「$name」已在另一台裝置上停止響鈴。';
  }

  @override
  String outgoingNoSound(String name) {
    return '「$name」無法播放聲音。';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return '請在「$name」檢查聲音是否正常，再響鈴一次。';
  }

  @override
  String outgoingUnreachable(String name) {
    return '「$name」沒有回應。';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return '請確認「$name」已開機並連上同一個 Wi-Fi，再響鈴一次。';
  }

  @override
  String outgoingNotSupported(String name) {
    return '「$name」還不能響鈴。';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return '請更新「$name」上的 Ferret，再響鈴一次。';
  }

  @override
  String outgoingLostConnection(String name) {
    return '與「$name」的連線中斷了。';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '「$name」最多會繼續響 2 分鐘，或等有人在那裡按下「找到了」為止。';
  }

  @override
  String get settingsRingOnSilent => '靜音時也響鈴';

  @override
  String get settingsRingOnSilentAndroid => '以最大音量響鈴，靜音或零打擾模式下也一樣。結束後音量會恢復。';

  @override
  String get settingsRingOnSilentMac => '響鈴時會調高音量並取消靜音，結束後再恢復。';

  @override
  String get settingsFlashTorch => '閃爍手電筒';

  @override
  String get settingsFlashTorchBody => '響鈴時讓手電筒閃爍，在黑暗中更容易找到。';

  @override
  String get settingsDndOn => '零打擾模式下也會響鈴。';

  @override
  String get settingsDndOff => '「零打擾」存取權已關閉';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '沒有這個權限時，$_temp0在靜音時會響鈴，但在零打擾模式下不會出聲。請輕觸「前往設定允許」，在清單中找到 Ferret 並開啟。';
  }

  @override
  String get settingsDndStillOff => '仍未開啟。請在清單中找到 Ferret 並開啟，再回來。';

  @override
  String get settingsAllow => '前往設定允許';

  @override
  String get settingsOpenFailed =>
      '無法開啟設定。請開啟「設定」，選擇「通知」，再選擇「零打擾存取權」，然後開啟 Ferret。';

  @override
  String get settingsFullScreenOff => '響鈴畫面無法顯示在鎖定畫面上';

  @override
  String get settingsFullScreenHowTo => '你仍然聽得到聲音，也會收到通知。允許全螢幕通知，就能立刻看到「找到了」。';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台 iPad',
        'other': '這支 iPhone',
      },
    );
    return '$_temp0只有在 Ferret 開啟時才會響鈴，靜音時也一樣。iOS 會在 App 離開畫面後不久就將它停止。';
  }

  @override
  String get settingsLimitDesktop => '以目前音量響鈴。請保持聲音開啟才聽得到。';

  @override
  String get settingsLimitNoPlayer =>
      '找不到音訊播放程式，這台電腦無法響鈴。請安裝 pw-play、paplay 或 aplay。';

  @override
  String get settingsTestRing => '測試響鈴';

  @override
  String get settingsTestRingBody => '讓這台裝置響鈴 5 秒。';

  @override
  String get summaryOnSilent => '靜音時也響鈴';

  @override
  String get summaryQuietOnSilent => '靜音時不出聲';

  @override
  String get summaryQuietInDnd => '零打擾模式下不出聲';

  @override
  String get summaryCurrentVolume => '以目前音量響鈴';

  @override
  String get summaryWhileOpen => 'Ferret 開啟時會響鈴';

  @override
  String get summaryCantRing => '還不能響鈴';

  @override
  String healthChecking(String name) {
    return '正在檢查「$name」…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return '在「$name」上：開啟 Ferret →「設定」→「控制」，並在「靜音時也響鈴」下輕觸「前往設定允許」。';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return '在「$name」上：更新 Ferret。';
  }

  @override
  String healthLoud(String name) {
    return '會響鈴，靜音時也一樣';
  }

  @override
  String healthFollowsSilent(String name) {
    return '會響鈴，靜音時不出聲';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return '只有「$name」上的 Ferret 開啟時才會響鈴';
  }

  @override
  String healthNeedsPermission(String name) {
    return '零打擾模式讓「$name」不出聲';
  }

  @override
  String healthNotAnswering(String name) {
    return '「$name」沒有回應上次的響鈴';
  }

  @override
  String healthNoSound(String name) {
    return '「$name」上次無法播放聲音';
  }

  @override
  String healthUnsupported(String name) {
    return '「$name」上的 Ferret 需要更新';
  }

  @override
  String ringToFind(String name) {
    return '讓「$name」響鈴來尋找';
  }
}
