// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class ShellLocalizationsKo extends ShellLocalizations {
  ShellLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'Ferret';

  @override
  String get homeYourDevices => '내 기기';

  @override
  String get homeNearby => '근처';

  @override
  String get homePairDevice => '기기 추가';

  @override
  String get deviceConnected => '연결됨';

  @override
  String get deviceOffline => '연결 안 됨';

  @override
  String get deviceReconnecting => '다시 연결하는 중…';

  @override
  String deviceStatusSpoken(String device, String status) {
    return '$device: $status';
  }

  @override
  String get deviceWeak => '연결됨 · 연결 약함';

  @override
  String get deviceNeedsAttention => '연결됨, 확인 필요';

  @override
  String get spokenOk => '정상';

  @override
  String get spokenOff => '꺼짐';

  @override
  String get spokenWarning => '확인 필요';

  @override
  String get spokenProblem => '문제 있음';

  @override
  String get spokenChecking => '확인 중';

  @override
  String get deviceConnectsWhenOpen => '기기에서 Ferret을 열면 연결돼요';

  @override
  String get pairTitle => '기기 추가';

  @override
  String get pairShowCode => 'QR 코드로 페어링';

  @override
  String get pairShowCodeShort => 'QR 코드 사용';

  @override
  String get pairEnterCode => '다른 방법';

  @override
  String get pairIphoneBody =>
      '두 기기에서 Ferret을 열어 두면 컴퓨터가 근처에 나타나요. 보이지 않나요? 컴퓨터에서 Ferret을 열고 +를 클릭한 다음 QR 코드로 페어링을 클릭하세요. 여기서 스캔하거나 카메라 앱으로 스캔하세요.';

  @override
  String get pairShowCodeBody => '휴대폰에서 Ferret을 열고 +를 탭한 다음 QR 코드로 페어링을 탭하세요.';

  @override
  String get pairCopyLink => '링크 복사';

  @override
  String get pairLinkCopied => '복사됨';

  @override
  String pairExpiresIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분 후 만료',
    );
    return '$_temp0';
  }

  @override
  String get pairNewCode => '새 코드';

  @override
  String get pairLinkLabel => '링크 붙여넣기';

  @override
  String get pairLinkHint => 'ferret://pair 링크를 붙여넣으세요';

  @override
  String get pairLinkInvalid => 'Ferret 페어링 링크가 아니에요.';

  @override
  String get pairAddressLabel => '다른 기기의 주소';

  @override
  String get pairAddressHint => '예: 192.168.1.20:47640';

  @override
  String get pairCompareTitle => '다른 기기에 이 코드가 표시되는지 확인한 다음, 거기서 페어링을 탭하세요.';

  @override
  String get pairWaiting => '다른 기기를 기다리는 중…';

  @override
  String pairSuccess(String device) {
    return '$device 페어링 완료';
  }

  @override
  String get pairFailedUnreachable =>
      '그 기기에 연결할 수 없었어요. 두 기기를 같은 Wi-Fi에 연결한 다음 다시 시도하세요.';

  @override
  String get pairFailedUnreachableIphone =>
      '그 컴퓨터에 연결할 수 없었어요. 두 기기가 같은 Wi-Fi에 있는지, 그리고 설정에서 Ferret이 로컬 네트워크를 사용할 수 있는지 확인하세요.';

  @override
  String get pairFailedRejected => '다른 기기에서 나중에를 선택했어요.';

  @override
  String get pairFailedExpired => '코드가 만료됐어요. 컴퓨터에서 새 코드를 클릭한 다음 다시 스캔하세요.';

  @override
  String get pairFailedBadProof =>
      '코드가 일치하지 않아서 페어링되지 않았어요. 다른 기기에 가까이 가서 다시 시도하세요.';

  @override
  String get pairFailedWrongDevice => '다른 기기가 응답했어요. 안전을 위해 페어링을 중지했어요.';

  @override
  String get pairFailedTimedOut => '다른 기기에서 응답이 없었어요.';

  @override
  String pairFailedUpdateHere(String name) {
    return '$name에 더 최신 Ferret이 있어요. 여기서 Ferret을 업데이트한 다음 다시 스캔하세요.';
  }

  @override
  String pairFailedUpdateThere(String name) {
    return '$name에서 Ferret 업데이트가 필요해요. 거기서 업데이트한 다음 코드를 다시 표시하세요.';
  }

  @override
  String get pairFailedProtocol => '페어링이 끝나기 전에 중지됐어요. 다시 시도하세요.';

  @override
  String pairCodeSpoken(String digits) {
    return '코드: $digits';
  }

  @override
  String promptTitle(String device) {
    return '$device 기기와 페어링할까요?';
  }

  @override
  String promptBody(String device) {
    return '$device에 같은 코드가 표시될 때만 페어링하세요.';
  }

  @override
  String get promptAccept => '페어링';

  @override
  String get promptReject => '나중에';

  @override
  String deviceIdLine(String id) {
    return '기기 ID $id';
  }

  @override
  String get deviceActions => '동작';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsThisDevice => '이 기기';

  @override
  String get settingsPrivacy => '개인정보 보호';

  @override
  String get settingsPrivacyBody =>
      '공유하는 내용은 페어링한 기기로만, 네트워크에서 직접, 종단 간 암호화되어 전달돼요. 계정도, 클라우드도, 원격 분석도 없어요.';

  @override
  String get settingsQuit => 'Ferret 종료';

  @override
  String get settingsClose => 'Ferret 닫기';

  @override
  String get settingsCloseTip =>
      '이 화면을 닫아요. Ferret은 백그라운드에서 계속 실행되므로 기기가 계속 연결돼 있어요.';

  @override
  String get back => '뒤로';

  @override
  String get cancel => '취소';

  @override
  String get menuOpen => 'Ferret 열기';

  @override
  String get menuOpenWindow => 'Ferret 윈도우 열기';

  @override
  String get homeOpenWindow => 'Ferret 창 열기';

  @override
  String get settingsDock => 'Dock';

  @override
  String get settingsAlwaysInDock => '항상 Dock에 표시';

  @override
  String get settingsAlwaysInDockBody => '끄면 창이 열려 있는 동안에만 Ferret이 Dock에 표시돼요.';

  @override
  String get menuPair => '기기 추가…';

  @override
  String get menuSettings => '설정…';

  @override
  String get menuQuit => 'Ferret 종료';

  @override
  String menubarTipConnectedTo(String device) {
    return 'Ferret · $device에 연결됨';
  }

  @override
  String menubarTipConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 $count대 연결됨',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipAlone => 'Ferret · 연결된 기기 없음';

  @override
  String menubarTipSendingTo(String device) {
    return 'Ferret · $device에 보내는 중';
  }

  @override
  String menubarTipReceivingFrom(String device) {
    return 'Ferret · $device에서 받는 중';
  }

  @override
  String get menubarTipSending => 'Ferret · 보내는 중';

  @override
  String get menubarTipReceiving => 'Ferret · 받는 중';

  @override
  String get menubarTipDone => 'Ferret · 완료';

  @override
  String menubarTipPair(String device) {
    return 'Ferret · $device에서 페어링을 요청했어요';
  }

  @override
  String menubarTipRequest(String device) {
    return 'Ferret · $device에서 무언가 보내려고 해요';
  }

  @override
  String menubarTipWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확인을 기다리는 요청 $count개',
    );
    return 'Ferret · $_temp0';
  }

  @override
  String get menubarTipPaused => 'Ferret · 일시 정지됨';

  @override
  String get welcomeTitle => '함께 일하는 내 기기들';

  @override
  String get welcomePrivacy => '계정 없음. 클라우드 없음. 내 네트워크 안에서만 동작해요.';

  @override
  String get welcomePlatforms => 'Android · iPhone · Mac · Windows · Linux';

  @override
  String get deviceLastSeenJustNow => '마지막 확인: 방금';

  @override
  String deviceLastSeenMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '마지막 확인: $_temp0 전';
  }

  @override
  String deviceLastSeenHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
    );
    return '마지막 확인: $_temp0 전';
  }

  @override
  String deviceLastSeenDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일',
    );
    return '마지막 확인: $_temp0 전';
  }

  @override
  String get resume => '다시 시작';

  @override
  String get pause => '일시 정지';

  @override
  String get pauseOneHour => '1시간 동안 동기화 일시 정지';

  @override
  String get pauseUntilTomorrow => '내일까지 동기화 일시 정지';

  @override
  String get pauseUntilResume => '다시 시작할 때까지 동기화 일시 정지';

  @override
  String get doctorTitle => '연결 문제 해결';

  @override
  String doctorIntro(String device) {
    return '$device 연결이 안 되는 이유를 확인하는 중이에요.';
  }

  @override
  String doctorNetworkOk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac이 Wi-Fi나 유선 네트워크에 연결돼 있어요',
        'windows': '이 PC가 Wi-Fi나 유선 네트워크에 연결돼 있어요',
        'phone': '이 휴대폰이 Wi-Fi에 연결돼 있어요',
        'tablet': '이 태블릿이 Wi-Fi에 연결돼 있어요',
        'other': '이 컴퓨터가 Wi-Fi나 유선 네트워크에 연결돼 있어요',
      },
    );
    return '$_temp0';
  }

  @override
  String doctorNetworkProblem(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac이',
        'windows': '이 PC가',
        'phone': '이 휴대폰이',
        'tablet': '이 태블릿이',
        'other': '이 컴퓨터가',
      },
    );
    return '$_temp0 네트워크에 연결돼 있지 않아요. Wi-Fi나 이더넷에 연결하세요.';
  }

  @override
  String doctorMobileDataAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac은',
        'windows': '이 PC는',
        'phone': '이 휴대폰은',
        'tablet': '이 태블릿은',
        'other': '이 컴퓨터는',
      },
    );
    return '$_temp0 모바일 데이터를 쓰고 있는데, Ferret이 기기를 찾으려면 Wi-Fi가 필요해요. 기기들과 같은 Wi-Fi에 연결하세요.';
  }

  @override
  String doctorMobileData(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac은',
        'windows': '이 PC는',
        'phone': '이 휴대폰은',
        'tablet': '이 태블릿은',
        'other': '이 컴퓨터는',
      },
    );
    return '$_temp0 모바일 데이터를 쓰고 있는데, Ferret이 $device 기기를 찾으려면 Wi-Fi가 필요해요. 같은 Wi-Fi에 연결하거나, 내 VPN으로 $device에 연결하세요.';
  }

  @override
  String doctorMobileDataVpn(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac은',
        'windows': '이 PC는',
        'phone': '이 휴대폰은',
        'tablet': '이 태블릿은',
        'other': '이 컴퓨터는',
      },
    );
    return '$_temp0 모바일 데이터를 쓰고 있어요. Ferret이 VPN으로 $device에 연결을 시도할 거예요.';
  }

  @override
  String doctorVpn(String name) {
    return 'VPN이 켜져 있어요($name). Wi-Fi의 기기가 가려질 수 있어요. VPN 앱에서 로컬 네트워크 접근을 허용하거나 VPN을 끄세요. 회사 컴퓨터라면 IT 팀에 문의하세요.';
  }

  @override
  String doctorPort(String port) {
    return '일반 포트가 사용 중이라서 Ferret이 $port번 포트를 쓰고 있어요. 괜찮아요.';
  }

  @override
  String doctorSameNetworkOk(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac이',
        'windows': '이 PC가',
        'phone': '이 휴대폰이',
        'tablet': '이 태블릿이',
        'other': '이 컴퓨터가',
      },
    );
    return '지난번에는 $device 기기와 $_temp0 같은 Wi-Fi에 있었어요';
  }

  @override
  String doctorSameNetworkWarning(String device, String address, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'phone': '이 휴대폰을',
        'tablet': '이 태블릿을',
        'other': '이 컴퓨터를',
      },
    );
    return '$device의 마지막 접속은 다른 네트워크($address)였어요. $device 기기와 $_temp0 같은 Wi-Fi에 연결하세요.';
  }

  @override
  String doctorReachableRunning(String device) {
    return '$device에 신호를 보내는 중…';
  }

  @override
  String doctorReachableOk(String device) {
    return '$device에서 응답했어요';
  }

  @override
  String doctorReachableProblem(String device) {
    return '$device에서 응답이 없어요.';
  }

  @override
  String get doctorAcceptedRunning => '연결하는 중…';

  @override
  String get doctorAcceptedOk => '연결됐어요. 모두 정상이에요.';

  @override
  String doctorAcceptedProblem(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'phone': '이 휴대폰을',
        'tablet': '이 태블릿을',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 응답했지만 $_temp0 더 이상 알지 못해요. 초기화되었거나 다시 설치됐을 수 있어요. 다시 페어링하세요.';
  }

  @override
  String get doctorFixTryAgain => '다시 시도';

  @override
  String get doctorFixConnectByAddress => '주소로 연결';

  @override
  String get doctorFixPairAgain => '다시 페어링';

  @override
  String get doctorFixCopy => '도움 요청용 세부 정보 복사';

  @override
  String get connectTitle => '주소로 연결';

  @override
  String get connectBody => '다른 기기에서 Ferret을 열고 설정, 고급으로 이동해 표시되는 주소를 입력하세요.';

  @override
  String get stayTitle => '연결 유지';

  @override
  String get stayBody =>
      'Android는 배터리를 아끼려고 백그라운드 앱을 중지해요. 아래 단계를 따르면 Ferret이 계속 연결돼 있어요. 하루 배터리 사용량은 약 1%예요.';

  @override
  String get stayNotifications => 'Ferret 알림을 허용하면 Android가 Ferret을 계속 실행해요.';

  @override
  String get stayNotificationsFix => '허용';

  @override
  String get stayBattery =>
      'Android가 백그라운드에서 Ferret을 중지할 수 있어요. 계속 실행되게 해 주세요.';

  @override
  String get stayBatteryFix => '해결';

  @override
  String get stayRestricted =>
      'Ferret의 배터리 사용이 제한됨으로 설정돼 있어서, 앱을 나갈 때마다 Android가 Ferret을 중지해요.';

  @override
  String get stayRestrictedSteps => '앱 배터리 사용량을 열고 제한 없음을 선택하세요.';

  @override
  String get stayRestrictedFix => '해결';

  @override
  String get stayStepsXiaomi =>
      '설정 → 앱 → 앱 관리 → Ferret: 자동 시작을 켜고 절전을 제한 없음으로 설정하세요.';

  @override
  String get stayStepsSamsung =>
      '설정 → 배터리 → 백그라운드 사용 제한 → 절전 모드로 전환되지 않는 앱: Ferret을 추가하세요.';

  @override
  String get stayStepsOneplus =>
      '설정 → 앱 → Ferret → 배터리 사용량: 백그라운드 활동 허용을 켜세요. 그런 다음 최근 앱 화면에서 Ferret을 잠가 두세요.';

  @override
  String get stayStepsHuawei =>
      '설정 → 배터리 → 앱 실행 → Ferret: 자동 관리를 끄고 스위치 세 개를 모두 켜 두세요.';

  @override
  String get stayStepsOppo =>
      '설정 → 앱 → Ferret → 배터리 사용량: 백그라운드 활동 허용과 자동 실행 허용을 켜세요.';

  @override
  String get stayStepsVivo =>
      '설정 → 배터리 → 백그라운드 전력 소모 관리 → Ferret: 허용하세요. Ferret의 자동 시작도 켜세요.';

  @override
  String stayMaker(String maker) {
    return '$maker 휴대폰에는 자체 절전 기능도 있어요. 거기서 Ferret을 허용하세요.';
  }

  @override
  String get stayMakerFix => '설정 열기';

  @override
  String stayStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번',
    );
    return '오늘 Android가 Ferret을 $_temp0 중지했어요.';
  }

  @override
  String stayBootAsk(String device) {
    return '$device 재시작 후 Ferret도 시작할까요? 그렇지 않으면 직접 열 때만 다시 연결돼요.';
  }

  @override
  String get stayBootYes => '예';

  @override
  String get stayBootNotNow => '나중에';

  @override
  String get settingsBackground => '백그라운드';

  @override
  String get settingsKeepRunning => '백그라운드에서 계속 실행';

  @override
  String get settingsKeepRunningBody => 'Ferret을 닫아도 연결이 유지돼요. 조용한 알림이 표시돼요.';

  @override
  String settingsStartOnBoot(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '태블릿',
        'other': '휴대폰',
      },
    );
    return '$_temp0을 켤 때 함께 시작';
  }

  @override
  String dropTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 보낼 곳…',
      zero: '파일 보낼 곳…',
    );
    return '$_temp0';
  }

  @override
  String get dropTileDrop => '놓아서 보내기';

  @override
  String get dropTilePick => '여기로 보내기';

  @override
  String get dropTileOffline => '오프라인';

  @override
  String get dropAllDevices => '내 모든 기기';

  @override
  String get dropNobody => '보낼 기기가 없어요';

  @override
  String get dropNobodyDetail => '먼저 다른 기기에서 Ferret을 여세요.';

  @override
  String dropSendingTo(String name) {
    return '$name에 보내는 중';
  }

  @override
  String dropSentTo(String name) {
    return '$name에 보냈어요';
  }

  @override
  String dropFailedTo(String name) {
    return '$name에 보내지 못했어요';
  }

  @override
  String get dropFailedDetail => '파일을 보내지 못했어요. 잠시 후 다시 시도하세요.';

  @override
  String get dropAllDevicesName => '내 모든 기기';

  @override
  String dropFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '폴더 $count개',
    );
    return '$_temp0';
  }

  @override
  String dropFilesAndFolders(String files, String folders) {
    return '$files와 $folders';
  }

  @override
  String dropFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
    );
    return '$_temp0';
  }

  @override
  String get dropTitleText => '텍스트 보낼 곳…';

  @override
  String get dropTitleLink => '링크 열 곳…';

  @override
  String get dropKindText => '텍스트, 클립보드로';

  @override
  String get dropKindLink => '링크, 거기서 열림';

  @override
  String get dropTryAgain => '다시 시도';

  @override
  String get dropResume => '이어서 하기';

  @override
  String get dropClose => '닫기';

  @override
  String get dropCancel => '취소';

  @override
  String get dropHide => '숨기기';

  @override
  String dropSendTo(String name) {
    return '$name에 보내기';
  }

  @override
  String dropSendToAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 $count대 모두에 보내기',
    );
    return '$_temp0';
  }

  @override
  String dropToSendTo(String name) {
    return '놓아서 $name에 보내기';
  }

  @override
  String dropDeviceOffline(String name) {
    return '$name: 오프라인';
  }

  @override
  String get scanTitle => '코드 스캔';

  @override
  String get scanBody =>
      '컴퓨터에서 Ferret을 열고 QR 코드로 페어링을 선택하세요. 그런 다음 카메라를 코드에 맞추세요.';

  @override
  String get scanButton => '컴퓨터의 코드 스캔';

  @override
  String get scanButtonShort => '코드 스캔';

  @override
  String get scanNotFerret =>
      'Ferret 코드가 아니에요. 컴퓨터에서 Ferret을 열고 +를 클릭한 다음 QR 코드로 페어링을 클릭하세요.';

  @override
  String get scanCameraOff => 'Ferret이 카메라를 사용할 수 없어요. 설정에서 허용한 다음 여기로 돌아오세요.';

  @override
  String get offersTitle => '더 활용하기';

  @override
  String get offersSubtitle => '켤 수 있는 추가 기능이에요. 모두 선택 사항이에요.';

  @override
  String get offersNotNow => '나중에';

  @override
  String get offersNotNowTooltip => '나중에. 더 활용하기는 설정에 남아 있어요.';

  @override
  String get offersAllOn => '여기 있는 기능이 모두 켜져 있어요. 새 추가 기능은 여기에 나타나요.';

  @override
  String get onboardNameLabel => '기기 이름';

  @override
  String get settingsRename => '이름 변경';

  @override
  String get settingsRenameTitle => '이 기기 이름 짓기';

  @override
  String thisDeviceShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 다른 계정도 Ferret을 사용해요. 계정마다 기기가 따로 있어요.';
  }

  @override
  String get thisDeviceOnlyMe => '나만 사용';

  @override
  String thisDeviceOnlyMeHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac은',
        'windows': '이 PC는',
        'other': '이 컴퓨터는',
      },
    );
    return '$_temp0 나만 사용해요. 기기별로 끈 경우를 제외하고 미리보기가 다시 표시되고, 이름에서 계정이 빠져요. 다른 계정에서 Ferret이 확인되면 다시 공용으로 표시돼요.';
  }

  @override
  String thisDeviceOtherPort(String port, String usual) {
    return '$port번 포트에서 대기 중: 다른 계정이 $usual 포트를 쓰고 있어요.';
  }

  @override
  String get privateCoverBody => 'Ferret을 열어서 확인하세요.';

  @override
  String privateCoverDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 숨김';
  }

  @override
  String previewsTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 미리보기 표시';
  }

  @override
  String previewsBody(String device) {
    return '$device의 알림, 문자, 발신자, 복사한 텍스트가 이 화면에 표시돼요. 끄면 Ferret은 무언가 도착했다는 사실만 알려줘요. 화면이 잠겨 있거나 다른 계정이 앞에 있을 때는 항상 숨겨져요.';
  }

  @override
  String previewsSharedDefault(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '처음에는 꺼져 있어요. $_temp0 다른 계정도 Ferret을 사용하기 때문이에요.';
  }

  @override
  String settingsAddress(String address) {
    return '주소: $address';
  }

  @override
  String get settingsAddressHint =>
      '다른 기기가 이 기기를 찾지 못하면, 그 기기에서 기기 추가 → 다른 방법을 열고 이 주소를 입력하세요.';

  @override
  String get deviceWhyLong => '왜 연결이 안 되나요?';

  @override
  String deviceIsolatedWifi(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'phone': '이 휴대폰의 핫스팟을 켜고 다른 기기에서 연결하세요.',
        'other': '휴대폰의 핫스팟을 사용해 보세요.',
      },
    );
    return '이 Wi-Fi는 기기끼리 서로 보이지 않게 막고 있는 것 같아요. $_temp0';
  }

  @override
  String get deviceWhyShort => '연결 문제 해결';

  @override
  String deviceWhatWorks(String device) {
    return '$device에서 사용할 수 있는 기능';
  }

  @override
  String get deviceDetails => '자세히';

  @override
  String deviceForget(String device) {
    return '$device 페어링 해제';
  }

  @override
  String get deviceForgetShort => '페어링 해제';

  @override
  String deviceForgetConfirmTitle(String device) {
    return '$device 페어링을 해제할까요?';
  }

  @override
  String deviceForgetConfirmBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac이',
        'windows': '이 PC가',
        'phone': '이 휴대폰이',
        'tablet': '이 태블릿이',
        'other': '이 컴퓨터가',
      },
    );
    return '$device 기기와 $_temp0 서로를 잊어요. 언제든 다시 페어링할 수 있어요.';
  }

  @override
  String get doctorTryAgainPrimary => '다시 시도';

  @override
  String doctorNotAnsweringSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'phone': '이 휴대폰을',
        'tablet': '이 태블릿을',
        'other': '이 컴퓨터를',
      },
    );
    return '이렇게 해 보세요:\n1. $device에서 Ferret을 여세요.\n2. $device 기기와 $_temp0 같은 Wi-Fi에 연결하세요.\n3. 게스트 Wi-Fi와 회사 Wi-Fi는 기기끼리 막는 경우가 많아요. 집 Wi-Fi나 휴대폰 핫스팟을 써 보세요.';
  }

  @override
  String get nearbyLooking => '다른 기기를 찾는 중…';

  @override
  String get nearbyNone => '아직 찾은 기기가 없어요.';

  @override
  String get nearbyLookAgain => '다시 찾기';

  @override
  String get nearbyPair => '페어링';

  @override
  String nearbyPairWith(String name) {
    return '$name 페어링';
  }

  @override
  String nearbyConnecting(String device) {
    return '$device에 연결하는 중…';
  }

  @override
  String nearbyCheckCode(String device) {
    return '$device에 이 코드가 표시되는지 확인하세요.';
  }

  @override
  String get nearbyTheyMatch => '일치해요';

  @override
  String nearbyTapThere(String device) {
    return '$device에서 페어링을 탭하세요.';
  }

  @override
  String nearbyWaiting(String device) {
    return '$device의 응답을 기다리는 중…';
  }

  @override
  String get nearbyTryAgain => '다시 시도';

  @override
  String nearbyNoAnswer(String device) {
    return '$device에서 응답이 없어요.';
  }

  @override
  String nearbyNotNow(String device) {
    return '$device에서 나중에를 선택했어요.';
  }

  @override
  String nearbyUnreachable(String device) {
    return '$device에 연결할 수 없었어요. 두 기기가 같은 Wi-Fi에 있나요?';
  }

  @override
  String get nearbyBlockedTitle => 'Ferret이 기기를 찾을 수 없어요';

  @override
  String get nearbyBlockedBody =>
      '시스템의 허락이 필요해요. 개인정보 보호 및 보안의 로컬 네트워크에서 Ferret을 허용하세요.';

  @override
  String get nearbyOpenSettings => '설정 열기';

  @override
  String get pairCantSeeSteps =>
      '1. 다른 기기에서 Ferret을 여세요.\n2. 두 기기를 같은 Wi-Fi에 연결하세요.\n3. 그래도 안 보이나요? 내 네트워크 확인을 눌러 이유를 확인하세요.';

  @override
  String promptAlsoOne(String first) {
    return '$first에도 함께 연결돼요.';
  }

  @override
  String promptAlsoTwo(String first, String second) {
    return '$first, $second에도 함께 연결돼요.';
  }

  @override
  String promptAlsoMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count대',
    );
    return '$first, $second 외 $_temp0에도 함께 연결돼요.';
  }

  @override
  String promptSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초',
    );
    return '$_temp0 남음';
  }

  @override
  String promptNotice(String device) {
    return '$device에서 페어링을 요청했어요';
  }

  @override
  String get promptNoticeBody => 'Ferret을 열어 코드를 비교하세요.';

  @override
  String groupJoinAsk(String asker, String device) {
    return '$asker에서 내 기기에 $device 추가를 요청했어요';
  }

  @override
  String groupJoinAskDetail(String asker, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에',
        'windows': '이 PC에',
        'phone': '이 휴대폰에',
        'tablet': '이 태블릿에',
        'other': '이 컴퓨터에',
      },
    );
    return '$asker에 허용한 항목이 그대로 적용돼요. 나중에를 누르면 $_temp0 추가하지 않아요.';
  }

  @override
  String get groupJoinAdd => '추가';

  @override
  String groupJoinAddTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에',
        'windows': '이 PC에',
        'phone': '이 휴대폰에',
        'tablet': '이 태블릿에',
        'other': '이 컴퓨터에',
      },
    );
    return '$_temp0 $device 추가';
  }

  @override
  String get groupJoinNotNow => '나중에';

  @override
  String groupJoinNotNowTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에',
        'windows': '이 PC에',
        'phone': '이 휴대폰에',
        'tablet': '이 태블릿에',
        'other': '이 컴퓨터에',
      },
    );
    return '$_temp0 $device 추가 안 함';
  }

  @override
  String groupRemoveAsk(String asker, String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$asker에서 $_temp0 $device 제거를 요청했어요';
  }

  @override
  String get groupRemoveAskDetail =>
      '거기서는 내 모든 기기에서 삭제됐어요. 유지를 누르면 여기서는 페어링이 유지돼요.';

  @override
  String get groupRemove => '제거';

  @override
  String groupRemoveTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 $device 제거';
  }

  @override
  String get groupKeep => '유지';

  @override
  String groupKeepTooltip(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac과',
        'windows': '이 PC와',
        'phone': '이 휴대폰과',
        'tablet': '이 태블릿과',
        'other': '이 컴퓨터와',
      },
    );
    return '$_temp0 $device의 페어링 유지';
  }

  @override
  String get groupRequestNoticeBody => 'Ferret을 열어 답하세요.';

  @override
  String groupRequestsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '내 기기 변경 $count건 확인 필요',
    );
    return '$_temp0';
  }

  @override
  String devicePairedThrough(String device) {
    return '페어링 경로: $device';
  }

  @override
  String deviceForgetScopeBody(String device) {
    return '$device 기기는 다른 내 기기에도 연결돼 있어요.';
  }

  @override
  String get deviceForgetEverywhere => '내 모든 기기에서 제거';

  @override
  String get deviceForgetEverywhereShort => '모두에서 제거';

  @override
  String deviceForgetHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0만 페어링 해제';
  }

  @override
  String get deviceForgetHereShort => '여기서만 해제';

  @override
  String get settingsSharePairings => '한 번 페어링으로 내 모든 기기에 적용';

  @override
  String get settingsSharePairingsBody =>
      '여기서 페어링한 기기가 내 다른 기기에도 추가돼요. 그중 하나가 기기를 추가하거나 제거하면 여기 Ferret이 먼저 물어봐요.';

  @override
  String get settingsAlwaysVisible => '항상 표시';

  @override
  String get settingsAlwaysVisibleBody =>
      '모든 Wi-Fi에서 이 기기를 표시해요. 끄면 이전에 내 기기를 만난 곳이나 기기를 추가하는 동안에만 표시돼요. 그 밖의 곳에서는 대기만 하고, 내 기기는 여전히 이 기기를 찾을 수 있어요.';

  @override
  String doctorIsolated(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac은',
        'windows': '이 PC는',
        'phone': '이 휴대폰은',
        'tablet': '이 태블릿은',
        'other': '이 컴퓨터는',
      },
    );
    return '이 Wi-Fi는 기기끼리 막고 있어서 $_temp0 $device 기기에 연결할 수 없어요. 카페, 호텔, 게스트 Wi-Fi가 자주 그래요. 두 기기를 집 Wi-Fi나 휴대폰 핫스팟에 연결하세요.';
  }

  @override
  String get doctorIsolatedMaybe =>
      '이 네트워크에서 다른 기기가 확인되지 않았어요. 다른 기기가 같은 Wi-Fi에 있다면, 카페, 호텔, 게스트 Wi-Fi처럼 이 네트워크가 기기끼리 막고 있을 수 있어요. 두 기기를 휴대폰 핫스팟이나 집 네트워크에 연결하세요.';

  @override
  String doctorNothingWrong(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서는',
        'windows': '이 PC에서는',
        'phone': '이 휴대폰에서는',
        'tablet': '이 태블릿에서는',
        'other': '이 컴퓨터에서는',
      },
    );
    return '$_temp0 모두 정상으로 보여요. $device에서 Ferret을 여세요.';
  }

  @override
  String doctorNetworkIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac의',
        'windows': '이 PC의',
        'phone': '이 휴대폰의',
        'tablet': '이 태블릿의',
        'other': '이 컴퓨터의',
      },
    );
    return '$_temp0 네트워크를 확인하는 중이에요.';
  }

  @override
  String doctorNetworkAllGood(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서는',
        'windows': '이 PC에서는',
        'phone': '이 휴대폰에서는',
        'tablet': '이 태블릿에서는',
        'other': '이 컴퓨터에서는',
      },
    );
    return '$_temp0 모두 정상으로 보여요. 다른 기기에서 같은 Wi-Fi로 Ferret을 여세요.';
  }

  @override
  String get connectAction => '이 주소로 시도';

  @override
  String get settingsGroupClipboard => '클립보드';

  @override
  String get settingsGroupFiles => '파일';

  @override
  String get settingsGroupContinue => '이어서 하기 및 미디어';

  @override
  String get settingsGroupFromPhone => '휴대폰에서 받기';

  @override
  String get settingsGroupToComputer => '컴퓨터로 보내기';

  @override
  String get settingsGroupControl => '제어';

  @override
  String get settingsGroupOtherApps => '다른 앱';

  @override
  String get settingsOn => '켜짐';

  @override
  String get settingsOff => '꺼짐';

  @override
  String settingsCountOn(int on, int total) {
    return '$total개 중 $on개 켜짐';
  }

  @override
  String settingsNamedOn(String names) {
    return '$names 켜짐';
  }

  @override
  String get settingsNeedsAttention => '확인 필요';

  @override
  String get settingsAdvanced => '고급';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSystem => '시스템 설정과 동일';

  @override
  String settingsLanguageNote(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '메뉴, 메뉴 막대 아이콘, 알림은 다음에 Ferret을 시작할 때 바뀌어요.',
        'other': '메뉴, 트레이 아이콘, 알림은 다음에 Ferret을 시작할 때 바뀌어요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get settingsAbout => '정보 · 개인정보 보호';

  @override
  String settingsVersion(String version) {
    return 'Ferret $version';
  }

  @override
  String get settingsLicense => 'GPL-3.0 자유 소프트웨어예요. 프로토콜도 MIT로 공개돼 있어요.';

  @override
  String get settingsSponsor => 'Ferret 후원';

  @override
  String get settingsSponsorDetail =>
      'Ferret은 무료예요. 도움이 됐다면 GitHub에서 개발을 후원할 수 있어요.';

  @override
  String get settingsDeviceIdLabel => '기기 ID';

  @override
  String get settingsAddressLabel => '주소';

  @override
  String get settingsCheckNetwork => '내 네트워크 확인';

  @override
  String get settingsNothingHere => '아직 설정할 항목이 없어요. 먼저 기기를 페어링하세요.';

  @override
  String get settingsShortcutTitle => '어디서든 Ferret 열기';

  @override
  String get settingsClipsShortcutTitle => '어디서든 최근 복사한 항목';

  @override
  String get settingsClipsShortcutBody =>
      '아무 앱에서나 이 키를 누르면 모든 기기에서 마지막으로 복사한 항목을 볼 수 있어요.';

  @override
  String get settingsShortcutBody => '아무 앱에서나 이 키를 누르면 Ferret 메뉴를 열거나 닫아요.';

  @override
  String get settingsShortcutOff => '꺼짐';

  @override
  String get settingsShortcutChange => '변경';

  @override
  String get settingsShortcutTurnOff => '끄기';

  @override
  String get settingsShortcutTurnOn => '켜기';

  @override
  String get settingsShortcutRecording => '새 키를 누르세요. Esc를 누르면 취소돼요.';

  @override
  String get settingsShortcutTaken => 'macOS에서 이 키를 사용할 수 없어요. 다른 키를 눌러 보세요.';

  @override
  String deviceMay(String device) {
    return '$device에서 할 수 있는 일';
  }

  @override
  String deviceMayFolded(String device) {
    return '$device에서 할 수 있는 일';
  }

  @override
  String get deviceMayChange => '변경';

  @override
  String get deviceHow => '방법';

  @override
  String get deviceFix => '해결';

  @override
  String activityActionFor(String action, String subject) {
    return '$action: $subject';
  }

  @override
  String healthActionFor(String action, String feature) {
    return '$action $feature';
  }

  @override
  String devicePairedOn(String date) {
    return '$date에 페어링됨';
  }

  @override
  String deviceNothingWorks(String device) {
    return '아직 표시할 내용이 없어요. $device에서 Ferret을 열어 두세요.';
  }

  @override
  String get addDontSee => '안 보이나요?';

  @override
  String addShowsAs(String name) {
    return '표시 이름: $name';
  }

  @override
  String get qrScanEnough => 'Ferret이나 휴대폰 카메라로 스캔하면 충분해요. 비교할 코드는 없어요.';

  @override
  String get qrWaiting => '휴대폰을 기다리는 중…';

  @override
  String get otherShowQr => 'QR 코드 표시';

  @override
  String get otherLinkTitle => '링크로';

  @override
  String get otherLinkBody =>
      '이 기기의 링크를 복사해서 다른 기기에서 열거나, 다른 기기의 링크를 여기에 붙여넣으세요.';

  @override
  String get otherAddressTitle => '주소로';

  @override
  String get otherAddressBody =>
      '기기끼리 보이지 않는 네트워크용이에요. 주소는 다른 기기의 Ferret 설정, 고급에 있어요.';

  @override
  String get otherPairLink => '링크로 페어링';

  @override
  String get otherPairAddress => '주소로 페어링';

  @override
  String get homeMore => '더 보기';

  @override
  String get homeStatusPaused => '일시 정지됨';

  @override
  String deviceAttention(String feature) {
    return '연결됨 · $feature: 확인 필요';
  }

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오프라인 $count대',
    );
    return '$_temp0';
  }

  @override
  String get devicesShow => '보기';

  @override
  String get devicesPin => '맨 위에 고정';

  @override
  String get devicesUnpin => '고정 해제';

  @override
  String get devicePinned => '고정됨';

  @override
  String devicesStale(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '30일 동안 보이지 않은 기기 $count대',
    );
    return '$_temp0';
  }

  @override
  String get devicesStaleReview => '제거…';

  @override
  String devicesStaleConfirm(String names, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 $names 제거할까요?';
  }

  @override
  String get devicesStaleConfirmBody =>
      '30일 동안 보이지 않았어요. 내 다른 기기에는 그대로 남아 있고, 언제든 다시 페어링할 수 있어요.';

  @override
  String get devicesStaleRemove => '제거';

  @override
  String get deviceRename => '이름 변경…';

  @override
  String deviceRenameTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 쓸 이름';
  }

  @override
  String deviceRenameBody(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '이 이름은 $_temp0만 쓰여요. $device의 이름은 그대로예요.';
  }

  @override
  String get deviceRenameSave => '저장';

  @override
  String get deviceRenameReset => '원래 이름 사용';

  @override
  String deviceSameName(String name) {
    return '내 다른 기기 중에 이름이 같은 기기가 있어요: $name. 구분할 수 있는 이름을 지어 주세요.';
  }

  @override
  String deviceOwnName(String name) {
    return '기기 이름: $name';
  }

  @override
  String get activityFilterAll => '전체';

  @override
  String get sidebarFind => '기기 찾기';

  @override
  String sidebarNoMatch(String query) {
    return '“$query” 기기가 없어요';
  }

  @override
  String dropOfflineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오프라인 $count대',
    );
    return '$_temp0';
  }

  @override
  String get emptyBody =>
      '다른 기기에도 Ferret을 설치하고 열어 보세요. 두 기기가 같은 Wi-Fi에 있으면 여기에 나타나요.';

  @override
  String get emptyBodyIphone =>
      '컴퓨터에도 Ferret을 설치하고 열어 보세요. 두 기기가 같은 Wi-Fi에 있으면 여기에 나타나요.';

  @override
  String get emptyCantSee => '보이지 않나요?';

  @override
  String get emptyGetForComputer => '컴퓨터용 Ferret 받기';

  @override
  String get welcomeNearbyBody => '다른 기기 옆의 페어링을 탭하세요. 한 번만 하면 돼요.';

  @override
  String get nearbyNotTheOne => '원하는 기기가 아닌가요? 다른 기기에서 Ferret을 여세요.';

  @override
  String get activityTitle => '활동';

  @override
  String get activitySeeAll => '모두 보기';

  @override
  String get activityDismiss => '닫기';

  @override
  String get activityQuickLook => '빠른 보기';

  @override
  String get needsYouTitle => '확인 필요';

  @override
  String get activityEmpty => '아직 아무것도 없어요. 무언가를 복사하거나 파일을 보내 보세요.';

  @override
  String get activityNow => '지금';

  @override
  String activityMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
    );
    return '$_temp0';
  }

  @override
  String activityHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
    );
    return '$_temp0';
  }

  @override
  String activityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
    );
    return '$_temp0';
  }

  @override
  String get footerDrag => '기기에 파일을 끌어다 놓으면 보내요';

  @override
  String footerKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPadOS',
        'other': 'iOS',
      },
    );
    return '동기화하려면 Ferret을 열어 두세요. 그렇지 않으면 $_temp0가 동기화를 멈춰요.';
  }

  @override
  String get footerNobody => '지금은 연결된 기기가 없어요. 다른 기기에서 같은 Wi-Fi로 Ferret을 여세요.';

  @override
  String footerPausedUntil(String time) {
    return '$time까지 일시 정지됨';
  }

  @override
  String get footerPaused => '다시 시작할 때까지 일시 정지됨';

  @override
  String tipCopyHere(String device) {
    return '해 보세요: 여기서 무언가를 복사한 다음 $device에서 붙여넣어 보세요.';
  }

  @override
  String tipCopyThere(String device) {
    return '해 보세요: $device에서 무언가를 복사한 다음 여기에 붙여넣어 보세요.';
  }

  @override
  String get tipDone => '이게 다예요.';

  @override
  String get tipDrag => '파일을 메뉴 막대의 Ferret 아이콘으로 끌어다 놓으면 보내요.';

  @override
  String get tipDismiss => '알겠어요';

  @override
  String get tipPaste => '붙여넣기 허용 질문이 번거로우세요? 설정 → Ferret → 다른 앱에서 붙여넣기 → 허용';

  @override
  String get tipPasteOpen => '설정 열기';

  @override
  String get doctorFirewall =>
      'Windows 방화벽이 Ferret을 차단하고 있을 수 있어요.\n1. 방화벽 허용을 클릭하고, Windows에서 물으면 예를 클릭하세요.\n2. 다시 시도하세요.\n또는 Windows 방화벽 열기를 클릭한 다음 설정 변경을 클릭하고 Ferret을 선택하세요.';

  @override
  String get doctorFixOpenFirewall => 'Windows 방화벽 열기';

  @override
  String get sidebarHide => '사이드바 숨기기';

  @override
  String get sidebarShow => '사이드바 보기';

  @override
  String get activityPaneHide => '활동 숨기기';

  @override
  String get activityPaneShow => '활동 보기';

  @override
  String get sectionOverview => '개요';

  @override
  String windowTitleSection(String device, String section) {
    return '$device — $section';
  }

  @override
  String get menuFile => '파일';

  @override
  String get menuView => '보기';

  @override
  String get menuDevice => '기기';

  @override
  String get menuWindow => '윈도우';

  @override
  String get menuSendFiles => '파일 보내기…';

  @override
  String get menuSendClipboard => '클립보드 보내기';

  @override
  String get menuTakePhoto => '사진 촬영';

  @override
  String menuTakePhotoWith(String device) {
    return '$device에서 사진 촬영';
  }

  @override
  String get menuCloseWindow => '윈도우 닫기';

  @override
  String get menuShowSidebar => '사이드바 보기';

  @override
  String get menuHideSidebar => '사이드바 가리기';

  @override
  String get menuBack => '뒤로';

  @override
  String get menuNextDevice => '다음 기기';

  @override
  String get menuPreviousDevice => '이전 기기';

  @override
  String get menuFixConnection => '연결 문제 해결…';

  @override
  String get activityPaneNow => '지금';

  @override
  String activityPaneRecent(String device) {
    return '최근 활동: $device';
  }

  @override
  String activityPaneEmpty(String device) {
    return '$device 기기와 주고받는 항목이 여기에 표시돼요.';
  }

  @override
  String get menuShowActivityPane => '활동 패널 보기';

  @override
  String get menuHideActivityPane => '활동 패널 가리기';

  @override
  String get menuForgetDevice => '이 기기 페어링 해제…';

  @override
  String get activityOpen => '열기';

  @override
  String sectionOffline(String device, String time) {
    return '$device 기기는 오프라인이에요. 마지막 업데이트 $time.';
  }

  @override
  String sectionOfflineNoTime(String device) {
    return '$device 기기는 오프라인이에요. 마지막으로 불러온 내용이에요.';
  }

  @override
  String doctorFirewallLinux(String firewall) {
    return '방화벽($firewall)이 켜져 있어서 허용하기 전까지 Ferret을 차단해요.\n1. 명령어 복사를 클릭하세요.\n2. 터미널에 붙여넣고 비밀번호를 입력하세요.\n3. 다시 시도하세요.';
  }

  @override
  String get doctorFixCopyFirewallCommand => '명령어 복사';

  @override
  String get doctorFirewallAllowed =>
      'Windows 방화벽이 개인 네트워크에서 Ferret을 허용하고 있어요. 그래도 보이지 않나요? 이 네트워크가 개인으로 설정돼 있는지 확인하세요: 설정 → 네트워크 및 인터넷 → 내 Wi-Fi.';

  @override
  String get doctorFixAllowFirewall => '방화벽 허용';

  @override
  String get traySendClipboard => '내 기기로 클립보드 보내기';

  @override
  String get trayStillRunningTitle => 'Ferret이 계속 실행 중이에요';

  @override
  String get trayStillRunningBody => '시계 옆 시스템 트레이에서 찾을 수 있어요. 메뉴에서 종료하세요.';

  @override
  String get noticeChannelTransfers => '전송';

  @override
  String get noticeChannelIncoming => '내 기기에서';

  @override
  String get noticeChannelSuggestions => '이어서 하기 제안';

  @override
  String get noticeChannelFind => '찾기';

  @override
  String get noticeChannelProblems => '연결 문제';

  @override
  String get settingsStartAtLoginDenied =>
      '데스크톱에서 거부했어요. 시스템 설정에서 Ferret의 백그라운드 실행을 허용한 다음 다시 켜세요.';

  @override
  String get settingsStartAtLogin => '로그인할 때 Ferret 시작';

  @override
  String get settingsStartAtLoginNoTray =>
      '이 데스크톱에는 트레이가 없어서 로그인할 때 창이 열려요. 필요하기 전에 기기가 연결돼요.';

  @override
  String settingsStartAtLoginBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '메뉴 막대에서 시작돼서 필요하기 전에 기기가 연결돼요.',
        'other': '트레이에서 시작돼서 필요하기 전에 기기가 연결돼요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get menuHelp => '도움말';

  @override
  String get menuKeyboardShortcuts => '키보드 단축키';

  @override
  String get menuCheckNetwork => '내 네트워크 확인…';

  @override
  String get menuSponsor => 'Ferret 후원…';

  @override
  String get shortcutsTitle => '키보드 단축키';

  @override
  String get shortcutSections => '선택한 기기의 섹션';

  @override
  String get shortcutSidebar => '기기 목록 표시 또는 숨기기';

  @override
  String get shortcutActivityPane => '활동 패널 표시 또는 숨기기';

  @override
  String get shortcutsInWindow => '윈도우에서';

  @override
  String get shortcutsAnyApp => '어떤 앱에서든';

  @override
  String get shortcutRecentClips => '최근 복사한 항목';

  @override
  String accessTitle(String device) {
    return '$device에서 사용할 수 있는 기능';
  }

  @override
  String accessIntro(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에',
        'windows': '이 PC에',
        'phone': '이 휴대폰에',
        'tablet': '이 태블릿에',
        'other': '이 컴퓨터에',
      },
    );
    return '$device에서 $_temp0 접근할 수 있는 건 여기서 켜 둔 기능뿐이고, 네트워크에서 직접 연결돼요. 하나를 끄면 양쪽 기기에서 바로 멈춰요.';
  }

  @override
  String accessOffline(String device) {
    return '$device 기기는 오프라인이에요. 지금 바꾼 내용은 다시 사용하기 전에 적용돼요.';
  }

  @override
  String get accessSummaryAll => '모두 켜짐';

  @override
  String get accessSummaryNone => '모두 꺼짐';

  @override
  String accessSummarySome(int off, int total) {
    return '$total개 중 $off개 꺼짐';
  }

  @override
  String get accessTurnAllOff => '모두 끄기';

  @override
  String get accessTurnAllOn => '모두 다시 켜기';

  @override
  String accessForgetHint(String device) {
    return '모두 꺼도 $device 기기와의 페어링은 유지돼요. 연결 자체를 막으려면 기기 페이지 맨 아래에서 페어링을 해제하세요.';
  }

  @override
  String get accessClipboard => '복사한 내용, 양방향';

  @override
  String get accessDrop => '보내는 파일과 링크, 양방향';

  @override
  String get accessNotifications => '휴대폰의 알림, 그리고 보내는 답장과 동작';

  @override
  String get accessMessages => '휴대폰의 문자와 연락처 이름, 컴퓨터에서 보내는 문자';

  @override
  String get accessCalls => '누가 전화하는지, 최근 통화, 통화 받기와 걸기';

  @override
  String get accessHandoff => '보던 페이지나 작업을 다른 기기에서 이어서 하기';

  @override
  String get accessMedia => '재생 중인 항목, 그리고 다른 기기에서 재생, 일시 정지, 건너뛰기';

  @override
  String get accessMirroring => '휴대폰 화면 보기, 매번 휴대폰에서 허용한 뒤에만';

  @override
  String get accessRemoteInput => '포인터 움직이기와 입력, 내가 허용한 뒤에만';

  @override
  String get accessFind => '기기에 벨을 울려서 찾기';

  @override
  String get accessActions => '잠자기, 다시 시작, 종료, 볼륨, 내 동작, 각각 허용한 뒤에만';

  @override
  String menubarTipControlled(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 $_temp0 제어하고 있어요';
  }

  @override
  String menubarTipScreenSeen(String device) {
    return '$device에서 이 화면을 볼 수 있어요';
  }

  @override
  String get deviceUpdateThere => 'Ferret 업데이트 필요';

  @override
  String get deviceUpdateHere => '연결하려면 여기서 Ferret 업데이트';

  @override
  String updateThereTitle(String name) {
    return '$name에서 Ferret 업데이트';
  }

  @override
  String updateThereBody(String name, String version, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac과',
        'windows': '이 PC와',
        'phone': '이 휴대폰과',
        'tablet': '이 태블릿과',
        'other': '이 컴퓨터와',
      },
    );
    return '$name의 Ferret($version)은 이전 버전이라서 $_temp0 더 이상 통신할 수 없어요. 설치한 곳에서 업데이트한 다음 한 번 열어 보세요. 자동으로 다시 연결돼요.';
  }

  @override
  String updateHereTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 Ferret 업데이트';
  }

  @override
  String updateHereBody(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac은',
        'windows': '이 PC는',
        'phone': '이 휴대폰은',
        'tablet': '이 태블릿은',
        'other': '이 컴퓨터는',
      },
    );
    return '$name의 Ferret이 더 최신이라서 $_temp0 아직 통신할 수 없어요. 여기서 Ferret을 업데이트하면 자동으로 다시 연결돼요.';
  }

  @override
  String get updateGet => '업데이트 받기';

  @override
  String replaceTitle(String name) {
    return '이 기기가 새 $name인가요?';
  }

  @override
  String replaceBody(String old) {
    return '$old 기기는 그 이후로 보이지 않았어요. 교체하면 내 모든 기기에서 사라지고, 이 기기가 이름, 고정, 허용 항목을 이어받아요.';
  }

  @override
  String get replaceAction => '이전 기기 교체';

  @override
  String get replaceKeepBoth => '둘 다 유지';

  @override
  String whatsNewLine(String version) {
    return 'Ferret $version 업데이트 완료';
  }

  @override
  String get whatsNewAction => '새로운 기능';

  @override
  String get settingsTipsAgain => '팁 다시 보기';

  @override
  String get settingsTipsAgainDetail =>
      '복사한 항목을 넘기는 방법 같은, Ferret 맨 위의 짧은 안내예요.';

  @override
  String get settingsTipsAgainDone => '팁이 다시 표시돼요. 한 번에 하나씩이에요.';

  @override
  String get settingsPrivacyPerDevice =>
      '기기별로 사용할 수 있는 기능을 정하려면, 그 기기를 열고 “사용할 수 있는 기능” 아래를 확인하세요.';

  @override
  String get deviceAway => '연결됨 · 잠금';

  @override
  String doctorHotspot(String phone, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '이 휴대폰에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '공유하는 Wi-Fi가 없나요? $phone의 핫스팟을 켜고 $_temp0 연결하세요. Ferret은 그 위에서도 동작하고, 내 기기끼리 주고받는 데이터는 모바일 데이터를 쓰지 않아요.';
  }

  @override
  String doctorHotspotAny(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'phone': '다른 기기에서',
        'tablet': '이 태블릿에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '공유하는 Wi-Fi가 없나요? 휴대폰의 핫스팟을 켜고 $_temp0 연결하세요. Ferret은 그 위에서도 동작하고, 내 기기끼리 주고받는 데이터는 모바일 데이터를 쓰지 않아요.';
  }

  @override
  String doctorHotspotHere(String device) {
    return '공유하는 Wi-Fi가 없나요? 이 휴대폰의 핫스팟을 켜고 $device에서 연결하세요. Ferret은 그 위에서도 동작하고, 내 기기끼리 주고받는 데이터는 모바일 데이터를 쓰지 않아요.';
  }

  @override
  String webcamRow(String device) {
    return '웹캠으로 $device 사용';
  }

  @override
  String webcamTitle(String device) {
    return '웹캠으로 쓰는 $device';
  }

  @override
  String get webcamIntro =>
      'Android 14 이상인 많은 Android 휴대폰은 앱이나 드라이버 없이 그 자체로 USB 웹캠이 될 수 있어요.';

  @override
  String webcamSteps(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac에',
        'windows': '이 PC에',
        'phone': '이 휴대폰에',
        'tablet': '이 태블릿에',
        'other': '이 컴퓨터에',
      },
    );
    return '1. USB 케이블로 $device 기기를 $_temp0 연결하세요.\n2. $device에서 화면 위쪽에서 아래로 내리고 USB 알림을 탭하세요.\n3. 웹캠을 선택하세요.\n4. 화상 앱에서 카메라로 휴대폰을 선택하세요.';
  }

  @override
  String webcamMissing(String device) {
    return '목록에 웹캠이 없나요? $device 기기는 아직 지원하지 않아요. Pixel 6부터의 Pixel 휴대폰은 지원해요.';
  }

  @override
  String webcamOverWifi(String device) {
    return '케이블이 없나요? $device의 카메라 사용을 누르면 Wi-Fi로 Ferret 창에 화면을 보내요. 화상 앱에서는 아직 거기서 선택할 수 없어요.';
  }

  @override
  String batteryLevel(String percent) {
    return '배터리 $percent';
  }

  @override
  String batteryCharging(String percent) {
    return '배터리 $percent, 충전 중';
  }

  @override
  String lowBatteryTitle(String device, int percent) {
    return '$device 배터리 $percent%';
  }

  @override
  String get lowBatteryBody => '연결을 유지하려면 곧 충전하세요.';

  @override
  String get settingsLowBattery => '배터리 부족 알림';

  @override
  String get settingsLowBatteryBody => '내 기기 중 하나가 15%로 떨어지면 한 번 알려줘요.';

  @override
  String get vpnRow => '외출 중에도 연결';

  @override
  String vpnTitle(String device) {
    return '외출 중에도 $device 연결';
  }

  @override
  String vpnIntro(String device) {
    return '같은 Wi-Fi에 있지 않나요? $device 기기와 이 기기가 모두 Tailscale, ZeroTier, WireGuard 같은 내 VPN에 있다면, Ferret이 그 안에서 연결할 수 있어요. Ferret 계정도, Ferret 서버도 없어요. VPN은 내 것이에요.';
  }

  @override
  String vpnSwitch(String device) {
    return 'VPN으로도 $device 연결';
  }

  @override
  String get vpnSwitchHint =>
      'Ferret은 매번 로컬 네트워크를 먼저 시도해요. 끄면 로컬 네트워크 밖으로 나가지 않아요.';

  @override
  String get vpnReachAt => '연결 주소';

  @override
  String get vpnReachAtHint => '100.101.102.103 또는 pixel.tail1234.ts.net';

  @override
  String get vpnSaveAddress => '주소 저장';

  @override
  String vpnAddresses(String device, String addresses) {
    return '$device에서 VPN 주소를 공유했어요: $addresses. 위의 주소는 선택 사항이에요.';
  }

  @override
  String vpnNoAddresses(String device) {
    return '$device에서 아직 VPN 주소를 공유하지 않았어요. VPN에 있으면 다음에 연결할 때 공유해요. 또는 위에 주소를 직접 입력하세요.';
  }

  @override
  String get vpnData =>
      'Wi-Fi 밖에서는 VPN으로 오가는 데이터가 VPN에 연결된 양쪽 기기의 모바일 데이터를 써요. 화면 보기는 가장 많이 써요. 양쪽 모두 모바일 데이터라면 VPN이 중계할 수 있어요. 여전히 암호화되지만 더 느려요. 같은 Wi-Fi로 돌아오면 Ferret이 자동으로 전환해요.';

  @override
  String vpnDataUsed(String megabytes) {
    return '연결된 이후 VPN으로 사용한 양: $megabytes MB';
  }

  @override
  String get vpnSlow => '큰 파일은 집에서보다 오래 걸릴 수 있어요.';

  @override
  String vpnPrivacy(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac의',
        'windows': '이 PC의',
        'phone': '이 휴대폰의',
        'tablet': '이 태블릿의',
        'other': '이 컴퓨터의',
      },
    );
    return '$device에 VPN 주소를 요청해요. $_temp0 주소는 이 스위치를 켠 기기에만 전달돼요.';
  }

  @override
  String get deviceReachedOverVpn => 'VPN으로 연결됨';

  @override
  String doctorVpnReachOn(String device) {
    return 'Ferret이 VPN으로도 $device에 연결을 시도해요. 양쪽 기기에서 VPN이 켜져 있는지 확인하세요.';
  }

  @override
  String doctorVpnReachOff(String device) {
    return '외출 중인가요? $device도 내 VPN에 있다면 Ferret이 그 안에서 연결할 수 있어요.';
  }

  @override
  String get doctorFixReachOverVpn => 'VPN으로 연결';

  @override
  String get iconDropChoose => '기기 선택';

  @override
  String get iconDropShelf => '임시 보관함에 두기';

  @override
  String get iconDropKept => '임시 보관함에 있음';

  @override
  String iconDropSending(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 $name에 보내는 중',
      one: '$name에 보내는 중',
    );
    return '$_temp0';
  }

  @override
  String get iconDropUndo => '실행 취소';

  @override
  String get localNetworkTitle => '기기 찾기';

  @override
  String get localNetworkBody =>
      'Ferret은 이 Wi-Fi에서 내 기기를 찾고 통신해요. Android는 앱이 하기 전에 먼저 물어보므로 Ferret에 허락이 필요해요. 네트워크 밖으로는 아무것도 나가지 않아요.';

  @override
  String get localNetworkAllow => '허용';

  @override
  String get localNetworkAllowTooltip => 'Ferret이 이 Wi-Fi의 내 기기에 연결하도록 허용';

  @override
  String get localNetworkBlocked =>
      'Android가 다시 묻지 않아요. 설정에서 권한 → 근처 기기를 열고 허용을 선택하세요.';

  @override
  String get localNetworkOpenSettings => '설정 열기';

  @override
  String get localNetworkOpenSettingsTooltip => 'Android 설정에서 Ferret 페이지 열기';

  @override
  String get doctorLocalNetwork =>
      'Ferret이 아직 이 Wi-Fi에서 허용되지 않아서 내 기기를 찾거나 연결할 수 없어요. Android는 앱이 하기 전에 먼저 물어봐요.';

  @override
  String get doctorLocalNetworkBlocked =>
      'Ferret이 이 Wi-Fi에서 허용되지 않았고 Android가 다시 묻지 않아요. 설정에서 권한 → 근처 기기를 열고 허용을 선택하세요.';

  @override
  String get doctorLocalNetworkMac =>
      'macOS가 로컬 네트워크에서 Ferret을 차단하고 있어서 내 기기를 찾거나 연결할 수 없어요. 시스템 설정 → 개인정보 보호 및 보안 → 로컬 네트워크를 열고 Ferret을 켜세요.';

  @override
  String get doctorFixAllowLocalNetwork => '이 Wi-Fi에서 허용';

  @override
  String get localNetworkAskTitle => '이 Wi-Fi에서 내 기기 찾기';

  @override
  String get localNetworkAskBody =>
      'Ferret은 이 Wi-Fi에서 내 기기를 찾아요. iOS가 한 번 물어봐요.';

  @override
  String get localNetworkAskDetail =>
      '네트워크 밖으로는 아무것도 나가지 않고, Ferret이 열려 있는 동안에만 찾아요.';

  @override
  String get localNetworkAskContinue => '계속';

  @override
  String get localNetworkAskNotNow => '나중에';

  @override
  String get localNetworkDeniedTitle => 'Ferret의 로컬 네트워크가 꺼져 있어요';

  @override
  String get localNetworkDeniedBody =>
      '그래서 Ferret이 내 기기를 찾거나 연결할 수 없어요. 설정에서 Ferret을 열고 로컬 네트워크를 켜세요.';

  @override
  String get doctorLocalNetworkIphone =>
      'Ferret의 로컬 네트워크가 꺼져 있어서 내 기기를 찾거나 연결할 수 없어요. 설정에서 Ferret을 열고 로컬 네트워크를 켜세요.';

  @override
  String doctorVpnRoute(String name, String device) {
    return 'VPN($name)이 $device 기기로 가는 것까지 모두 처리해서 Ferret이 연결할 수 없어요. VPN 앱에서 로컬 네트워크 접근을 허용하세요(보통 로컬 LAN 접근 허용이라고 해요). 회사 컴퓨터라면 IT 팀에 요청하세요.';
  }

  @override
  String get doctorFirewallRefused =>
      'Windows에서 방화벽 규칙을 추가하지 못했어요. 관리자 권한이 필요해요. 회사 PC라면 IT 팀에 개인 네트워크에서 Ferret을 허용해 달라고 요청하세요: TCP 47640, 47642–47649, UDP 47641, 5353.';

  @override
  String get doctorFirewallPublicNetwork =>
      'Windows가 이 네트워크를 공용으로 보고 있어서 이 PC를 다른 기기에 숨겨요. 카페에서는 좋지만, 집이나 회사에서는:\n1. 네트워크 설정 열기를 클릭한 다음 속성을 클릭하세요.\n2. 개인 네트워크를 선택하세요.\n3. 다시 시도하세요.';

  @override
  String get doctorFirewallBlocked =>
      'Windows 방화벽 규칙이 Ferret을 차단하고 있어요. 네트워크 접근 질문에서 누군가 취소를 클릭하면 Windows가 규칙을 추가해요.\n1. 방화벽 허용을 클릭하고, Windows에서 물으면 예를 클릭하세요.\n2. 다시 시도하세요.';

  @override
  String get doctorFixOpenNetworkSettings => '네트워크 설정 열기';

  @override
  String get bootStarting => 'Ferret을 시작하는 중…';

  @override
  String get bootFailedTitle => 'Ferret을 시작하지 못했어요';

  @override
  String bootFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'linux': '이 컴퓨터를',
        'other': '이 기기를',
      },
    );
    return '준비하는 중에 문제가 생겼어요. 다시 시도하세요. 계속되면 $_temp0 다시 시작하세요.';
  }

  @override
  String get bootRetry => '다시 시도';

  @override
  String movedTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac은',
        'windows': '이 PC는',
        'phone': '이 휴대폰은',
        'tablet': '이 태블릿은',
        'other': '이 컴퓨터는',
      },
    );
    return '$_temp0 새 기기가 됐어요';
  }

  @override
  String movedBody(String names) {
    return 'Ferret이 다른 컴퓨터에서 함께 넘어왔어요. 내 기기들이 둘을 헷갈리지 않도록 다시 페어링하세요: $names.';
  }

  @override
  String get movedReplaceHint =>
      '이전 기기는 없어졌나요? 그러면 각 기기에서 이전 기기 교체를 선택할 수 있고, 설정은 그대로 유지돼요.';

  @override
  String get movedDismiss => '알겠어요';

  @override
  String get doctorWsl =>
      'Ferret이 여기서 WSL 안에서 실행 중이에요. 다른 건 모두 정상으로 보여도 WSL 네트워크 때문에 기기끼리 서로 찾지 못해요. 다른 기기에서 페어링하거나 WSL에서 미러링된 네트워킹을 켜세요.';

  @override
  String deviceAttentionReason(String feature, String reason) {
    return '연결됨 · $feature: $reason';
  }

  @override
  String deviceWithKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String promptSameName(String here, String name) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'mac': '이 Mac의',
        'windows': '이 PC의',
        'phone': '이 휴대폰의',
        'tablet': '이 태블릿의',
        'other': '이 컴퓨터의',
      },
    );
    return '이름이 같은 기기가 있어요: $name. 구분하려면 $_temp0 이름을 바꾸세요.';
  }

  @override
  String get activityClear => '비우기';

  @override
  String get activityUndo => '실행 취소';

  @override
  String get activityClearHint => '끝난 항목을 모두 지워요. 진행 중인 통화와 전송은 남아요.';

  @override
  String get settingsActivityShow => '활동 보기';

  @override
  String get settingsActivityShowBody =>
      '기기에서 최근에 일어난 일을 기기 아래에 보여 줘요. 끄면 전송처럼 지금 진행 중인 것만 보여요.';

  @override
  String get lockTitle => 'Ferret이 잠겨 있어요';

  @override
  String get lockBody => 'Ferret PIN을 입력하세요.';

  @override
  String lockCompactHint(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '잠금을 해제하려면 메뉴 막대에서 Ferret을 여세요.',
        'other': '잠금을 해제하려면 시스템 트레이에서 Ferret을 여세요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get lockPinLabel => 'PIN';

  @override
  String get lockKeypadDelete => '삭제';

  @override
  String get lockUnlock => '잠금 해제';

  @override
  String get lockUnlocking => '잠금 해제하는 중…';

  @override
  String lockWrongPin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN이 틀렸어요. $count번 더 틀리면 잠시 기다려야 해요.',
      one: 'PIN이 틀렸어요. 1번 더 틀리면 잠시 기다려야 해요.',
      zero: 'PIN이 틀렸어요.',
    );
    return '$_temp0';
  }

  @override
  String lockWait(String time) {
    return '시도 횟수가 너무 많아요. $time 후에 다시 시도하세요.';
  }

  @override
  String lockWaitSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '시도 횟수가 너무 많아요. $seconds초 후에 다시 시도하세요.',
      one: '시도 횟수가 너무 많아요. 1초 후에 다시 시도하세요.',
    );
    return '$_temp0';
  }

  @override
  String lockWaitMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '시도 횟수가 너무 많아요. $minutes분 후에 다시 시도하세요.',
      one: '시도 횟수가 너무 많아요. 1분 후에 다시 시도하세요.',
    );
    return '$_temp0';
  }

  @override
  String get lockNow => '지금 잠금';

  @override
  String get menuUnlock => 'Ferret 잠금 해제';

  @override
  String get lockedNoticeTitle => '새 알림';

  @override
  String get lockedNoticeBody => 'Ferret 잠금을 해제하면 볼 수 있어요.';

  @override
  String get appLockSection => '개인정보 보호';

  @override
  String get appLockTitle => 'PIN으로 Ferret 잠그기';

  @override
  String appLockBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': '휴대폰을 집어 든 사람',
        'iOS': '기기를 집어 든 사람',
        'other': '자리에 앉은 사람',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'android': ' 단, 휴대폰 자체의 클립보드는 보낼 수 있어요.',
        'iOS': ' 단, 기기 자체의 클립보드는 보낼 수 있어요.',
        'other': '',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      here,
      {
        'android': '휴대폰 화면 잠금과',
        'iOS': '암호와',
        'macOS': 'Mac 암호와',
        'windows': 'Windows 로그인과',
        'other': '컴퓨터 암호와',
      },
    );
    return 'Ferret은 시작할 때와 잠길 때마다 자체 PIN을 물어봐요. 그래서 $_temp0도 아무것도 읽거나 보낼 수 없어요.$_temp1 $_temp2 별개예요.';
  }

  @override
  String get appLockChange => 'PIN 변경';

  @override
  String get appLockPinSaved => 'PIN을 저장했어요';

  @override
  String get appLockPinChanged => 'PIN을 변경했어요';

  @override
  String get appLockHidden => '숨겨지면 잠금';

  @override
  String get appLockHiddenTooltip => 'Ferret을 숨긴 채로 둘 수 있는 시간이에요. 지나면 잠겨요';

  @override
  String get appLockNever => '안 함';

  @override
  String get appLockRightAway => '즉시';

  @override
  String appLockMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0';
  }

  @override
  String get pinChooseTitle => 'PIN 설정';

  @override
  String get pinChooseBody => '4~6자리 숫자로, Ferret 전용이에요.';

  @override
  String get pinAgainTitle => 'PIN 다시 입력';

  @override
  String get pinMismatch => 'PIN이 일치하지 않아요. 다시 설정하세요.';

  @override
  String get pinFormat => '4~6자리 숫자를 사용하세요.';

  @override
  String get pinCurrentTitle => '현재 PIN 입력';

  @override
  String get pinNewTitle => '새 PIN 설정';

  @override
  String get pinOffTitle => '잠금을 끄려면 PIN 입력';

  @override
  String get pinNext => '다음';

  @override
  String get pinSave => '저장';

  @override
  String get pinSaveFailed => 'PIN을 저장하지 못했어요. 다시 시도하세요.';

  @override
  String get lockForgot => 'PIN을 잊었나요?';

  @override
  String get lockBroken =>
      'Ferret PIN을 읽을 수 없어요. “PIN을 잊었나요?”를 눌러 처음부터 다시 시작하세요.';

  @override
  String get lockStoreUnavailable => '지금은 Ferret이 PIN을 읽을 수 없어요.';

  @override
  String get lockTryAgain => '다시 시도';

  @override
  String get lockStoreError => 'PIN을 확인하지 못했어요. 다시 시도하세요.';

  @override
  String get forgotStartOverFailed => '다시 시작하지 못했어요. 다시 시도하세요.';

  @override
  String get forgotTitle => '모든 기기 페어링 해제 후 다시 시작';

  @override
  String forgotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'android': '이 휴대폰',
        'iOS': '이 기기',
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '가까이에 휴대폰이나 태블릿이 없나요? 처음부터 다시 시작하세요. Ferret은 모든 기기의 페어링을 해제하고 $_temp0의 문자, 알림, 클립보드 기록, 활동, 임시 보관함을 지워요. 이름과 설정은 그대로 남아요. 그런 다음 기기를 다시 페어링하세요.';
  }

  @override
  String get forgotAction => '다시 시작';

  @override
  String get forgotStarting => '다시 시작하는 중…';

  @override
  String get forgotConfirmTitle => '모든 기기의 페어링을 해제할까요?';

  @override
  String get forgotConfirmBody =>
      '모든 기기의 페어링을 해제하고 여기의 문자, 알림, 클립보드 기록, 활동, 임시 보관함을 지워요. 되돌릴 수 없어요.';

  @override
  String get forgotPageTitle => 'PIN을 잊었나요?';

  @override
  String get resetApproveBody =>
      '휴대폰이나 태블릿에서 승인하면 여기의 PIN이 해제돼요. 기기와 Ferret에 보관된 내용은 그대로 남아요.';

  @override
  String get forgotNoApprover => '페어링된 휴대폰이나 태블릿에서 Ferret을 열어 그곳에서 승인하세요.';

  @override
  String resetApproveOn(String device) {
    return '$device에서 승인';
  }

  @override
  String resetWaiting(String device) {
    return '$device을(를) 확인하고 승인을 누르세요.';
  }

  @override
  String resetExpiresIn(String time) {
    return '$time 후 만료';
  }

  @override
  String resetDeclined(String device) {
    return '$device에서 거절했어요.';
  }

  @override
  String resetExpired(String device) {
    return '$device에서 제시간에 응답하지 않았어요.';
  }

  @override
  String resetUnreachable(String device) {
    return '$device에 연결되어 있지 않아요.';
  }

  @override
  String resetCoolingDown(String time) {
    return '$time 후에 다시 시도하세요.';
  }

  @override
  String get resetChooseBody =>
      'Ferret 잠금이 해제됐어요. 새 PIN을 설정하거나, 취소해서 잠금을 끈 상태로 두세요.';

  @override
  String get resetLockOff => 'PIN이 재설정되어 잠금이 꺼졌어요. 설정에서 다시 켜세요.';

  @override
  String resetAskTitle(String device) {
    return '$device의 Ferret PIN을 재설정할까요?';
  }

  @override
  String get resetAskBody => '그쪽에서 누군가 Ferret PIN을 잊었다고 해요. 본인인 경우에만 승인하세요.';

  @override
  String get resetApprove => '승인';

  @override
  String get resetDecline => '거절';

  @override
  String resetNoticeTitle(String device) {
    return '$device에서 Ferret PIN 재설정을 요청했어요';
  }

  @override
  String get resetNoticeBody => 'Ferret을 열어 응답하세요.';

  @override
  String resetDoneNotice(String device) {
    return '$device의 Ferret 잠금 해제됨';
  }

  @override
  String appLockBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID로',
        'faceId': 'Face ID로',
        'hello': 'Windows Hello로',
        'other': '얼굴 또는 지문으로',
      },
    );
    return '$_temp0 잠금 해제';
  }

  @override
  String get appLockBiometricsBody =>
      'PIN도 언제든 쓸 수 있어요. Ferret이 시작되면 먼저 PIN을 한 번 입력해야 해요.';

  @override
  String lockUseBiometrics(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID',
        'faceId': 'Face ID',
        'hello': 'Windows Hello',
        'other': '얼굴 또는 지문',
      },
    );
    return '$_temp0 사용';
  }

  @override
  String lockBiometricsAfterStart(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'touchId': 'Touch ID를',
        'faceId': 'Face ID를',
        'hello': 'Windows Hello를',
        'other': '얼굴 또는 지문을',
      },
    );
    return 'PIN을 한 번 입력하면 $_temp0 다시 쓸 수 있어요.';
  }

  @override
  String get biometricReason => 'Ferret 잠금 해제';

  @override
  String resetAuthReason(String device) {
    return '$device의 Ferret 잠금 해제 승인';
  }

  @override
  String get resetPinTitle => '승인하려면 이 기기의 Ferret PIN을 입력하세요';

  @override
  String get resetCannotTitle => '먼저 잠금을 설정하세요';

  @override
  String resetCannotBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '태블릿',
        'other': '휴대폰',
      },
    );
    return '승인하려면 이 $_temp0에 Ferret PIN이나 자체 화면 잠금이 있어야 해요. 그래야 본인만 승인할 수 있어요.';
  }

  @override
  String get resetCannotOk => '확인';

  @override
  String resetTooOften(String device) {
    return '$device에서 Ferret PIN 재설정을 너무 자주 요청했어요. 요청은 잠시 보류돼요.';
  }

  @override
  String get appLockHelloPin => 'Windows Hello PIN도 사용할 수 있어요.';
}
