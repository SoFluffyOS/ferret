// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'find_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class FindLocalizationsKo extends FindLocalizations {
  FindLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '찾기';

  @override
  String get ring => '벨 울리기';

  @override
  String get foundIt => '찾았어요';

  @override
  String get stop => '중지';

  @override
  String get ringAgain => '다시 울리기';

  @override
  String get dismiss => '닫기';

  @override
  String get done => '완료';

  @override
  String get ringingTitle => 'Ferret이 울리고 있어요';

  @override
  String ringingBody(String name) {
    return '$name 기기에서 이 기기를 찾고 있어요.';
  }

  @override
  String get ringingMuted => '이 기기는 무음 상태라서 진동만 울려요.';

  @override
  String get ringingHere => '이 기기가 울리고 있어요';

  @override
  String findDevice(String name) {
    return '$name 기기 찾기';
  }

  @override
  String outgoingRequesting(String name) {
    return '$name 기기에 벨 울리기를 요청하는 중…';
  }

  @override
  String outgoingRinging(String name) {
    return '$name 기기를 울리는 중…';
  }

  @override
  String get outgoingRingingDetail => '최대 2분 동안 울리고, 누군가 찾았어요를 탭하면 멈춰요.';

  @override
  String outgoingRingingMuted(String name) {
    return '$name 기기는 무음 상태라서 진동만 울려요. $name 기기에서 Ferret → 설정 → 제어를 열고 무음에서도 울리기를 켜세요.';
  }

  @override
  String outgoingFound(String name) {
    return '$name 기기를 찾았어요.';
  }

  @override
  String outgoingTimedOut(String name) {
    return '$name 기기의 벨이 저절로 멈췄어요.';
  }

  @override
  String outgoingStoppedHere(String name) {
    return '$name 기기의 벨을 멈췄어요.';
  }

  @override
  String outgoingStoppedElsewhere(String name) {
    return '다른 기기에서 $name 기기의 벨을 멈췄어요.';
  }

  @override
  String outgoingNoSound(String name) {
    return '$name 기기에서 소리를 재생하지 못했어요.';
  }

  @override
  String outgoingNoSoundDetail(String name) {
    return '$name 기기에서 소리가 나는지 확인한 다음 다시 울려 보세요.';
  }

  @override
  String outgoingUnreachable(String name) {
    return '$name 기기가 응답하지 않아요.';
  }

  @override
  String outgoingUnreachableDetail(String name) {
    return '$name 기기가 켜져 있고 같은 Wi-Fi에 있는지 확인한 다음 다시 울려 보세요.';
  }

  @override
  String outgoingNotSupported(String name) {
    return '$name 기기는 아직 벨을 울릴 수 없어요.';
  }

  @override
  String outgoingNotSupportedDetail(String name) {
    return '$name 기기에서 Ferret을 업데이트한 다음 다시 울려 보세요.';
  }

  @override
  String outgoingLostConnection(String name) {
    return '$name 기기와 연결이 끊겼어요.';
  }

  @override
  String outgoingLostConnectionDetail(String name) {
    return '$name 기기는 최대 2분 동안 계속 울리고, 그 기기에서 찾았어요를 탭하면 멈춰요.';
  }

  @override
  String get settingsRingOnSilent => '무음에서도 울리기';

  @override
  String get settingsRingOnSilentAndroid =>
      '무음이나 방해 금지 중에도 최대 볼륨으로 울려요. 끝나면 볼륨이 원래대로 돌아와요.';

  @override
  String get settingsRingOnSilentMac =>
      '울리는 동안 볼륨을 높이고 음소거를 해제한 뒤, 끝나면 원래대로 돌려놓아요.';

  @override
  String get settingsFlashTorch => '손전등 깜박이기';

  @override
  String get settingsFlashTorchBody => '울리는 동안 손전등이 깜박여서 어두운 곳에서도 쉽게 찾을 수 있어요.';

  @override
  String get settingsDndOn => '방해 금지 중에도 울려요.';

  @override
  String get settingsDndOff => '방해 금지 접근이 꺼져 있어요';

  @override
  String settingsDndHowTo(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿은',
        'other': '이 휴대폰은',
      },
    );
    return '허용하지 않으면 $_temp0 무음에서는 울리지만 방해 금지 중에는 조용해요. 설정에서 허용을 탭하고 목록에서 Ferret을 찾아 켜세요.';
  }

  @override
  String get settingsDndStillOff => '아직 꺼져 있어요. 목록에서 Ferret을 찾아 켠 다음 돌아오세요.';

  @override
  String get settingsAllow => '설정에서 허용';

  @override
  String get settingsOpenFailed =>
      '설정을 열 수 없어요. 설정 → 알림 → 방해 금지 접근에서 Ferret을 켜세요.';

  @override
  String get settingsFullScreenOff => '잠금 화면 위에 벨 화면을 표시할 수 없어요';

  @override
  String get settingsFullScreenHowTo =>
      '소리와 알림은 그대로 받을 수 있어요. 전체 화면 알림을 허용하면 찾았어요 버튼을 바로 볼 수 있어요.';

  @override
  String settingsLimitIos(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 iPad는',
        'other': '이 iPhone은',
      },
    );
    return '$_temp0 Ferret이 열려 있는 동안에만 무음에서도 울려요. iOS는 앱이 화면을 벗어나면 곧 멈춰요.';
  }

  @override
  String get settingsLimitDesktop => '현재 볼륨으로 울려요. 소리를 켜 두세요.';

  @override
  String get settingsLimitNoPlayer =>
      '소리 재생 프로그램을 찾을 수 없어서 이 컴퓨터는 울릴 수 없어요. pw-play, paplay 또는 aplay를 설치하세요.';

  @override
  String get settingsTestRing => '벨 테스트';

  @override
  String get settingsTestRingBody => '이 기기를 5초 동안 울려요.';

  @override
  String get summaryOnSilent => '무음에서도 울림';

  @override
  String get summaryQuietOnSilent => '무음에서는 조용함';

  @override
  String get summaryQuietInDnd => '방해 금지 중에는 조용함';

  @override
  String get summaryCurrentVolume => '현재 볼륨으로 울림';

  @override
  String get summaryWhileOpen => 'Ferret이 열려 있을 때 울림';

  @override
  String get summaryCantRing => '아직 울릴 수 없어요';

  @override
  String healthChecking(String name) {
    return '$name 기기 확인하는 중…';
  }

  @override
  String healthNeedsPermissionHelp(String name) {
    return '$name 기기에서 Ferret → 설정 → 제어를 열고 무음에서도 울리기의 설정에서 허용을 탭하세요.';
  }

  @override
  String healthUnsupportedHelp(String name) {
    return '$name 기기에서 Ferret을 업데이트하세요.';
  }

  @override
  String healthLoud(String name) {
    return '무음에서도 울려요';
  }

  @override
  String healthFollowsSilent(String name) {
    return '울리지만 무음에서는 조용해요';
  }

  @override
  String healthNeedsAppOpen(String name) {
    return '$name 기기에서 Ferret이 열려 있을 때만 울려요';
  }

  @override
  String healthNeedsPermission(String name) {
    return '방해 금지 때문에 $name 기기가 조용해요';
  }

  @override
  String healthNotAnswering(String name) {
    return '$name 기기가 마지막 벨에 응답하지 않았어요';
  }

  @override
  String healthNoSound(String name) {
    return '$name 기기에서 지난번에 소리를 재생하지 못했어요';
  }

  @override
  String healthUnsupported(String name) {
    return '$name 기기의 Ferret 업데이트가 필요해요';
  }

  @override
  String ringToFind(String name) {
    return '$name 기기를 울려서 찾기';
  }
}
