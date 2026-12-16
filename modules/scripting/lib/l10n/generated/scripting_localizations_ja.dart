// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class ScriptingLocalizationsJa extends ScriptingLocalizations {
  ScriptingLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'スクリプト';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return '$deviceのスクリプトからのお知らせ';
  }

  @override
  String permissionLabel(String device) {
    return '$deviceのスクリプトからのお知らせをここに表示';
  }

  @override
  String get permissionDetail => '`ferret-cli notify`用です。オンにするまではオフです。';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '$_temp0のスクリプトは、`ferret-cli watch`で Ferret の動作を監視し、フックで反応できます。フックとは、下のフォルダに置く、`device.connected`のようなイベント名を付けた実行ファイルです。';
  }

  @override
  String get hooksFolder => 'フックのフォルダ';

  @override
  String get hooksNone => 'フックはまだありません。';

  @override
  String hooksActive(String events) {
    return '実行されるフック: $events';
  }

  @override
  String get hooksPrivacy =>
      'フックには、コピーしたテキストや通知のテキストは渡されません。そのデバイスのプレビューがオフのあいだは、名前も渡されません。';

  @override
  String get copyPath => 'パスをコピー';

  @override
  String get checkAgain => 'もう一度確認';

  @override
  String failureTitle(String source) {
    return '$sourceで実行できませんでした';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret が$deviceに接続できませんでした';
  }

  @override
  String failureNotConnected(String device) {
    return '$deviceは現在接続されていません。';
  }

  @override
  String failureUnknownDevice(String device) {
    return '$deviceという名前のペアリング済みデバイスはありません。';
  }

  @override
  String failureAmbiguous(String device) {
    return '$deviceに当てはまるデバイスが複数あります。名前をもっと長く指定してください。';
  }

  @override
  String failureNotAllowed(String device) {
    return '$deviceは、ここでスクリプトからのお知らせをまだ受け付けていません。';
  }

  @override
  String failureUnknownAction(String device) {
    return '$deviceにその名前のアクションはありません。';
  }

  @override
  String failureNothingPlaying(String device) {
    return '$deviceでは何も再生されていません。';
  }

  @override
  String failureLockOff(String device) {
    return '$deviceは、このスマートフォンからのロックを許可していません。';
  }

  @override
  String get failurePaused => 'Ferret は一時停止中です。';

  @override
  String failureBusy(String device) {
    return '$deviceは処理中です。少し待ってから、もう一度お試しください。';
  }

  @override
  String failureNotSupported(String device) {
    return '$deviceでは実行できません。';
  }

  @override
  String get failureOther => 'うまくいきませんでした。アクションの設定を確認してください。';
}
