// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'photos_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class PhotosLocalizationsKo extends PhotosLocalizations {
  PhotosLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '사진';

  @override
  String get back => '뒤로';

  @override
  String get autoScreenshots => '새 스크린샷을 자동으로 받기';

  @override
  String autoScreenshotsBody(String device) {
    return '$device 기기에서 찍은 스크린샷이 양쪽에서 Ferret이 실행 중인 동안 여기로 도착해요.';
  }

  @override
  String get recent => '최근';

  @override
  String get select => '선택';

  @override
  String get cancel => '취소';

  @override
  String saveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장 저장',
    );
    return '$_temp0';
  }

  @override
  String get save => '저장';

  @override
  String get saving => '저장하는 중…';

  @override
  String get openSaved => '열기';

  @override
  String get revealSaved => '폴더에서 보기';

  @override
  String get revealSavedFinder => 'Finder에서 보기';

  @override
  String get saved => '받는 폴더에 저장했어요.';

  @override
  String get saveFailed => '저장하지 못했어요. 다시 시도하세요.';

  @override
  String limited(String device) {
    return '$device 기기에서 선택한 사진만 공유해요.';
  }

  @override
  String get allowMore => '더 많은 사진 허용';

  @override
  String loading(String device) {
    return '$device 기기에서 사진을 불러오는 중…';
  }

  @override
  String offline(String device) {
    return '$device 기기가 오프라인이에요. 다시 연결되면 사진이 여기에 나타나요.';
  }

  @override
  String unsupported(String device) {
    return '$device 기기에서 사진을 공유하려면 최신 Ferret이 필요해요.';
  }

  @override
  String failed(String device) {
    return '$device 기기가 응답하지 않아요.';
  }

  @override
  String get tryAgain => '다시 시도';

  @override
  String notAllowedTitle(String device) {
    return '$device 기기에서 아직 사진을 여기에 공유하지 않아요';
  }

  @override
  String notAllowedBody(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac을',
        'windows': '이 PC를',
        'other': '이 컴퓨터를',
      },
    );
    return '허용하기 전까지 사진은 휴대폰에만 있어요. $device 기기의 Ferret에서 $_temp0 열고, 사용할 수 있는 기능에서 사진 스위치를 켜세요.';
  }

  @override
  String noPermissionTitle(String device) {
    return '$device 기기의 Ferret이 아직 사진을 볼 수 없어요';
  }

  @override
  String noPermissionBody(String device) {
    return '휴대폰에서 Ferret에 사진 접근을 허용하지 않았어요. $device 기기에서 허용하세요.';
  }

  @override
  String askOnDevice(String device) {
    return '$device 기기에 요청';
  }

  @override
  String get askShort => '접근 요청';

  @override
  String askedOnDevice(String device) {
    return '$device 기기에 알림이 도착해 있어요.';
  }

  @override
  String unavailableTitle(String device) {
    return '사진을 보려면 $device 기기에서 Ferret을 여세요';
  }

  @override
  String unavailableBody(String device) {
    return '$device 기기는 Ferret이 열려 있는 동안에만 사진을 공유해요.';
  }

  @override
  String empty(String device) {
    return '$device 기기에 아직 사진이 없어요.';
  }

  @override
  String hidden(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기의 사진은 지금 $_temp0에서 숨겨져 있어요.';
  }

  @override
  String kindPhoto(String date) {
    return '사진, $date';
  }

  @override
  String kindScreenshot(String date) {
    return '스크린샷, $date';
  }

  @override
  String kindVideo(String date) {
    return '동영상, $date';
  }

  @override
  String activitySaving(int count, String device) {
    return '$device 기기에서 사진 $count장 저장 중';
  }

  @override
  String activitySaved(int count, String device) {
    return '$device 기기에서 사진 $count장 저장함';
  }

  @override
  String activityScreenshot(String device) {
    return '$device 기기에서 찍은 스크린샷';
  }

  @override
  String activityFailed(String device) {
    return '$device 기기의 사진을 저장하지 못했어요';
  }

  @override
  String get activityInFolder => '받는 폴더에 있어요';

  @override
  String failOffline(String device) {
    return '$device 기기가 오프라인이 됐어요.';
  }

  @override
  String failNotAllowed(String device, String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$device 기기에서 $_temp0에 사진을 공유하지 않아요.';
  }

  @override
  String failNoPermission(String device) {
    return '$device 기기의 Ferret이 사진을 읽을 수 없어요.';
  }

  @override
  String failMissing(String device) {
    return '그 사진들이 더 이상 $device 기기에 없어요.';
  }

  @override
  String get failOther => '전송이 중단됐어요. 다시 시도하세요.';

  @override
  String permissionLabel(String device) {
    return '$device 기기에서 내 사진 보기 허용';
  }

  @override
  String permissionDetail(String device) {
    return 'Ferret이 실행 중인 동안 최근 사진과 스크린샷을 볼 수 있어요. $device 기기는 보고 저장할 수는 있지만 삭제는 절대 못 해요.';
  }

  @override
  String get permissionDetailLimited =>
      'Ferret은 선택한 사진만 볼 수 있어요. 설정 → 사진에서 변경하세요.';

  @override
  String get permissionDetailDenied => 'Ferret의 사진 접근이 꺼져 있어요. 설정 → 사진에서 켜세요.';

  @override
  String noticeAskTitle(String device) {
    return '$device 기기에서 내 사진을 보려고 해요';
  }

  @override
  String get noticeAskBody => '탭해서 볼 수 있는 사진을 선택하세요.';

  @override
  String get settingsFull => 'Ferret이 모든 사진을 볼 수 있어요.';

  @override
  String get settingsLimited => 'Ferret은 선택한 사진만 볼 수 있어요.';

  @override
  String get settingsDenied => 'Ferret의 사진 접근이 꺼져 있어요.';

  @override
  String get settingsNotAsked => '컴퓨터와 사진을 공유할 때 Ferret이 사진 접근을 요청해요.';

  @override
  String get settingsUnavailable => '지금은 사진을 읽을 수 없어요.';

  @override
  String get allowPhotos => '사진 허용';

  @override
  String get openSettings => '설정 열기';

  @override
  String get settingsPerDevice =>
      '내 사진을 볼 수 있는 컴퓨터는 각 컴퓨터 페이지의 사용할 수 있는 기능에서 정해요. 여기서는 아무것도 삭제되지 않아요.';

  @override
  String settingsSharing(String devices) {
    return '공유 중인 기기: $devices';
  }

  @override
  String get settingsSharingNone => '공유 중인 컴퓨터가 없어요.';

  @override
  String get dragHint => '사진을 아무 앱으로 끌어다 놓으세요.';
}
