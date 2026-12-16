// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class NotificationsLocalizationsKo extends NotificationsLocalizations {
  NotificationsLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '알림';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$_temp0 알림을 컴퓨터에서 보여줘요. 모든 앱의 알림이 오고, 원하지 않는 앱은 끌 수 있어요.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$_temp0 알림을 컴퓨터에서 확인하세요.';
  }

  @override
  String get explainerDetail => '새 알림만 보여줘요. 알림은 인터넷을 거치지 않고 컴퓨터로 바로 가요.';

  @override
  String get turnOn => '켜기';

  @override
  String get turnOff => '끄기';

  @override
  String get accessOn => '알림 접근이 켜져 있어요';

  @override
  String get accessOff => '알림 접근이 꺼져 있어요';

  @override
  String get accessStillOff => '아직 꺼져 있어요. 알림 접근 화면에서 Ferret을 켠 다음 돌아오세요.';

  @override
  String get accessHowTo => '다음 화면에서 Ferret을 켠 다음 여기로 돌아오세요.';

  @override
  String get openAccessSettings => '알림 접근 열기';

  @override
  String get openAccessShort => '설정 열기';

  @override
  String get openSettingsFailed => '설정을 열 수 없어요. 설정 → 알림 → 알림 접근을 직접 여세요.';

  @override
  String get restrictedTitle => 'Android에서 이 설정을 막았어요';

  @override
  String get restrictedBody => '앱 스토어 밖에서 설치한 앱은 Android가 막아요. 한 번만 허용하면 돼요.';

  @override
  String get restrictedStepOne => '앱 정보를 여세요.';

  @override
  String get restrictedStepTwo => '오른쪽 위의 ⋮를 탭한 다음 제한된 설정 허용을 탭하세요.';

  @override
  String get restrictedStepThree => '돌아와서 알림 접근을 다시 여세요.';

  @override
  String get openAppInfo => '앱 정보 열기';

  @override
  String get skipWhileUsing => '휴대폰을 쓰는 동안 일시 중지';

  @override
  String get skipWhileUsingDetail =>
      '화면이 켜져 있고 잠금이 풀려 있으면 휴대폰에서 이미 알림을 볼 수 있어요.';

  @override
  String get chooseApps => '앱 선택';

  @override
  String get appsAll => '모든 앱';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 제외한 모든 앱',
      zero: '모든 앱',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '앱 $count개',
      zero: '선택한 앱 없음',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => '모든 앱';

  @override
  String get filterAllDetail => '모든 앱의 알림이 컴퓨터로 와요.';

  @override
  String get filterAllExcept => '일부 앱 제외…';

  @override
  String get filterAllExceptDetail => '시끄러운 앱 몇 개를 꺼 두세요.';

  @override
  String get filterOnly => '선택한 앱만…';

  @override
  String get filterOnlyDetail => '원하는 앱 몇 개만 고르세요.';

  @override
  String get filterBuiltIn =>
      'Ferret 자체 알림, 음악 제어, 무음 알림과 진행 중인 알림은 항상 휴대폰에만 남아요.';

  @override
  String get appPickerMuteHint => '컴퓨터에서 받고 싶지 않은 앱은 끄세요.';

  @override
  String get appPickerOnlyHint => '컴퓨터에서 받고 싶은 앱을 켜세요.';

  @override
  String get appPickerApps => '앱, 최근 순';

  @override
  String get selectAll => '모두 선택';

  @override
  String get selectNone => '모두 선택 해제';

  @override
  String get appPickerTitle => '앱 선택';

  @override
  String get appPickerSearch => '앱 검색';

  @override
  String get appPickerLoading => '앱을 가져오는 중…';

  @override
  String get appPickerEmpty => '일치하는 앱이 없어요.';

  @override
  String appPickerFailed(String device) {
    return '$device 기기에서 앱을 가져오지 못했어요. 연결되어 있는지 확인하세요.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return '$device 기기에 변경 사항을 저장하지 못했어요.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿',
        'other': '이 휴대폰',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => '다시 시도';

  @override
  String get back => '뒤로';

  @override
  String get noPhone => 'Android 휴대폰을 연결하면 여기서 휴대폰 알림을 볼 수 있어요.';

  @override
  String phoneMirroring(String apps) {
    return '켜짐 · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return '$device 기기에서 꺼져 있어요';
  }

  @override
  String get phoneAccessOff => 'Android가 Ferret의 접근을 꺼 두었어요';

  @override
  String get phoneChecking => '확인하는 중…';

  @override
  String phoneUnreachable(String device) {
    return '$device 기기가 응답하지 않아요';
  }

  @override
  String get homeEmpty => '아직 알림이 없어요. 휴대폰의 새 알림이 여기에 나타나요.';

  @override
  String homeEmptyFrom(String device) {
    return '아직 알림이 없어요. $device 기기의 새 알림이 여기에 나타나요.';
  }

  @override
  String get clearAll => '모두 지우기';

  @override
  String get reply => '답장';

  @override
  String get dismiss => '닫기';

  @override
  String get offline => '오프라인';

  @override
  String whileAway(int count) {
    return '자리를 비운 동안 알림 $count개';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    return '자리를 비운 동안 알림 $count개, 출처: $apps';
  }

  @override
  String get replyFailedTitle => '답장을 보내지 못했어요';

  @override
  String replyFailedBody(String device) {
    return '$device 기기가 오프라인이거나 알림이 사라졌어요. $device 기기에서 답장하세요.';
  }

  @override
  String get setUp => '설정';

  @override
  String get fix => '해결';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 알림 접근이 꺼져 있어서 컴퓨터로 알림이 가지 않아요.';
  }

  @override
  String homeTurnOn(String device) {
    return '$device 기기의 알림을 여기서 보려면 $device 기기에서 알림을 켜세요.';
  }

  @override
  String homeOffline(String device) {
    return '$device 기기가 오프라인이에요. 다시 연결되면 알림이 여기에 나타나요.';
  }

  @override
  String homeAccessOff(String device) {
    return '$device 기기에서 Android가 Ferret의 접근을 꺼 두었어요. $device 기기에서 Ferret을 열고 해결을 탭하세요.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device 기기가 응답하지 않아요. $device 기기에서 Ferret을 여세요.';
  }

  @override
  String howTitle(String device) {
    return '$device 기기에서 알림 켜기';
  }

  @override
  String howBody(String device) {
    return '$device 기기에서 Ferret → 더 활용하기 → 알림을 여세요. Ferret이 알림 접근을 요청하고, 그 뒤로 모든 앱의 알림이 여기에 나타나요.';
  }

  @override
  String get how => '방법 보기';

  @override
  String get ok => '확인';

  @override
  String get settingsNeedsAccess => '접근 필요';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$device 기기에서 접근 필요';
  }

  @override
  String get settingsPerPhone =>
      '바꾸지 않으면 모든 앱의 알림이 와요. 앱을 끄거나 휴대폰을 여기에 표시하지 않으려면 홈에서 휴대폰을 여세요.';

  @override
  String get permissionShow => '이 기기의 알림을 여기서 보기';

  @override
  String get permissionHold => '사용 중에는 알림 보류';

  @override
  String get actionChooseApps => '알림을 받을 앱 선택';

  @override
  String get actionChooseAppsShort => '앱 선택';

  @override
  String get healthHiddenHere => '여기서 꺼져 있어요';

  @override
  String get healthHiddenHelp => '아래에서 “이 기기의 알림을 여기서 보기”를 켜세요.';

  @override
  String healthAccessHelp(String device) {
    return '$device 기기에서 Ferret을 열고 해결을 탭하세요.';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 꺼져 있어요';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 설정 → 컴퓨터로 보내기 → 알림을 확인하세요.';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    return '$device 기기에서 온 알림 $count개';
  }

  @override
  String privateCover(String device) {
    return '$device 기기에서 온 새 알림';
  }

  @override
  String get hideCodes => '일회용 코드 숨기기';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에만',
        'other': '이 휴대폰에만',
      },
    );
    return '로그인, 은행, 배송 코드는 $_temp0 남아요. 컴퓨터에는 앱 이름과 “코드 숨김”만 표시돼요.';
  }

  @override
  String get codeHidden => '코드 숨김. 휴대폰에서 확인하세요.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: '$apps 외 앱 $others개의 알림이 더 있어요.',
      zero: '$apps의 알림이 더 있어요.',
    );
    return '$_temp0 Ferret에서 조용히 보관했어요.';
  }

  @override
  String get replyHint => '답장 입력';

  @override
  String get replySent => '보냄';
}
