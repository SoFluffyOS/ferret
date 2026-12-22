// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'mirroring_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class MirroringLocalizationsKo extends MirroringLocalizations {
  MirroringLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '화면';

  @override
  String get showScreen => '화면 보기';

  @override
  String windowTitle(String device) {
    return '$device — 화면';
  }

  @override
  String inWindowTitle(String device) {
    return '$device의 화면이 별도 창에서 열려 있어요';
  }

  @override
  String get bringToFront => '앞으로 가져오기';

  @override
  String launcherTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 $device의 화면 보기';
  }

  @override
  String launcherBody(String device) {
    return '$device에서는 매번 물어봐요. 허용한 케이블로 연결된 경우는 예외예요.';
  }

  @override
  String get stop => '중지';

  @override
  String get cancel => '취소';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get back => '뒤로';

  @override
  String get dismiss => '닫기';

  @override
  String get fullScreen => '전체 화면';

  @override
  String get exitFullScreen => '전체 화면 종료';

  @override
  String requestingTitle(String device) {
    return '$device에 요청하는 중…';
  }

  @override
  String waitingTitle(String device) {
    return '$device에서 답해 주세요';
  }

  @override
  String waitingBody(String device) {
    return '$device에서 전체 화면 공유를 고른 다음 시작을 탭하세요.';
  }

  @override
  String startingTitle(String device) {
    return '$device에서 허용했어요';
  }

  @override
  String get startingBody => '첫 화면을 기다리는 중…';

  @override
  String screenOffTitle(String device) {
    return '$device의 화면이 꺼져 있어요';
  }

  @override
  String screenOffBody(String device) {
    return '$device의 화면을 켜면 다시 볼 수 있어요.';
  }

  @override
  String endDeniedTitle(String device) {
    return '$device에서 거부했어요';
  }

  @override
  String endDeniedBody(String device) {
    return '$device에서 누군가 취소를 탭했어요.';
  }

  @override
  String endTimedOutTitle(String device) {
    return '$device에서 응답이 없어요';
  }

  @override
  String endTimedOutBody(String device) {
    return '질문은 $device에서 1분 동안 남아 있어요. $device의 화면을 켠 다음 다시 요청하세요.';
  }

  @override
  String endBusyTitle(String device) {
    return '$device에서 이미 화면을 공유하고 있어요';
  }

  @override
  String get endBusyBody => '휴대폰은 한 번에 한 기기에만 화면을 공유해요. 다른 쪽을 먼저 중지하세요.';

  @override
  String endUnsupportedTitle(String device) {
    return '$device에서는 화면을 공유할 수 없어요';
  }

  @override
  String get endUnsupportedBody => '화면 보기에는 Ferret이 설치된 Android 휴대폰이 필요해요.';

  @override
  String endTurnedOffTitle(String device) {
    return '$device에서 화면 공유가 꺼져 있어요';
  }

  @override
  String endTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 Ferret → 설정 → 컴퓨터로 보내기를 열고 “내 컴퓨터가 이 화면 보기를 요청하도록 허용”을 켜세요. 그런 다음 $device의 Ferret에서 $_temp0 열고 요청이 허용돼 있는지 확인하세요.';
  }

  @override
  String endCannotAskTitle(String device) {
    return '$device에서 질문을 표시하지 못했어요';
  }

  @override
  String endCannotAskBody(String device) {
    return '$device에서 Ferret을 열거나 알림을 허용한 다음 다시 요청하세요.';
  }

  @override
  String endVersionTitle(String device) {
    return '$device에서 Ferret 업데이트가 필요해요';
  }

  @override
  String endVersionBody(String device) {
    return '$device에서 Ferret을 업데이트한 다음 다시 시도하세요.';
  }

  @override
  String endNoCodecTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac이',
        'windows': '이 PC가',
        'other': '이 컴퓨터가',
      },
    );
    return '$device에서 $_temp0 표시할 수 있는 화면을 보내지 못해요';
  }

  @override
  String endNoCodecBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$device에서, 그리고 $_temp0 Ferret을 업데이트한 다음 다시 시도하세요.';
  }

  @override
  String endNotConnectedTitle(String device) {
    return '$device 연결이 안 되어 있어요';
  }

  @override
  String endNotConnectedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac과',
        'windows': '이 PC와',
        'other': '이 컴퓨터와',
      },
    );
    return '$device에서 Ferret을 여세요. $_temp0 같은 Wi-Fi에 연결돼 있나요?';
  }

  @override
  String endNoAnswerTitle(String device) {
    return '$device에서 응답이 없어요';
  }

  @override
  String endNoAnswerBody(String device) {
    return '$device에서 Ferret을 연 다음 다시 시도하세요.';
  }

  @override
  String endStoppedOnPhoneTitle(String device) {
    return '$device에서 중지했어요';
  }

  @override
  String endStoppedOnPhoneBody(String device) {
    return '$device에서 누군가 중지를 탭했어요.';
  }

  @override
  String endSystemEndedTitle(String device) {
    return '$device에서 공유를 중지했어요';
  }

  @override
  String endSystemEndedBody(String device) {
    return '$device의 화면이 잠기거나 상태 표시줄에서 누군가 중지하면 Android가 공유를 멈춰요. $device의 잠금을 해제한 다음 다시 보세요.';
  }

  @override
  String endLostConnectionTitle(String device) {
    return '$device 연결이 끊겼어요';
  }

  @override
  String endLostConnectionBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac과',
        'windows': '이 PC와',
        'other': '이 컴퓨터와',
      },
    );
    return '$device의 전원이 켜져 있는지, 그리고 $_temp0 같은 Wi-Fi에 연결돼 있는지 확인하세요.';
  }

  @override
  String get endFailedTitle => '화면이 멈췄어요';

  @override
  String endFailedBody(String device) {
    return '$device에서 화면을 캡처하지 못했어요.';
  }

  @override
  String get endDecoderFailedTitle => '이 컴퓨터에서 화면을 표시하지 못했어요';

  @override
  String endDecoderFailedBody(String device) {
    return '$device에서 온 영상을 여기서 재생하지 못했어요.';
  }

  @override
  String get endDecoderMissingTitle => '이 컴퓨터는 아직 영상을 재생할 수 없어요';

  @override
  String endDecoderMissingBody(String device, String package) {
    return '$device을(를) 여기에 표시하려면 $package을(를) 설치한 다음 다시 시도하세요.';
  }

  @override
  String endDecoderMissingWindowsBody(String device) {
    return '$device을(를) 여기에 표시하려면 Windows에 Media Feature Pack이 필요해요. Windows 11: 설정 → 시스템 → 선택적 기능 → 기능 보기. Windows 10: 설정 → 앱 → 앱 및 기능 → 선택적 기능 → 기능 추가. 설치하고 PC를 다시 시작한 다음 다시 시도하세요.';
  }

  @override
  String statusPicture(String codec, int width, int height, int fps) {
    return '$codec · $width×$height · $fps fps';
  }

  @override
  String statusLatency(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String statusBitrate(String megabits) {
    return '$megabits Mbps';
  }

  @override
  String statusDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 누락',
    );
    return '$_temp0';
  }

  @override
  String get codecH264 => 'H.264';

  @override
  String get codecJpeg => 'JPEG';

  @override
  String viewingTitle(String device) {
    return '$device의 화면 보는 중';
  }

  @override
  String sharingTitle(String device) {
    return '$device에 화면 공유 중';
  }

  @override
  String sharingBody(String time) {
    return '이 화면의 모든 내용이 그쪽에 보여요. $time부터.';
  }

  @override
  String askingTitle(String device) {
    return '$device에서 이 화면을 보려고 해요';
  }

  @override
  String get askingBody => 'Android에 뜬 질문에 답하세요. 보이지 않으면 Ferret 알림을 탭하세요.';

  @override
  String auditShared(String device, String duration, String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$time · $device에서 $_temp0 화면을 $duration 동안 봤어요';
  }

  @override
  String auditViewed(String device, String duration, String time) {
    return '$time · $device의 화면을 $duration 동안 봤어요';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get noticeAskBody => '탭해서 답하기';

  @override
  String get noticeAskChannel => '화면 공유 요청';

  @override
  String get noticeSharingBody => '이 화면의 모든 내용이 그쪽에 보여요';

  @override
  String get noticeSharingChannel => '화면 공유';

  @override
  String get settingsAllow => '내 컴퓨터가 이 화면 보기를 요청하도록 허용';

  @override
  String get settingsAllowBody => 'Android가 매번 물어봐요. 허용하기 전에는 아무것도 공유되지 않아요.';

  @override
  String sharingTitleSound(String device) {
    return '$device에 화면과 소리 공유 중';
  }

  @override
  String sharingBodySound(String time) {
    return '이 화면의 모든 내용이 소리와 함께 그쪽에 보여요. $time부터.';
  }

  @override
  String get noticeSharingBodySound => '이 화면의 모든 내용이 소리와 함께 그쪽에 보여요';

  @override
  String get settingsSendSound => '소리도 보내기';

  @override
  String get settingsSendSoundBody =>
      '이 화면을 보는 컴퓨터에서 음악, 동영상, 게임 같은 휴대폰 소리도 들려요. 화면을 공유하는 동안만이고, 마이크는 절대 쓰지 않아요. 일부 앱은 이를 막아서 소리가 나지 않아요.';

  @override
  String get settingsSendSoundPermission =>
      'Android에서는 이 권한을 “오디오 녹음”이라고 부르고 마이크 아래에 둬요. Ferret은 휴대폰에서 재생되는 소리만 캡처해요.';

  @override
  String get settingsSendSoundDenied =>
      'Android에서 허용하지 않았어요. 바꾸려면 Android 앱 설정에서 Ferret을 열고 권한 → 마이크로 가세요.';

  @override
  String get settingsSendSoundUnsupported => '소리 보내기에는 Android 10 이상이 필요해요.';

  @override
  String settingsUnsupported(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서는',
        'other': '이 휴대폰에서는',
      },
    );
    return '$_temp0 화면을 캡처할 수 없어요';
  }

  @override
  String get settingsHistoryTitle => '기록';

  @override
  String get settingsHistoryEmptyShared => '이 화면을 본 기기가 아직 없어요.';

  @override
  String get clearHistory => '기록 지우기';

  @override
  String get settingsPerDevice => '컴퓨터 하나가 요청하지 못하게 하려면 홈에서 그 컴퓨터를 여세요.';

  @override
  String get summaryOff => '꺼짐';

  @override
  String get summaryAsks => '매번 물어봄';

  @override
  String get summaryCantCapture => '캡처 불가';

  @override
  String permissionAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$_temp0 화면 보기 요청';
  }

  @override
  String get permissionAskOff => '모든 컴퓨터에서 화면이 꺼져 있어요. 설정 → 컴퓨터로 보내기에서 켜세요.';

  @override
  String healthAsks(String device) {
    return '$device에서 매번 물어봐요';
  }

  @override
  String get healthTryAgainHelp => '화면 보기를 선택해서 다시 시도하세요.';

  @override
  String healthShareOff(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 꺼짐';
  }

  @override
  String get healthShareOffHelp =>
      '설정 → 컴퓨터로 보내기를 열고 “내 컴퓨터가 이 화면 보기를 요청하도록 허용”을 켜세요.';

  @override
  String healthShareBlocked(String device) {
    return '$device에 대해 꺼짐';
  }

  @override
  String healthShareBlockedHelp(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '이 페이지 아래쪽에서 $device에 대해 “$_temp0 화면 보기 요청”을 켜세요.';
  }

  @override
  String healthSharing(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '지금 $_temp0 화면을 보고 있어요';
  }

  @override
  String get healthShareAsks => '매번 물어봐요';

  @override
  String get healthViewing => '화면을 여기에 보여주는 중';

  @override
  String healthTurnedOff(String device) {
    return '$device에서 꺼짐';
  }

  @override
  String healthUnsupported(String device) {
    return '$device에서는 화면을 공유할 수 없어요';
  }

  @override
  String healthCannotAsk(String device) {
    return '$device에서 질문을 표시하지 못했어요';
  }

  @override
  String healthFailed(String device) {
    return '$device에서 화면을 캡처하지 못했어요';
  }

  @override
  String get healthDecoderFailed => '이 컴퓨터에서 화면을 표시하지 못했어요';

  @override
  String get healthDecoderMissing => '이 컴퓨터에는 먼저 영상 디코더가 필요해요';

  @override
  String get targetCable => '케이블';

  @override
  String get targetWireless => '무선 디버깅';

  @override
  String setupInstallToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에',
        'windows': '이 PC에',
        'other': '이 컴퓨터에',
      },
    );
    return '$_temp0 Android 플랫폼 도구(adb 포함)를 설치하세요. 이 페이지는 자동으로 넘어가요.';
  }

  @override
  String get setupDownloadToolTitle => 'Android 도우미 도구 받기';

  @override
  String get setupDownloadToolBody =>
      'Ferret이 Google에서 Android 플랫폼 도구(약 16 MB)를 한 번 내려받아요.';

  @override
  String get download => '다운로드';

  @override
  String get downloading => '다운로드하는 중…';

  @override
  String setupDownloadFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '다운로드가 끝나지 않았어요. $_temp0 인터넷 연결을 확인한 다음 다시 시도하세요.';
  }

  @override
  String get setupStartToolTitle => 'Android 도우미 도구 시작';

  @override
  String setupStartToolBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return 'Ferret이 $_temp0 adb를 시작할 수 없어요. Android Studio를 열거나 터미널에서 adb start-server를 실행하세요. 이 페이지는 자동으로 넘어가요.';
  }

  @override
  String setupPermissionTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0 Ferret에 허락이 필요해요';
  }

  @override
  String setupPermissionBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '$_temp0 개인정보 보호 설정의 로컬 네트워크에서 Ferret을 허용하세요.';
  }

  @override
  String get buttonBack => '뒤로';

  @override
  String get buttonHome => '홈';

  @override
  String get buttonRecents => '최근 앱';

  @override
  String get receiverAirplayTitle => 'iPhone과 iPad 화면을 여기에 표시';

  @override
  String get receiverAirplayBody =>
      '이 컴퓨터가 iPhone의 제어 센터 화면 미러링 목록에 나타나요. 무엇이든 표시하기 전에 먼저 물어봐요.';

  @override
  String get receiverOtherTitle => '다른 기기가 화면을 여기로 보내도록 허용';

  @override
  String get receiverOtherBody => '무엇이든 표시하기 전에 먼저 물어봐요.';

  @override
  String allowTitle(String device) {
    return '$device에서 화면을 여기에 표시하려고 해요';
  }

  @override
  String get allow => '표시';

  @override
  String get dontAllow => '허용 안 함';

  @override
  String get close => '닫기';

  @override
  String get showAgain => '다시 보기';

  @override
  String get askAgain => '다시 요청';

  @override
  String askAgainIn(String time) {
    return '$time 뒤에 다시 요청할 수 있어요.';
  }

  @override
  String get how => '방법';

  @override
  String get why => '왜요?';

  @override
  String get wake => '깨우기';

  @override
  String get notMine => '내 기기 아님';

  @override
  String get showIt => '표시';

  @override
  String startingCableTitle(String device) {
    return '$device 화면 표시 중…';
  }

  @override
  String waitingNothing(String device) {
    return '$device에 아무것도 안 보이나요? Ferret 알림을 여세요.';
  }

  @override
  String get waitingWhy => 'Android는 매번 물어봐요. Ferret이 건너뛸 수 없고, 건너뛰지도 않아요.';

  @override
  String timeLeft(String time) {
    return '$time 남음';
  }

  @override
  String reconnectingTitle(String device) {
    return '$device에 다시 연결하는 중…';
  }

  @override
  String lostTitle(String device) {
    return '$device 연결이 끊겼어요';
  }

  @override
  String lostBody(String device) {
    return '$device 연결이 다시 되면 이어서 표시돼요.';
  }

  @override
  String lostCableBody(String device) {
    return '$device에 케이블을 다시 연결하세요. 화면이 자동으로 이어져요.';
  }

  @override
  String notConnectedWaits(String device) {
    return '$device 연결을 기다리는 중이에요. 연결되면 자동으로 시작돼요.';
  }

  @override
  String get orDivider => '또는';

  @override
  String plugInTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에',
        'windows': '이 PC에',
        'other': '이 컴퓨터에',
      },
    );
    return '$_temp0 $device 연결하기';
  }

  @override
  String get plugInBody => '클릭하고 입력하는 것도 할 수 있어요.';

  @override
  String get buttonRotate => '회전';

  @override
  String get buttonKeyboard => '키보드';

  @override
  String get buttonScreenshot => '스크린샷';

  @override
  String screenshotSaved(String folder) {
    return '$folder에 저장했어요';
  }

  @override
  String get screenshotFailed => '스크린샷을 저장하지 못했어요.';

  @override
  String get showInFinder => 'Finder에서 보기';

  @override
  String get showInFolder => '폴더에서 보기';

  @override
  String get buttonNotifications => '알림 패널';

  @override
  String get buttonVolumeUp => '볼륨 키우기';

  @override
  String get buttonVolumeDown => '볼륨 줄이기';

  @override
  String get buttonPower => '전원';

  @override
  String get more => '더 보기';

  @override
  String tooltipWithKey(String name, String key) {
    return '$name ($key)';
  }

  @override
  String get keyRightClick => '오른쪽 클릭';

  @override
  String get keyMiddleClick => '가운데 클릭';

  @override
  String get viewOnly => '보기만 가능';

  @override
  String viewOnlyBody(String device) {
    return '$device에서는 화면만 공유하고 제어는 공유하지 않아요. 클릭하고 입력하려면 케이블을 연결하세요.';
  }

  @override
  String get viewOnlyAirplayBody => 'iPhone이나 iPad는 화면만 공유하고 제어는 공유하지 않아요.';

  @override
  String get controlWithCable => '케이블로 제어';

  @override
  String get viewOnlyToast => '보기만 가능해요.';

  @override
  String get keepToolbar => '도구 막대 계속 표시';

  @override
  String get phoneScreenOff => '휴대폰 화면 끄기';

  @override
  String get soundTitle => '소리';

  @override
  String get soundDetailHere => '여기';

  @override
  String get soundDetailThere => '휴대폰';

  @override
  String get soundDetailNone => '없음';

  @override
  String soundHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '$_temp0';
  }

  @override
  String soundThere(String device) {
    return '$device에서';
  }

  @override
  String get soundVolume => '볼륨';

  @override
  String soundMovesNote(String device) {
    return '소리가 여기서 재생되는 동안 $device에서는 소리가 나지 않아요.';
  }

  @override
  String soundCopiesNote(String device) {
    return '$device에서도 계속 재생돼요. 여기서만 들으려면 $device의 볼륨을 줄이세요. 일부 동영상 앱처럼 캡처를 막는 앱은 소리가 나지 않아요.';
  }

  @override
  String soundNextTime(String device) {
    return '$device에서 다시 허용해야 해서, 소리는 다음부터 시작돼요.';
  }

  @override
  String soundNotAllowed(String device) {
    return '$device에서 소리를 보내지 않고 있어요. 휴대폰에서 Ferret을 열고 설정 → 화면에서 “소리도 보내기”를 켜세요.';
  }

  @override
  String soundUnsupportedCable(String device) {
    return '$device에서는 소리를 보낼 수 없어요. Android 11 이상이 필요하고, 화면이 시작될 때 잠금이 해제돼 있어야 해요.';
  }

  @override
  String soundUnsupportedWifi(String device) {
    return '$device에서는 소리를 보낼 수 없어요. Android 10 이상과 최신 Ferret이 필요해요.';
  }

  @override
  String soundFailed(String device) {
    return '$device에서 소리를 캡처하지 못했어요. 중지한 다음 화면을 다시 보세요.';
  }

  @override
  String get soundNoOutput => '이 컴퓨터에서 소리를 재생하지 못했어요. 소리 출력을 확인하세요.';

  @override
  String get soundAirplay => 'AirPlay로는 아직 소리를 지원하지 않아요. 소리는 iPhone에서 나요.';

  @override
  String get soundWaiting => '소리를 기다리는 중…';

  @override
  String get qualityGood => '좋음';

  @override
  String get qualitySlow => '느림';

  @override
  String get qualityPoor => '나쁨';

  @override
  String get pictureTitle => '화질';

  @override
  String pictureTooltip(String quality) {
    return '화질: $quality';
  }

  @override
  String get presetAuto => '자동';

  @override
  String get presetAutoBody => 'Ferret이 맞춰요';

  @override
  String get presetSharp => '선명';

  @override
  String get presetSharpBody => '원본 크기';

  @override
  String get presetFast => '빠름';

  @override
  String get presetFastBody => '작지만 부드러움';

  @override
  String get presetRestarts => '바꾸면 화면이 다시 시작돼요.';

  @override
  String presetNextTime(String device) {
    return '바꾸려면 $device에서 다시 허용해야 해서, 다음부터 적용돼요.';
  }

  @override
  String get presetAirplay => '화질은 iPhone이 정해요.';

  @override
  String basicPicture(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서',
        'windows': '이 PC에서',
        'other': '이 컴퓨터에서',
      },
    );
    return '지금은 $_temp0 기본 화질로 표시해요 (초당 약 10장).';
  }

  @override
  String get details => '자세히';

  @override
  String get wayWifi => 'Wi-Fi';

  @override
  String get wayCable => '케이블';

  @override
  String get wayAirplay => 'AirPlay';

  @override
  String get noticeViaCable => '대신 케이블로 표시하고 있어요.';

  @override
  String noticeCableNoAsk(String device) {
    return '케이블 연결에서는 $device에서 매번 묻지 않아요. 내 휴대폰에서만 사용하세요.';
  }

  @override
  String noticeSlow(String device) {
    return '$device 연결이 느려요.';
  }

  @override
  String noticeSlowHelp(String device) {
    return '$device 연결이 느려요. Wi-Fi에 더 가까이 가거나 케이블을 연결하세요.';
  }

  @override
  String get useFast => '빠름 사용';

  @override
  String get textFieldHint => '입력하거나 붙여넣은 다음 Enter를 누르세요';

  @override
  String get send => '보내기';

  @override
  String replaceTitle(String current, String next) {
    return '$current 표시를 중지하고 $next 화면을 표시할까요?';
  }

  @override
  String replaceConfirm(String device) {
    return '$device 표시';
  }

  @override
  String leaveTitle(String device) {
    return '$device 표시를 중지할까요?';
  }

  @override
  String get leaveBody => '이 페이지를 나가면 양쪽 기기에서 공유가 중지돼요.';

  @override
  String get keepShowing => '계속 표시';

  @override
  String setupTitle(String device) {
    return '케이블로 $device 표시';
  }

  @override
  String get setupSubtitle => '휴대폰에 앱이 필요 없어요.';

  @override
  String stepPlug(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에',
        'windows': '이 PC에',
        'other': '이 컴퓨터에',
      },
    );
    return '휴대폰을 $_temp0 연결하세요';
  }

  @override
  String get stepDebugging => 'USB 디버깅 켜기';

  @override
  String get stepDebuggingOn => '휴대폰에서:';

  @override
  String get stepDebugging1 => '설정 → 휴대전화 정보';

  @override
  String get stepDebugging2 => '빌드 번호를 7번 탭하기';

  @override
  String get stepDebugging3 => '설정 → 시스템 → 개발자 옵션 → USB 디버깅';

  @override
  String get brandsToggle => 'Samsung, Xiaomi, 기타';

  @override
  String get brandsBody =>
      'Samsung: 빌드 번호는 휴대전화 정보 → 소프트웨어 정보에 있어요.\nXiaomi: 빌드 번호 대신 OS 버전을 탭하고, USB 디버깅(보안 설정)도 켜세요. 그러지 않으면 클릭이 동작하지 않아요.\n다른 휴대폰: 설정에서 빌드 번호를 검색하세요.';

  @override
  String get stepAllow => '휴대폰에서 허용 탭하기';

  @override
  String stepAllowNamed(String device) {
    return '$device에서 허용을 탭하세요. “이 컴퓨터에서 항상 허용”을 체크하세요.';
  }

  @override
  String get setupWaiting => '휴대폰을 기다리는 중…';

  @override
  String get setupCables => '충전만 되는 케이블이 많아요. 다른 케이블을 써 보세요.';

  @override
  String setupPrivacy(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac은',
        'windows': '이 PC는',
        'other': '이 컴퓨터는',
      },
    );
    return '허용하고 나면 $_temp0 묻지 않고 휴대폰을 보고 제어할 수 있어요. 내 휴대폰에서만 하세요.';
  }

  @override
  String get setupUnsupported => '이 컴퓨터에서는 케이블로 휴대폰을 표시할 수 없어요.';

  @override
  String airplayOn(String device) {
    return '$device에서:';
  }

  @override
  String get airplayStep1 => '제어 센터 열기 (오른쪽 위에서 아래로 쓸어내리기)';

  @override
  String get airplayStep2 => '화면 미러링 탭하기';

  @override
  String airplayStep3(String computer) {
    return '“$computer” 선택';
  }

  @override
  String airplayListeningLeft(String time) {
    return '대기 중… $time';
  }

  @override
  String setupStepNumbered(int number, String step) {
    return '$number. $step';
  }

  @override
  String get airplayNote => '보기만 가능. 소리 없음. Beta: iOS 업데이트로 동작하지 않을 수 있어요.';

  @override
  String get airplayMacTitle => 'Mac은 이미 지원해요';

  @override
  String airplayMacBody(String device) {
    return '$device에서 화면 미러링 아래의 이 Mac을 고르거나 iPhone 미러링을 사용하세요.';
  }

  @override
  String get useFerretAnyway => '그래도 Ferret 사용';

  @override
  String airplayConnecting(String device) {
    return '$device 연결 중';
  }

  @override
  String get airplayConnectingBody => '이름은 기기가 스스로 정한 거예요. 내 기기일 때만 허용하세요.';

  @override
  String airplayTimedOutTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$_temp0 고른 기기가 없어요';
  }

  @override
  String get airplayTimedOutBody => 'Ferret이 2분 동안 기다리다가 중지했어요.';

  @override
  String get listenAgain => '다시 대기';

  @override
  String viewingDetail(String time, String way) {
    return '$time부터 · $way';
  }

  @override
  String viewingAsking(String device) {
    return '$device에 요청하는 중…';
  }

  @override
  String get lookForCableTitle => '케이블로 연결된 휴대폰 찾기';

  @override
  String get lookForCableBody => 'USB 디버깅이 켜진 채 연결된 Android 휴대폰을 모두 보여줘요.';

  @override
  String get summaryCable => '케이블 찾는 중';

  @override
  String sharingReconnecting(String device) {
    return '$device 연결이 끊어졌어요. 다시 연결될 때까지 잠시 기다리는 중이에요.';
  }

  @override
  String get endStoppedHereTitle => '중지됨';

  @override
  String endStoppedHereBody(String device) {
    return '$device에서 더 이상 화면을 공유하지 않아요.';
  }

  @override
  String get allowNoticeBody => '내 기기일 때만 허용하세요.';

  @override
  String get controlAsk => '제어';

  @override
  String get controlAsking => '요청하는 중…';

  @override
  String noticeControlAsking(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac이',
        'windows': '이 PC가',
        'other': '이 컴퓨터가',
      },
    );
    return '$device에서 한 번 또는 항상을 탭하면 $_temp0 거기서 클릭하고 입력할 수 있어요.';
  }

  @override
  String noticeControlAllowed(String device) {
    return '이제 $device에서 클릭하고 입력할 수 있어요.';
  }

  @override
  String noticeControlDenied(String device) {
    return '$device에서 제어를 거부했어요. 보기는 계속 할 수 있어요.';
  }

  @override
  String noticeControlTimedOut(String device) {
    return '$device에서 응답이 없어요. 제어를 클릭해서 다시 요청하세요.';
  }

  @override
  String noticeControlStopped(String device) {
    return '$device에서 제어를 중지했어요. 보기는 계속 할 수 있어요.';
  }

  @override
  String viewOnlySetupBody(String device) {
    return 'Wi-Fi로 클릭하고 입력하려면 $device에서 Ferret 제어를 켜세요. 거기서 Ferret을 열고 설정 → 컴퓨터로 보내기로 가세요.';
  }

  @override
  String controlAskTitle(String computer, String phone) {
    return '화면을 보는 동안 $computer에서 $phone 제어를 허용할까요?';
  }

  @override
  String controlAskCardTitle(String computer, String phone) {
    return '$computer에서 $phone 제어를 허용할까요?';
  }

  @override
  String controlAskBody(String computer) {
    return '이 화면을 보는 동안 $computer에서 여기를 탭하고, 쓸어넘기고, 입력할 수 있어요. 중지하기 전까지요.';
  }

  @override
  String get controlAlways => '항상';

  @override
  String get controlOnce => '한 번';

  @override
  String get controlNo => '아니요';

  @override
  String controlledTitle(String computer) {
    return '$computer에서 제어 중';
  }

  @override
  String get controlledBody => '이 화면을 보는 동안 여기를 탭하고 입력할 수 있어요.';

  @override
  String get controlStop => '제어 중지';

  @override
  String get controlStopSharing => '공유 중지';

  @override
  String get noticeControlChannel => '컴퓨터에서 제어';

  @override
  String get settingsControlTitle => '컴퓨터에서 제어';

  @override
  String get settingsControlPowerUps =>
      '이 화면을 보는 컴퓨터가 추가 기능으로 여기를 탭하고 입력할 수 있어요. 먼저 물어봐요.';

  @override
  String get settingsControlService =>
      'Ferret 제어가 켜져 있어요. 이 화면을 보는 컴퓨터가 허락을 받은 뒤에 여기를 탭하고 입력할 수 있어요.';

  @override
  String get settingsControlOff =>
      '이 화면을 보는 컴퓨터가 여기를 탭하고 입력하게 하려면 Android 접근성 설정에서 Ferret 제어를 켜세요.';

  @override
  String get settingsControlTurnOn => 'Ferret 제어 켜기…';

  @override
  String get settingsControlTurnOnShort => '제어 켜기…';

  @override
  String get settingsControlOpen => '접근성 설정';

  @override
  String get settingsControlOpenShort => '설정 열기';

  @override
  String settingsControlAlwaysCount(int count, String here) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '컴퓨터 $count대가',
    );
    String _temp1 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿을',
        'other': '이 휴대폰을',
      },
    );
    return '$_temp0 $_temp1 묻지 않고 제어해요.';
  }

  @override
  String get settingsControlAskAgain => '매번 묻기';

  @override
  String get controlDisclosureTitle => 'Ferret 제어를 켤까요?';

  @override
  String controlDisclosureBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return 'Ferret 제어는 Android 접근성 서비스예요. 페어링한 컴퓨터가 $_temp0 탭하고, 쓸어넘기고, 뒤로와 홈을 누르고, 입력할 수 있어요.\n\n이 화면을 그 컴퓨터에 보여주고 제어를 허용했을 때만 동작해요. 그동안 중지 버튼이 있는 알림이 계속 표시돼요.\n\n입력하려면 입력 중인 텍스트 필드를 읽어요. 그 밖에는 아무것도 읽지 않고, 저장하지 않고, 어디에도 보내지 않아요.';
  }

  @override
  String get controlDisclosureSteps => '다음으로 접근성에서 Ferret 제어를 탭하고 켜세요.';

  @override
  String get controlDisclosureOpen => '설정 열기';

  @override
  String get notNow => '나중에';

  @override
  String useCamera(String device) {
    return '$device의 카메라 사용';
  }

  @override
  String get useCameraShort => '카메라 사용';

  @override
  String cameraWindowTitle(String device) {
    return '$device — 카메라';
  }

  @override
  String get cameraSavePicture => '사진 저장';

  @override
  String get cameraSwitch => '카메라 전환';

  @override
  String get cameraUseAgain => '다시 사용';

  @override
  String get cameraPictureNote => '웹캠처럼 720p, 초당 30프레임이에요.';

  @override
  String cameraWaitingBody(String device) {
    return '$device에서 한 번 또는 항상을 탭해서 카메라를 켜세요.';
  }

  @override
  String cameraWaitingNothing(String device) {
    return '$device에 아무것도 안 보이나요? 거기서 Ferret을 여세요.';
  }

  @override
  String cameraDeniedBody(String device) {
    return '$device에서 누군가 아니요를 탭했어요.';
  }

  @override
  String cameraBusyTitle(String device) {
    return '$device에서 사용 중이에요';
  }

  @override
  String get cameraBusyBody => '화면이나 카메라가 이미 다른 기기에 켜져 있어요. 먼저 그쪽을 중지하세요.';

  @override
  String cameraUnsupportedTitle(String device) {
    return '$device에서는 카메라를 공유할 수 없어요';
  }

  @override
  String get cameraUnsupportedBody =>
      '휴대폰 카메라를 쓰려면 최신 Ferret이 설치된 Android 휴대폰이 필요해요.';

  @override
  String cameraTurnedOffTitle(String device) {
    return '$device에서 카메라가 꺼져 있어요';
  }

  @override
  String cameraTurnedOffBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 Ferret → 설정 → 컴퓨터로 보내기를 열고 “내 컴퓨터가 이 카메라 사용을 요청하도록 허용”을 켜세요. 그런 다음 $device의 Ferret에서 $_temp0 열고 요청이 허용돼 있는지 확인하세요.';
  }

  @override
  String cameraCannotStartTitle(String device) {
    return '$device에서 카메라를 켜지 못했어요';
  }

  @override
  String cameraCannotStartBody(String device) {
    return '$device에서 Ferret을 열고 카메라를 허용한 다음 다시 요청하세요.';
  }

  @override
  String cameraStoppedHereBody(String device) {
    return '$device의 카메라가 꺼졌어요.';
  }

  @override
  String cameraSystemEndedTitle(String device) {
    return '$device에서 카메라를 껐어요';
  }

  @override
  String cameraSystemEndedBody(String device) {
    return 'Android가 카메라를 닫았거나 다른 앱이 가져갔어요. $device 준비가 끝나면 다시 사용하세요.';
  }

  @override
  String cameraFailedBody(String device) {
    return '$device에서 카메라를 시작하지 못했어요.';
  }

  @override
  String cameraViewingTitle(String device) {
    return '$device의 카메라 사용 중';
  }

  @override
  String cameraAuditViewed(String device, String duration, String time) {
    return '$time · $device의 카메라를 $duration 동안 사용했어요';
  }

  @override
  String cameraAuditShared(
    String device,
    String duration,
    String time,
    String here,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$time · $device에서 $_temp0 카메라를 $duration 동안 사용했어요';
  }

  @override
  String cameraLeaveTitle(String device) {
    return '$device의 카메라 사용을 중지할까요?';
  }

  @override
  String get cameraLeaveBody => '이 페이지를 나가면 카메라가 꺼져요.';

  @override
  String get cameraKeep => '계속 켜 두기';

  @override
  String cameraAskTitle(String computer) {
    return '$computer에서 카메라를 사용하려고 해요';
  }

  @override
  String get cameraAskBody => '중지하기 전까지 카메라로 보고 마이크로 들을 수 있어요.';

  @override
  String cameraOnTitle(String computer) {
    return '$computer에 카메라 켜짐';
  }

  @override
  String cameraOnBody(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿으로',
        'other': '이 휴대폰으로',
      },
    );
    return '$_temp0 보고 들을 수 있어요. $time부터.';
  }

  @override
  String cameraOnBodySilent(String time, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$_temp0 카메라로 볼 수 있어요. 마이크는 꺼져 있어요. $time부터.';
  }

  @override
  String noticeCameraBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿으로',
        'other': '이 휴대폰으로',
      },
    );
    return '$_temp0 보고 들을 수 있어요';
  }

  @override
  String noticeCameraBodySilent(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$_temp0 카메라로 볼 수 있어요';
  }

  @override
  String get noticeCameraChannel => '컴퓨터용 카메라';

  @override
  String get settingsCameraTitle => '컴퓨터용 카메라';

  @override
  String get settingsCameraAllow => '내 컴퓨터가 이 카메라 사용을 요청하도록 허용';

  @override
  String get settingsCameraAllowBody =>
      '한 번, 항상, 아니요 중에서 답해요. 카메라가 켜져 있는 동안 중지 버튼이 있는 알림이 계속 표시돼요.';

  @override
  String settingsCameraAlwaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '컴퓨터 $count대가 묻지 않고 이 카메라를 사용해요.',
    );
    return '$_temp0';
  }

  @override
  String permissionCameraAsk(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$_temp0 카메라 사용 요청';
  }

  @override
  String get permissionCameraAskOff =>
      '모든 컴퓨터에서 카메라가 꺼져 있어요. 설정 → 컴퓨터로 보내기에서 켜세요.';

  @override
  String get cameraTitle => '카메라';

  @override
  String displayUse(String device) {
    return '디스플레이로 $device 사용';
  }

  @override
  String displayStopUsing(String device) {
    return '$device 디스플레이 사용 중지';
  }

  @override
  String get displayUseShort => '디스플레이로 사용';

  @override
  String get displayStopShort => '디스플레이 중지';

  @override
  String displayAskingTitle(String device) {
    return '$device에 디스플레이가 되어 달라고 요청하는 중…';
  }

  @override
  String displayAskingBody(String device) {
    return '$device에서 허용해야 해요.';
  }

  @override
  String displayStartingTitle(String device) {
    return '$device용 디스플레이를 만드는 중…';
  }

  @override
  String displayExtendingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '$_temp0 디스플레이: $device';
  }

  @override
  String displayExtendingDetail(String time) {
    return '$time부터 · 시스템 설정 → 디스플레이에서 배치하세요';
  }

  @override
  String displayEnded(String device, String end) {
    String _temp0 = intl.Intl.selectLogic(
      end,
      {
        'declined': '$device에서 디스플레이가 되기를 거부했어요',
        'timedOut': '$device에서 응답이 없어요',
        'busy': '$device에서는 이미 다른 컴퓨터의 디스플레이로 사용 중이에요',
        'unsupported': '$device에서는 아직 디스플레이로 사용할 수 없어요. 거기서 Ferret을 업데이트하세요.',
        'notConnected': '$device 연결이 안 되어 있어요',
        'noAnswer': '$device에서 응답이 없어요',
        'cannotExtend': '이 Mac에서는 추가 디스플레이를 만들 수 없어요. macOS 12.3 이상이 필요해요.',
        'needsScreenRecording': '$device 디스플레이를 사용하려면 화면 기록에서 Ferret을 허용하세요',
        'stoppedHere': '$device 디스플레이 사용을 중지했어요',
        'stoppedThere': '$device에서 디스플레이 사용을 중지했어요',
        'lostConnection': '$device 연결이 끊겨서 디스플레이가 사라졌어요',
        'systemEnded': 'macOS에서 $device의 디스플레이를 종료했어요',
        'other': '$device의 디스플레이가 동작을 멈췄어요',
      },
    );
    return '$_temp0';
  }

  @override
  String get displayScreenRecordingBody =>
      '시스템 설정 → 개인정보 보호 및 보안 → 화면 기록. Ferret을 켠 다음 종료했다가 다시 여세요. 스위치가 흐리게 보이나요? 회사 Mac이라면 IT 팀에서 정해요.';

  @override
  String get displayOpenSettings => '설정 열기';

  @override
  String displayAllowTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'android': '이 휴대폰을',
        'tablet': '이 태블릿을',
        'other': '이 컴퓨터를',
      },
    );
    return '$device에서 $_temp0 디스플레이로 사용하려고 해요';
  }

  @override
  String get displayAllowBody => '마우스와 키보드가 그쪽 데스크톱에서도 동작해요. 내 기기일 때만 허용하세요.';

  @override
  String get displayAllow => '허용';

  @override
  String displayShowingTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac은',
        'windows': '이 PC는',
        'android': '이 휴대폰은',
        'tablet': '이 태블릿은',
        'other': '이 컴퓨터는',
      },
    );
    return '$_temp0 $device의 디스플레이예요';
  }

  @override
  String displayShowingDetail(String time) {
    return '$time부터 · Esc로 전체 화면 종료';
  }

  @override
  String displayWindowTitle(String device) {
    return '$device — 디스플레이';
  }

  @override
  String displayConnectingTitle(String device) {
    return '$device에 연결하는 중…';
  }

  @override
  String displayConnectingBody(String device) {
    return '$device에서 이 화면과 같은 크기의 디스플레이를 만들고 있어요.';
  }

  @override
  String displayBarTitle(String device) {
    return '$device의 디스플레이';
  }

  @override
  String get displayEscHint => 'Esc로 전체 화면 종료';

  @override
  String displayViewEnded(String device, String end, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'android': '이 휴대폰을',
        'tablet': '이 태블릿을',
        'other': '이 컴퓨터를',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      end,
      {
        'stoppedOnPhone': '$device에서 $_temp0 디스플레이로 사용하는 것을 중지했어요',
        'stoppedHere': '$device의 디스플레이 역할을 중지했어요',
        'lostConnection': '$device 연결이 끊겼어요',
        'noAnswer': '$device에서 디스플레이를 보내지 않았어요',
        'denied': '$device에서 제안을 철회했어요',
        'other': '$device의 디스플레이가 동작을 멈췄어요',
      },
    );
    return '$_temp1';
  }

  @override
  String displayNoInput(String device) {
    return '$device에서 아직 클릭을 받을 수 없어요. 거기서 손쉬운 사용에서 Ferret을 허용하세요.';
  }

  @override
  String get displayAllowBodyTouch => '손가락이 마우스처럼 동작해요. 내 기기일 때만 허용하세요.';

  @override
  String displayShowingSince(String time) {
    return '$time부터';
  }

  @override
  String get displayTouchHint => '탭하면 클릭 · 길게 누르면 오른쪽 클릭 · 두 손가락으로 스크롤';

  @override
  String displayHandleLabel(String device) {
    return '$device 디스플레이의 막대 표시';
  }

  @override
  String displayStopTitle(String device) {
    return '$device의 디스플레이 역할을 중지할까요?';
  }

  @override
  String displayStopBody(String device) {
    return '이 화면에 있던 창이 $device에 돌아가요.';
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
  String displayingTitle(String here, String device) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿은',
        'other': '이 휴대폰은',
      },
    );
    return '$_temp0 $device의 디스플레이예요';
  }

  @override
  String get displayingBody => '탭하면 다시 볼 수 있어요. 백그라운드에서 10분이 지나면 자동으로 중지돼요.';

  @override
  String get desktop => '데스크톱';

  @override
  String get openAppShort => '앱 열기';

  @override
  String openAppOn(String device) {
    return '$device의 앱을 창으로 열기';
  }

  @override
  String desktopWindowTitle(String device) {
    return '$device — 데스크톱';
  }

  @override
  String desktopFullScreenHint(String key) {
    return '$key로 전체 화면 종료';
  }

  @override
  String desktopSearchHint(String device) {
    return '$device의 앱 검색';
  }

  @override
  String desktopOnPhone(String device) {
    return '$device에서 열린 앱';
  }

  @override
  String get appKeepOnTop => '항상 위에 표시';

  @override
  String appMoveToPhone(String device) {
    return '$device(으)로 옮기기';
  }

  @override
  String get appOpenOwnWindow => '별도 창에서 열기';

  @override
  String get appMoveToDesktop => '데스크톱으로 옮기기';

  @override
  String get desktopFavourites => '즐겨찾기';

  @override
  String get desktopRecent => '최근';

  @override
  String get desktopAllApps => '모든 앱';

  @override
  String desktopNoResults(String query) {
    return '“$query”와 일치하는 앱이 없습니다';
  }

  @override
  String desktopScalePercent(String percent) {
    return '$percent %';
  }

  @override
  String get desktopSettings => '설정';

  @override
  String get desktopSettingsApp => '데스크톱 설정';

  @override
  String get desktopWallpaperTracks => '발자국';

  @override
  String get desktopWallpaperPaws => '발바닥';

  @override
  String get desktopWallpaperRelay => '릴레이';

  @override
  String get desktopWallpaperOled => '블랙(OLED)';

  @override
  String get desktopPhoneApps => '휴대전화 앱';

  @override
  String get desktopAppSize => '앱 크기';

  @override
  String get desktopAppSizeKeywords => '배율 확대 축소 크게 작게 글자';

  @override
  String get desktopAppSizeNote => '지금부터 여는 앱에 새 크기가 적용됩니다.';

  @override
  String get desktopPictures => '사진';

  @override
  String get desktopAddFavourite => '즐겨찾기에 추가';

  @override
  String get desktopRemoveFavourite => '즐겨찾기에서 제거';

  @override
  String desktopLoading(String device) {
    return '$device의 앱을 확인하는 중…';
  }

  @override
  String desktopNeedsCableTitle(String device) {
    return '$device 연결';
  }

  @override
  String get desktopNeedsCableBody =>
      '데스크톱은 adb로 휴대전화의 앱을 엽니다: USB 디버깅을 켠 USB 케이블, 또는 같은 Wi-Fi에서 무선 디버깅.';

  @override
  String get desktopNeedsAndroidTitle => '데스크톱에는 Android 10 이상이 필요합니다';

  @override
  String desktopNeedsAndroidBody(String device, String version) {
    return '$device은(는) Android $version입니다.';
  }

  @override
  String get desktopNoAppsTitle => '앱을 찾을 수 없습니다';

  @override
  String desktopNoAppsBody(String device) {
    return '$device의 잠금을 해제하고 다시 시도하세요.';
  }

  @override
  String desktopLimitTitle(String device) {
    return '$device은(는) 더 이상 앱을 동시에 보낼 수 없습니다';
  }

  @override
  String desktopLimitBody(String app) {
    return '$app을(를) 열려면 창 하나를 닫으세요.';
  }

  @override
  String desktopLeftBehindTitle(String app, String device) {
    return '$app이(가) $device(으)로 돌아갔어요';
  }

  @override
  String get desktopLeftBehindBody =>
      'Ferret이 앱을 앞으로 가져오지 못했어요. 휴대전화의 최근 앱에서 여세요.';

  @override
  String desktopWelcomeTitle(String device) {
    return '$device의 앱은 Dock에 있습니다';
  }

  @override
  String desktopWelcomeBody(String keys) {
    return '앱을 클릭하면 창에서 열립니다. $keys를 누르면 모든 앱을 검색할 수 있습니다.';
  }

  @override
  String get desktopWelcomeBodyNoKeys =>
      '앱을 클릭하면 창에서 열립니다. 돋보기로 모든 앱을 검색할 수 있습니다.';

  @override
  String appOpening(String app) {
    return '$app 여는 중…';
  }

  @override
  String appMoving(String app, String device) {
    return '$device에서 $app 옮기는 중…';
  }

  @override
  String appStayedTitle(String app, String device) {
    return '$app이(가) $device에 남아 있습니다';
  }

  @override
  String get appStayedBody =>
      '일부 앱은 휴대전화 자체 화면에서만 열립니다. 분할 화면이라면 해제한 뒤 다시 시도하세요.';

  @override
  String appLockedTitle(String device) {
    return '$device 잠금 해제';
  }

  @override
  String appLockedBody(String app) {
    return '잠금이 해제되면 $app이(가) 바로 여기서 열려요.';
  }

  @override
  String get endPhoneLockedBody => '잠금을 해제한 다음 다시 시도하세요.';

  @override
  String appFailedTitle(String device, String app) {
    return '$device이(가) $app을(를) 보내지 못했습니다';
  }

  @override
  String get appFailedBody => '다시 시도하거나 휴대전화를 다시 시작하세요.';

  @override
  String appDisconnectedTitle(String device) {
    return '$device이(가) 더 이상 연결되어 있지 않습니다';
  }

  @override
  String appDisconnectedBody(String app) {
    return '다시 연결한 다음 $app을(를) 다시 여세요.';
  }

  @override
  String desktopUnreachableTitle(String device) {
    return '$device의 앱을 확인할 수 없습니다';
  }

  @override
  String dropHoverTitle(String device) {
    return '놓으면 $device에 보내요';
  }

  @override
  String get dropHoverAdb => '앱(.apk)은 설치되고, 다른 파일은 다운로드에 저장돼요.';

  @override
  String get dropHoverFerret =>
      '파일은 Ferret이 받은 파일을 저장하는 곳으로 가요. 앱을 설치하려면 케이블을 연결하거나 무선 디버깅을 켜세요.';

  @override
  String filesCopying(String file, String device, int percent) {
    return '$device에 $file 복사 중… $percent%';
  }

  @override
  String filesCopyingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$device에 파일 $count개 복사 중… $percent%',
    );
    return '$_temp0';
  }

  @override
  String filesSending(String file, String device, int percent) {
    return '$device에 $file 보내는 중… $percent%';
  }

  @override
  String filesSendingCount(int count, String device, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$device에 파일 $count개 보내는 중… $percent%',
    );
    return '$_temp0';
  }

  @override
  String appCopying(String app, String device, int percent) {
    return '$device에 $app 복사 중… $percent%';
  }

  @override
  String appInstalling(String app) {
    return '$app 설치 중…';
  }

  @override
  String appInstallingOf(String app, int index, int total) {
    return '$app 설치 중($index/$total)…';
  }

  @override
  String appInstallingCheck(String app, String device) {
    return '$app 설치 중… $device에서 묻고 있을 수 있으니 확인하세요.';
  }

  @override
  String appInstalled(String app) {
    return '$app 앱을 설치했어요.';
  }

  @override
  String appUpdated(String app) {
    return '$app 앱을 업데이트했어요.';
  }

  @override
  String appsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '앱 $count개를 설치했어요.',
    );
    return '$_temp0';
  }

  @override
  String appsInstalledSome(int installed, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      installed,
      locale: localeName,
      other: '앱 $installed개를 설치했어요',
    );
    return '$_temp0. $failed개는 설치하지 못했어요.';
  }

  @override
  String appNewerThere(String device, String app) {
    return '$device에 더 새로운 버전의 $app 앱이 있어요. 그 데이터가 이 이전 버전에서는 작동하지 않을 수 있어요.';
  }

  @override
  String appOlderFailed(String app, String device) {
    return '$device에는 더 새로운 $app이(가) 그대로 남아 있어요. Android에서는 테스트 빌드만 이전 버전으로 되돌릴 수 있어요.';
  }

  @override
  String appFromSomeoneElse(String app, String device) {
    return '$device에 있는 $app 앱은 다른 곳에서 왔어요. 이 앱을 설치하려면 먼저 거기서 삭제하세요. 삭제하면 앱 데이터도 지워지니 먼저 백업하세요.';
  }

  @override
  String appNoSpace(String device, String app) {
    return '$device에 공간이 부족해 $app 앱을 설치할 수 없어요.';
  }

  @override
  String appWrongProcessor(String app, String device) {
    return '$app 앱은 $device용이 아니에요.';
  }

  @override
  String appNeedsNewerAndroid(String app) {
    return '$app 앱은 더 새로운 Android가 필요해요.';
  }

  @override
  String appInstallsBlocked(String device) {
    return '$device에서 컴퓨터를 통한 설치를 막고 있어요.';
  }

  @override
  String appCouldNotInstall(String app) {
    return '$app 앱을 설치하지 못했어요.';
  }

  @override
  String appFailureCode(String code) {
    return 'Android 응답: $code';
  }

  @override
  String filesInDownloads(String file, String device) {
    return '$file 파일이 $device의 다운로드에 있어요.';
  }

  @override
  String filesInDownloadsCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개가 $device의 다운로드에 있어요.',
    );
    return '$_temp0';
  }

  @override
  String bundleInDownloads(String extension, String device) {
    return 'Ferret은 아직 .$extension 파일을 설치할 수 없어요. 파일은 $device의 다운로드에 있어요.';
  }

  @override
  String get foldersNotYet => '폴더는 아직 보낼 수 없어요.';

  @override
  String filesCouldNotSend(String file, String device) {
    return '$device에 $file 파일을 보내지 못했어요.';
  }

  @override
  String filesCouldNotSendCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$device에 파일 $count개를 보내지 못했어요.',
    );
    return '$_temp0';
  }

  @override
  String apkInDownloads(String file, String device) {
    return '$file 파일이 $device에 있어요. 여기서 설치하려면 케이블을 연결하거나 무선 디버깅을 켜세요.';
  }

  @override
  String filesSent(String file, String device) {
    return '$device에 $file 파일을 보냈어요.';
  }

  @override
  String filesSentCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$device에 파일 $count개를 보냈어요.',
    );
    return '$_temp0';
  }

  @override
  String get installAnyway => '그래도 시도';

  @override
  String get openApp => '열기';

  @override
  String get showDetails => '자세히';

  @override
  String get showFailed => '보기';

  @override
  String get sendFile => '파일 보내기…';

  @override
  String closeAppTitle(String app) {
    return '$app을(를) 닫을까요?';
  }

  @override
  String closeAppBody(String device) {
    return '$device에서도 닫힙니다.';
  }

  @override
  String closeAppNamed(String app) {
    return '$app 닫기';
  }

  @override
  String get dontAskAgain => '다시 묻지 않기';

  @override
  String get forceStop => '강제 중지';

  @override
  String forceStopTitle(String app) {
    return '$app을(를) 강제 중지할까요?';
  }

  @override
  String forceStopBody(String device) {
    return '$device에서 하던 모든 작업이 백그라운드에서도 멈춥니다. 저장하지 않은 내용은 사라질 수 있습니다.';
  }

  @override
  String get desktopAskBeforeClosing => '앱을 닫기 전에 묻기';

  @override
  String get desktopAskBeforeClosingKeywords => '닫기 종료 중지 확인 창';

  @override
  String get desktopOpenInWindow => '창에서 열기';
}
