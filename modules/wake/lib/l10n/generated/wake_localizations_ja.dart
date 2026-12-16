// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class WakeLocalizationsJa extends WakeLocalizations {
  WakeLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => 'スリープ解除';

  @override
  String get tryAgain => '再試行';

  @override
  String get wakingButton => '解除中…';

  @override
  String waking(String name) {
    return '$nameのスリープを解除中…（最長1分）';
  }

  @override
  String get didntWake => 'スリープを解除できませんでした';

  @override
  String get couldntSend => 'スリープ解除の信号を送信できませんでした';

  @override
  String get howToTurnOn => 'Wake-on-LAN をオンにする方法';

  @override
  String get howToTurnOnShort => 'オンにする方法';

  @override
  String get healthReady => 'スリープを解除できます';

  @override
  String get healthWiredUnknown => '有線接続でスリープ解除を試せます';

  @override
  String healthWiredOff(String name) {
    return '$nameで Wake-on-LAN がオフです';
  }

  @override
  String get healthWifiOnly => 'Wi-Fi のみ: スリープを解除できない場合があります';

  @override
  String healthHelp(String name) {
    return '$nameで「Ferret」→「設定」→「操作」→「Wake-on-LAN」を開くと、オンにする項目を確認できます。';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN は、ほかのデバイスがネットワーク経由で「マジックパケット」を送ると、スリープ中のパソコンを起動する仕組みです。Ferret は「スリープ解除」をタップしたときに送信します。事前に、パソコン側で一度だけ許可しておく必要があります。';

  @override
  String helpToldTitle(String name) {
    return '$nameから Ferret に届いた情報';
  }

  @override
  String get helpThisComputer => 'このパソコン';

  @override
  String get cardWiredOn => '有線 · Wake-on-LAN はオンです';

  @override
  String get cardWiredOff => '有線 · Wake-on-LAN はオフです';

  @override
  String get cardWiredUnknown => '有線 · Wake-on-LAN がオンかどうかわかりません';

  @override
  String get cardWifi => 'Wi-Fi · Wi-Fi でスリープを解除できるパソコンは多くありません';

  @override
  String get cardNone =>
      'スリープを解除するためのネットワークカードがまだありません。そのパソコンで Ferret を一度開いてください。';

  @override
  String get helpBestTitle => '確実に動く条件';

  @override
  String get helpBest =>
      'ルーターへの有線接続、シャットダウンではなくスリープ状態であること、同じネットワークにある自分のもう1台のデバイスです。Wi-Fi ではほとんどのパソコンがスリープを解除できないため、有線接続が確実です。';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      '「システム設定」→「バッテリー」→「オプション」→「ネットワークアクセスによるスリープ解除」（デスクトップ Mac では「システム設定」→「省エネルギー」）。Wi-Fi 接続の Mac は、同じネットワークにある Apple TV や HomePod などの Bonjour スリーププロキシ経由でのみスリープを解除します。';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. デバイス マネージャー →「ネットワーク アダプター」→ 使用しているイーサネットカード →「プロパティ」を開きます。\n2. 「電源の管理」で「このデバイスで、コンピューターのスタンバイ状態を解除できるようにする」と「マジック パケットでのみ、コンピューターのスタンバイ状態を解除できるようにする」をオンにします。\n3. 「詳細設定」で「Wake on Magic Packet」を「有効」にします。\n4. シャットダウン中も解除できるようにするには、高速スタートアップをオフにします。コントロール パネル →「電源オプション」→「電源ボタンの動作を選択する」で設定します。';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      'カードごとにオンにします: sudo ethtool -s enp3s0 wol g（カード名は「ip link」で確認できるものを使ってください）。\n再起動後も維持するには: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic。';

  @override
  String get helpFirmwareTitle => 'BIOSまたはUEFI（Windows と Linux の PC）';

  @override
  String get helpFirmware =>
      'PC の起動中にF2、Del、F12のいずれかを押します。「Wake on LAN」「Power On by PCI-E」またはそれに似た項目をオンにし、ネットワークカードへの電力を切る「ErP」や「Deep Sleep」をオフにします。';

  @override
  String get helpIphoneTitle => 'iPhone から';

  @override
  String get helpIphone =>
      'iOSではアプリがネットワークにブロードキャストできないため、iPhone 単独ではマジックパケットを送信できません。そのため、Mac、PC、ホームサーバー上のferret-cliなど、電源が入っている自分のほかのデバイスに、Ferret が送信を依頼します。';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'デバイスから$_temp0のスリープ解除を許可';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return 'ペアリング済みのデバイスにだけ、$_temp0のネットワークカードのアドレス（MAC）を伝えます。これでスリープを解除できるようになります。';
  }

  @override
  String get settingsRelay => 'スマートフォンの代わりにパソコンのスリープを解除';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': 'この Mac',
        'windows': 'この PC',
        'other': 'このパソコン',
      },
    );
    return '自分のスマートフォンから依頼があると、$_temp0が、このネットワーク上にある自分のほかのパソコンにスリープ解除の信号を送信します。';
  }

  @override
  String get settingsReady => '準備完了';

  @override
  String get settingsNotReady => 'オフ';

  @override
  String get settingsWifiOnly => 'Wi-Fi のみ';
}
