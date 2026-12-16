// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class FindLocalizationsJa extends FindLocalizations {
  FindLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '探す';

  @override
  String get ring => '音を鳴らす';

  @override
  String get foundIt => '見つかりました';

  @override
  String get stop => '停止';

  @override
  String get ringAgain => 'もう一度鳴らす';

  @override
  String get dismiss => '閉じる';

  @override
  String get done => '完了';

  @override
  String get ringingTitle => 'Ferret が音を鳴らしています';

  @override
  String ringingBody(String name) {
    return '$nameがこのデバイスを探しています。';
  }

  @override
  String get ringingMuted => 'このデバイスはサイレントのため、バイブレーションのみ動作します。';

  @override
  String get ringingHere => 'このデバイスが鳴っています';

  @override
  String findDevice(String name) {
    return '$nameを探す';
  }

  @override
  String outgoingRequesting(String name) {
    return '$nameに音を鳴らすよう依頼しています…';
  }

  @override
  String outgoingRinging(String name) {
    return '$nameを鳴らしています…';
  }

  @override
  String get outgoingRingingDetail => '最長2分間、または誰かが「見つかりました」をタップするまで鳴ります。';

  @override
  String outgoingRingingMuted(String name) {
    return '$nameはサイレントのため、バイブレーションのみ動作します。$nameで「Ferret」→「設定」→「操作」を開き、「サイレント時も鳴らす」をオンにしてください。';
  }

  @override
  String outgoingFound(String name) {
    return '$nameが見つかりました。';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$nameは自動で鳴りやみました。';
  }

  @override
  String outgoingStoppedHere(String name) {
    return '$nameの音を止めました。';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '$nameの音はほかのデバイスから止められました。';
  }

  @override
  String outgoingNoSound(String name) {
    return '$nameで音を再生できませんでした。';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return '$nameで音が出るか確認してから、もう一度鳴らしてください。';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$nameから応答がありません。';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return '$nameの電源が入っていて同じ Wi-Fi につながっているか確認してから、もう一度鳴らしてください。';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$nameはまだ音を鳴らせません。';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return '$nameの Ferret をアップデートしてから、もう一度鳴らしてください。';
  }

  @override
  String outgoingLostConnection(String name) {
    return '$nameとの接続が切れました。';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$nameでは最長2分間、または誰かが「見つかりました」をタップするまで鳴り続けます。';
  }

  @override
  String get settingsRingOnSilent => 'サイレント時も鳴らす';

  @override
  String get settingsRingOnSilentAndroid =>
      'サイレント時でもサイレント モード中でも、最大音量で鳴らします。終わると音量は元に戻ります。';

  @override
  String get settingsRingOnSilentMac => '鳴らしているあいだは音量を上げて消音を解除し、終わると元に戻します。';

  @override
  String get settingsFlashTorch => 'ライトを点滅';

  @override
  String get settingsFlashTorchBody =>
      '鳴らしているあいだ、フラッシュライトを点滅させます。暗い場所でも見つけやすくなります。';

  @override
  String get settingsDndOn => 'サイレント モード中も鳴ります。';

  @override
  String get settingsDndOff => 'サイレント モードへのアクセスがオフです';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return 'オンにしないと、$_temp0はサイレント時には鳴りますが、サイレント モード中は鳴りません。「設定で許可」をタップし、一覧から Ferret を見つけてオンにしてください。';
  }

  @override
  String get settingsDndStillOff =>
      'まだオフです。一覧から Ferret を見つけてオンにしてから、戻ってきてください。';

  @override
  String get settingsAllow => '設定で許可';

  @override
  String get settingsOpenFailed =>
      '設定を開けませんでした。「設定」→「通知」→「サイレント モードへのアクセス」を開き、Ferret をオンにしてください。';

  @override
  String get settingsFullScreenOff => 'ロック画面の上に着信画面を表示できません';

  @override
  String get settingsFullScreenHowTo =>
      '音と通知は届きます。「見つかりました」をすぐに表示するには、全画面の通知を許可してください。';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'この iPad',
        'other': 'この iPhone',
      },
    );
    return '$_temp0がサイレント時も鳴るのは、Ferret を開いているあいだだけです。iOSでは、アプリが画面から離れるとすぐに停止されます。';
  }

  @override
  String get settingsLimitDesktop => '現在の音量で鳴らします。音が聞こえるように、サウンドをオンにしておいてください。';

  @override
  String get settingsLimitNoPlayer =>
      'サウンドプレーヤーが見つからないため、このパソコンは音を鳴らせません。pw-play、paplay、aplayのいずれかをインストールしてください。';

  @override
  String get settingsTestRing => 'テスト再生';

  @override
  String get settingsTestRingBody => 'このデバイスを5秒間鳴らします。';

  @override
  String get summaryOnSilent => 'サイレント時も鳴る';

  @override
  String get summaryQuietOnSilent => 'サイレント時は鳴らない';

  @override
  String get summaryQuietInDnd => 'サイレント モード中は鳴らない';

  @override
  String get summaryCurrentVolume => '現在の音量で鳴る';

  @override
  String get summaryWhileOpen => 'Ferret を開いているあいだ鳴る';

  @override
  String get summaryCantRing => 'まだ鳴らせません';

  @override
  String healthChecking(String name) {
    return '$nameを確認中…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return '$nameで「Ferret」→「設定」→「操作」を開き、「サイレント時も鳴らす」の「設定で許可」をタップしてください。';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return '$nameで Ferret をアップデートしてください。';
  }

  @override
  String healthLoud(String name) {
    return 'サイレント時も鳴る';
  }

  @override
  String healthFollowsSilent(String name) {
    return '鳴るが、サイレント時は鳴らない';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return '$nameで Ferret を開いているあいだだけ鳴る';
  }

  @override
  String healthNeedsPermission(String name) {
    return 'サイレント モードのため$nameは鳴りません';
  }

  @override
  String healthNotAnswering(String name) {
    return '$nameが前回の呼び出しに応答しませんでした';
  }

  @override
  String healthNoSound(String name) {
    return '$nameが前回、音を再生できませんでした';
  }

  @override
  String healthUnsupported(String name) {
    return '$nameで Ferret のアップデートが必要です';
  }

  @override
  String ringToFind(String name) {
    return '$nameを鳴らして探す';
  }
}
