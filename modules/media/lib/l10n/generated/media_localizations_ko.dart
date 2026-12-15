// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'media_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class MediaLocalizationsKo extends MediaLocalizations {
  MediaLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '미디어';

  @override
  String nowPlayingOn(String device) {
    return '$device 기기에서 재생 중';
  }

  @override
  String pausedOn(String device) {
    return '$device 기기에서 일시 정지됨';
  }

  @override
  String playerOn(String app, String device) {
    return '$device 기기의 $app';
  }

  @override
  String get settingsPauseOnCall => '통화 중 일시 정지';

  @override
  String get settingsPauseOnCallBody =>
      '전화가 오거나 통화 중일 때 이 기기에서 재생 중인 미디어를 일시 정지하고, 끝나면 다시 재생해요.';

  @override
  String get play => '재생';

  @override
  String get pause => '일시 정지';

  @override
  String get next => '다음';

  @override
  String get previous => '이전';

  @override
  String get continueHere => '여기서 이어서 보기';

  @override
  String get continueOpening => '여는 중…';

  @override
  String get continueFromStart => '처음부터 열려요';

  @override
  String continueNoLink(String app) {
    return '여기서 열 수 없어요. $app에서 링크를 공유하지 않았어요.';
  }

  @override
  String continueOpenFailed(String device) {
    return '이 기기의 어떤 앱에서도 열 수 없었어요. $device 기기에서는 계속 재생돼요.';
  }

  @override
  String playerGone(String device) {
    return '$device 기기에서 그 플레이어가 닫혔어요.';
  }

  @override
  String deviceUnreachable(String device) {
    return '$device 기기가 응답하지 않아요. $device 기기에서 Ferret을 연 다음 다시 시도하세요.';
  }

  @override
  String deviceNotSharing(String device) {
    return '$device 기기에서 미디어 공유를 멈췄어요. $device 기기에서 설정 → 이어서 하기 및 미디어 → 내 미디어 공유를 확인하세요.';
  }

  @override
  String get commandUnsupported => '이 플레이어에서는 할 수 없어요.';

  @override
  String commandFailed(String device) {
    return '$device 기기의 플레이어가 응답하지 않았어요. 다시 시도하세요.';
  }

  @override
  String get tryAgain => '다시 시도';

  @override
  String get settingsShare => '내 미디어 공유';

  @override
  String get settingsShareBody => '내 다른 기기에서 여기서 재생 중인 미디어를 보고 제어할 수 있어요.';

  @override
  String get settingsShowRemote => '다른 기기의 미디어 표시';

  @override
  String get settingsShowRemoteBody =>
      '다른 기기에서 재생 중인 미디어를 제어 버튼, 여기서 이어서 보기와 함께 보여줘요.';

  @override
  String get summaryShowsAndShares => '재생 중인 미디어 표시 및 공유';

  @override
  String get summaryShows => '내 기기에서 재생 중인 미디어 표시';

  @override
  String get summaryShares => '여기서 재생 중인 미디어 공유';

  @override
  String get summaryOff => '꺼짐';

  @override
  String healthUnsupported(String name) {
    return '$name 기기의 Ferret 업데이트가 필요해요';
  }

  @override
  String get healthShowsTheirs => '재생 중인 미디어를 공유해요.';

  @override
  String get healthNothingPlaying => '지금 재생 중인 미디어가 없어요';

  @override
  String healthSharesMine(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '이 Mac',
        'android': '이 휴대폰',
        'ios': '이 iPhone',
        'windows': '이 PC',
        'tablet': '이 태블릿',
        'other': '이 컴퓨터',
      },
    );
    return '$name 기기에서 $_temp0에서 재생 중인 미디어를 볼 수 있어요.';
  }

  @override
  String healthShowsAndShares(String name, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '이 Mac',
        'android': '이 휴대폰',
        'ios': '이 iPhone',
        'windows': '이 PC',
        'tablet': '이 태블릿',
        'other': '이 컴퓨터',
      },
    );
    return '재생 중인 미디어를 공유해요. $name 기기에서 $_temp0에서 재생 중인 미디어를 볼 수 있어요.';
  }

  @override
  String healthLostAccess(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '이 Mac',
        'android': '이 휴대폰',
        'ios': '이 iPhone',
        'windows': '이 PC',
        'tablet': '이 태블릿',
        'other': '이 컴퓨터',
      },
    );
    return 'Ferret이 $_temp0에서 재생 중인 미디어를 볼 수 없어요';
  }

  @override
  String healthOffHere(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '이 Mac',
        'android': '이 휴대폰',
        'ios': '이 iPhone',
        'windows': '이 PC',
        'tablet': '이 태블릿',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에서 꺼져 있어요';
  }

  @override
  String healthNotShared(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macos': '이 Mac',
        'android': '이 휴대폰',
        'ios': '이 iPhone',
        'windows': '이 PC',
        'tablet': '이 태블릿',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에서 공유하지 않음';
  }

  @override
  String get healthShowHelp => '설정 → 이어서 하기 및 미디어 → 다른 기기의 미디어 표시';

  @override
  String get healthShareHelp => '설정 → 이어서 하기 및 미디어 → 내 미디어 공유';

  @override
  String accessAndroid(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿',
        'other': '이 휴대폰',
      },
    );
    return '$_temp0에서 재생 중인 미디어를 보려면 Ferret에 알림 접근 권한이 필요해요. 여기서는 미디어 제어 정보만 읽어요.';
  }

  @override
  String get accessMacos => 'macOS가 Ferret이 Music과 Spotify를 제어하도록 한 번 물어봐요.';

  @override
  String get accessDenied =>
      'Ferret이 아직 Music이나 Spotify를 제어할 수 없어요. 시스템 설정 → 개인정보 보호 및 보안 → 자동화에서 허용하세요.';

  @override
  String get accessAllow => '접근 허용';

  @override
  String get accessOpenSettings => '설정 열기';

  @override
  String get accessCheckAgain => '다시 확인';

  @override
  String get limitMacos =>
      'Mac에서는 Ferret이 Music과 Spotify를 볼 수 있어요. macOS는 앱이 다른 플레이어를 보지 못하게 해요.';

  @override
  String limitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'iPad',
        'other': 'iPhone',
      },
    );
    return '$_temp0에서는 앱이 다른 앱의 재생 정보를 볼 수 없어요. 다른 기기의 미디어는 계속 보고 제어할 수 있어요.';
  }

  @override
  String get limitWindows =>
      'Ferret은 Windows 미디어 컨트롤에 표시되는 플레이어를 볼 수 있어요. 볼륨은 이 PC에서만 조절돼요.';

  @override
  String get limitLinux => 'Ferret은 대부분의 Linux 플레이어가 지원하는 MPRIS 플레이어를 볼 수 있어요.';

  @override
  String get back => '뒤로';

  @override
  String get nowPlayingShort => '재생 중';

  @override
  String controlMediaOn(String device) {
    return '$device 기기에서 재생 중인 미디어 제어';
  }
}
