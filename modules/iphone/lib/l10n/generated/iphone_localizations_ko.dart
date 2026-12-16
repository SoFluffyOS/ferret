// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'iphone_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class IphoneLocalizationsKo extends IphoneLocalizations {
  IphoneLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => 'iPhone';

  @override
  String nowPlayingOn(String device) {
    return '$device 기기에서 재생 중';
  }

  @override
  String pausedOn(String device) {
    return '$device 기기에서 일시 정지됨';
  }

  @override
  String get play => '재생';

  @override
  String get pause => '일시 정지';

  @override
  String get next => '다음';

  @override
  String get previous => '이전';

  @override
  String get volumeUp => '볼륨 높이기';

  @override
  String get volumeDown => '볼륨 낮추기';

  @override
  String commandFailed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기가 응답하지 않아요. $_temp0 가까이에 두고 다시 시도하세요.';
  }

  @override
  String get problemBluetoothOffTitle => 'Bluetooth가 꺼져 있어요';

  @override
  String problemBluetoothOffBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return 'iPhone의 알림과 미디어를 여기서 보려면 $_temp0에서 Bluetooth를 켜세요.';
  }

  @override
  String get problemUnauthorizedTitle => 'Ferret이 Bluetooth를 사용할 수 없어요';

  @override
  String problemUnauthorizedBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0의 개인정보 설정에서 Ferret의 Bluetooth를 허용한 다음 다시 시도하세요.';
  }

  @override
  String get problemNoDeviceTitle => 'iPhone을 선택하세요';

  @override
  String problemNoDeviceBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에 페어링한 다음 Ferret에서 선택하세요.';
  }

  @override
  String problemNotSharedTitle(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기에서 $_temp0에 공유하고 있지 않아요';
  }

  @override
  String problemNotSharedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기에서 설정 → Bluetooth를 열고, $_temp0 옆의 ⓘ를 탭한 다음 시스템 알림 공유를 켜세요. 목록에 없다면 다시 페어링하세요.';
  }

  @override
  String get yourIphone => 'iPhone';

  @override
  String get openBluetoothSettings => 'Bluetooth 설정';

  @override
  String get openFailed => 'Bluetooth 설정을 열 수 없어요. 시스템 설정에서 직접 여세요.';

  @override
  String get setUp => '설정';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get settingsEnable => 'iPhone 연결';

  @override
  String get settingsEnableBody =>
      'Bluetooth로 iPhone의 알림과 재생 중인 미디어를 보여줘요. iPhone에 설치할 것은 없어요.';

  @override
  String get worksTitle => 'iPhone에서 되는 기능';

  @override
  String get worksBody =>
      '알림이 오는 대로 보여주고 지우기, 받기, 거절을 할 수 있어요. iPhone에서 재생 중인 것은 재생, 일시 정지, 건너뛰기, 볼륨을 조절할 수 있어요.';

  @override
  String get limitsTitle => '아직 안 되는 기능';

  @override
  String limitsBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에서 문자(SMS, iMessage) 읽기와 보내기, 전화 받기는 아직 안 돼요. 파일, 클립보드, Handoff는 Apple이 자사 기기끼리만 쓰게 해요.';
  }

  @override
  String get macNoteTitle => 'Mac에서는 Beta';

  @override
  String get macNote =>
      'macOS 자체가 Bluetooth로 iPhone에 연결되어 있을 때만 작동하고, macOS가 iPhone의 알림을 독점할 수도 있어요.';

  @override
  String get statusUnsupported => '이 컴퓨터에는 iPhone 연결에 필요한 Bluetooth LE가 없어요.';

  @override
  String get statusNotConfigured => '이 버전의 Ferret은 Bluetooth를 사용할 수 없어요.';

  @override
  String statusConnecting(String device) {
    return '$device 기기에 연결하는 중…';
  }

  @override
  String statusConnected(String device) {
    return '$device 기기에 연결됨';
  }

  @override
  String statusOutOfReach(String device) {
    return '$device 기기가 범위 밖에 있어요. 돌아오면 Ferret이 다시 연결해요.';
  }

  @override
  String statusFailed(String device) {
    return '$device 기기와 통신하지 못했어요. 잠시 후 다시 시도해요.';
  }

  @override
  String summaryUnavailable(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에서 사용할 수 없음';
  }

  @override
  String summaryOutOfReach(String device) {
    return '$device 기기가 범위 밖에 있음';
  }

  @override
  String summaryNotShared(String device) {
    return '$device 기기에서 공유하지 않음';
  }

  @override
  String notificationsNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기에서 알림을 공유하고 있지 않아요. $device 기기에서 설정 → Bluetooth를 열고, $_temp0 옆의 ⓘ를 탭한 다음 시스템 알림 공유를 켜세요.';
  }

  @override
  String mediaNotShared(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기에서 재생 중인 미디어를 $_temp0에 공유하고 있지 않아요.';
  }

  @override
  String get setupTitle => 'iPhone 페어링';

  @override
  String get setupStepUnlock =>
      'iPhone에서 잠금을 해제하고 설정 → Bluetooth를 여세요. 그 화면을 그대로 두세요.';

  @override
  String get setupStepPairWindows =>
      '이 PC에서 Bluetooth 설정을 열고 기기 추가 → Bluetooth를 선택한 다음 iPhone을 고르세요. 두 기기에서 코드를 확인하세요.';

  @override
  String get setupStepPairMac =>
      'macOS가 연결할 수 있도록 iPhone을 로그인한 상태로 Bluetooth를 켜고 이 Mac 가까이에 두세요.';

  @override
  String get setupStepPairLinux =>
      '이제 이 컴퓨터가 iPhone의 기타 기기에 나타나요. 거기서 탭하고 두 기기에서 코드를 확인하세요.';

  @override
  String setupStepAllow(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return 'iPhone에서 물어보면 $_temp0에 알림 표시를 허용하세요.';
  }

  @override
  String get setupStepChoose => '아래에서 iPhone을 선택하세요.';

  @override
  String get devicesTitle => '페어링된 기기';

  @override
  String get devicesEmpty => '페어링된 iPhone을 아직 찾지 못했어요.';

  @override
  String get devicesRefresh => '다시 찾기';

  @override
  String get deviceUse => '사용';

  @override
  String get deviceConnected => '연결됨';

  @override
  String get deviceUnnamed => '이름 없는 기기';

  @override
  String get forget => '다른 iPhone 사용';

  @override
  String get settingsNotifications => '알림 보기';

  @override
  String get settingsNotificationsBody =>
      '새 알림만 보여줘요. iPhone에 이미 있던 알림은 그대로 있어요.';

  @override
  String get settingsMedia => '미디어 제어';

  @override
  String get settingsMediaBody => 'iPhone에서 재생 중인 미디어와 제어 버튼이 있는 카드를 보여줘요.';

  @override
  String get settingsHidePreviews => '알림 내용 숨기기';

  @override
  String get settingsHidePreviewsBody =>
      '다른 사람이 내 화면을 볼 수 있을 때를 위해 앱 이름만 표시해요.';

  @override
  String noticeTitle(String app, String title) {
    return '$app: $title';
  }

  @override
  String get noticeHidden => '새 알림';

  @override
  String get noticeFromIphone => 'iPhone';

  @override
  String get actionClear => '지우기';

  @override
  String get actionAnswer => '받기';

  @override
  String get actionDecline => '거절';

  @override
  String get actionCallBack => '다시 전화';

  @override
  String get actionAccept => '수락';

  @override
  String actionFailedTitle(String device) {
    return '$device 기기가 응답하지 않아요';
  }

  @override
  String actionFailedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기에 전달되지 않았어요. $_temp0 가까이에 두고 다시 시도하세요.';
  }
}
