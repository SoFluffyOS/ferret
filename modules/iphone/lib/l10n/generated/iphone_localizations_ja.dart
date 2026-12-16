// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class IphoneLocalizationsJa extends IphoneLocalizations {
  IphoneLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return '$deviceで再生中';
  }

  @override
  String pausedOn(String device) {
    return '$deviceで一時停止中';
  }

  @override
  String get play => '再生';

  @override
  String get pause => '一時停止';

  @override
  String get next => '次へ';

  @override
  String get previous => '前へ';

  @override
  String get volumeUp => '音量を上げる';

  @override
  String get volumeDown => '音量を下げる';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceから応答がありません。$_temp0の近くに置いて、もう一度お試しください。';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth がオフです';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'iPhone の通知とメディアをここに表示するには、$_temp0で Bluetooth をオンにしてください。';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret は Bluetooth を使用できません';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のプライバシー設定で Ferret の Bluetooth を許可してから、もう一度お試しください。';
  }

  @override
  String get problemNoDeviceTitle => 'iPhone を選択';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0とペアリングしてから、Ferret で選択してください。';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceは$_temp0と共有していません';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceで「設定」→「Bluetooth」を開き、$_temp0の横の ⓘ をタップして、「システム通知を共有」をオンにしてください。一覧にない場合は、もう一度ペアリングしてください。';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Bluetooth 設定';

  @override
  String get openFailed => 'Bluetooth 設定を開けませんでした。システム設定から開いてください。';

  @override
  String get setUp => '設定する';

  @override
  String get tryAgain => '再試行';

  @override
  String get settingsEnable => 'iPhone を接続';

  @override
  String get settingsEnableBody =>
      'iPhone の通知と再生中の内容を、Bluetooth で表示します。iPhone にインストールするものはありません。';

  @override
  String get worksTitle => 'iPhone でできること';

  @override
  String get worksBody =>
      '届いた通知を表示し、「消去」「応答」「拒否」ができます。iPhone で再生中の内容は、再生、一時停止、スキップ、音量を操作できます。';

  @override
  String get limitsTitle => 'まだできないこと';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0でのメッセージ（SMS とiMessage）の読み取りと送信、通話の応答です。ファイル、クリップボード、Handoff は、Apple が Apple 製のデバイス間に限定しています。';
  }

  @override
  String get macNoteTitle => 'Mac ではベータ版';

  @override
  String get macNote =>
      'macOS 自身が Bluetooth で iPhone に接続されているあいだだけ動作します。macOS が iPhone の通知を独占する場合もあります。';

  @override
  String get statusUnsupported =>
      'このパソコンは Bluetooth LEに対応していません。iPhone との連携に必要です。';

  @override
  String get statusNotConfigured => 'このビルドの Ferret は Bluetooth の使用を許可されていません。';

  @override
  String statusConnecting(String device) {
    return '$deviceに接続中…';
  }

  @override
  String statusConnected(String device) {
    return '$deviceに接続済み';
  }

  @override
  String statusOutOfReach(String device) {
    return '$deviceが圏外です。戻ると自動で再接続します。';
  }

  @override
  String statusFailed(String device) {
    return '$deviceと通信できませんでした。まもなく再試行します。';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0では利用できません';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$deviceが圏外です';
  }

  @override
  String summaryNotShared(String device) {
    return '$deviceは共有していません';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceは通知を共有していません。$deviceで「設定」→「Bluetooth」を開き、$_temp0の横の ⓘ をタップして、「システム通知を共有」をオンにしてください。';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceは再生中の内容を$_temp0と共有していません。';
  }

  @override
  String get setupTitle => 'iPhone をペアリング';

  @override
  String get setupStepUnlock =>
      'iPhone でロックを解除し、「設定」→「Bluetooth」を開きます。その画面を開いたままにしてください。';

  @override
  String get setupStepPairWindows =>
      'この PC で「Bluetooth とデバイス」の設定を開き、「デバイスを追加」→「Bluetooth」を選んで iPhone を選択します。両方でコードを確認してください。';

  @override
  String get setupStepPairMac =>
      'iPhone をサインインしたままこの Mac の近くに置き、Bluetooth をオンにしておくと、macOS が接続します。';

  @override
  String get setupStepPairLinux =>
      'このパソコンが iPhone の「その他のデバイス」に表示されます。そこでタップし、両方でコードを確認してください。';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'iPhone に確認が表示されたら、$_temp0への通知の表示を許可してください。';
  }

  @override
  String get setupStepChoose => '下から iPhone を選択してください。';

  @override
  String get devicesTitle => 'ペアリング済みのデバイス';

  @override
  String get devicesEmpty => 'ペアリング済みの iPhone が見つかりません。';

  @override
  String get devicesRefresh => 'もう一度探す';

  @override
  String get deviceUse => '使う';

  @override
  String get deviceConnected => '接続済み';

  @override
  String get deviceUnnamed => '名称未設定のデバイス';

  @override
  String get forget => '別の iPhone を使う';

  @override
  String get settingsNotifications => '通知を表示';

  @override
  String get settingsNotificationsBody => '新しい通知だけです。iPhone にすでにある通知は表示されません。';

  @override
  String get settingsMedia => 'メディアコントロール';

  @override
  String get settingsMediaBody => 'iPhone で再生中の内容と、その操作を表示するカードです。';

  @override
  String get settingsHidePreviews => '通知の内容を非表示';

  @override
  String get settingsHidePreviewsBody =>
      'どのアプリからかだけを表示します。画面をほかの人に見られるときに便利です。';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => '新しい通知';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => '消去';

  @override
  String get actionAnswer => '応答';

  @override
  String get actionDecline => '拒否';

  @override
  String get actionCallBack => 'かけ直す';

  @override
  String get actionAccept => '応答';

  @override
  String actionFailedTitle(String device) {
    return '$deviceから応答がありません';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceに届きませんでした。$_temp0の近くに置いて、もう一度お試しください。';
  }
}
