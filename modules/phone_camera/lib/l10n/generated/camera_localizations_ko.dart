// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'camera_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class CameraLocalizationsKo extends CameraLocalizations {
  CameraLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '카메라';

  @override
  String get takePhoto => '사진 찍기';

  @override
  String get scanDocument => '문서 스캔';

  @override
  String askPhotoTitle(String device) {
    return '$device 기기에서 사진을 요청해요';
  }

  @override
  String askDocumentTitle(String device) {
    return '$device 기기에서 문서 스캔을 요청해요';
  }

  @override
  String get askBody => '셔터를 누르기 전에는 아무것도 촬영되지 않아요.';

  @override
  String get askCapturing => '카메라가 열려 있어요.';

  @override
  String get askTakePhoto => '사진 찍기';

  @override
  String get askScan => '스캔';

  @override
  String get askNotNow => '나중에';

  @override
  String noticeBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 태블릿에서',
        'other': '이 휴대폰에서',
      },
    );
    return '$_temp0 탭해서 답하세요.';
  }

  @override
  String activityWaiting(String device) {
    return '$device 기기의 사진을 기다리는 중';
  }

  @override
  String activityWaitingScan(String device) {
    return '$device 기기의 스캔을 기다리는 중';
  }

  @override
  String activityWaitingDetail(String device) {
    return '$device 기기에서 촬영하세요.';
  }

  @override
  String activityReceiving(String device) {
    return '$device 기기에서 사진을 받는 중';
  }

  @override
  String activityPhoto(String device) {
    return '$device 기기에서 찍은 사진';
  }

  @override
  String activityScan(String device) {
    return '$device 기기에서 스캔한 문서';
  }

  @override
  String get activityOnClipboard => '클립보드에 있어요';

  @override
  String get activityInFolder => '받는 폴더에 있어요';

  @override
  String get copy => '복사';

  @override
  String get cancel => '취소';

  @override
  String get tryAgain => '다시 시도';

  @override
  String endDeclined(String device) {
    return '$device 기기에서 나중에 하기로 했어요';
  }

  @override
  String endCancelled(String device) {
    return '$device 기기에서 사진을 찍지 않았어요';
  }

  @override
  String endUnsupported(String device) {
    return '$device 기기에서는 할 수 없어요';
  }

  @override
  String get endUnsupportedDetail => 'Ferret이 열 수 있는 카메라나 문서 스캐너가 없어요.';

  @override
  String endNoPermission(String device) {
    return '$device 기기에서 카메라 접근이 허용되지 않았어요';
  }

  @override
  String get endNoPermissionDetail => '휴대폰 설정에서 Ferret의 카메라 접근을 허용하세요.';

  @override
  String endBusy(String device) {
    return '$device 기기의 카메라가 이미 열려 있어요';
  }

  @override
  String endOffline(String device) {
    return '$device 기기가 연결되어 있지 않아요';
  }

  @override
  String endFailed(String device) {
    return '$device 기기의 사진이 도착하지 않았어요';
  }

  @override
  String endExpired(String device) {
    return '$device 기기에서 아무도 사진을 찍지 않았어요';
  }
}
