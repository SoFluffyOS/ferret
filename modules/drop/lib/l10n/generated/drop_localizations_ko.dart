// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'drop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class DropLocalizationsKo extends DropLocalizations {
  DropLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '파일';

  @override
  String get cardEmpty => '파일을 여기에 놓아서 내 기기로 보내세요.';

  @override
  String get cardEmptyPhone => '사진과 파일을 다른 기기로 보내세요.';

  @override
  String get otherApps => '다른 휴대폰에서 파일 받기 허용';

  @override
  String get sendFiles => '파일 보내기';

  @override
  String activityFrom(String what, String device) {
    return '$device 기기에서 받은 $what';
  }

  @override
  String activityTo(String what, String device) {
    return '$device 기기로 보낸 $what';
  }

  @override
  String get activityText => '텍스트';

  @override
  String activitySavedTo(String folder) {
    return '$folder에 저장됨';
  }

  @override
  String get activitySaved => '저장됨';

  @override
  String get activitySent => '보냄';

  @override
  String activityProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String activityProgressEta(String done, String total, String eta) {
    return '$done / $total · $eta 남음';
  }

  @override
  String get activityWaiting => '답을 기다리는 중…';

  @override
  String activityOffer(String device) {
    return '$device 기기에서 보내려고 해요';
  }

  @override
  String activityOfferSize(String what, String size) {
    return '$what · $size';
  }

  @override
  String get actionRevealFinder => 'Finder에서 보기';

  @override
  String get guestTitle => 'Quick Share 또는 LocalSend로 파일 받기';

  @override
  String get guestTitleLocalSend => 'LocalSend로 파일 받기';

  @override
  String get guestBody =>
      '페어링하지 않은 사람이 Quick Share, LocalSend 또는 Ferret으로 파일 하나를 보낼 수 있어요. 다른 건 볼 수 없어요. 10분이 지나거나 파일이 도착하면 닫혀요.';

  @override
  String get guestBodyLocalSend =>
      '페어링하지 않은 사람이 LocalSend 또는 Ferret으로 파일 하나를 보낼 수 있어요. 다른 건 볼 수 없어요. 10분이 지나거나 파일이 도착하면 닫혀요.';

  @override
  String get guestBodyFerret =>
      '페어링하지 않은 사람이 Ferret으로 파일 하나를 보낼 수 있어요. 다른 건 볼 수 없어요. 10분이 지나거나 파일이 도착하면 닫혀요.';

  @override
  String get guestBodyQuickShare =>
      '페어링하지 않은 사람이 Quick Share 또는 Ferret으로 파일 하나를 보낼 수 있어요. 다른 건 볼 수 없어요. 10분이 지나거나 파일이 도착하면 닫혀요.';

  @override
  String get guestTitleQuickShare => 'Quick Share로 파일 받기';

  @override
  String get guestTitleFerret => 'Ferret으로 파일 받기';

  @override
  String get guestAction => '한 번만 허용';

  @override
  String get guestWaiting =>
      '손님의 파일 하나를 받을 수 있게 열려 있어요. 상대 기기에서 아래 이름을 고르면 먼저 허락을 물어봐요. 파일이 도착하면 닫혀요.';

  @override
  String get guestUnseen =>
      '상대에게 보이지 않나요? 호텔이나 게스트 Wi-Fi는 기기끼리 연결을 막는 경우가 많아요. 휴대폰 핫스팟을 써 보세요.';

  @override
  String get clearFinished => '완료 항목 지우기';

  @override
  String transferFiles(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '$name',
    );
    return '$_temp0';
  }

  @override
  String get transferText => '텍스트';

  @override
  String statusWaitingOutgoing(String device) {
    return '$device 기기가 수락하기를 기다리는 중…';
  }

  @override
  String statusWaitingIncoming(String device) {
    return '$device 기기에서 이 파일을 보내려고 해요';
  }

  @override
  String statusSending(String device, String done, String total) {
    return '$device 기기로 · $done / $total';
  }

  @override
  String statusReceiving(String device, String done, String total) {
    return '$device 기기에서 · $done / $total';
  }

  @override
  String statusSpeed(String speed) {
    return '$speed/초';
  }

  @override
  String statusSpeedEta(String speed, String eta) {
    return '$speed/초 · $eta 남음';
  }

  @override
  String get statusVerifying => '파일을 확인하는 중…';

  @override
  String statusSent(String device) {
    return '$device 기기로 보냄 ✓';
  }

  @override
  String statusReceived(String device) {
    return '저장됨 ✓ · $device 기기에서';
  }

  @override
  String statusTextReceived(String device) {
    return '$device 기기에서';
  }

  @override
  String get statusCancelled => '취소됨';

  @override
  String get statusDeclined => '거절됨';

  @override
  String failureDeclined(String device) {
    return '$device 기기에서 거절했어요.';
  }

  @override
  String failureTimedOut(String device) {
    return '$device 기기가 제때 답하지 않았어요.';
  }

  @override
  String failureDisconnected(String device) {
    return '$device 기기가 오프라인이 됐어요. 다시 연결되면 이어서 받아요.';
  }

  @override
  String failureDisconnectedSending(String device) {
    return '$device 기기가 오프라인이 됐어요. 다시 연결되면 이어서 보내요.';
  }

  @override
  String statusPaused(String done, String total, String device) {
    return '$done / $total에서 일시 정지됐어요. $device 기기가 다시 연결되면 이어서 진행돼요.';
  }

  @override
  String statusWaitingForDevice(String device) {
    return '$device 기기를 기다리는 중이에요. 다시 연결되면 바로 진행돼요.';
  }

  @override
  String noticePaused(String device) {
    return '$device 기기와 전송 일시 정지됨';
  }

  @override
  String failureAt(String file, String reason) {
    return '$file: $reason';
  }

  @override
  String failureNotConnected(String device) {
    return '$device 기기가 연결되어 있지 않아요. $device 기기에서 Ferret을 열고 여기서 다시 시도하세요.';
  }

  @override
  String failureUnsupported(String device) {
    return '$device 기기에서 파일을 받으려면 최신 Ferret이 필요해요.';
  }

  @override
  String get failureStorage => '파일을 저장하지 못했어요. 남은 저장 공간과 받는 폴더를 확인하세요.';

  @override
  String failureStorageSending(String device) {
    return '$device 기기에서 파일을 저장하지 못했어요. 저장 공간이 부족할 수 있어요.';
  }

  @override
  String failureOutOfSpace(String name, String needed, String free) {
    return '저장 공간이 부족해요 ($name): 필요한 공간 $needed, 남은 공간 $free';
  }

  @override
  String failureOutOfSpaceSending(String device, String needed, String free) {
    return '$device 기기의 저장 공간이 부족해요. 필요한 공간 $needed, 남은 공간 $free';
  }

  @override
  String get actionStorageSettings => '설정 열기';

  @override
  String get failureChecksum => '파일이 손상된 채로 도착했어요.';

  @override
  String get failureSourceChanged => '보내는 중에 파일이 바뀌었거나 이동했어요.';

  @override
  String failureCancelledByPeer(String device) {
    return '$device 기기에서 취소했어요.';
  }

  @override
  String failureUnknownTransfer(String device) {
    return '$device 기기에서 이 전송을 찾을 수 없어요. 다시 보내세요.';
  }

  @override
  String failureProtocol(String device) {
    return '$device 기기와 문제가 생겼어요.';
  }

  @override
  String get actionOpen => '열기';

  @override
  String get actionReveal => '폴더에서 보기';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get actionResume => '이어서 하기';

  @override
  String get actionCancel => '취소';

  @override
  String get actionAccept => '수락';

  @override
  String get actionDecline => '거절';

  @override
  String get actionCopy => '복사';

  @override
  String get actionDismiss => '닫기';

  @override
  String noticeSending(String device) {
    return '$device 기기로 보내는 중';
  }

  @override
  String noticeReceiving(String device) {
    return '$device 기기에서 받는 중';
  }

  @override
  String noticeSent(String device) {
    return '$device 기기로 보냄';
  }

  @override
  String noticeText(String device) {
    return '$device 기기에서 온 텍스트';
  }

  @override
  String noticeFailed(String device) {
    return '$device 기기와 전송이 중단됐어요';
  }

  @override
  String noticeOffer(String device) {
    return '$device 기기에서 무언가 보내려고 해요';
  }

  @override
  String get noticeNoDevice => '보낼 기기가 없어요';

  @override
  String get noticeNoDeviceBody => '내 기기 중 하나에서 Ferret을 연 다음 다시 시도하세요.';

  @override
  String get noticeNothing => '보낼 항목이 없어요';

  @override
  String get noticeNothingBody => '아직 폴더는 보낼 수 없어요. 폴더 안의 파일을 골라 주세요.';

  @override
  String get pickerTitle => '어느 기기로 보낼까요?';

  @override
  String get settingsReceiveFolder => '받는 폴더';

  @override
  String get settingsChange => '변경…';

  @override
  String get settingsUseDefault => '기본값 사용';

  @override
  String get settingsFolderName => '다운로드 안의 폴더 이름';

  @override
  String get settingsSave => '저장';

  @override
  String get settingsAutoAccept => '내 기기에서 오는 파일 자동 수락';

  @override
  String get settingsAutoAcceptBody =>
      '페어링한 기기에서 보낸 파일은 바로 받는 폴더에 저장돼요. 끄면 하나씩 확인해요.';

  @override
  String failurePinRequired(String device) {
    return '$device 기기에서 PIN을 요구해요. 기기 주인에게 PIN을 물어보고 입력하세요.';
  }

  @override
  String failureTooManyAttempts(String device) {
    return '$device 기기에 잘못된 PIN을 너무 많이 입력했어요. 잠시 기다린 뒤 다시 시도하세요.';
  }

  @override
  String failureBusy(String device) {
    return '$device 기기가 다른 전송을 처리하는 중이에요. 끝난 뒤에 다시 시도하세요.';
  }

  @override
  String failureUnreachable(String device) {
    return '$device 기기에 연결할 수 없어요. $device 기기에서 같은 Wi-Fi로 LocalSend를 열어 두세요.';
  }

  @override
  String failureUntrusted(String device) {
    return '$device 기기가 알려 준 기기와 달라요. 아무것도 보내지 않았어요.';
  }

  @override
  String get actionEnterPin => 'PIN 입력';

  @override
  String pinTitle(String device) {
    return '$device 기기의 PIN';
  }

  @override
  String get pinLabel => 'PIN';

  @override
  String get pinSend => '보내기';

  @override
  String offerFrom(String model, String address) {
    return '$model · $address';
  }

  @override
  String offerFingerprint(String fingerprint) {
    return '지문 코드 $fingerprint';
  }

  @override
  String offerFiles(String names) {
    return '$names';
  }

  @override
  String offerFilesMore(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '$names 외 $_temp0';
  }

  @override
  String offerTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '파일 1개',
    );
    return '$_temp0 · $size';
  }

  @override
  String offerWarning(String device) {
    return '$device 기기는 Ferret에 페어링되어 있지 않아요. 보내기로 한 파일일 때만 수락하세요.';
  }

  @override
  String get pickerLocalSend => 'LocalSend';

  @override
  String pickerLocalSendModel(String model) {
    return 'LocalSend · $model';
  }

  @override
  String get pickerScanning => 'LocalSend 기기를 찾는 중…';

  @override
  String get pickerNoLocalSend =>
      'LocalSend 기기를 찾을 수 없어요. 상대 기기에서 같은 Wi-Fi로 LocalSend를 여세요.';

  @override
  String get pickerNoDevices => '연결된 기기가 없어요.';

  @override
  String get pickerSearchAgain => '다시 검색';

  @override
  String get pickerLinkTitle => '어느 기기로 링크를 보낼까요?';

  @override
  String get pickerOpenTitle => '또는 그 기기에서 바로 열기';

  @override
  String pickerOpenOn(String device) {
    return '$device 기기에서 열기';
  }

  @override
  String noticeGone(String device) {
    return '$device 기기를 찾을 수 없어요';
  }

  @override
  String noticeGoneBody(String device) {
    return '$device 기기에서 LocalSend를 연 다음 다시 보내세요.';
  }

  @override
  String get receiveTitle => 'LocalSend';

  @override
  String get receiveOff => 'LocalSend 앱이 있는 기기에서 여기로 보낼 수 있게 해요.';

  @override
  String get receiveStarting => '켜는 중…';

  @override
  String receiveTimed(String alias, String time) {
    return '$alias 이름으로 표시 중 · $time 남음';
  }

  @override
  String receiveAlwaysOn(String alias) {
    return '$alias 이름으로 표시 중 · 계속 켜짐';
  }

  @override
  String get receiveCannotListen => '시작하지 못했어요. 방화벽이나 다른 앱이 막고 있을 수 있어요.';

  @override
  String get receiveNoIdentity => '이 기기를 LocalSend용으로 준비하지 못했어요.';

  @override
  String get receiveTurnOn => '10분 허용';

  @override
  String get receiveTryAgain => '다시 시도';

  @override
  String get receiveStop => '중지';

  @override
  String get settingsLocalSend => 'LocalSend와 함께 사용';

  @override
  String get settingsLocalSendBody =>
      'LocalSend 앱이 있는 기기로 파일을 보내고, 켜 두면 그 기기에서 받을 수도 있어요. LocalSend에서 오는 파일은 하나하나 먼저 물어봐요.';

  @override
  String get settingsReceiveAlways => 'LocalSend에서 항상 받기';

  @override
  String get settingsReceiveAlwaysBody =>
      '다시 시작한 뒤에도 같은 네트워크의 LocalSend 기기에 이 기기가 계속 보여요. 끄면 요청할 때 10분 동안만 보여요.';

  @override
  String failureConnectionLost(String device) {
    return '$device 기기와 연결이 끊겼어요. $device 기기에서 다시 보내세요.';
  }

  @override
  String failureQuickShare(String device) {
    return '$device 기기와 문제가 생겼어요. $device 기기에서 다시 보내세요.';
  }

  @override
  String offerPin(String pin, String device) {
    return 'PIN $pin. $device 기기의 PIN과 같아야 해요.';
  }

  @override
  String noticePin(String pin) {
    return 'PIN $pin';
  }

  @override
  String offerCode(String code, String device) {
    return '코드 $code. $device에 표시된 코드와 같아야 해요.';
  }

  @override
  String noticeCode(String code) {
    return '코드 $code';
  }

  @override
  String guestSendingCode(String device, String code) {
    return '$device에 코드 $code가 표시되는지 확인하세요.';
  }

  @override
  String get pickerGuest => 'Ferret, 페어링 안 됨';

  @override
  String get quickShareTitle => 'Quick Share';

  @override
  String get quickShareOff => 'Ferret이 없는 Android 휴대폰에서 여기로 보낼 수 있게 해요.';

  @override
  String get quickShareFinishing => '더 이상 보이지 않아요. 전송을 마무리하는 중…';

  @override
  String get quickShareCannotAdvertise => '표시하지 못했어요. 방화벽이나 VPN이 막고 있을 수 있어요.';

  @override
  String get quickShareTurnOn => '10분 표시';

  @override
  String get settingsQuickShare => 'Quick Share와 함께 사용';

  @override
  String get settingsQuickShareBody =>
      '이 기기를 표시해 두는 동안 Android 휴대폰이 Quick Share로 파일을 보낼 수 있어요. 파일마다 먼저 물어봐요.';

  @override
  String get healthOk => '아직 보낸 파일이 없어요';

  @override
  String healthArrive(String folder) {
    return '$folder에 저장돼요';
  }

  @override
  String healthLastSent(String name) {
    return '$name 기기가 내가 마지막으로 보낸 파일을 받았어요';
  }

  @override
  String healthLastReceived(String name) {
    return '$name 기기에서 마지막으로 보낸 파일이 도착했어요';
  }

  @override
  String healthDeclinedThere(String name) {
    return '$name 기기가 내가 마지막으로 보낸 파일을 거절했어요';
  }

  @override
  String healthDeclinedHere(String name) {
    return '$name 기기에서 마지막으로 보낸 파일을 내가 거절했어요';
  }

  @override
  String healthCancelledThere(String name) {
    return '$name 기기에서 마지막 전송을 취소했어요';
  }

  @override
  String get healthCancelledHere => '마지막 전송을 취소했어요';

  @override
  String healthNoAnswerThere(String name) {
    return '마지막으로 보냈을 때 $name 기기가 답하지 않았어요';
  }

  @override
  String healthNoAnswerHere(String name) {
    return '$name 기기에서 마지막으로 보낸 파일을 제때 수락하지 않았어요';
  }

  @override
  String get healthSendAgain => '여기서 파일을 다시 보내세요.';

  @override
  String healthSendAgainThere(String name) {
    return '$name 기기에서 파일을 다시 보내세요.';
  }

  @override
  String summaryFolder(String folder) {
    return '$folder에 저장';
  }

  @override
  String get summaryOff => '꺼짐';

  @override
  String get summaryAlwaysReceives => '항상 받기';

  @override
  String get summaryReceivingNow => '받는 중';

  @override
  String get summaryReceivesOnAsk => '허용할 때 받기';

  @override
  String get summaryCannotReceive => '지금은 받을 수 없어요';

  @override
  String sizeBytes(String value) {
    return '${value}B';
  }

  @override
  String sizeKilobytes(String value) {
    return '${value}KB';
  }

  @override
  String sizeMegabytes(String value) {
    return '${value}MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '${value}GB';
  }

  @override
  String etaSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초',
    );
    return '$_temp0';
  }

  @override
  String etaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0';
  }

  @override
  String etaHours(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String filesDropHere(String device) {
    return '파일을 여기에 놓아서 $device 기기로 보내세요.';
  }

  @override
  String filesPickToSend(String device) {
    return '$device 기기로 보낼 사진과 파일을 고르세요.';
  }

  @override
  String get filesChoose => '파일 선택…';

  @override
  String filesOffline(String device) {
    return '$device 기기가 연결되어 있지 않아요. 연결되면 파일을 보내세요.';
  }

  @override
  String get filesRecent => '보낸 파일과 받은 파일';

  @override
  String filesNone(String device) {
    return '$device 기기로 보낸 파일과 그 기기에서 받은 파일이 여기에 표시돼요.';
  }

  @override
  String get back => '뒤로';

  @override
  String progressWeak(String progress) {
    return '연결 약함 · $progress';
  }

  @override
  String get actionTryAll => '모두 다시 시도';

  @override
  String failureFoldersUnsupported(String device) {
    return '$device 기기의 Ferret이 너무 오래되어 폴더를 받을 수 없어요. 업데이트하거나 파일만 보내세요.';
  }

  @override
  String get actionSendLoose => '파일만 보내기';

  @override
  String get filesChooseFolder => '폴더 선택…';

  @override
  String get sendFolder => '폴더 보내기';

  @override
  String folderFilesDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '파일 $total개 중 $done개',
      one: '파일 1개 중 $done개',
    );
    return '$_temp0';
  }

  @override
  String folderProgressDone(String files, String size) {
    return '$files · $size';
  }

  @override
  String folderSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '링크 또는 특수 파일 $count개 제외됨',
      one: '링크 또는 특수 파일 1개 제외됨',
    );
    return '$_temp0';
  }

  @override
  String get folderFilesApp => '파일 › Ferret';

  @override
  String iphoneKeepOpen(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '이 iPad',
        'other': '이 iPhone',
      },
    );
    return '보내는 동안 $_temp0에서 Ferret을 열어 두세요.';
  }

  @override
  String get heldTitle => 'Ferret이 잠겨 있는 동안 들어온 항목을 보낼까요?';

  @override
  String heldBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ferret이 잠겨 있는 동안 $count개 항목이 공유됐어요.',
      one: 'Ferret이 잠겨 있는 동안 1개 항목이 공유됐어요.',
    );
    return '$_temp0';
  }

  @override
  String get heldSend => '보내기';

  @override
  String get heldDiscard => '버리기';
}
