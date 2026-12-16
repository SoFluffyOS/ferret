// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class ActionsLocalizationsJa extends ActionsLocalizations {
  ActionsLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'パソコンの操作';

  @override
  String get dismiss => '閉じる';

  @override
  String get cancel => 'キャンセル';

  @override
  String get allowOnce => '今回のみ許可';

  @override
  String get allowAlways => '常に許可';

  @override
  String get dontAllow => '許可しない';

  @override
  String get actionLock => 'ロック';

  @override
  String get actionSleep => 'スリープ';

  @override
  String get actionRestart => '再起動';

  @override
  String get actionShutDown => 'システム終了';

  @override
  String get actionMute => '消音 / 消音解除';

  @override
  String get actionVolumeUp => '音量を上げる';

  @override
  String get actionVolumeDown => '音量を下げる';

  @override
  String get actionVolume => '音量';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0をスリープさせることを許可しますか？';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0を再起動することを許可しますか？';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0のシステムを終了することを許可しますか？';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0の音量を変更することを許可しますか？';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0で「$name」を実行することを許可しますか？';
  }

  @override
  String consentBody(String device) {
    return '「常に許可」を選ぶと、次回から$deviceは確認なしで実行します。許可はそのデバイスのページで取り消せます。';
  }

  @override
  String get consentCountsDown => '実行される前に10秒間キャンセルできます。';

  @override
  String get consentCommandLabel => '実行される内容:';

  @override
  String consentCommandNotice(String command) {
    return '実行: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$seconds秒後に$_temp0を再起動します';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$seconds秒後に$_temp0のシステムを終了します';
  }

  @override
  String countdownBody(String device) {
    return '$deviceからの操作です。作業内容を保存するか、キャンセルしてください。';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0を再起動しています';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが$_temp0のシステムを終了しています';
  }

  @override
  String get countdownNoticeBody => '10秒後に実行されます。止めるにはキャンセルしてください。';

  @override
  String recordTitle(String action, String device) {
    return '$action（$deviceからの操作）';
  }

  @override
  String get recordDone => '完了';

  @override
  String get recordDenied => '許可しませんでした。';

  @override
  String get recordNotAnswered => 'ここでは応答がありませんでした。';

  @override
  String get recordCancelled => 'ここでキャンセルしました。';

  @override
  String get recordFailed => 'うまくいきませんでした。';

  @override
  String recordExitCode(int code) {
    return 'コード$codeで終了しました。';
  }

  @override
  String recordTimedOut(int seconds) {
    return '停止しました。$seconds秒を超えて実行されていました。';
  }

  @override
  String get recordNotStarted => '開始できませんでした。設定でコマンドを確認してください。';

  @override
  String get groupTitle => '電源とサウンド';

  @override
  String groupHint(String device) {
    return '初回は$deviceの画面で確認が表示されます。';
  }

  @override
  String get groupYourActions => '自分のアクション';

  @override
  String get restartEllipsis => '再起動…';

  @override
  String get shutDownEllipsis => 'システム終了…';

  @override
  String confirmRestartTitle(String device) {
    return '$deviceを再起動しますか？';
  }

  @override
  String confirmRestartBody(String device) {
    return '最初に10秒のカウントダウンがあり、$deviceの前にいる人はキャンセルできます。再起動が終わると、Ferret は自動で再接続します。';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '$deviceのシステムを終了しますか？';
  }

  @override
  String confirmShutDownBody(String device) {
    return '最初に10秒のカウントダウンがあり、$deviceの前にいる人はキャンセルできます。電源が切れたあとは、誰かがオンにするまで Ferret から接続できません。';
  }

  @override
  String outAsking(String device, String action) {
    return '$deviceに確認しています: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return '確認が表示されたら、$deviceで応答してください。';
  }

  @override
  String outCountingDown(String device) {
    return '$deviceでは最初に10秒のカウントダウンがあります。';
  }

  @override
  String outSleep(String device) {
    return '$deviceをスリープします';
  }

  @override
  String outRestart(String device) {
    return '$deviceを再起動しています';
  }

  @override
  String outShutDown(String device) {
    return '$deviceのシステムを終了しています';
  }

  @override
  String outCustom(String device, String name) {
    return '$deviceで「$name」を実行しました';
  }

  @override
  String outDenied(String device) {
    return '$deviceで許可されませんでした';
  }

  @override
  String outNotAnswered(String device) {
    return '$deviceで応答がありませんでした';
  }

  @override
  String get outNotAnsweredDetail => '確認は1分間、画面に表示されたままです。誰かがいるときにもう一度お試しください。';

  @override
  String outBusy(String device) {
    return '$deviceは別のリクエストを処理中です';
  }

  @override
  String outTurnedOff(String device) {
    return '$deviceではアクションがオフです';
  }

  @override
  String get outTurnedOffDetail => '「設定」→「操作」でオンにしてください。';

  @override
  String outUnknown(String device) {
    return '$deviceにそのアクションはもうありません';
  }

  @override
  String outFailed(String device) {
    return '$deviceでうまくいきませんでした';
  }

  @override
  String outFailedCode(String name, int code) {
    return '「$name」は向こうでコード$codeで終了しました。';
  }

  @override
  String outCancelled(String device) {
    return '$deviceでキャンセルされました';
  }

  @override
  String outTimedOut(String name, String device) {
    return '「$name」は$deviceで時間がかかりすぎました';
  }

  @override
  String get outTimedOutDetail => '向こうで停止されました。';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'デバイスから$_temp0のアクションを実行できるようにする';
  }

  @override
  String get settingsEnabledBody =>
      'スリープ、再起動、システム終了、音量、自分のアクションを実行できます。各デバイスの初回は、ここで確認します。';

  @override
  String get settingsPerDevice => '確認なしで許可する操作は、各デバイスのページで設定できます。';

  @override
  String get yourActionsTitle => '自分のアクション';

  @override
  String get yourActionsEmpty =>
      'コマンド、スクリプト、ショートカットに名前を付けて登録できます。デバイスには名前だけが表示されます。';

  @override
  String get addAction => 'アクションを追加';

  @override
  String get editAction => '編集';

  @override
  String get editNewTitle => '新規アクション';

  @override
  String get editTitle => 'アクションを編集';

  @override
  String get editName => '名前';

  @override
  String get editNameHint => 'おやすみ';

  @override
  String get editCommand => 'コマンド、スクリプト、ショートカット';

  @override
  String editCommandHelp(int seconds) {
    return '自分の権限で、シェルを使わずに実行されます。パイプや && は使えません。使いたい場合はスクリプトにして、そのパスを指定してください。$seconds秒たつと停止されます。';
  }

  @override
  String get editCommandChanged => 'コマンドを変更すると、すべてのデバイスが改めて確認します。';

  @override
  String get save => '保存';

  @override
  String get remove => '削除';

  @override
  String get historyTitle => 'ここで実行したアクション';

  @override
  String get historyEmpty => 'まだ何も実行されていません。';

  @override
  String get clearHistory => '履歴を消去';

  @override
  String get summaryOff => 'オフ';

  @override
  String get summaryOn => '先に確認';

  @override
  String summaryOwn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自分のアクション$count件',
    );
    return '$_temp0';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'ワンタップで$_temp0をロック';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '確認なしで$_temp0をスリープ';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '確認なしで$_temp0を再起動';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '確認なしで$_temp0のシステムを終了';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '確認なしで$_temp0の音量を変更';
  }

  @override
  String permissionCustom(String name) {
    return '確認なしで「$name」を実行';
  }

  @override
  String healthOffers(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のアクション',
    );
    return '$_temp0。初回は$deviceで確認します。';
  }

  @override
  String healthRemoteOff(String device) {
    return '$deviceではアクションがオフです';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return '$deviceで「設定」→「操作」を開き、「パソコンの操作」をオンにしてください。';
  }

  @override
  String get healthHostAsks => '初回はここで確認します';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0ではアクションがオフです';
  }

  @override
  String get healthHostOffHelp => '「設定」→「操作」で「パソコンの操作」をオンにしてください。';

  @override
  String get leaveTitle => 'スマートフォンが離れたらロック';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが離れたら$_temp0をロック';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    return '$deviceが Wi-Fi から外れ、$minutes分間戻らないときです。';
  }

  @override
  String get leaveAfter => 'ロックするまでの時間';

  @override
  String leaveMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '$_temp0';
  }

  @override
  String get leaveNote =>
      'キーボードやマウスを1分間誰も触らなくなるまで待ち、そのあと10秒間キャンセルできます。ロック解除は行いません。スマートフォンで Ferret を一時停止しても、離れたことにはなりません。';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'Android スマートフォンをペアリングすると、離れたときに$_temp0をロックできます。iPhone は対象外です。iOSでは Ferret がバックグラウンドで停止するため、常に離れているように見えてしまいます。';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$seconds秒後に$_temp0をロックします';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$deviceが離れました。まだ近くにいる場合はキャンセルしてください。';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0をロックします: $deviceが離れました';
  }

  @override
  String get leaveNoticeBody => 'キャンセルすると、ロックされません。';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0をロックしました: $deviceが離れました';
  }

  @override
  String leaveLockedDetail(int minutes) {
    return '$minutes分間離れていて、キーボードの前には誰もいませんでした';
  }

  @override
  String leaveCancelled(String device) {
    return '$deviceが離れましたが、ロックしませんでした';
  }

  @override
  String get leaveCancelledDetail => 'ロックをキャンセルしました';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$deviceが離れましたが、$_temp0をロックできませんでした';
  }

  @override
  String get leaveFailedDetail => 'システムに拒否されました。手動でロックしてください。';

  @override
  String leavePermissionDetail(int minutes) {
    return '$minutes分間離れていて、キーボードの前に誰もいないとき';
  }
}
