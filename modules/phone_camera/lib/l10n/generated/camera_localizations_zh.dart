// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class CameraLocalizationsZh extends CameraLocalizations {
  CameraLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '相机';

  @override
  String get takePhoto => '拍照';

  @override
  String get scanDocument => '扫描文稿';

  @override
  String askPhotoTitle(String device) {
    return '$device 想要一张照片';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device 想要扫描一份文稿';
  }

  @override
  String get askBody => '你按下快门之前，不会拍任何东西。';

  @override
  String get askCapturing => '相机已打开。';

  @override
  String get askTakePhoto => '拍照';

  @override
  String get askScan => '扫描';

  @override
  String get askNotNow => '以后再说';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '点按即可在$_temp0上回应。';
  }

  @override
  String activityWaiting(String device) {
    return '正在等待 $device 的照片';
  }

  @override
  String activityWaitingScan(String device) {
    return '正在等待 $device 的扫描件';
  }

  @override
  String activityWaitingDetail(String device) {
    return '请在 $device 上拍摄。';
  }

  @override
  String activityReceiving(String device) {
    return '正在从 $device 获取图片';
  }

  @override
  String activityPhoto(String device) {
    return '来自 $device 的照片';
  }

  @override
  String activityScan(String device) {
    return '来自 $device 的扫描件';
  }

  @override
  String get activityOnClipboard => '已在你的剪贴板上';

  @override
  String get activityInFolder => '已在你的接收文件夹里';

  @override
  String get copy => '复制';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '重试';

  @override
  String endDeclined(String device) {
    return '$device 选择了以后再说';
  }

  @override
  String endCancelled(String device) {
    return '$device 上没有拍摄图片';
  }

  @override
  String endUnsupported(String device) {
    return '$device 做不到';
  }

  @override
  String get endUnsupportedDetail => '它没有 Ferret 能打开的相机，或者没有文稿扫描功能。';

  @override
  String endNoPermission(String device) {
    return '$device 上没有相机权限';
  }

  @override
  String get endNoPermissionDetail => '请在手机的设置里允许 Ferret 使用相机。';

  @override
  String endBusy(String device) {
    return '$device 上的相机已经打开了';
  }

  @override
  String endOffline(String device) {
    return '$device 未连接';
  }

  @override
  String endFailed(String device) {
    return '$device 的图片没有送达';
  }

  @override
  String endExpired(String device) {
    return '$device 上没有人拍这张照片';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class CameraLocalizationsZhHant extends CameraLocalizationsZh {
  CameraLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '相機';

  @override
  String get takePhoto => '拍照';

  @override
  String get scanDocument => '掃描文件';

  @override
  String askPhotoTitle(String device) {
    return '「$device」想要一張照片';
  }

  @override
  String askDocumentTitle(String device) {
    return '「$device」想要掃描文件';
  }

  @override
  String get askBody => '按下快門前，不會拍任何東西。';

  @override
  String get askCapturing => '相機已開啟。';

  @override
  String get askTakePhoto => '拍照';

  @override
  String get askScan => '掃描';

  @override
  String get askNotNow => '稍後再說';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '輕觸即可在$_temp0上回應。';
  }

  @override
  String activityWaiting(String device) {
    return '正在等待「$device」的照片';
  }

  @override
  String activityWaitingScan(String device) {
    return '正在等待「$device」的掃描';
  }

  @override
  String activityWaitingDetail(String device) {
    return '請在「$device」上拍攝。';
  }

  @override
  String activityReceiving(String device) {
    return '正在接收「$device」的圖片';
  }

  @override
  String activityPhoto(String device) {
    return '來自「$device」的照片';
  }

  @override
  String activityScan(String device) {
    return '來自「$device」的掃描';
  }

  @override
  String get activityOnClipboard => '已在你的剪貼簿';

  @override
  String get activityInFolder => '已在你的接收資料夾';

  @override
  String get copy => '複製';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '再試一次';

  @override
  String endDeclined(String device) {
    return '「$device」選擇稍後再說';
  }

  @override
  String endCancelled(String device) {
    return '「$device」沒有拍攝圖片';
  }

  @override
  String endUnsupported(String device) {
    return '「$device」無法執行';
  }

  @override
  String get endUnsupportedDetail => '它沒有 Ferret 能開啟的相機，或沒有文件掃描功能。';

  @override
  String endNoPermission(String device) {
    return '「$device」沒有相機存取權';
  }

  @override
  String get endNoPermissionDetail => '請在手機的設定中，允許 Ferret 使用相機。';

  @override
  String endBusy(String device) {
    return '「$device」的相機已經開啟';
  }

  @override
  String endOffline(String device) {
    return '「$device」沒有連線';
  }

  @override
  String endFailed(String device) {
    return '沒有收到「$device」的圖片';
  }

  @override
  String endExpired(String device) {
    return '沒有人在「$device」上拍照';
  }
}
