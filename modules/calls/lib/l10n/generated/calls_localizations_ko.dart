// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'calls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class CallsLocalizationsKo extends CallsLocalizations {
  CallsLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '통화';

  @override
  String get back => '뒤로';

  @override
  String get unknownCaller => '알 수 없는 발신자';

  @override
  String incomingOn(String device) {
    return '$device 기기로 전화 수신 중';
  }

  @override
  String callingOn(String device) {
    return '$device 기기에서 전화 거는 중';
  }

  @override
  String onCallOn(String device) {
    return '$device 기기에서 통화 중';
  }

  @override
  String onHoldOn(String device) {
    return '$device 기기에서 통화 대기 중';
  }

  @override
  String get answer => '받기';

  @override
  String get decline => '거절';

  @override
  String get hangUp => '끊기';

  @override
  String activityRinging(String caller, String device) {
    return '$caller 님이 $device 기기로 전화하는 중';
  }

  @override
  String activityOnCall(String caller) {
    return '$caller 님과 통화 중';
  }

  @override
  String activityDialing(String caller) {
    return '$caller 님에게 전화 거는 중';
  }

  @override
  String activityOnHold(String caller) {
    return '$caller 님과 통화 대기 중';
  }

  @override
  String get silence => '벨소리 끄기';

  @override
  String get silenced => '벨소리를 껐어요';

  @override
  String audioStays(String device) {
    return '지금은 통화 소리가 $device 기기에서 나와요. $device 기기나 연결된 헤드셋으로 통화하세요.';
  }

  @override
  String get outcomeNoCall => '이미 끝난 통화예요.';

  @override
  String outcomeDisabled(String device) {
    return '$device 기기에서 통화가 꺼져 있어요. $device 기기에서 Ferret → 더 활용하기 → 통화를 확인하세요.';
  }

  @override
  String outcomePermission(String device) {
    return '$device 기기에서 아직 허용하지 않았어요. $device 기기에서 Ferret → 설정 → 컴퓨터로 보내기를 열고, 통화에서 허용하세요.';
  }

  @override
  String outcomeUnsupported(String device) {
    return '$device 기기의 Android 버전에서는 지원하지 않아요.';
  }

  @override
  String get outcomeInvalidNumber => '전화번호가 올바르지 않은 것 같아요.';

  @override
  String outcomeFailed(String device) {
    return '$device 기기에서 처리하지 못했어요. $device 기기에서 직접 해 보세요.';
  }

  @override
  String outcomeUnreachable(String device) {
    return '$device 기기가 응답하지 않아요. 연결되어 있는지 확인하세요.';
  }

  @override
  String noticeIncomingBody(String device) {
    return '전화 수신 · $device';
  }

  @override
  String privateCallCover(String device) {
    return '$device 기기에서 통화';
  }

  @override
  String get noticeMissedTitle => '부재중 전화';

  @override
  String noticeMissedBody(String caller, String device) {
    return '$caller · $device';
  }

  @override
  String get callAction => '전화 걸기…';

  @override
  String dialerTitle(String device) {
    return '$device 기기에서 전화 걸기';
  }

  @override
  String get numberLabel => '전화번호';

  @override
  String get numberHint => '전화할 번호를 입력하세요';

  @override
  String get call => '전화';

  @override
  String callStarted(String device) {
    return '$device 기기에서 전화를 걸고 있어요. 지금은 통화 소리가 $device 기기에서 나와요.';
  }

  @override
  String get dialSection => '새 전화';

  @override
  String get recentCalls => '최근 통화';

  @override
  String get recentEmpty => '최근 통화가 없어요.';

  @override
  String get recentLoading => '최근 통화를 불러오는 중…';

  @override
  String logUnreachable(String device) {
    return '$device 기기가 응답하지 않아요. 연결되어 있는지 확인하세요.';
  }

  @override
  String logPermission(String device) {
    return '$device 기기에서 Ferret이 최근 통화를 읽도록 허용하지 않았어요. $device 기기에서 Ferret → 설정 → 컴퓨터로 보내기를 열고, 통화에서 통화 기록을 허용하세요.';
  }

  @override
  String logDisabled(String device) {
    return '$device 기기에서 통화가 꺼져 있어요. $device 기기에서 Ferret → 더 활용하기 → 통화를 확인하세요.';
  }

  @override
  String get retry => '다시 시도';

  @override
  String get typeIncoming => '수신';

  @override
  String get typeOutgoing => '발신';

  @override
  String get typeMissed => '부재중';

  @override
  String get typeRejected => '거절함';

  @override
  String get privateNumber => '비공개 번호';

  @override
  String get explainer => '누가 전화하는지 확인하고 컴퓨터에서 바로 받을 수 있어요.';

  @override
  String get explainerDetail =>
      'Android에서 전화, 통화 기록, 연락처 권한을 요청해요. 통화 정보는 내가 페어링한 기기로만 전달돼요. 지금은 통화 소리가 이 휴대폰에서 나와요.';

  @override
  String get turnOn => '켜기';

  @override
  String get turnOff => '끄기';

  @override
  String get setUp => '설정';

  @override
  String get fix => '해결';

  @override
  String get phoneHomePaused => '통화가 켜져 있지만 Ferret이 아직 이 휴대폰의 통화를 볼 수 없어요.';

  @override
  String get permissionOff => 'Ferret이 아직 통화를 볼 수 없어요';

  @override
  String get permissionStillOff =>
      '아직 꺼져 있어요. Android가 다시 묻지 않으니 앱 설정에서 허용하세요.';

  @override
  String get permissionHowTo => '전화 권한을 허용하면 전화가 올 때 Ferret이 컴퓨터에 알려 줄 수 있어요.';

  @override
  String get permissionHowToSettings =>
      '앱 설정에서 권한 → 전화 → 허용을 선택하세요. 통화 기록과 연락처도 똑같이 하세요.';

  @override
  String get allow => '접근 허용';

  @override
  String get allowRest => '나머지 허용';

  @override
  String get openSettings => '앱 설정 열기';

  @override
  String get openSettingsFailed =>
      '설정을 열 수 없어요. Android 설정 → 앱 → Ferret → 권한을 직접 여세요.';

  @override
  String get ready => '내 컴퓨터에서 이 휴대폰의 통화를 볼 수 있어요';

  @override
  String get capNumbers => '발신자와 최근 통화';

  @override
  String get capContacts => '이름과 사진';

  @override
  String get capAnswer => '받기, 거절, 끊기';

  @override
  String get capDial => '컴퓨터에서 전화 걸기';

  @override
  String get audioOnPhone => '지금은 통화 소리가 이 휴대폰에서 나와요.';

  @override
  String get showIncoming => '수신 전화 보기';

  @override
  String get showIncomingDetail => '휴대폰이 울리면 받기와 거절 버튼이 있는 알림을 보여 줘요.';

  @override
  String get settingsAudio =>
      '지금은 통화 소리가 휴대폰에서 나와요. Ferret이 전화를 받으면 휴대폰이나 헤드셋으로 통화하세요.';

  @override
  String healthNoAnswer(String device) {
    return '$device 기기가 응답하지 않아요';
  }

  @override
  String healthOff(String device) {
    return '$device 기기에서 꺼져 있어요';
  }

  @override
  String get healthNeedsPermission => 'Android가 Ferret의 접근을 꺼 두었어요';

  @override
  String healthLimited(String device) {
    return '통화를 보여 줘요. 받기는 $device 기기에서 하세요';
  }

  @override
  String get healthOk => '받기와 거절 가능';

  @override
  String get healthChecking => '확인하는 중…';

  @override
  String healthOffHelp(String device) {
    return '$device 기기에서 Ferret → 더 활용하기 → 통화를 확인하세요.';
  }

  @override
  String healthNeedsPermissionHelp(String device) {
    return '$device 기기에서 Ferret을 열고 해결을 탭하세요.';
  }

  @override
  String get healthLocalOffHelp => '이 휴대폰에서 설정 → 컴퓨터로 보내기 → 통화를 확인하세요.';

  @override
  String healthLocalPushFailedHelp(String device) {
    return '$device 기기에서 Ferret을 여세요. 다음 전화부터 거기에 표시돼요.';
  }

  @override
  String get settingsNeedsAccess => '접근 필요';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$device 기기에서 접근 필요';
  }

  @override
  String get healthLocalOff => '이 휴대폰에서 꺼져 있어요';

  @override
  String get healthLocalNeedsPermission => 'Android가 Ferret의 접근을 꺼 두었어요';

  @override
  String healthLocalPushFailed(String device) {
    return '마지막 통화가 $device 기기에 전달되지 않았어요';
  }

  @override
  String healthLocalOk(String device) {
    return '$device 기기에서 이 휴대폰의 통화를 볼 수 있어요';
  }

  @override
  String get callBack => '다시 전화';
}
