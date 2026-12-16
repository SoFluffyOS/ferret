// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class MediaLocalizationsZh extends MediaLocalizations {
  MediaLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '媒体';

  @override
  String nowPlayingOn(String device) {
    return '正在 $device 上播放';
  }

  @override
  String pausedOn(String device) {
    return '$device 上已暂停';
  }

  @override
  String playerOn(String app, String device) {
    return '$device 上的$app';
  }

  @override
  String get settingsPauseOnCall => '通话时暂停';

  @override
  String get settingsPauseOnCallBody => '来电响铃或通话期间，暂停这台设备上播放的内容，结束后再继续播放。';

  @override
  String get play => '播放';

  @override
  String get pause => '暂停';

  @override
  String get next => '下一首';

  @override
  String get previous => '上一首';

  @override
  String get continueHere => '在这里继续';

  @override
  String get continueOpening => '正在打开…';

  @override
  String get continueFromStart => '会从头开始播放';

  @override
  String continueNoLink(String app) {
    return '无法在这里打开。$app 没有分享它的链接。';
  }

  @override
  String continueOpenFailed(String device) {
    return '这里没有应用能打开它。它仍会在 $device 上继续播放。';
  }

  @override
  String playerGone(String device) {
    return '$device 上的那个播放器已关闭。';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device 没有回应。请在 $device 上打开 Ferret，然后重试。';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device 已停止共享它的媒体。请在 $device 上打开：设置 → 接续和媒体 → 共享我的媒体。';
  }

  @override
  String get commandUnsupported => '这个播放器不支持这个操作。';

  @override
  String commandFailed(String device) {
    return '$device 上的播放器没有响应。请重试。';
  }

  @override
  String get tryAgain => '重试';

  @override
  String get settingsShare => '共享我的媒体';

  @override
  String get settingsShareBody => '你的其他设备可以看到这里正在播放的内容，并进行控制。';

  @override
  String get settingsShowRemote => '显示其他设备的媒体';

  @override
  String get settingsShowRemoteBody => '显示你其他设备上正在播放的内容，带有控制按钮和“在这里继续”。';

  @override
  String get summaryShowsAndShares => '显示并共享正在播放的内容';

  @override
  String get summaryShows => '显示你的设备正在播放的内容';

  @override
  String get summaryShares => '共享这里正在播放的内容';

  @override
  String get summaryOff => '关闭';

  @override
  String healthUnsupported(String name) {
    return '$name 上的 Ferret 需要更新';
  }

  @override
  String get healthShowsTheirs => '共享正在播放的内容。';

  @override
  String get healthNothingPlaying => '现在没有在播放';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '这台 Mac',
        'android': '这部手机',
        'ios': '这部 iPhone',
        'windows': '这台电脑',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$name 能看到$_temp0上正在播放的内容。';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '这台 Mac',
        'android': '这部手机',
        'ios': '这部 iPhone',
        'windows': '这台电脑',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '共享正在播放的内容。$name 能看到$_temp0上正在播放的内容。';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '这台 Mac',
        'android': '这部手机',
        'ios': '这部 iPhone',
        'windows': '这台电脑',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return 'Ferret 看不到$_temp0上正在播放的内容';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '这台 Mac',
        'android': '这部手机',
        'ios': '这部 iPhone',
        'windows': '这台电脑',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '$_temp0上已关闭';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '这台 Mac',
        'android': '这部手机',
        'ios': '这部 iPhone',
        'windows': '这台电脑',
        'tablet': '这台平板',
        'other': '这台电脑',
      },
    );
    return '没有从$_temp0共享';
  }

  @override
  String get healthShowHelp => '设置 → 接续和媒体 → 显示其他设备的媒体';

  @override
  String get healthShareHelp => '设置 → 接续和媒体 → 共享我的媒体';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return 'Ferret 需要“通知使用权”，才能看到$_temp0上正在播放的内容。它在这里只读取媒体控制。';
  }

  @override
  String get accessMacos => 'macOS 会询问一次，是否允许 Ferret 控制“音乐”和 Spotify。';

  @override
  String get accessDenied =>
      'Ferret 还不能控制“音乐”或 Spotify。请在“系统设置”的“隐私和安全”→“自动化”里允许。';

  @override
  String get accessAllow => '允许访问';

  @override
  String get accessOpenSettings => '打开设置';

  @override
  String get accessCheckAgain => '重新检查';

  @override
  String get limitMacos =>
      '在 Mac 上，Ferret 能看到“音乐”和 Spotify。macOS 不允许应用看到其他播放器。';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0 不允许应用看到其他应用正在播放的内容。你仍然可以查看和控制你其他设备上的媒体。';
  }

  @override
  String get limitWindows => 'Ferret 能看到显示在 Windows 媒体控制中的播放器。音量仍由这台电脑控制。';

  @override
  String get limitLinux => 'Ferret 能看到支持 MPRIS 的播放器，大多数 Linux 播放器都支持。';

  @override
  String get back => '返回';

  @override
  String get nowPlayingShort => '正在播放';

  @override
  String controlMediaOn(String device) {
    return '控制 $device 上播放的内容';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class MediaLocalizationsZhHant extends MediaLocalizationsZh {
  MediaLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '媒體';

  @override
  String nowPlayingOn(String device) {
    return '正在「$device」上播放';
  }

  @override
  String pausedOn(String device) {
    return '已在「$device」上暫停';
  }

  @override
  String playerOn(String app, String device) {
    return '「$device」上的 $app';
  }

  @override
  String get settingsPauseOnCall => '通話時暫停';

  @override
  String get settingsPauseOnCallBody => '來電響鈴或通話期間，暫停這台裝置播放的內容，結束後再繼續播放。';

  @override
  String get play => '播放';

  @override
  String get pause => '暫停';

  @override
  String get next => '下一首';

  @override
  String get previous => '上一首';

  @override
  String get continueHere => '在這裡接續';

  @override
  String get continueOpening => '正在開啟…';

  @override
  String get continueFromStart => '從頭開始開啟';

  @override
  String continueNoLink(String app) {
    return '無法在這裡開啟。$app 沒有分享它的連結。';
  }

  @override
  String continueOpenFailed(String device) {
    return '這裡沒有 App 可以開啟它。它仍會在「$device」上繼續播放。';
  }

  @override
  String playerGone(String device) {
    return '「$device」上的那個播放器已關閉。';
  }

  @override
  String deviceUnreachable(String device) {
    return '「$device」沒有回應。請在「$device」開啟 Ferret，再試一次。';
  }

  @override
  String deviceNotSharing(String device) {
    return '「$device」已停止分享媒體。請在「$device」開啟：「設定」→「接續和媒體」→「分享我的媒體」。';
  }

  @override
  String get commandUnsupported => '這個播放器無法執行這項操作。';

  @override
  String commandFailed(String device) {
    return '「$device」上的播放器沒有回應。請再試一次。';
  }

  @override
  String get tryAgain => '再試一次';

  @override
  String get settingsShare => '分享我的媒體';

  @override
  String get settingsShareBody => '你的其他裝置可以看到這裡播放的內容，並加以控制。';

  @override
  String get settingsShowRemote => '顯示其他裝置的媒體';

  @override
  String get settingsShowRemoteBody => '顯示你其他裝置正在播放的內容，並提供控制按鈕和「在這裡接續」。';

  @override
  String get summaryShowsAndShares => '顯示並分享播放內容';

  @override
  String get summaryShows => '顯示裝置播放的內容';

  @override
  String get summaryShares => '分享這裡播放的內容';

  @override
  String get summaryOff => '關閉';

  @override
  String healthUnsupported(String name) {
    return '「$name」上的 Ferret 需要更新';
  }

  @override
  String get healthShowsTheirs => '分享正在播放的內容。';

  @override
  String get healthNothingPlaying => '目前沒有播放任何內容';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '這台 Mac',
        'android': '這支手機',
        'ios': '這支 iPhone',
        'windows': '這台電腦',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '「$name」可以看到$_temp0播放的內容。';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '這台 Mac',
        'android': '這支手機',
        'ios': '這支 iPhone',
        'windows': '這台電腦',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '分享正在播放的內容。「$name」可以看到$_temp0播放的內容。';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '這台 Mac',
        'android': '這支手機',
        'ios': '這支 iPhone',
        'windows': '這台電腦',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return 'Ferret 看不到$_temp0播放的內容';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '這台 Mac',
        'android': '這支手機',
        'ios': '這支 iPhone',
        'windows': '這台電腦',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '$_temp0上已關閉';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '這台 Mac',
        'android': '這支手機',
        'ios': '這支 iPhone',
        'windows': '這台電腦',
        'tablet': '這台平板',
        'other': '這台電腦',
      },
    );
    return '沒有從$_temp0分享';
  }

  @override
  String get healthShowHelp => '「設定」→「接續和媒體」→「顯示其他裝置的媒體」';

  @override
  String get healthShareHelp => '「設定」→「接續和媒體」→「分享我的媒體」';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return 'Ferret 需要「通知存取權」，才能看到$_temp0播放的內容。它只會讀取這裡的媒體控制項。';
  }

  @override
  String get accessMacos => 'macOS 會詢問一次，是否讓 Ferret 控制「音樂」和 Spotify。';

  @override
  String get accessDenied =>
      'Ferret 還不能控制「音樂」或 Spotify。請到「系統設定」→「隱私權和安全性」→「自動化」允許。';

  @override
  String get accessAllow => '允許存取';

  @override
  String get accessOpenSettings => '開啟設定';

  @override
  String get accessCheckAgain => '重新檢查';

  @override
  String get limitMacos =>
      '在 Mac 上，Ferret 看得到「音樂」和 Spotify。macOS 不允許 App 看到其他播放器。';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0不允許 App 看到其他 App 播放的內容。你仍然可以在其他裝置上查看和控制媒體。';
  }

  @override
  String get limitWindows => 'Ferret 看得到顯示在 Windows 媒體控制項中的播放器。音量仍由這台電腦控制。';

  @override
  String get limitLinux => 'Ferret 看得到支援 MPRIS 的播放器，大多數 Linux 播放器都支援。';

  @override
  String get back => '返回';

  @override
  String get nowPlayingShort => '正在播放';

  @override
  String controlMediaOn(String device) {
    return '控制「$device」上播放的內容';
  }
}
