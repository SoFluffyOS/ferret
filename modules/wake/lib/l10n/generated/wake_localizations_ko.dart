// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'wake_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class WakeLocalizationsKo extends WakeLocalizations {
  WakeLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => 'Wake-on-LAN';

  @override
  String get wake => '깨우기';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get wakingButton => '깨우는 중…';

  @override
  String waking(String name) {
    return '$name 기기를 깨우는 중… (최대 1분)';
  }

  @override
  String get didntWake => '깨어나지 않았어요';

  @override
  String get couldntSend => '깨우기 신호를 보내지 못했어요';

  @override
  String get howToTurnOn => 'Wake-on-LAN 켜는 방법';

  @override
  String get howToTurnOnShort => '켜는 방법';

  @override
  String get healthReady => '잠자기에서 깨울 수 있어요';

  @override
  String get healthWiredUnknown => '유선으로 깨워 볼 수 있어요';

  @override
  String healthWiredOff(String name) {
    return '$name 기기에서 Wake-on-LAN이 꺼져 있어요';
  }

  @override
  String get healthWifiOnly => 'Wi-Fi만 연결됨: 깨어나지 않을 수 있어요';

  @override
  String healthHelp(String name) {
    return '$name 기기에서 Ferret → 설정 → 제어 → Wake-on-LAN에서 켜야 할 항목을 확인하세요.';
  }

  @override
  String get helpTitle => 'Wake-on-LAN';

  @override
  String get helpIntro =>
      'Wake-on-LAN은 다른 기기가 네트워크로 “매직 패킷”을 보내면 잠자는 컴퓨터를 깨우는 기능이에요. 깨우기를 탭하면 Ferret이 매직 패킷을 보내요. 컴퓨터에서 먼저 한 번 허용해야 해요.';

  @override
  String helpToldTitle(String name) {
    return '$name 기기에서 Ferret에 알려준 정보';
  }

  @override
  String get helpThisComputer => '이 컴퓨터';

  @override
  String get cardWiredOn => '유선 · Wake-on-LAN 켜짐';

  @override
  String get cardWiredOff => '유선 · Wake-on-LAN 꺼짐';

  @override
  String get cardWiredUnknown => '유선 · Wake-on-LAN이 켜져 있는지 알 수 없어요';

  @override
  String get cardWifi => 'Wi-Fi · Wi-Fi로 깨어나는 컴퓨터는 많지 않아요';

  @override
  String get cardNone => '깨울 수 있는 네트워크 카드가 아직 없어요. 그 컴퓨터에서 Ferret을 한 번 여세요.';

  @override
  String get helpBestTitle => '잘 되는 환경';

  @override
  String get helpBest =>
      '공유기에 연결한 케이블, 종료가 아닌 잠자기 상태, 같은 네트워크에 있는 내 다른 기기가 필요해요. Wi-Fi로는 대부분의 컴퓨터가 깨어나지 않아요. 케이블로 연결하면 안정적이에요.';

  @override
  String get helpMacTitle => 'Mac';

  @override
  String get helpMac =>
      '시스템 설정 → 배터리 → 옵션 → 네트워크 접근 시 깨우기(데스크탑 Mac은 시스템 설정 → 에너지)를 켜세요. Wi-Fi에 연결된 Mac은 같은 네트워크의 Apple TV나 HomePod 같은 Bonjour 잠자기 프록시를 통해서만 깨어나요.';

  @override
  String get helpWindowsTitle => 'Windows';

  @override
  String get helpWindows =>
      '1. 장치 관리자 → 네트워크 어댑터 → 사용 중인 이더넷 카드 → 속성을 여세요.\n2. 전원 관리에서 “이 장치가 컴퓨터의 대기 모드를 끌 수 있음”과 “매직 패킷만 컴퓨터의 대기 모드를 끌 수 있음”을 켜세요.\n3. 고급에서 “Wake on Magic Packet”을 사용으로 설정하세요.\n4. 종료 상태에서도 깨우려면 빠른 시작을 끄세요. 제어판 → 전원 옵션 → 전원 단추 동작 선택에서 설정해요.';

  @override
  String get helpLinuxTitle => 'Linux';

  @override
  String get helpLinux =>
      '카드에 대해 켜기: sudo ethtool -s enp3s0 wol g (“ip link”에 나온 내 카드 이름을 사용하세요).\n다시 시작한 뒤에도 유지하기: nmcli connection modify \"Wired connection 1\" 802-3-ethernet.wake-on-lan magic.';

  @override
  String get helpFirmwareTitle => 'BIOS 또는 UEFI (Windows, Linux PC)';

  @override
  String get helpFirmware =>
      'PC가 시작될 때 F2, Del 또는 F12를 누르세요. “Wake on LAN”, “Power On by PCI-E” 같은 항목을 켜고, 네트워크 카드의 전원을 끊는 “ErP”나 “Deep Sleep”은 끄세요.';

  @override
  String get helpIphoneTitle => 'iPhone에서 깨우기';

  @override
  String get helpIphone =>
      'iOS는 앱이 네트워크로 브로드캐스트하지 못하게 해서 iPhone은 혼자서 매직 패킷을 보낼 수 없어요. 그래서 Ferret이 켜져 있는 내 다른 기기(Mac, PC, 홈 서버의 ferret-cli 등)에 대신 보내 달라고 요청해요.';

  @override
  String settingsShare(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '내 기기에서 $_temp0 깨우도록 허용';
  }

  @override
  String settingsShareBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '페어링한 기기에만 $_temp0 네트워크 카드 주소(MAC)를 알려줘서 깨울 수 있게 해요.';
  }

  @override
  String get settingsRelay => '내 휴대폰 대신 컴퓨터 깨우기';

  @override
  String settingsRelayBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac이',
        'windows': '이 PC가',
        'other': '이 컴퓨터가',
      },
    );
    return '내 휴대폰이 요청하면 $_temp0 이 네트워크에 있는 내 다른 컴퓨터에 깨우기 신호를 보내요.';
  }

  @override
  String get settingsReady => '준비됨';

  @override
  String get settingsNotReady => '꺼짐';

  @override
  String get settingsWifiOnly => 'Wi-Fi만 연결됨';
}
