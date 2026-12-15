// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'power_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class PowerLocalizationsKo extends PowerLocalizations {
  PowerLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '추가 기능';

  @override
  String get back => '뒤로';

  @override
  String get settingsUnsupported =>
      '추가 기능은 Android 휴대폰에서 쓸 수 있는 기능이에요. 여기서는 설정할 것이 없어요.';

  @override
  String get settingsSummaryStandard =>
      'Ferret은 일반 앱으로 실행돼요. Shizuku나 루트가 있으면 백그라운드에서도 클립보드를 보낼 수 있어요.';

  @override
  String get settingsSummaryShizuku =>
      'Shizuku가 켜져 있어요. Ferret이 백그라운드에서 클립보드를 보낼 수 있어요.';

  @override
  String get settingsSummaryRoot =>
      '루트가 켜져 있어요. 다시 시작한 뒤에도 Ferret이 백그라운드에서 클립보드를 보낼 수 있어요.';

  @override
  String get settingsOpen => '추가 기능 열기';

  @override
  String get settingsShortStandard => '꺼짐';

  @override
  String get settingsShortShizuku => 'Shizuku 켜짐';

  @override
  String get settingsShortRoot => '루트 켜짐';

  @override
  String ladderTitle(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 Ferret이 할 수 있는 일';
  }

  @override
  String get rungBasic => '기본';

  @override
  String get rungNotifications => '+ 알림';

  @override
  String get rungMessagesAndCalls => '+ 메시지 및 통화';

  @override
  String get rungShizuku => '+ Shizuku';

  @override
  String get rungRoot => '+ 루트';

  @override
  String get rungOn => '켜짐';

  @override
  String get rungOff => '아직 꺼짐';

  @override
  String get perkFiles => '파일 보내기와 받기';

  @override
  String get perkClipboardTap => '한 번 탭해서 클립보드 보내기';

  @override
  String get perkHandoff => '다른 기기에서 페이지 이어서 보기';

  @override
  String get perkMedia => '재생 중인 미디어 제어';

  @override
  String get perkFind => '잃어버린 기기 벨 울리기';

  @override
  String perkNotifications(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '다른 기기에서 $_temp0 알림 보기';
  }

  @override
  String get perkReplies => '알림에 답장하고 그 기기에서 닫기';

  @override
  String get perkMessages => '컴퓨터에서 문자 메시지 읽고 답장하기';

  @override
  String get perkCalls => '누가 전화하는지 확인하고 받거나 거절하기';

  @override
  String get perkClipboardBackground => '복사한 내용을 백그라운드에서도 알아서 보내기';

  @override
  String get perkOneTapSetup => '한 번 탭해서 알림 접근과 백그라운드 실행 켜기';

  @override
  String get perkSameAsShizuku => 'Shizuku로 되는 기능 전부';

  @override
  String get perkSurvivesRestart => '휴대폰을 다시 시작한 뒤에도 계속 작동';

  @override
  String get notificationsOpenSettings => '알림 접근 열기';

  @override
  String get notificationsOpenShort => '설정 열기';

  @override
  String get notificationsTurnOnNow => '지금 켜기';

  @override
  String get notificationsRestricted =>
      'Android에서 설정이 제한되어 있다고 하면 앱 정보를 열고 점 세 개를 탭한 다음 제한된 설정 허용을 선택하세요. 그런 다음 다시 시도하세요.';

  @override
  String get appInfo => '앱 정보';

  @override
  String get messagesHint =>
      '메시지나 통화를 켜면 Ferret이 이 권한을 요청해요. 실수로 거절했나요? 앱 정보에서 바꿀 수 있어요.';

  @override
  String get shizukuTitle => 'Shizuku 설정';

  @override
  String get shizukuIntro =>
      'Shizuku는 무료 오픈소스 앱이에요. 휴대폰을 루팅하지 않고도 Ferret이 Android에서 시스템만 쓸 수 있는 몇 가지 기능을 사용할 수 있게 해줘요.';

  @override
  String get stepInstallTitle => '1. Shizuku 설치';

  @override
  String get stepInstallBody => '웹사이트에서 받으세요. F-Droid에도 있어요.';

  @override
  String get stepInstallButton => 'Shizuku 받기';

  @override
  String get stepStartTitle => '2. Shizuku 시작';

  @override
  String get stepStartBody =>
      'Shizuku를 열고 시작 단계를 따른 다음 여기로 돌아오세요. 돌아오면 Ferret이 다시 확인해요.';

  @override
  String get stepStartButton => 'Shizuku 열기';

  @override
  String get stepAllowTitle => '3. Ferret 허용';

  @override
  String get stepAllowBody => 'Shizuku가 Ferret의 사용을 허용할지 물어봐요. 항상 허용을 선택하세요.';

  @override
  String get stepAllowButton => 'Ferret 허용';

  @override
  String get shizukuOn => 'Shizuku가 켜져 있어요.';

  @override
  String get shizukuOnBody =>
      '다음으로 설정 → 클립보드에서 백그라운드에서 자동으로 보내기를 켜세요. Shizuku는 휴대폰을 다시 시작하면 멈추니 앱에서 다시 시작하세요.';

  @override
  String get stopUsingShizuku => 'Shizuku 사용 중지';

  @override
  String get noticeShizukuRefused =>
      'Shizuku에서 거절했어요. Shizuku를 열고 앱 목록에서 Ferret을 허용한 다음 다시 시도하세요.';

  @override
  String get noticeShizukuNotOpened => 'Shizuku를 열 수 없어요. 설치되어 있는지 확인하세요.';

  @override
  String get noticeLinkFailed =>
      '브라우저를 열 수 없어요. F-Droid나 GitHub에서 Shizuku를 검색하세요.';

  @override
  String noticeGrantFailed(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return 'Android에서 변경을 받아들이지 않았어요. 다시 시도하거나 $_temp0 설정에서 직접 켜세요.';
  }

  @override
  String get noticeRootRefused =>
      '루트 접근이 거부됐어요. 루트 관리 앱에서 Ferret을 허용한 다음 다시 시도하세요.';

  @override
  String noticeSettingsNotOpened(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿의',
        'other': '이 휴대폰의',
      },
    );
    return '$_temp0 설정을 열 수 없어요. 설정 → 앱 → Ferret을 직접 여세요.';
  }

  @override
  String get batteryTitle => 'Ferret을 백그라운드에서 계속 실행';

  @override
  String get batteryBody =>
      'Android가 Ferret을 절전 상태로 만들지 않게 해서 기기들이 계속 연결되도록 해요.';

  @override
  String get batteryOn => 'Ferret이 백그라운드에서 실행될 수 있어요.';

  @override
  String get turnOn => '켜기';

  @override
  String get rootTitle => '루트';

  @override
  String rootNotFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿은',
        'other': '이 휴대폰은',
      },
    );
    return '$_temp0 루팅되어 있지 않고, 꼭 그럴 필요도 없어요. Shizuku로 같은 기능을 쓸 수 있어요.';
  }

  @override
  String rootFound(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 루트를 찾았어요.';
  }

  @override
  String rootFoundWith(String manager, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 루트를 찾았어요($manager).';
  }

  @override
  String get rootWarning =>
      '루트는 앱에 휴대폰 전체의 제어권을 줘요. 직접 루팅한 휴대폰에서만 켜세요. Ferret은 위에 나열된 기능에만 루트를 쓰고, 이 설정이 켜져 있는 동안에만 사용해요.';

  @override
  String get useRoot => '루트 사용';

  @override
  String get rootPromptHint => '루트 관리 앱에서 확인을 요청해요.';

  @override
  String get rootOn => '루트가 켜져 있어요.';

  @override
  String get stopUsingRoot => '루트 사용 중지';

  @override
  String get cardStartShizuku => 'Shizuku를 시작하면 Ferret이 복사한 내용을 알아서 보내요.';

  @override
  String get cardAllowShizuku => 'Shizuku를 허용하면 Ferret이 복사한 내용을 알아서 보내요.';

  @override
  String get cardShizukuStopped =>
      'Shizuku가 멈춰서 백그라운드 클립보드가 일시 정지됐어요. 휴대폰을 다시 시작하면 매번 멈춰요. 다시 시작하세요.';

  @override
  String get cardShizukuRevoked =>
      'Shizuku에서 더 이상 Ferret을 허용하지 않아서 백그라운드 클립보드가 일시 정지됐어요.';

  @override
  String get cardUseRoot => '루트를 사용하면 Ferret이 복사한 내용을 알아서 보내요.';

  @override
  String get cardRootLost => '루트 접근이 해제되어 백그라운드 클립보드가 일시 정지됐어요.';

  @override
  String get cardSetUp => '추가 기능 열기';

  @override
  String get cardAskAgain => '다시 요청';
}
