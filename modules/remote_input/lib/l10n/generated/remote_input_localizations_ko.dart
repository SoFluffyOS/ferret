// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'remote_input_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class RemoteInputLocalizationsKo extends RemoteInputLocalizations {
  RemoteInputLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '제어';

  @override
  String get useAsTouchpad => '제어';

  @override
  String get back => '뒤로';

  @override
  String consentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 $_temp0 제어하도록 허용할까요?';
  }

  @override
  String consentBody(String device) {
    return '$device에서는 중지하기 전까지 여기서 포인터를 움직이고, 클릭하고, 입력할 수 있어요. 그동안 계속 표시돼요.';
  }

  @override
  String get allowOnce => '한 번 허용';

  @override
  String get allowAlways => '항상 허용';

  @override
  String get dontAllow => '허용 안 함';

  @override
  String controlledBy(String device, String here) {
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
  String controlledSince(String time) {
    return '$time부터 제어 중이에요. 포인터를 움직이고 입력할 수 있어요.';
  }

  @override
  String get stop => '제어 중지';

  @override
  String activityControlling(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 $_temp0 제어하고 있어요';
  }

  @override
  String get activityStop => '중지';

  @override
  String activityControlled(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 $_temp0 제어했어요';
  }

  @override
  String activityControlledFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분 동안',
      zero: '1분 미만 동안',
    );
    return '$_temp0';
  }

  @override
  String activeNoticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$_temp0 되찾으려면 제어 중지를 탭하세요.';
  }

  @override
  String permissionTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 $_temp0 아직 제어할 수 없어요';
  }

  @override
  String permissionBody(String device) {
    return '손쉬운 사용 설정에서 Ferret을 허용한 다음, $device에서 다시 시도하세요.';
  }

  @override
  String get openSettings => '설정 열기';

  @override
  String get dismiss => '닫기';

  @override
  String auditLine(String device, int minutes, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      zero: '1분 미만',
    );
    return '$time · $device에서 $_temp0 $_temp1 동안 제어했어요';
  }

  @override
  String settingsEnabled(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '내 기기가 $_temp0 제어하도록 허용';
  }

  @override
  String get settingsEnabledBody =>
      '휴대폰이 터치패드와 키보드가 되거나, 다른 컴퓨터가 자신의 키보드와 마우스를 빌려줘요. 기기마다 먼저 물어봐요.';

  @override
  String get statusReadyQuartz => '켜짐. 손쉬운 사용 권한을 사용해요.';

  @override
  String get statusReadySendInput => '켜짐. 관리자 권한으로 실행 중인 앱은 제어할 수 없어요.';

  @override
  String get statusReadyUinput => '켜짐. 가상 입력 기기를 사용해요.';

  @override
  String get statusReadyXdotool => '켜짐. xdotool을 사용하며, X11에서만 동작해요.';

  @override
  String get statusReadyYdotool => '켜짐. ydotool을 사용해요.';

  @override
  String get statusNeedsPermission => '손쉬운 사용 권한이 꺼져 있어요';

  @override
  String get statusNeedsPermissionBody =>
      'macOS는 앱이 포인터를 움직이거나 입력하기 전에 먼저 허락을 받아요. 목록에서 Ferret을 켠 다음 돌아오세요. 스위치가 흐리게 보이나요? 회사 Mac이라면 IT 팀에서 정해요.';

  @override
  String get allowAccess => '권한 허용';

  @override
  String get statusNoLinuxBackend => '이 컴퓨터는 아직 제어할 수 없어요';

  @override
  String get statusNoLinuxBackendBody =>
      'Ferret에는 /dev/uinput 쓰기 권한이나 xdotool(X11) 또는 ydotool(Wayland)이 필요해요. 패키지 관리자로 하나를 설치한 다음 다시 확인하세요.';

  @override
  String get statusYdotoolNotRunning => 'ydotool은 설치돼 있지만 서비스가 실행 중이 아니에요';

  @override
  String get statusYdotoolNotRunningBody => 'ydotoold 서비스를 시작한 다음 다시 확인하세요.';

  @override
  String get statusFailed => '아직 확인하지 않았어요';

  @override
  String statusFailedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return 'Ferret이 $_temp0 제어해도 되는지 아직 몰라요. 다시 확인해 보세요.';
  }

  @override
  String get checkAgain => '다시 확인';

  @override
  String settingsPerDevice(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '휴대폰이나 컴퓨터 하나가 묻지 않고 $_temp0 제어하게 하려면 홈에서 그 기기를 여세요.';
  }

  @override
  String get settingsHostTitle => '포인터와 키보드';

  @override
  String get settingsTouchpadTitle => '터치패드';

  @override
  String get summaryOn => '켜짐';

  @override
  String get summaryOff => '꺼짐';

  @override
  String get summaryNeedsAccess => '권한 필요';

  @override
  String get summaryUnavailable => '아직 사용할 수 없음';

  @override
  String permissionAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '묻지 않고 $_temp0 제어';
  }

  @override
  String get permissionAlwaysDetail => '이 경우에도 제어 중지와 함께 내내 표시돼요.';

  @override
  String get permissionAlwaysOff => '제어가 꺼져 있어요. 설정 → 제어에서 켜세요.';

  @override
  String get settingsHistoryTitle => '제어한 기기';

  @override
  String settingsHistoryEmpty(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$_temp0 제어한 기기가 아직 없어요.';
  }

  @override
  String get clearHistory => '기록 지우기';

  @override
  String get settingsSpeed => '터치패드 속도';

  @override
  String get settingsSpeedBody => '손가락을 같은 만큼 움직였을 때 포인터가 움직이는 거리예요.';

  @override
  String get settingsNaturalScroll => '자연스러운 스크롤';

  @override
  String get settingsNaturalScrollBody =>
      '두 손가락을 위로 움직이면 아래로 스크롤돼요. 휴대폰 화면처럼요.';

  @override
  String requesting(String device) {
    return '$device에 요청하는 중…';
  }

  @override
  String waitingTitle(String device) {
    return '$device의 응답을 기다리는 중';
  }

  @override
  String waitingBody(String device) {
    return '$device에서 한 번 허용을 클릭하세요. 항상 허용을 고르면 다시 묻지 않아요.';
  }

  @override
  String get cancel => '취소';

  @override
  String get touchpadHint =>
      '손가락 하나로 움직여요. 탭하면 클릭, 길게 누르면 오른쪽 클릭이에요. 두 손가락으로 스크롤해요. 탭한 다음 밀면 드래그해요.';

  @override
  String get leftButton => '왼쪽 클릭';

  @override
  String get rightButton => '오른쪽 클릭';

  @override
  String get keyboardHint => '여기에 입력';

  @override
  String get showKeyboard => '키보드';

  @override
  String get hideKeyboard => '키보드 숨기기';

  @override
  String get keyEscape => 'Esc';

  @override
  String get keyTab => 'Tab';

  @override
  String get keyEnter => 'Enter';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => '왼쪽';

  @override
  String get keyRight => '오른쪽';

  @override
  String get keyUp => '위';

  @override
  String get keyDown => '아래';

  @override
  String get mediaPrevious => '이전';

  @override
  String get mediaPlayPause => '재생 또는 일시 정지';

  @override
  String get mediaNext => '다음';

  @override
  String get volumeDown => '볼륨 줄이기';

  @override
  String get volumeMute => '음소거';

  @override
  String get volumeUp => '볼륨 키우기';

  @override
  String get modShift => 'Shift';

  @override
  String get modControl => 'Ctrl';

  @override
  String get modAlt => 'Alt';

  @override
  String get modAltMac => 'Option';

  @override
  String get modMeta => 'Win';

  @override
  String get modMetaMac => 'Cmd';

  @override
  String get modMetaLinux => 'Super';

  @override
  String deniedDenied(String device) {
    return '$device에서 거부했어요.';
  }

  @override
  String deniedTimeout(String device) {
    return '$device에서 응답이 없었어요.';
  }

  @override
  String deniedBusy(String device) {
    return '$device 기기는 지금 다른 기기가 제어하고 있어요.';
  }

  @override
  String deniedNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device에서 먼저 손쉬운 사용 권한이 필요해요. $device에서 Ferret을 열고 허용하세요.',
        'linux':
            '$device에서 먼저 /dev/uinput 쓰기 권한이나 xdotool 또는 ydotool이 필요해요. $device에서 Ferret → 설정 → 제어를 열어 필요한 것을 확인하세요.',
        'other':
            '$device에서 먼저 포인터를 움직이고 입력할 권한이 필요해요. $device에서 Ferret → 설정 → 제어를 열고 권한 허용을 클릭하세요.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedUnsupported(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'linux':
            '$device에서 아직 제어를 사용할 수 없어요. /dev/uinput 쓰기 권한이나 xdotool 또는 ydotool이 필요해요. $device에서 Ferret → 설정 → 제어를 열어 확인하세요.',
        'other':
            '$device에서 아직 제어를 사용할 수 없어요. $device에서 Ferret → 설정 → 제어를 열어 이유를 확인하세요.',
      },
    );
    return '$_temp0';
  }

  @override
  String deniedTurnedOff(String device) {
    return '$device에서 제어가 꺼져 있어요. $device에서 Ferret → 설정 → 제어를 열고 켜세요.';
  }

  @override
  String deniedVersion(String device) {
    return '$device에서 이전 버전의 Ferret을 쓰고 있어요. $device에서 Ferret을 업데이트한 다음 다시 시도하세요.';
  }

  @override
  String stoppedOnHost(String device) {
    return '$device에서 중지했어요.';
  }

  @override
  String get stoppedIdle => '한동안 입력이 없어서 중지했어요.';

  @override
  String stoppedRevoked(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$device에서 $_temp0 제어를 더 이상 허용하지 않아요.';
  }

  @override
  String stoppedFailed(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac':
            '$device에서 더 이상 포인터를 움직이거나 입력할 수 없어요. $device에서 손쉬운 사용 권한을 확인하세요.',
        'linux':
            '$device에서 더 이상 포인터를 움직이거나 입력할 수 없어요. $device에서 Ferret → 설정 → 제어를 열고 /dev/uinput, xdotool 또는 ydotool을 확인하세요.',
        'other':
            '$device에서 더 이상 포인터를 움직이거나 입력할 수 없어요. $device에서 Ferret → 설정 → 제어를 열어 이유를 확인하세요.',
      },
    );
    return '$_temp0';
  }

  @override
  String lostConnection(String device) {
    return '$device 연결이 끊겼어요.';
  }

  @override
  String unreachable(String device) {
    return '$device에서 응답이 없어요. $device에서 Ferret을 여세요.';
  }

  @override
  String get tryAgain => '다시 시도';

  @override
  String healthAsksFirst(String device) {
    return '먼저 $device에서 물어봐요';
  }

  @override
  String healthAlways(String device) {
    return '$device에서 묻지 않고 허용됨';
  }

  @override
  String healthControlling(String device) {
    return '지금 $device 제어 중';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '$device에서 Ferret → 설정 → 제어를 열고 권한 허용을 클릭하세요.';
  }

  @override
  String healthUnsupportedHelp(String device) {
    return '$device에서 Ferret → 설정 → 제어를 열어 필요한 것을 확인하세요.';
  }

  @override
  String healthTurnedOffHelp(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 Ferret → 설정 → 제어를 열고 “내 기기가 $_temp0 제어하도록 허용”을 켜세요.';
  }

  @override
  String healthVersion(String device) {
    return '$device에서 Ferret 업데이트 필요';
  }

  @override
  String healthVersionHelp(String device) {
    return '$device에서 Ferret을 업데이트하세요.';
  }

  @override
  String healthNotAnswering(String device) {
    return '지난번에 $device에서 응답이 없었어요';
  }

  @override
  String healthNotAnsweringHelp(String device) {
    return '$device에서 Ferret을 여세요.';
  }

  @override
  String healthHostAsks(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$_temp0 제어하기 전에 물어봐요';
  }

  @override
  String healthHostAlways(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '묻지 않고 $_temp0 제어할 수 있어요';
  }

  @override
  String healthHostControlling(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '지금 $_temp0 제어 중';
  }

  @override
  String healthHostOff(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 꺼짐';
  }

  @override
  String healthHostOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '설정 → 제어를 열고 “내 기기가 $_temp0 제어하도록 허용”을 켜세요.';
  }

  @override
  String healthHostNeedsAccess(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac에서 손쉬운 사용 권한 필요',
        'windows': '이 PC에서 권한 필요',
        'other': '이 컴퓨터에서 권한 필요',
      },
    );
    return '$_temp0';
  }

  @override
  String get healthHostNeedsAccessHelp => '설정 → 제어를 열고 권한 허용을 클릭하세요.';

  @override
  String get healthHostUnavailable => '아직 제어할 수 없어요';

  @override
  String get healthHostUnavailableHelp => '설정 → 제어를 열어 필요한 것을 확인하세요.';

  @override
  String healthNeedsPermission(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '$device에서 손쉬운 사용 권한 필요',
        'linux': '$device에서 uinput, xdotool 또는 ydotool 필요',
        'other': '$device에서 권한 필요',
      },
    );
    return '$_temp0';
  }

  @override
  String healthUnsupported(String device) {
    return '$device에서는 제어할 수 없어요';
  }

  @override
  String healthTurnedOff(String device) {
    return '$device에서 꺼짐';
  }

  @override
  String lockConsentTitle(String device, String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 $_temp0 잠그도록 허용할까요?';
  }

  @override
  String lockConsentBody(String device) {
    return '$device에서 지금 화면을 잠그려고 해요. 항상 허용하면 다음부터는 바로 잠겨요.';
  }

  @override
  String lockDevice(String device) {
    return '$device 잠금';
  }

  @override
  String get lockShort => '잠금';

  @override
  String lockAsking(String device) {
    return '$device 잠그는 중…';
  }

  @override
  String lockAskingDetail(String device) {
    return '물어보면 $device에서 답하세요.';
  }

  @override
  String lockLocked(String device) {
    return '$device 잠금 완료';
  }

  @override
  String lockDenied(String device) {
    return '$device에서 잠금을 거부했어요';
  }

  @override
  String lockTimedOut(String device) {
    return '$device에서 응답이 없어요';
  }

  @override
  String get lockTimedOutDetail => '제때 허용하지 않았거나 오프라인 상태예요.';

  @override
  String lockBusy(String device) {
    return '$device에서 다른 기기의 요청을 처리하고 있어요';
  }

  @override
  String lockTurnedOff(String device) {
    return '$device에서 제어가 꺼져 있어요';
  }

  @override
  String get lockTurnedOffDetail => '그 기기에서 설정 → 제어를 열고 켜세요.';

  @override
  String lockFailed(String device) {
    return '$device에서 잠그지 못했어요';
  }

  @override
  String permissionLock(String host) {
    String _temp0 = intl.Intl.selectLogic(
      host,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '묻지 않고 $_temp0 잠금';
  }

  @override
  String get permissionLockDetail => '휴대폰에서 잠글 때 여기서는 묻지 않아요.';

  @override
  String presentOn(String device) {
    return '$device에서 발표';
  }

  @override
  String get presentShort => '발표';

  @override
  String get presentTitle => '발표';

  @override
  String get presentNext => '다음';

  @override
  String get presentPrevious => '이전';

  @override
  String get presentBlackScreen => '검은 화면';

  @override
  String get presentShowSlides => '슬라이드 보기';

  @override
  String get presentTimerHint => '첫 슬라이드부터 타이머가 시작돼요';

  @override
  String get presentRestartTimer => '시간을 탭하면 다시 시작해요';

  @override
  String get presentWorksWith =>
      'PowerPoint, Keynote, Google Slides, PDF를 전체 화면에서 프레젠테이션 리모컨처럼 넘길 수 있어요.';

  @override
  String screenConsentTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device의 키보드와 마우스로 $_temp0 사용하도록 허용할까요?';
  }

  @override
  String screenConsentBody(String device) {
    return '$device에서 전환하면, 중지하기 전까지 그 키보드와 마우스로 여기서 포인터를 움직이고, 클릭하고, 입력해요. 그동안 계속 표시돼요.';
  }

  @override
  String get settingsScreenTitle => '키보드와 마우스 하나로';

  @override
  String get shortcutScreenNext => '다음 컴퓨터로 키보드와 마우스 보내기';

  @override
  String shortcutScreenHome(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac으로',
        'windows': '이 PC로',
        'other': '이 컴퓨터로',
      },
    );
    return '키보드와 마우스를 $_temp0 되돌리기';
  }

  @override
  String settingsScreenSwitch(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '다른 컴퓨터에서 $_temp0 키보드와 마우스 사용';
  }

  @override
  String settingsScreenSwitchBody(String next, String home) {
    return '$next 키는 연결된 다음 컴퓨터로 보내고, $home 키는 다시 가져와요. 컴퓨터마다 처음에 한 번 물어봐요.';
  }

  @override
  String get settingsScreenSwapMac => 'PC나 Linux 컴퓨터에서는 ⌘가 Ctrl이 돼요';

  @override
  String get settingsScreenSwapPc => 'Mac에서는 Ctrl이 ⌘가 돼요';

  @override
  String get settingsScreenSwapBody =>
      '양쪽에서 복사와 붙여넣기가 똑같이 동작해요. macOS 설정에서 Ctrl과 ⌘를 이미 바꿨다면 끄세요.';

  @override
  String settingsScreenNext(String names, String next) {
    return '켜짐. $next 키를 누르면 $names 순서로 이동해요.';
  }

  @override
  String get settingsScreenNoTarget =>
      '켜짐. 아직 전환할 컴퓨터가 없어요. 다른 컴퓨터에서 Ferret을 여세요.';

  @override
  String get settingsScreenAccess => '입력 모니터링과 손쉬운 사용 권한이 필요해요';

  @override
  String settingsScreenAccessBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '키보드와 포인터가 다른 컴퓨터에 있는 동안 Ferret이 $_temp0 키와 포인터를 붙잡아 두려면 필요해요. 둘 다 허용했는데도 계속 보이면 Ferret을 종료했다가 다시 여세요.';
  }

  @override
  String settingsScreenKeysTaken(String next, String home) {
    return '다른 앱이 $next 또는 $home 키를 사용하고 있어서 Ferret에 전달되지 않아요.';
  }

  @override
  String healthScreenKeys(String next, String home) {
    return '$next 다음 컴퓨터로, $home 여기로 되돌리기';
  }

  @override
  String healthScreenKeysHelp(
    String here,
    String device,
    String next,
    String home,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에서 $next 키를 누르면 이름순으로 연결된 다음 컴퓨터에 키보드와 마우스를 보내요. $device에 도착할 때까지 계속 누르세요. $home 키는 다시 가져와요. $device에서 처음에 한 번 물어봐요.';
  }

  @override
  String healthScreenOffHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '설정 → 제어를 열고 “다른 컴퓨터에서 $_temp0 키보드와 마우스 사용”을 켜세요.';
  }

  @override
  String activityScreenAway(String device) {
    return '$device에서 키보드와 마우스 사용 중';
  }

  @override
  String activityScreenAwayDetail(String home) {
    return '$home 키로 다시 가져와요';
  }

  @override
  String activityScreenAsking(String device) {
    return '$device에서 키보드와 마우스를 허용하기를 기다리는 중';
  }

  @override
  String get screenBringBack => '되돌리기';

  @override
  String get screenNoComputer => '전환할 컴퓨터가 없어요';

  @override
  String get screenNoComputerBody => '먼저 Ferret으로 Mac, PC 또는 Linux 컴퓨터를 연결하세요.';

  @override
  String get screenNeedsAccess => 'Ferret에 권한 두 가지가 필요해요';

  @override
  String get screenNeedsAccessBody =>
      '시스템 설정 → 개인정보 보호 및 보안에서 입력 모니터링과 손쉬운 사용을 허용한 다음, ⌃⌥→ 키를 다시 누르세요. 스위치가 흐리게 보이나요? 회사 Mac이라면 IT 팀에서 정해요.';

  @override
  String get settingsScreenAccessLinux => '키보드와 마우스를 읽을 수 있어야 해요';

  @override
  String get settingsScreenAccessLinuxBody =>
      'Ferret은 /dev/input에서 읽기 때문에 input 그룹이 필요해요. 터미널에서 sudo usermod -aG input \$USER를 실행한 뒤 로그아웃했다가 다시 로그인하세요.';

  @override
  String get screenNeedsAccessLinux => 'Ferret이 키보드와 마우스를 읽을 수 없어요';

  @override
  String screenNeedsAccessLinuxBody(String next) {
    return '터미널에서 sudo usermod -aG input \$USER를 실행하고 로그아웃했다가 다시 로그인한 뒤 $next를 다시 누르세요.';
  }

  @override
  String get screenSecureInput => '암호 입력란이 열려 있어요';

  @override
  String screenSecureInputBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에',
        'windows': '이 PC에',
        'other': '이 컴퓨터에',
      },
    );
    return '입력을 마치거나 닫은 다음 ⌃⌥→ 키를 다시 누르세요. 열려 있는 동안 macOS가 입력 내용을 Ferret에 숨기기 때문에 키가 $_temp0 그대로 남아요.';
  }

  @override
  String screenSecureInputApp(String app) {
    return '$app 앱이 키를 붙잡고 있어요';
  }

  @override
  String screenSecureInputAppBody(String app) {
    return '$app 앱을 종료하거나 암호 입력란을 닫은 다음 ⌃⌥→ 키를 다시 누르세요. 이 앱이 macOS 보안 입력을 켜 두어서 입력 내용이 Ferret에 보이지 않아요.';
  }

  @override
  String screenCaptureFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '$_temp0 키보드와 마우스를 붙잡지 못했어요';
  }

  @override
  String screenBackHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에',
        'windows': '이 PC에',
        'other': '이 컴퓨터에',
      },
    );
    return '키보드와 마우스가 다시 $_temp0 있어요.';
  }

  @override
  String screenDenied(String device) {
    return '$device에서 키보드와 마우스를 받지 않았어요';
  }

  @override
  String screenLost(String device) {
    return '$device 연결이 끊겼어요';
  }

  @override
  String screenStopped(String device) {
    return '$device에서 중지했어요';
  }

  @override
  String get beta => 'Beta';

  @override
  String get betaTooltip => '테스트에서는 잘 동작하지만 아직 실제 기기에서 충분히 확인하지 못했어요';

  @override
  String inBeta(String text) {
    return '$text (Beta)';
  }

  @override
  String controlWithTouchpad(String device) {
    return '터치패드와 키보드로 $device 제어';
  }
}
