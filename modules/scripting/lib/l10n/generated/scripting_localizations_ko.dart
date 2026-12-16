// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'scripting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class ScriptingLocalizationsKo extends ScriptingLocalizations {
  ScriptingLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '스크립트';

  @override
  String noticeTitle(String title, String device) {
    return '$title · $device';
  }

  @override
  String noticeCover(String device) {
    return '$device 기기의 스크립트에서 온 알림';
  }

  @override
  String permissionLabel(String device) {
    return '$device 기기의 스크립트가 여기에 알림을 표시하도록 허용';
  }

  @override
  String get permissionDetail => 'ferret-cli notify용이에요. 켜기 전에는 꺼져 있어요.';

  @override
  String settingsIntro(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0의 스크립트는 ferret-cli watch로 Ferret의 동작을 따라가고 훅으로 반응할 수 있어요. 훅은 아래 폴더에 있는 device.connected 같은 이벤트 이름의 실행 파일이에요.';
  }

  @override
  String get hooksFolder => '훅 폴더';

  @override
  String get hooksNone => '아직 훅이 없어요.';

  @override
  String hooksActive(String events) {
    return '실행되는 훅: $events';
  }

  @override
  String get hooksPrivacy =>
      '훅은 복사한 텍스트나 알림 내용을 받지 않으며, 그 기기의 미리보기가 꺼져 있는 동안에는 이름도 받지 않아요.';

  @override
  String get copyPath => '경로 복사';

  @override
  String get checkAgain => '다시 확인';

  @override
  String failureTitle(String source) {
    return '$source에서 실행하지 못했어요';
  }

  @override
  String failureWidgetTitle(String device) {
    return 'Ferret이 $device 기기에 연결하지 못했어요';
  }

  @override
  String failureNotConnected(String device) {
    return '$device 기기가 지금 연결되어 있지 않아요.';
  }

  @override
  String failureUnknownDevice(String device) {
    return '이름이 $device인 페어링된 기기가 없어요.';
  }

  @override
  String failureAmbiguous(String device) {
    return '$device 이름에 맞는 기기가 여러 개예요. 이름을 더 길게 입력하세요.';
  }

  @override
  String failureNotAllowed(String device) {
    return '$device 기기가 아직 여기의 스크립트 알림을 받도록 허용하지 않았어요.';
  }

  @override
  String failureUnknownAction(String device) {
    return '$device 기기에 그 이름의 동작이 없어요.';
  }

  @override
  String failureNothingPlaying(String device) {
    return '$device 기기에서 재생 중인 것이 없어요.';
  }

  @override
  String failureLockOff(String device) {
    return '$device 기기에서 이 휴대폰이 잠그는 것을 허용하지 않아요.';
  }

  @override
  String get failurePaused => 'Ferret이 일시 정지되어 있어요.';

  @override
  String failureBusy(String device) {
    return '$device 기기가 사용 중이에요. 잠시 후 다시 시도하세요.';
  }

  @override
  String failureNotSupported(String device) {
    return '$device 기기에서는 할 수 없어요.';
  }

  @override
  String get failureOther => '실행하지 못했어요. 동작 설정을 확인하세요.';
}
