// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class CameraLocalizationsJa extends CameraLocalizations {
  CameraLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'カメラ';

  @override
  String get takePhoto => '写真を撮影';

  @override
  String get scanDocument => '書類をスキャン';

  @override
  String askPhotoTitle(String device) {
    return '$deviceが写真を求めています';
  }

  @override
  String askDocumentTitle(String device) {
    return '$deviceが書類のスキャンを求めています';
  }

  @override
  String get askBody => 'シャッターを押すまで、何も撮影されません。';

  @override
  String get askCapturing => 'カメラを開いています。';

  @override
  String get askTakePhoto => '写真を撮影';

  @override
  String get askScan => 'スキャン';

  @override
  String get askNotNow => '今はしない';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0でタップして応答します。';
  }

  @override
  String activityWaiting(String device) {
    return '$deviceからの写真を待っています';
  }

  @override
  String activityWaitingScan(String device) {
    return '$deviceからのスキャンを待っています';
  }

  @override
  String activityWaitingDetail(String device) {
    return '$deviceで撮影してください。';
  }

  @override
  String activityReceiving(String device) {
    return '$deviceから画像を受信中';
  }

  @override
  String activityPhoto(String device) {
    return '$deviceからの写真';
  }

  @override
  String activityScan(String device) {
    return '$deviceからのスキャン';
  }

  @override
  String get activityOnClipboard => 'クリップボードにあります';

  @override
  String get activityInFolder => '受信フォルダにあります';

  @override
  String get copy => 'コピー';

  @override
  String get cancel => 'キャンセル';

  @override
  String get tryAgain => '再試行';

  @override
  String endDeclined(String device) {
    return '$deviceで「今はしない」が選ばれました';
  }

  @override
  String endCancelled(String device) {
    return '$deviceでは撮影されませんでした';
  }

  @override
  String endUnsupported(String device) {
    return '$deviceでは撮影できません';
  }

  @override
  String get endUnsupportedDetail => 'Ferret から開けるカメラがないか、書類スキャナがありません。';

  @override
  String endNoPermission(String device) {
    return '$deviceでカメラへのアクセスがありません';
  }

  @override
  String get endNoPermissionDetail => 'スマートフォンの設定で、Ferret にカメラを許可してください。';

  @override
  String endBusy(String device) {
    return '$deviceのカメラはすでに開いています';
  }

  @override
  String endOffline(String device) {
    return '$deviceに接続されていません';
  }

  @override
  String endFailed(String device) {
    return '$deviceからの画像が届きませんでした';
  }

  @override
  String endExpired(String device) {
    return '$deviceで写真が撮影されませんでした';
  }
}
