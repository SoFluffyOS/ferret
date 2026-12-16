// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'handoff_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class HandoffLocalizationsKo extends HandoffLocalizations {
  HandoffLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '이어서 하기';

  @override
  String get cardTitle => '이어서 하기';

  @override
  String continueFrom(String title, String device) {
    return '$device 기기에서 “$title” 이어서 하기';
  }

  @override
  String get open => '열기';

  @override
  String get dismiss => '닫기';

  @override
  String get cancel => '취소';

  @override
  String get openFailed => '이 기기에서는 열 수 없어요. 필요한 앱이 설치되어 있지 않을 수 있어요.';

  @override
  String get openDeferred => '이어서 하려면 Ferret을 여세요.';

  @override
  String get actionSendLink => '링크 보내기…';

  @override
  String get actionSendCurrentPage => '현재 페이지 보내기';

  @override
  String sendLinkTitle(String device) {
    return '$device 기기로 보내기';
  }

  @override
  String get sendLinkLabel => '링크 또는 텍스트';

  @override
  String get sendLinkHint => 'https://…';

  @override
  String get send => '보내기';

  @override
  String get sendEmpty => '보낼 내용이 없어요. 링크나 텍스트를 붙여넣으세요.';

  @override
  String sendOpened(String device) {
    return '$device 기기에서 열었어요';
  }

  @override
  String sendSuggested(String device) {
    return '$device 기기에서 알림을 탭하면 열려요.';
  }

  @override
  String sendFailed(String device) {
    return '$device 기기에서 열 수 없었어요. 필요한 앱이 설치되어 있지 않을 수 있어요.';
  }

  @override
  String sendUnreachable(String device) {
    return '$device 기기에 연결할 수 없어요. 기기가 켜져 있고 같은 Wi-Fi에 있는지 확인하세요.';
  }

  @override
  String get currentPageNone =>
      '브라우저 페이지를 찾을 수 없어요. Safari나 Chromium 기반 브라우저에서 페이지를 연 다음 다시 시도하세요.';

  @override
  String get currentPageDenied =>
      'macOS에서 Ferret의 브라우저 읽기를 막았어요. 시스템 설정 → 개인정보 보호 및 보안 → 자동화에서 허용하세요.';

  @override
  String get currentPageFailed =>
      '브라우저 페이지를 읽을 수 없어요. 다시 시도하거나 “링크 보내기…”로 링크를 보내세요.';

  @override
  String get settingsPassive => '지금 하는 일 제안';

  @override
  String get settingsPassiveBody =>
      '내 다른 기기에서 지금 보고 있는 페이지를 이어서 볼 수 있도록 조용히 알려줘요. 제안은 5분 뒤에 사라져요.';

  @override
  String get settingsOpenAutomatically => '받은 링크 바로 열기';

  @override
  String get settingsOpenAutomaticallyBody =>
      '끄면 보낸 항목이 알림에 대기하다가 직접 열 때까지 기다려요.';

  @override
  String get settingsBrowserTab => '현재 브라우저 페이지 읽기';

  @override
  String get settingsBrowserTabBody =>
      '“현재 페이지 보내기”를 추가하고, 떠나는 페이지를 제안해요. macOS가 브라우저마다 한 번씩 물어봐요.';

  @override
  String get settingsAssistantTitle => '어느 앱에서든 이어서 하기';

  @override
  String get settingsAssistantBody =>
      'Ferret을 디지털 어시스턴트로 설정한 다음, 아무 화면에서 홈 버튼을 길게 누르거나 아래쪽 모서리에서 위로 쓸어올리면 다른 기기로 보낼 수 있어요. 같은 설정 페이지에서 “화면의 텍스트 사용”도 켜세요.';

  @override
  String get settingsAssistantOn => 'Ferret이 어시스턴트로 설정되어 있어요';

  @override
  String get settingsAssistantOff => 'Ferret이 아직 어시스턴트로 설정되어 있지 않아요';

  @override
  String get settingsAssistantOpen => '어시스턴트 설정';

  @override
  String get settingsShareHint =>
      '아무 링크나 공유에서 “Ferret으로 보내기”를 고른 뒤 “다른 기기에서 열기”를 선택해도 돼요.';

  @override
  String get summaryPassive => '보고 있는 페이지 제안';

  @override
  String get summarySendsOnly => '보낸 것만';

  @override
  String get summaryBrowserOff => '꺼짐';

  @override
  String get summaryNoBrowser => '아직 브라우저 없음';

  @override
  String healthUnsupported(String name) {
    return '$name 기기의 Ferret 업데이트가 필요해요';
  }

  @override
  String healthOpensRightAway(String name) {
    return '$name 기기에서 온 링크는 바로 열려요';
  }

  @override
  String healthWaits(String name) {
    return '$name 기기에서 온 링크는 알림에서 기다려요';
  }

  @override
  String healthLastSendFailed(String name) {
    return '$name 기기가 마지막으로 보낸 링크를 받지 못했어요';
  }

  @override
  String healthLastSendFailedHelp(String name) {
    return '$name 기기에서 Ferret을 연 다음 링크를 다시 보내세요.';
  }

  @override
  String noticeTitle(String title) {
    return '“$title” 이어서 하기';
  }

  @override
  String noticeFrom(String device) {
    return '$device 기기에서';
  }

  @override
  String noticeTextCopied(String device) {
    return '$device 기기에서 텍스트를 복사했어요';
  }

  @override
  String noticeSent(String device) {
    return '$device 기기로 보냄';
  }

  @override
  String noticeNotSent(String device) {
    return '$device 기기로 보내지 못했어요';
  }

  @override
  String get noticeNotSentBody => '기기가 켜져 있고 같은 Wi-Fi에 있는지 확인한 다음 다시 공유하세요.';

  @override
  String get noticeNothingToSend => '공유한 내용에 이어서 할 항목이 없어요.';

  @override
  String get pickDeviceTitle => '이어서 할 기기';

  @override
  String get pickDeviceEmpty =>
      '지금 연결된 기기가 없어요. 같은 Wi-Fi에 있는 다른 기기에서 Ferret을 여세요.';

  @override
  String get back => '뒤로';

  @override
  String browserPairTitle(String browser) {
    return '$browser 브라우저에서 Ferret 사용을 허용할까요?';
  }

  @override
  String browserPairBody(String code) {
    return '브라우저에 $code 코드가 표시되는지 확인하세요. 허용하면 내 기기로 탭을 보내고, 기기에서 보낸 페이지를 여기서 열 수 있어요.';
  }

  @override
  String get browserPairAllow => '허용';

  @override
  String get browserPairDeny => '허용 안 함';

  @override
  String noticeBrowserPairBody(String code) {
    return '코드 $code. Ferret을 열어서 허용하세요.';
  }

  @override
  String get settingsBrowserBridge => '브라우저 확장 프로그램';

  @override
  String settingsBrowserBridgeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac에서만',
        'windows': '이 PC에서만',
        'other': '이 컴퓨터에서만',
      },
    );
    return 'Chrome, Edge, Brave, Firefox의 Ferret 확장 프로그램으로 탭을 보내고 내 기기에서 보낸 페이지를 열 수 있어요. $_temp0 연결을 받아요.';
  }

  @override
  String get browserBridgeListening =>
      '다른 브라우저를 추가하려면 확장 프로그램 설정 페이지에서 페어링하세요.';

  @override
  String get browserBridgeFailed =>
      'Ferret에서 브라우저 연결을 시작하지 못했어요. 다른 Ferret이 실행 중일 수 있어요. 종료한 다음 다시 시도하세요.';

  @override
  String get browserBridgeRetry => '다시 시도';

  @override
  String get browserClientsEmpty =>
      '아직 브라우저가 없어요. 확장 프로그램을 설치하고 설정을 열어 “Ferret과 페어링”을 선택하세요.';

  @override
  String get browserClientConnected => '연결됨';

  @override
  String get browserClientOffline => '연결 안 됨';

  @override
  String get browserClientRemove => '제거';

  @override
  String continueUntitledFrom(String device) {
    return '$device 기기에서 이어서 하기';
  }

  @override
  String get settingsHistory => '기록';

  @override
  String get settingsHistoryBody =>
      '기기 사이에서 이어서 한 항목이에요. 이 기기에 최대 30일 동안 보관돼요.';

  @override
  String get settingsHistoryClear => '지우기';

  @override
  String healthLastOpenFailed(String name) {
    return '$name 기기에서 마지막으로 보낸 링크를 열지 못했어요';
  }

  @override
  String healthLastOpenFailedHelp(String name) {
    return '$name 기기의 활동에 대기 중이며, 복사와 열기를 사용할 수 있어요.';
  }

  @override
  String get copy => '복사';

  @override
  String get copied => '복사됨';

  @override
  String activityReceived(String device) {
    return '$device 기기에서';
  }

  @override
  String activityReceivedNotOpened(String device) {
    return '$device 기기에서 보낸 항목을 열지 못했어요';
  }

  @override
  String activitySent(String device) {
    return '$device 기기로 보냄';
  }

  @override
  String activitySentNotOpened(String device) {
    return '$device 기기에서 열지 못했어요';
  }

  @override
  String noticeOpenFailedTitle(String title) {
    return '열 수 없는 항목: “$title”';
  }
}
