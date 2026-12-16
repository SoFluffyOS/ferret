// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class WakeLocalizationsZh extends WakeLocalizations {
  WakeLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '网络唤醒';

  @override
  String get wake => '唤醒';

  @override
  String get tryAgain => '重试';

  @override
  String get wakingButton => '正在唤醒…';

  @override
  String waking(String name) {
    return '正在唤醒 $name…（最多一分钟）';
  }

  @override
  String get didntWake => '没有唤醒';

  @override
  String get couldntSend => '无法发送唤醒信号';

  @override
  String get howToTurnOn => '如何打开网络唤醒';

  @override
  String get howToTurnOnShort => '如何打开';

  @override
  String get healthReady => '可以从睡眠中唤醒';

  @override
  String get healthWiredUnknown => '可以尝试通过网线唤醒';

  @override
  String healthWiredOff(String name) {
    return '$name 上的网络唤醒已关闭';
  }

  @override
  String get healthWifiOnly => '仅 Wi-Fi：可能唤醒不了';

  @override
  String healthHelp(String name) {
    return '请在 $name 上打开：Ferret → 设置 → 控制 → 网络唤醒，查看需要打开什么。';
  }

  @override
  String get helpTitle => '网络唤醒';

  @override
  String get helpIntro =>
      '网络唤醒是指：当另一台设备通过网络向睡眠中的电脑发送“幻数据包”时，电脑就会启动。你点按“唤醒”时，Ferret 就会发送一个。电脑需要先允许这件事，只需设置一次。';

  @override
  String helpToldTitle(String name) {
    return '$name 告诉 Ferret 的信息';
  }

  @override
  String get helpThisComputer => '这台电脑';

  @override
  String get cardWiredOn => '网线 · 网络唤醒已打开';

  @override
  String get cardWiredOff => '网线 · 网络唤醒已关闭';

  @override
  String get cardWiredUnknown => '网线 · 无法确定网络唤醒是否已打开';

  @override
  String get cardWifi => 'Wi-Fi · 很少有电脑能通过 Wi-Fi 唤醒';

  @override
  String get cardNone => '还没有可用来唤醒它的网卡。请先在它上面打开一次 Ferret。';

  @override
  String get helpBestTitle => '什么方式有效';

  @override
  String get helpBest =>
      '用网线连接路由器，电脑处于睡眠而不是关机状态，并且你的另一台设备在同一个网络里。通过 Wi-Fi 时，大多数电脑根本唤醒不了：用网线才可靠。';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      '系统设置 → 电池 → 选项 → 唤醒以供网络访问（台式 Mac：系统设置 → 节能）。使用 Wi-Fi 的 Mac 只能通过 Bonjour 睡眠代理唤醒，例如同一网络里的 Apple TV 或 HomePod。';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. 设备管理器 → 网络适配器 → 你的以太网网卡 → 属性。\n2. 电源管理：打开“允许此设备唤醒计算机”和“只允许幻数据包唤醒计算机”。\n3. 高级：把“幻数据包唤醒”设为“已启用”。\n4. 要从关机状态唤醒，请关闭快速启动：控制面板 → 电源选项 → 选择电源按钮的功能。';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      '为网卡打开它：sudo ethtool -s enp3s0 wol g（请把网卡名换成“ip link”里显示的名称）。\n重新启动后仍然保留：nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic。';

  @override
  String get helpFirmwareTitle => 'BIOS 或 UEFI（Windows 和 Linux 电脑）';

  @override
  String get helpFirmware =>
      '电脑启动时按 F2、Del 或 F12。打开“Wake on LAN”、“Power On by PCI-E”或类似的选项，并关闭会切断网卡供电的“ErP”或“Deep Sleep”。';

  @override
  String get helpIphoneTitle => '用 iPhone 唤醒';

  @override
  String get helpIphone =>
      'iOS 不允许应用在网络上广播，所以 iPhone 自己发不出幻数据包。Ferret 会请你另一台已开机的设备代发，例如 Mac、电脑，或家用服务器上的 ferret-cli。';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '允许我的设备唤醒$_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '把$_temp0的网卡地址（MAC）告诉你已配对的设备，且只告诉它们，这样它们才能唤醒它。';
  }

  @override
  String get settingsRelay => '替我的手机唤醒电脑';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '这台 Mac',
        'windows': '这台电脑',
        'other': '这台电脑',
      },
    );
    return '当你的某部手机提出请求时，$_temp0会向这个网络里你的另一台电脑发送唤醒信号。';
  }

  @override
  String get settingsReady => '就绪';

  @override
  String get settingsNotReady => '关闭';

  @override
  String get settingsWifiOnly => '仅 Wi-Fi';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class WakeLocalizationsZhHant extends WakeLocalizationsZh {
  WakeLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => '喚醒';

  @override
  String get tryAgain => '再試一次';

  @override
  String get wakingButton => '喚醒中…';

  @override
  String waking(String name) {
    return '正在喚醒「$name」…（最多一分鐘）';
  }

  @override
  String get didntWake => '沒有喚醒';

  @override
  String get couldntSend => '無法傳送喚醒訊號';

  @override
  String get howToTurnOn => '如何開啟 Wake-on-LAN';

  @override
  String get howToTurnOnShort => '開啟方式';

  @override
  String get healthReady => '可以從睡眠中喚醒';

  @override
  String get healthWiredUnknown => '可以試著透過網路線喚醒';

  @override
  String healthWiredOff(String name) {
    return '「$name」已關閉 Wake-on-LAN';
  }

  @override
  String get healthWifiOnly => '僅有 Wi-Fi：可能無法喚醒';

  @override
  String healthHelp(String name) {
    return '在「$name」上：Ferret →「設定」→「控制」→ Wake-on-LAN，會告訴你要開啟什麼。';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      '當另一台裝置透過網路對睡眠中的電腦傳送「Magic Packet」，Wake-on-LAN 就會把它開機。你按下「喚醒」時，Ferret 就會傳送一個。電腦必須先允許這件事，只需設定一次。';

  @override
  String helpToldTitle(String name) {
    return '「$name」告訴 Ferret 的資訊';
  }

  @override
  String get helpThisComputer => '這台電腦';

  @override
  String get cardWiredOn => '網路線 · Wake-on-LAN 已開啟';

  @override
  String get cardWiredOff => '網路線 · Wake-on-LAN 已關閉';

  @override
  String get cardWiredUnknown => '網路線 · 無法確認 Wake-on-LAN 是否已開啟';

  @override
  String get cardWifi => 'Wi-Fi · 很少有電腦能透過 Wi-Fi 喚醒';

  @override
  String get cardNone => '還沒有可用來喚醒它的網路卡。請先在它上面開啟一次 Ferret。';

  @override
  String get helpBestTitle => '怎樣才有效';

  @override
  String get helpBest =>
      '用網路線連到路由器、讓電腦處於睡眠而不是關機，並且在同一個網路上有另一台你的裝置。透過 Wi-Fi 時，大多數電腦完全無法喚醒：用網路線才可靠。';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      '「系統設定」→「電池」→「選項」→「網路存取時喚醒」（桌上型 Mac：「系統設定」→「能源」）。使用 Wi-Fi 的 Mac 只能透過 Bonjour 睡眠代理來喚醒，例如同一個網路上的 Apple TV 或 HomePod。';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. 裝置管理員 →「網路介面卡」→ 你的乙太網路卡 →「內容」。\n2. 電源管理：開啟「允許這個裝置喚醒電腦」和「僅允許 Magic Packet 喚醒電腦」。\n3. 進階：把「Wake on Magic Packet」設為「已啟用」。\n4. 若要從關機狀態喚醒，請關閉「快速啟動」：「控制台」→「電源選項」→「選擇按下電源按鈕時的行為」。';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      '替網路卡開啟：sudo ethtool -s enp3s0 wol g（請用 “ip link” 顯示的網路卡名稱）。\n重新開機後保留設定：nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS 或 UEFI（Windows 和 Linux 電腦）';

  @override
  String get helpFirmware =>
      '電腦開機時按 F2、Del 或 F12。開啟「Wake on LAN」、「Power On by PCI-E」或類似的設定，並關閉會切斷網路卡電源的「ErP」或「Deep Sleep」。';

  @override
  String get helpIphoneTitle => '從 iPhone 喚醒';

  @override
  String get helpIphone =>
      'iOS 不允許 App 在網路上廣播，所以 iPhone 無法自己傳送 Magic Packet。Ferret 會請你另一台已開機的裝置代為傳送，例如 Mac、電腦，或家用伺服器上的 ferret-cli。';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '讓我的裝置喚醒$_temp0';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '只告訴你已配對的裝置$_temp0的網路卡位址 (MAC)，讓它們可以喚醒它。';
  }

  @override
  String get settingsRelay => '替我的手機喚醒電腦';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '這台 Mac',
        'windows': '這台電腦',
        'other': '這台電腦',
      },
    );
    return '當你的某支手機提出要求時，$_temp0會對這個網路上你的另一台電腦傳送喚醒訊號。';
  }

  @override
  String get settingsReady => '已就緒';

  @override
  String get settingsNotReady => '關閉';

  @override
  String get settingsWifiOnly => '僅有 Wi-Fi';
}
