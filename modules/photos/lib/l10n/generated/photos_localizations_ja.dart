// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class PhotosLocalizationsJa extends PhotosLocalizations {
  PhotosLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '写真';

  @override
  String get back => '戻る';

  @override
  String get autoScreenshots => '新しいスクリーンショットを自動で受信';

  @override
  String autoScreenshotsBody(String device) {
    return '$deviceで撮ったスクリーンショットが、両方で Ferret が動いているあいだ、ここに届きます。';
  }

  @override
  String get recent => '最近';

  @override
  String get select => '選択';

  @override
  String get cancel => 'キャンセル';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚の写真を保存',
    );
    return '$_temp0';
  }

  @override
  String get save => '保存';

  @override
  String get saving => '保存中…';

  @override
  String get openSaved => '開く';

  @override
  String get revealSaved => 'フォルダで表示';

  @override
  String get revealSavedFinder => 'Finder で表示';

  @override
  String get saved => '受信フォルダに保存しました。';

  @override
  String get saveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String limited(String device) {
    return '$deviceは、選択した写真だけを共有しています。';
  }

  @override
  String get allowMore => '写真の許可を追加';

  @override
  String loading(String device) {
    return '$deviceの写真を読み込み中…';
  }

  @override
  String offline(String device) {
    return '$deviceはオフラインです。戻ると、写真がここに表示されます。';
  }

  @override
  String unsupported(String device) {
    return '写真を共有するには、$deviceの Ferret を新しいバージョンにする必要があります。';
  }

  @override
  String failed(String device) {
    return '$deviceから応答がありません。';
  }

  @override
  String get tryAgain => '再試行';

  @override
  String notAllowedTitle(String device) {
    return '$deviceはまだ写真をここに共有していません';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '許可するまで、写真はスマートフォンの中にとどまります。$deviceの Ferret で$_temp0を開き、「使える機能」にある写真のスイッチをオンにしてください。';
  }

  @override
  String noPermissionTitle(String device) {
    return '$deviceの Ferret はまだ写真を見られません';
  }

  @override
  String noPermissionBody(String device) {
    return 'スマートフォンで Ferret に写真へのアクセスが許可されていません。$deviceで許可してください。';
  }

  @override
  String askOnDevice(String device) {
    return '$deviceで許可を依頼';
  }

  @override
  String get askShort => '許可を依頼';

  @override
  String askedOnDevice(String device) {
    return '$deviceに通知が届いています。';
  }

  @override
  String unavailableTitle(String device) {
    return '写真を見るには$deviceで Ferret を開いてください';
  }

  @override
  String unavailableBody(String device) {
    return '$deviceは、Ferret を開いているあいだだけ写真を共有します。';
  }

  @override
  String empty(String device) {
    return '$deviceにはまだ写真がありません。';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceの写真は、現在$_temp0で非表示です。';
  }

  @override
  String kindPhoto(String date) {
    return '写真、$date';
  }

  @override
  String kindScreenshot(String date) {
    return 'スクリーンショット、$date';
  }

  @override
  String kindVideo(String date) {
    return 'ビデオ、$date';
  }

  @override
  String activitySaving(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$deviceの写真$count枚を保存中',
    );
    return '$_temp0';
  }

  @override
  String activitySaved(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$deviceの写真$count枚を保存しました',
    );
    return '$_temp0';
  }

  @override
  String activityScreenshot(String device) {
    return '$deviceからのスクリーンショット';
  }

  @override
  String activityFailed(String device) {
    return '$deviceの写真を保存できませんでした';
  }

  @override
  String get activityInFolder => '受信フォルダにあります';

  @override
  String failOffline(String device) {
    return '$deviceがオフラインになりました。';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceは$_temp0に写真を共有していません。';
  }

  @override
  String failNoPermission(String device) {
    return '$deviceの Ferret は写真を読み取れません。';
  }

  @override
  String failMissing(String device) {
    return 'それらの写真は$deviceにもうありません。';
  }

  @override
  String get failOther => '転送が停止しました。もう一度お試しください。';

  @override
  String permissionLabel(String device) {
    return '$deviceに写真の表示を許可';
  }

  @override
  String permissionDetail(String device) {
    return 'Ferret が動いているあいだ、最近の写真とスクリーンショットを表示します。$deviceは見たり保存したりできますが、削除はできません。';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret は選択した写真だけを見られます。「設定」→「写真」で変更できます。';

  @override
  String get permissionDetailDenied =>
      'Ferret に写真へのアクセスが許可されていません。「設定」→「写真」でオンにしてください。';

  @override
  String noticeAskTitle(String device) {
    return '$deviceが写真の表示を求めています';
  }

  @override
  String get noticeAskBody => 'タップして、見せる写真を選んでください。';

  @override
  String get settingsFull => 'Ferret はすべての写真を見られます。';

  @override
  String get settingsLimited => 'Ferret は選択した写真だけを見られます。';

  @override
  String get settingsDenied => 'Ferret に写真へのアクセスが許可されていません。';

  @override
  String get settingsNotAsked => 'パソコンと写真を共有するときに、Ferret が写真へのアクセスを求めます。';

  @override
  String get settingsUnavailable => '現在、写真を読み取れません。';

  @override
  String get allowPhotos => '写真を許可';

  @override
  String get openSettings => '設定を開く';

  @override
  String get settingsPerDevice =>
      'どのパソコンに写真を見せるかは、各パソコンのページの「使える機能」で選べます。ここから何かが削除されることはありません。';

  @override
  String settingsSharing(String devices) {
    return '共有先: $devices';
  }

  @override
  String get settingsSharingNone => 'どのパソコンにも共有していません。';

  @override
  String get dragHint => '写真を任意のアプリにドラッグして、ドロップできます。';
}
