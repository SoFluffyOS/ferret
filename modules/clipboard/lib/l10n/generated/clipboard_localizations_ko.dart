// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'clipboard_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class ClipboardLocalizationsKo extends ClipboardLocalizations {
  ClipboardLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '클립보드';

  @override
  String sentTo(String devices) {
    return '보낸 기기: $devices';
  }

  @override
  String get sentNowhere => '여기에만 복사됨, 연결된 기기 없음';

  @override
  String get sentWaiting => '기기가 연결되기를 기다리는 중';

  @override
  String sentWhenBack(String devices) {
    return '다시 연결된 뒤 보낸 기기: $devices';
  }

  @override
  String get skippedSensitive => '동기화 안 됨: 비공개 항목';

  @override
  String get skippedImagesOff => '동기화 안 됨: 이미지 동기화가 꺼져 있어요';

  @override
  String get skippedTooLarge => '동기화 안 됨: 크기가 너무 커요';

  @override
  String writeFailed(String device) {
    return '$device 기기에서 받았지만 아직 이 클립보드에 없어요. 복사를 탭하세요.';
  }

  @override
  String activityCopiedOn(String device) {
    return '$device 기기에서 복사함';
  }

  @override
  String get activityNotSent => '클립보드를 보내지 않았어요';

  @override
  String activityQuote(String text) {
    return '“$text”';
  }

  @override
  String get imageLabel => '이미지';

  @override
  String get privateCleared => '비공개 항목, 메모리에서 삭제됨';

  @override
  String get privateHidden => '비공개 항목';

  @override
  String get copy => '복사';

  @override
  String get copied => '복사됨';

  @override
  String get sendClipboard => '클립보드 보내기';

  @override
  String get offerBackgroundSend => '복사한 내용을 백그라운드에서도 알아서 보내요.';

  @override
  String get offerTurnOn => '켜기';

  @override
  String get offerTile => '빠른 설정의 Ferret 타일로 한 번에 클립보드를 보내세요.';

  @override
  String get offerAddTile => '타일 추가';

  @override
  String get resultSent => '보냈어요.';

  @override
  String get resultNothingToSend => '클립보드가 비어 있거나 텍스트와 이미지가 아닌 내용이에요.';

  @override
  String get resultDuplicate => '이미 보냈어요.';

  @override
  String get resultSensitive =>
      '보내지 않았어요. 복사한 앱에서 비공개 항목으로 표시했어요. 이런 항목을 보내려면 설정 → 클립보드에서 비밀번호 포함을 켜세요.';

  @override
  String get resultImagesOff =>
      '보내지 않았어요. 이미지가 꺼져 있어요. 보내려면 설정 → 클립보드에서 이미지를 켜세요.';

  @override
  String get resultTooLarge => '보내지 않았어요. 크기 제한을 넘었어요.';

  @override
  String get resultNoDevices =>
      '연결된 기기가 없어요. 같은 Wi-Fi에 있는 다른 기기에서 Ferret을 여세요.';

  @override
  String get resultFailed => '기기에 연결할 수 없어요. 같은 Wi-Fi에 있는지 확인하고 다시 시도하세요.';

  @override
  String get summarySyncs => '자동 동기화';

  @override
  String get summarySends => '자동으로 보냄';

  @override
  String get summaryByHand => '직접 보내기';

  @override
  String get healthSyncs => '자동 동기화';

  @override
  String get healthByHand => '직접 보내기';

  @override
  String healthOnlyHereSends(String name) {
    return '여기서는 자동으로 보내요. $name 기기는 직접 보내요.';
  }

  @override
  String healthOnlyTheySend(String name) {
    return '$name 기기는 자동으로 보내요. 여기서는 직접 보내세요.';
  }

  @override
  String healthUnsupported(String name) {
    return '$name 기기의 Ferret 업데이트가 필요해요';
  }

  @override
  String get settingsBackgroundSendLost =>
      '백그라운드 전송이 멈췄어요. Shizuku나 루트가 더 이상 켜져 있지 않아요. 설정 → 제어 → 추가 기능에서 다시 설정하세요.';

  @override
  String get settingsAutoSend => '자동으로 보내기';

  @override
  String get settingsAutoSendBody => '여기서 복사한 내용을 연결된 기기로 보내요.';

  @override
  String settingsAutoSendBodyManual(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서는',
        'other': '이 휴대폰에서는',
      },
    );
    return '$_temp0 Ferret 안에서 복사한 내용만 자동으로 보낼 수 있어요. 나머지는 클립보드 보내기를 사용하세요.';
  }

  @override
  String get settingsBackgroundSend => '백그라운드에서 자동으로 보내기';

  @override
  String get settingsBackgroundSendBody =>
      'Ferret이 닫혀 있어도 어떤 앱에서든 복사한 텍스트를 보내요. 추가 기능(Shizuku 또는 루트)을 사용해요. 이미지는 여전히 클립보드 보내기가 필요해요.';

  @override
  String get settingsWhyManual => '왜 클립보드 보내기가 필요한가요?';

  @override
  String get settingsWhyManualAndroid =>
      'Android는 앱이 백그라운드에서 클립보드를 읽지 못하게 해요. 복사한 뒤 Ferret 앱, 알림 또는 빠른 설정 타일에서 클립보드 보내기를 탭하세요.';

  @override
  String get settingsWhyManualIos =>
      'iPhone은 사용자가 요청할 때만 앱이 클립보드를 읽을 수 있어요. 복사한 뒤 클립보드 보내기를 탭하세요.';

  @override
  String get settingsBackgroundSendLocked =>
      'Shizuku나 루트가 필요해요. 설정 → 제어 → 추가 기능에서 설정하세요.';

  @override
  String get settingsAutoReceive => '자동으로 받기';

  @override
  String get settingsAutoReceiveBody =>
      '기기에서 보낸 내용을 바로 이 클립보드에 넣어요. 꺼져 있으면 도착한 항목 옆의 복사를 탭하세요.';

  @override
  String get settingsImages => '이미지';

  @override
  String settingsImagesBody(int megabytes) {
    return '복사한 이미지를 최대 ${megabytes}MB까지 동기화해요.';
  }

  @override
  String get settingsSensitive => '비밀번호 포함';

  @override
  String settingsSensitiveBody(int minutes) {
    return '기본값은 꺼짐이며 복사한 비밀번호는 건너뛰어요. 켜면 동기화되고 $minutes분 뒤에 지워져요.';
  }

  @override
  String settingsHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기록 $count개, 메모리에만 있어요.',
      zero: '기록이 비어 있어요. 기록은 메모리에만 있고 디스크에는 저장되지 않아요.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearHistory => '기록 지우기';

  @override
  String get settingsWhyManualWayland =>
      'Wayland에서는 맨 앞에 있는 창만 새로 복사한 내용을 알 수 있어요. GNOME에서는 이를 피할 방법이 없어서, Ferret 창이 다시 맨 앞에 오거나 기기 또는 트레이에서 클립보드 보내기를 고를 때 복사한 내용을 보내요. KDE Plasma와 Sway에서는 wl-clipboard(Plasma 6.5 이상은 2.3 이상)를 설치하면 Ferret이 알아서 감시해요.';

  @override
  String get settingsAutoSendBodyWayland =>
      '이 데스크톱에서는 Ferret 창이 맨 앞에 있을 때 복사한 내용이 전송돼요. 나머지는 클립보드 보내기를 사용하세요.';

  @override
  String get recentClips => '최근 복사한 항목';

  @override
  String get recentClipsMenu => '최근 복사한 항목…';

  @override
  String get recentClipsEmpty => '아직 복사한 항목이 없어요. 여기나 내 기기에서 복사한 내용이 이곳에 나타나요.';

  @override
  String get recentClipsNote =>
      '최근 20개를 Ferret이 종료될 때까지 메모리에 보관해요. 비공개 항목은 표시되지 않아요.';

  @override
  String recentClipsKeys(String keys) {
    return '어느 앱에서든 $keys 키로 열 수 있어요.';
  }

  @override
  String recentFrom(String device) {
    return '$device 기기에서';
  }

  @override
  String get recentCopiedHere => '여기서 복사함';

  @override
  String get recentHidden => '이 기기의 미리보기는 여기서 숨겨져 있어요. 복사는 그대로 돼요.';

  @override
  String get recentClipsDrag => '항목을 아무 앱으로 끌어다 놓으세요.';
}
