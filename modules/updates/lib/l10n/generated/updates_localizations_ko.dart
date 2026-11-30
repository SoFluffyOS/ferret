// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class UpdatesLocalizationsKo extends UpdatesLocalizations {
  UpdatesLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '업데이트';

  @override
  String get checkSwitch => '업데이트 확인';

  @override
  String get checkSwitchBody =>
      '하루에 한 번 Ferret이 GitHub에서 최신 버전을 확인해요. 나나 내 기기에 관한 정보는 보내지 않아요.';

  @override
  String get betaSwitch => '베타 버전 포함';

  @override
  String get betaSwitchBody => '다른 사람보다 먼저 다음 버전을 써 보세요. 베타는 완성도가 낮을 수 있어요.';

  @override
  String get checkNow => '지금 확인';

  @override
  String get checkNowTooltip => 'GitHub에서 Ferret 최신 버전을 지금 확인해요';

  @override
  String get checking => '확인하는 중…';

  @override
  String upToDate(String version) {
    return 'Ferret $version: 최신 버전이에요.';
  }

  @override
  String get checkFailed =>
      'GitHub에 연결할 수 없어요. 나중에 다시 시도하세요. 회사 네트워크에서는 프록시나 방화벽이 막고 있을 수 있어요.';

  @override
  String statusOff(String version) {
    return 'Ferret이 업데이트를 확인하지 않아요. 현재 버전: $version';
  }

  @override
  String ready(String version) {
    return 'Ferret $version 설치 준비 완료';
  }

  @override
  String readyOut(String version) {
    return 'Ferret $version 출시';
  }

  @override
  String youHave(String version) {
    return '현재 버전 $version';
  }

  @override
  String get packageManager => '패키지 관리자나 소프트웨어 센터에서 업데이트하세요.';

  @override
  String get manualInstall => '웹사이트에서 내려받아 설치하세요.';

  @override
  String get install => '설치';

  @override
  String installTooltip(String version) {
    return 'Ferret $version 버전을 내려받아 확인하고 설치한 뒤 다시 시작해요';
  }

  @override
  String get whatsNew => '새로운 기능';

  @override
  String whatsNewTitle(String version) {
    return 'Ferret $version의 새로운 기능';
  }

  @override
  String get noNotes => '이 버전에는 변경 내용이 없어요.';

  @override
  String get later => '나중에';

  @override
  String get close => '닫기';

  @override
  String get downloadPage => '다운로드 페이지';

  @override
  String get downloadPageTooltip => '브라우저에서 Ferret 다운로드 페이지를 열어요';

  @override
  String downloading(int percent) {
    return '내려받는 중… $percent%';
  }

  @override
  String get downloadingNoSize => '내려받는 중…';

  @override
  String get verifying => '내려받은 파일을 확인하는 중…';

  @override
  String get installing => '설치하는 중…';

  @override
  String get restarting => '잠시 후 Ferret이 다시 시작돼요.';

  @override
  String get cancel => '취소';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get notInstalled => '업데이트가 설치되지 않았어요';

  @override
  String get downloadFailed => '내려받기를 마치지 못했어요. 연결을 확인하고 다시 시도하세요.';

  @override
  String get noFile => '이 릴리스에는 아직 이 시스템용 파일이 없어요.';

  @override
  String get checksumMissing =>
      '이 릴리스에 파일의 체크섬이 없어서 Ferret이 확인할 수 없어요. 아무것도 설치되지 않았어요.';

  @override
  String get checksumMismatch =>
      '내려받은 파일이 GitHub의 체크섬과 달라서 손상되었거나 바뀌었을 수 있어요. 아무것도 설치되지 않았어요.';

  @override
  String get notSigned => '내려받은 파일에 올바른 서명이 없어요. 아무것도 설치되지 않았어요.';

  @override
  String get wrongPublisher => '내려받은 파일이 Ferret 개발자의 서명이 아니에요. 아무것도 설치되지 않았어요.';

  @override
  String get notNotarized =>
      'Apple에서 이 파일을 확인하지 않았어요(공증되지 않음). 아무것도 설치되지 않았어요.';

  @override
  String get unsignedHere =>
      '이 Ferret은 서명되지 않아서 업데이트를 누가 만들었는지 확인할 수 없어요. 다운로드 페이지에서 설치하세요.';

  @override
  String get installFailed => 'Ferret이 업데이트를 설치하지 못했어요. 다운로드 페이지에서 설치하세요.';

  @override
  String get permissionTitle => 'Ferret의 업데이트 설치 허용';

  @override
  String get permissionBody =>
      'Android가 한 번 물어봐요. Ferret은 확인을 마친 자체 업데이트만 설치해요.';

  @override
  String get openSettings => '설정 열기';

  @override
  String get openSettingsTooltip => 'Ferret의 출처를 알 수 없는 앱 설치 스위치를 열어요';

  @override
  String get confirmOnPhone => 'Android 확인 창에서 업데이트를 확인하세요.';

  @override
  String get showPrompt => '확인 창 표시';

  @override
  String get showPromptTooltip => 'Android 설치 확인 창을 다시 표시해요';

  @override
  String get dragTitle => 'Ferret을 응용 프로그램으로 끌어다 놓으세요';

  @override
  String get dragBody =>
      '관리자 권한 없이는 Ferret이 그 폴더에서 자기 자신을 바꿀 수 없어서, 확인을 마친 업데이트를 Finder에서 열어 두었어요.';

  @override
  String get openPlayStore => 'Play 스토어 열기';

  @override
  String get openPlayStoreTooltip => 'Play 스토어에서 Ferret 업데이트';

  @override
  String get playStoreInstall =>
      'Google Play에서 업데이트하세요. 표시되기까지 하루 정도 걸릴 수 있습니다.';
}
