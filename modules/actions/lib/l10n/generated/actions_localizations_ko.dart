// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'actions_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class ActionsLocalizationsKo extends ActionsLocalizations {
  ActionsLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '컴퓨터 동작';

  @override
  String get dismiss => '닫기';

  @override
  String get cancel => '취소';

  @override
  String get allowOnce => '한 번만 허용';

  @override
  String get allowAlways => '항상 허용';

  @override
  String get dontAllow => '허용 안 함';

  @override
  String get actionLock => '잠금';

  @override
  String get actionSleep => '잠자기';

  @override
  String get actionRestart => '다시 시작';

  @override
  String get actionShutDown => '시스템 종료';

  @override
  String get actionMute => '음소거 또는 해제';

  @override
  String get actionVolumeUp => '볼륨 높이기';

  @override
  String get actionVolumeDown => '볼륨 낮추기';

  @override
  String get actionVolume => '볼륨';

  @override
  String consentSleep(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device 기기가 $_temp0 잠자기 상태로 만들게 할까요?';
  }

  @override
  String consentRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device 기기가 $_temp0 다시 시작하게 할까요?';
  }

  @override
  String consentShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device 기기가 $_temp0 종료하게 할까요?';
  }

  @override
  String consentSound(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '$device 기기가 $_temp0 볼륨을 바꾸게 할까요?';
  }

  @override
  String consentCustom(String device, String name, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기가 $_temp0에서 “$name” 동작을 실행하게 할까요?';
  }

  @override
  String consentBody(String device) {
    return '항상 허용하면 다음부터 $device 기기가 묻지 않고 실행해요. 기기 페이지에서 언제든 되돌릴 수 있어요.';
  }

  @override
  String get consentCountsDown => '실행되기 전에 10초 동안 취소할 수 있어요.';

  @override
  String get consentCommandLabel => '실행되는 명령은 다음과 같아요.';

  @override
  String consentCommandNotice(String command) {
    return '실행: $command';
  }

  @override
  String countdownRestart(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$seconds초 후 $_temp0 다시 시작';
  }

  @override
  String countdownShutDown(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$seconds초 후 $_temp0 종료';
  }

  @override
  String countdownBody(String device) {
    return '$device 기기에서 요청했어요. 작업을 저장하거나 취소하세요.';
  }

  @override
  String countdownNoticeRestart(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device 기기가 $_temp0 다시 시작하는 중';
  }

  @override
  String countdownNoticeShutDown(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device 기기가 $_temp0 종료하는 중';
  }

  @override
  String get countdownNoticeBody => '10초 후에 실행돼요. 멈추려면 취소하세요.';

  @override
  String recordTitle(String action, String device) {
    return '$action · $device 기기에서 요청';
  }

  @override
  String get recordDone => '완료';

  @override
  String get recordDenied => '거절했어요.';

  @override
  String get recordNotAnswered => '여기서 아무도 답하지 않았어요.';

  @override
  String get recordCancelled => '여기서 취소했어요.';

  @override
  String get recordFailed => '실행하지 못했어요.';

  @override
  String recordExitCode(int code) {
    return '종료 코드: $code';
  }

  @override
  String recordTimedOut(int seconds) {
    return '$seconds초를 넘겨서 중단했어요.';
  }

  @override
  String get recordNotStarted => '시작하지 못했어요. 설정에서 명령을 확인하세요.';

  @override
  String get groupTitle => '전원 및 소리';

  @override
  String groupHint(String device) {
    return '처음에는 $device 기기 화면에서 물어봐요.';
  }

  @override
  String get groupYourActions => '내 동작';

  @override
  String get restartEllipsis => '다시 시작…';

  @override
  String get shutDownEllipsis => '시스템 종료…';

  @override
  String confirmRestartTitle(String device) {
    return '$device 기기를 다시 시작할까요?';
  }

  @override
  String confirmRestartBody(String device) {
    return '먼저 10초를 센 뒤에 시작하고, $device 기기 앞에 있는 사람은 누구나 취소할 수 있어요. 다시 켜지면 Ferret이 자동으로 연결해요.';
  }

  @override
  String confirmShutDownTitle(String device) {
    return '$device 기기를 종료할까요?';
  }

  @override
  String confirmShutDownBody(String device) {
    return '먼저 10초를 센 뒤에 종료하고, $device 기기 앞에 있는 사람은 누구나 취소할 수 있어요. 꺼진 뒤에는 누군가 다시 켜기 전까지 Ferret이 연결할 수 없어요.';
  }

  @override
  String outAsking(String device, String action) {
    return '$device 기기에 요청하는 중: $action…';
  }

  @override
  String outAskingDetail(String device) {
    return '물어보면 $device 기기에서 답해 주세요.';
  }

  @override
  String outCountingDown(String device) {
    return '$device 기기가 먼저 10초를 세요.';
  }

  @override
  String outSleep(String device) {
    return '$device 기기가 잠자기 상태로 들어가요';
  }

  @override
  String outRestart(String device) {
    return '$device 기기가 다시 시작돼요';
  }

  @override
  String outShutDown(String device) {
    return '$device 기기가 종료돼요';
  }

  @override
  String outCustom(String device, String name) {
    return '$device 기기에서 “$name” 실행됨';
  }

  @override
  String outDenied(String device) {
    return '$device 기기에서 거절했어요';
  }

  @override
  String outNotAnswered(String device) {
    return '$device 기기에서 아무도 답하지 않았어요';
  }

  @override
  String get outNotAnsweredDetail => '질문은 1분 동안 화면에 남아 있어요. 누군가 있을 때 다시 시도하세요.';

  @override
  String outBusy(String device) {
    return '$device 기기가 다른 요청을 처리하는 중이에요';
  }

  @override
  String outTurnedOff(String device) {
    return '$device 기기에서 동작이 꺼져 있어요';
  }

  @override
  String get outTurnedOffDetail => '그 기기에서 설정 → 제어에서 켜세요.';

  @override
  String outUnknown(String device) {
    return '$device 기기에 더 이상 그 동작이 없어요';
  }

  @override
  String outFailed(String device) {
    return '$device 기기에서 실행하지 못했어요';
  }

  @override
  String outFailedCode(String name, int code) {
    return '그 기기에서 “$name” 동작이 끝났어요. 종료 코드: $code';
  }

  @override
  String outCancelled(String device) {
    return '$device 기기에서 취소했어요';
  }

  @override
  String outTimedOut(String name, String device) {
    return '$device 기기에서 “$name” 동작이 너무 오래 걸렸어요';
  }

  @override
  String get outTimedOutDetail => '그 기기에서 중단됐어요.';

  @override
  String settingsEnabled(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '내 기기가 $_temp0에서 동작을 실행하도록 허용';
  }

  @override
  String get settingsEnabledBody =>
      '잠자기, 다시 시작, 종료, 볼륨, 그리고 내가 만든 동작이에요. 각 기기는 처음에 여기서 허락을 구해요.';

  @override
  String get settingsPerDevice => '묻지 않고 할 수 있는 일은 각 기기 페이지에서 정해요.';

  @override
  String get yourActionsTitle => '내 동작';

  @override
  String get yourActionsEmpty =>
      '내가 만든 명령, 스크립트, 단축어에 이름을 붙여 보세요. 내 기기에는 이름만 보여요.';

  @override
  String get addAction => '동작 추가';

  @override
  String get editAction => '편집';

  @override
  String get editNewTitle => '새 동작';

  @override
  String get editTitle => '동작 편집';

  @override
  String get editName => '이름';

  @override
  String get editNameHint => '잘 자요';

  @override
  String get editCommand => '명령, 스크립트 또는 단축어';

  @override
  String editCommandHelp(int seconds) {
    return '셸 없이 내 권한으로 실행돼요. 파이프나 &&는 쓸 수 없으니 스크립트에 넣고 그 경로를 입력하세요. $seconds초가 지나면 중단돼요.';
  }

  @override
  String get editCommandChanged => '명령을 바꾸면 모든 기기가 다시 물어봐요.';

  @override
  String get save => '저장';

  @override
  String get remove => '제거';

  @override
  String get historyTitle => '여기서 실행한 동작';

  @override
  String get historyEmpty => '아직 실행한 동작이 없어요.';

  @override
  String get clearHistory => '기록 지우기';

  @override
  String get summaryOff => '꺼짐';

  @override
  String get summaryOn => '먼저 물어봄';

  @override
  String summaryOwn(int count) {
    return '내 동작 $count개';
  }

  @override
  String permissionLock(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '한 번에 $_temp0 잠그기';
  }

  @override
  String permissionSleep(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '묻지 않고 $_temp0 잠자기 상태로 만들기';
  }

  @override
  String permissionRestart(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '묻지 않고 $_temp0 다시 시작하기';
  }

  @override
  String permissionShutDown(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '묻지 않고 $_temp0 종료하기';
  }

  @override
  String permissionSound(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac의',
        'windows': '이 PC의',
        'other': '이 컴퓨터의',
      },
    );
    return '묻지 않고 $_temp0 볼륨 바꾸기';
  }

  @override
  String permissionCustom(String name) {
    return '묻지 않고 “$name” 실행하기';
  }

  @override
  String healthOffers(int count, String device) {
    return '동작 $count개. 처음에는 $device 기기가 물어봐요.';
  }

  @override
  String healthRemoteOff(String device) {
    return '$device 기기에서 동작이 꺼져 있어요';
  }

  @override
  String healthRemoteOffHelp(String device) {
    return '$device 기기에서 설정 → 제어를 열고 컴퓨터 동작을 켜세요.';
  }

  @override
  String get healthHostAsks => '처음에는 여기서 물어봐요';

  @override
  String healthHostOff(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에서 동작이 꺼져 있어요';
  }

  @override
  String get healthHostOffHelp => '설정 → 제어에서 컴퓨터 동작을 켜세요.';

  @override
  String get leaveTitle => '휴대폰이 멀어지면 잠금';

  @override
  String leaveSwitch(String device, String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '$device 기기가 멀어지면 $_temp0 잠그기';
  }

  @override
  String leaveSwitchBody(String device, int minutes) {
    return '$device 기기가 Wi-Fi에서 끊기고 $minutes분 동안 돌아오지 않을 때예요.';
  }

  @override
  String get leaveAfter => '잠그기까지 시간';

  @override
  String leaveMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get leaveNote =>
      '키보드와 마우스를 1분 동안 아무도 만지지 않을 때까지 기다린 뒤, 취소할 수 있는 10초를 드려요. 잠금을 해제하지는 않아요. 휴대폰에서 Ferret을 일시 정지한 것은 멀어진 것으로 보지 않아요.';

  @override
  String leaveNoPhones(String computer) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return 'Android 휴대폰을 페어링하면 멀어질 때 $_temp0 잠글 수 있어요. iPhone은 안 돼요. iOS가 백그라운드의 Ferret을 멈추기 때문에 항상 멀어진 것처럼 보이거든요.';
  }

  @override
  String leaveCountdownTitle(String computer, int seconds) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$seconds초 후 $_temp0 잠금';
  }

  @override
  String leaveCountdownBody(String device) {
    return '$device 기기가 멀어졌어요. 아직 자리에 있다면 취소하세요.';
  }

  @override
  String leaveNoticeTitle(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0 잠그는 중: $device 기기가 멀어졌어요';
  }

  @override
  String get leaveNoticeBody => '잠금 해제 상태를 유지하려면 취소하세요.';

  @override
  String leaveLocked(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0 잠금: $device 기기가 멀어졌어요';
  }

  @override
  String leaveLockedDetail(int minutes) {
    return '$minutes분 동안 멀어져 있었고 키보드 앞에 아무도 없었어요';
  }

  @override
  String leaveCancelled(String device) {
    return '$device 기기가 멀어졌지만 잠그지 않았어요';
  }

  @override
  String get leaveCancelledDetail => '잠금을 취소했어요';

  @override
  String leaveFailed(String computer, String device) {
    String _temp0 = intl.Intl.selectLogic(
      computer,
      {
        'mac': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기가 멀어졌지만 $_temp0 잠금에 실패했어요';
  }

  @override
  String get leaveFailedDetail => '시스템에서 거부했어요. 직접 잠그세요.';

  @override
  String leavePermissionDetail(int minutes) {
    return '$minutes분 동안 멀어지고 키보드 앞에 아무도 없을 때';
  }
}
