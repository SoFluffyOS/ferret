// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class PhotosLocalizationsZh extends PhotosLocalizations {
  PhotosLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '照片';

  @override
  String get back => '返回';

  @override
  String get autoScreenshots => '新截图自动传过来';

  @override
  String autoScreenshotsBody(String device) {
    return '只要两边都在运行 Ferret，你在 $device 上的每张截图都会出现在这里。';
  }

  @override
  String get recent => '最近';

  @override
  String get select => '选择';

  @override
  String get cancel => '取消';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保存 $count 张照片',
    );
    return '$_temp0';
  }

  @override
  String get save => '保存';

  @override
  String get saving => '正在保存…';

  @override
  String get openSaved => '打开';

  @override
  String get revealSaved => '在文件夹中显示';

  @override
  String get revealSavedFinder => '在访达中显示';

  @override
  String get saved => '已保存到你的接收文件夹。';

  @override
  String get saveFailed => '无法保存。请重试。';

  @override
  String limited(String device) {
    return '$device 只共享你选择的照片。';
  }

  @override
  String get allowMore => '允许更多照片';

  @override
  String loading(String device) {
    return '正在加载 $device 的照片…';
  }

  @override
  String offline(String device) {
    return '$device 已离线。它回来后，照片会显示在这里。';
  }

  @override
  String unsupported(String device) {
    return '$device 需要更新 Ferret 才能共享照片。';
  }

  @override
  String failed(String device) {
    return '$device 没有回应。';
  }

  @override
  String get tryAgain => '重试';

  @override
  String notAllowedTitle(String device) {
    return '$device 还没有在这里共享照片';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '在你允许之前，照片只会留在手机上。请在 $device 上的 Ferret 里打开$_temp0，然后在“它可以使用什么”下打开照片开关。';
  }

  @override
  String noPermissionTitle(String device) {
    return '$device 上的 Ferret 还看不到照片';
  }

  @override
  String noPermissionBody(String device) {
    return '手机还没有授予 Ferret 照片权限。请在 $device 上允许。';
  }

  @override
  String askOnDevice(String device) {
    return '在 $device 上询问';
  }

  @override
  String get askShort => '请求权限';

  @override
  String askedOnDevice(String device) {
    return '$device 上有一条通知在等待。';
  }

  @override
  String unavailableTitle(String device) {
    return '打开 $device 上的 Ferret 来查看照片';
  }

  @override
  String unavailableBody(String device) {
    return '只有 Ferret 在 $device 上打开时，它才会共享照片。';
  }

  @override
  String empty(String device) {
    return '$device 上还没有照片。';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 的照片目前在$_temp0上已隐藏。';
  }

  @override
  String kindPhoto(String date) {
    return '照片，$date';
  }

  @override
  String kindScreenshot(String date) {
    return '截屏，$date';
  }

  @override
  String kindVideo(String date) {
    return '视频，$date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在保存来自 $device 的 $count 张照片',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已保存来自 $device 的 $count 张照片',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return '来自 $device 的截屏';
  }

  @override
  String activityFailed(String device) {
    return '无法保存来自 $device 的照片';
  }

  @override
  String get activityInFolder => '已在你的接收文件夹里';

  @override
  String failOffline(String device) {
    return '$device 已离线。';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '$device 没有与$_temp0共享照片。';
  }

  @override
  String failNoPermission(String device) {
    return '$device 上的 Ferret 无法读取照片。';
  }

  @override
  String failMissing(String device) {
    return '这些照片已不在 $device 上了。';
  }

  @override
  String get failOther => '传输已停止。请重试。';

  @override
  String permissionLabel(String device) {
    return '允许 $device 查看你的照片';
  }

  @override
  String permissionDetail(String device) {
    return '最近的照片和截屏，在 Ferret 运行期间可用。$device 可以查看和保存，但绝不会删除。';
  }

  @override
  String get permissionDetailLimited => 'Ferret 只能看到你选择的照片。请在“设置”→“照片”里更改。';

  @override
  String get permissionDetailDenied => 'Ferret 的照片权限已关闭。请在“设置”→“照片”里打开。';

  @override
  String noticeAskTitle(String device) {
    return '$device 想查看你的照片';
  }

  @override
  String get noticeAskBody => '点按即可选择它能看到什么。';

  @override
  String get settingsFull => 'Ferret 可以看到你的所有照片。';

  @override
  String get settingsLimited => 'Ferret 只能看到你选择的照片。';

  @override
  String get settingsDenied => 'Ferret 的照片权限已关闭。';

  @override
  String get settingsNotAsked => '当你向电脑共享照片时，Ferret 会请求照片权限。';

  @override
  String get settingsUnavailable => '目前无法读取照片。';

  @override
  String get allowPhotos => '允许访问照片';

  @override
  String get openSettings => '打开设置';

  @override
  String get settingsPerDevice =>
      '请在每台电脑的页面里，在“它可以使用什么”下选择哪些电脑能看到你的照片。这里的任何内容都不会被删除。';

  @override
  String settingsSharing(String devices) {
    return '已共享给：$devices';
  }

  @override
  String get settingsSharingNone => '没有共享给任何电脑。';

  @override
  String get dragHint => '把照片拖动到任何应用里，就能放进去。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class PhotosLocalizationsZhHant extends PhotosLocalizationsZh {
  PhotosLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '照片';

  @override
  String get back => '返回';

  @override
  String get autoScreenshots => '新的螢幕截圖會自動傳來';

  @override
  String autoScreenshotsBody(String device) {
    return '在 Ferret 於兩台裝置上執行時，你在「$device」上拍的每張螢幕截圖都會傳到這裡。';
  }

  @override
  String get recent => '最近';

  @override
  String get select => '選擇';

  @override
  String get cancel => '取消';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '儲存 $count 張照片',
    );
    return '$_temp0';
  }

  @override
  String get save => '儲存';

  @override
  String get saving => '正在儲存…';

  @override
  String get openSaved => '開啟';

  @override
  String get revealSaved => '在資料夾中顯示';

  @override
  String get revealSavedFinder => '在 Finder 中顯示';

  @override
  String get saved => '已儲存到你的接收資料夾。';

  @override
  String get saveFailed => '無法儲存。請再試一次。';

  @override
  String limited(String device) {
    return '「$device」只分享你選的照片。';
  }

  @override
  String get allowMore => '允許更多照片';

  @override
  String loading(String device) {
    return '正在載入「$device」的照片…';
  }

  @override
  String offline(String device) {
    return '「$device」已離線。它回來後，照片就會顯示在這裡。';
  }

  @override
  String unsupported(String device) {
    return '「$device」需要較新版本的 Ferret，才能分享照片。';
  }

  @override
  String failed(String device) {
    return '「$device」沒有回應。';
  }

  @override
  String get tryAgain => '再試一次';

  @override
  String notAllowedTitle(String device) {
    return '「$device」還沒有在這裡分享照片';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '在你允許之前，照片都會留在手機上。請在「$device」的 Ferret 中開啟$_temp0，並在「可使用的功能」下開啟照片開關。';
  }

  @override
  String noPermissionTitle(String device) {
    return '「$device」上的 Ferret 還看不到照片';
  }

  @override
  String noPermissionBody(String device) {
    return '手機尚未讓 Ferret 存取照片。請在「$device」上允許。';
  }

  @override
  String askOnDevice(String device) {
    return '在「$device」上詢問';
  }

  @override
  String get askShort => '要求存取';

  @override
  String askedOnDevice(String device) {
    return '「$device」上有一則通知在等你。';
  }

  @override
  String unavailableTitle(String device) {
    return '請開啟「$device」上的 Ferret 來查看照片';
  }

  @override
  String unavailableBody(String device) {
    return '「$device」只有在 Ferret 開啟時才會分享照片。';
  }

  @override
  String empty(String device) {
    return '「$device」上還沒有照片。';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '目前已在$_temp0上隱藏「$device」的照片。';
  }

  @override
  String kindPhoto(String date) {
    return '照片，$date';
  }

  @override
  String kindScreenshot(String date) {
    return '螢幕截圖，$date';
  }

  @override
  String kindVideo(String date) {
    return '影片，$date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在儲存來自「$device」的 $count 張照片',
      one: '正在儲存來自「$device」的照片',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已儲存來自「$device」的 $count 張照片',
      one: '已儲存來自「$device」的照片',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return '來自「$device」的螢幕截圖';
  }

  @override
  String activityFailed(String device) {
    return '無法儲存來自「$device」的照片';
  }

  @override
  String get activityInFolder => '已在你的接收資料夾';

  @override
  String failOffline(String device) {
    return '「$device」已離線。';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '「$device」沒有與$_temp0分享照片。';
  }

  @override
  String failNoPermission(String device) {
    return '「$device」上的 Ferret 無法讀取照片。';
  }

  @override
  String failMissing(String device) {
    return '那些照片已不在「$device」上了。';
  }

  @override
  String get failOther => '傳輸已停止。請再試一次。';

  @override
  String permissionLabel(String device) {
    return '讓「$device」看到你的照片';
  }

  @override
  String permissionDetail(String device) {
    return '在 Ferret 執行期間，可看到最近的照片和螢幕截圖。「$device」可以查看和儲存，但絕不能刪除。';
  }

  @override
  String get permissionDetailLimited => 'Ferret 只看得到你選的照片。請到「設定」→「照片」更改。';

  @override
  String get permissionDetailDenied => 'Ferret 的照片存取權已關閉。請到「設定」→「照片」開啟。';

  @override
  String noticeAskTitle(String device) {
    return '「$device」想要查看你的照片';
  }

  @override
  String get noticeAskBody => '輕觸即可選擇它能看到什麼。';

  @override
  String get settingsFull => 'Ferret 可以看到你所有的照片。';

  @override
  String get settingsLimited => 'Ferret 只看得到你選的照片。';

  @override
  String get settingsDenied => 'Ferret 的照片存取權已關閉。';

  @override
  String get settingsNotAsked => '你與電腦分享照片時，Ferret 會要求照片存取權。';

  @override
  String get settingsUnavailable => '目前無法讀取照片。';

  @override
  String get allowPhotos => '允許照片';

  @override
  String get openSettings => '開啟設定';

  @override
  String get settingsPerDevice =>
      '請在每台電腦頁面的「可使用的功能」下，選擇哪些電腦可以看到你的照片。這裡絕不會刪除任何東西。';

  @override
  String settingsSharing(String devices) {
    return '已分享給：$devices';
  }

  @override
  String get settingsSharingNone => '沒有分享給任何電腦。';

  @override
  String get dragHint => '把照片拖曳到任何 App，就能直接放進去。';
}
