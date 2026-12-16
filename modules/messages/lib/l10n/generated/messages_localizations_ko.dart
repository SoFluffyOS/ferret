// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'messages_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class MessagesLocalizationsKo extends MessagesLocalizations {
  MessagesLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '메시지';

  @override
  String cardTitle(String phone) {
    return '메시지 · $phone';
  }

  @override
  String get back => '뒤로';

  @override
  String get explainer => '컴퓨터에서 문자 메시지를 읽고 답장하세요.';

  @override
  String get explainerDetail =>
      'Ferret이 이 휴대폰의 문자 메시지를 읽어서 내 컴퓨터에만 보여줘요. 네트워크 밖으로는 나가지 않아요. 연락처가 있으면 대화에 이름과 사진이 표시돼요.';

  @override
  String get rcsNote =>
      'Google 메시지의 채팅(RCS, 입력 중 점이 나오는 대화)은 다른 앱에서 읽을 수 없어요. 그래도 알림으로 컴퓨터에 전달되고, 거기서 답장할 수 있어요.';

  @override
  String get turnOn => '켜기';

  @override
  String get turnOff => '끄기';

  @override
  String get noTelephony => '이 기기는 문자 메시지를 주고받을 수 없어서 공유할 내용이 없어요.';

  @override
  String get accessOff => 'SMS 접근이 꺼져 있어요';

  @override
  String get accessStillOff =>
      '아직 꺼져 있어요. Ferret이 문자 메시지를 읽을 수 있도록 SMS를 허용하세요.';

  @override
  String get accessHowTo =>
      'Ferret이 문자 메시지를 읽고 보내려면 SMS 권한이, 이름을 표시하려면 연락처 권한이 필요해요.';

  @override
  String get allowAccess => '접근 허용';

  @override
  String get accessBlocked =>
      'Android가 다시 묻지 않아요. Ferret 설정을 열고 권한을 탭한 다음 SMS와 연락처를 허용하세요.';

  @override
  String get openAppSettings => '설정 열기';

  @override
  String get openSettingsFailed =>
      '설정을 열 수 없어요. Android 설정 → 앱 → Ferret → 권한을 직접 여세요.';

  @override
  String get accessOn => '내 컴퓨터에서 문자 메시지를 읽고 답장할 수 있어요';

  @override
  String get contactsOff => '연락처가 꺼져 있어서 대화에 이름 대신 번호가 표시돼요.';

  @override
  String get sendOff => '보내기가 꺼져 있어서 컴퓨터에서 보낸 답장이 전송되지 않아요.';

  @override
  String get offerDescription => '컴퓨터에서 문자 메시지를 읽고 답장하세요.';

  @override
  String get phoneCardNeedsAccess =>
      '메시지가 켜져 있지만 Ferret이 아직 이 휴대폰의 문자 메시지를 읽을 수 없어요.';

  @override
  String get fix => '해결';

  @override
  String get setUp => '설정';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '읽지 않은 메시지 $count개',
      zero: '읽지 않은 메시지 없음',
    );
    return '$_temp0';
  }

  @override
  String get open => '열기';

  @override
  String get conversationsEmpty => '아직 대화가 없어요.';

  @override
  String statusOffline(String name) {
    return '$name 기기가 오프라인이에요. 저장된 메시지는 읽을 수 있고, 다시 연결되면 답장할 수 있어요.';
  }

  @override
  String statusChecking(String name) {
    return '$name 기기에 연결하는 중…';
  }

  @override
  String statusOff(String name) {
    return '$name 기기에서 메시지가 꺼져 있어요. $name 기기에서 Ferret → 더 활용하기 → 메시지를 확인하세요.';
  }

  @override
  String statusNoAccess(String name) {
    return '$name 기기의 Ferret이 아직 문자 메시지를 읽을 수 없어요. $name 기기에서 Ferret을 열고 SMS를 허용하세요.';
  }

  @override
  String statusUnreachable(String name) {
    return '$name 기기가 응답하지 않아요. $name 기기에서 Ferret을 연 다음 다시 시도하세요.';
  }

  @override
  String get healthOk => '문자 읽기와 답장';

  @override
  String healthOff(String name) {
    return '$name 기기에서 꺼져 있어요';
  }

  @override
  String get healthNoAccess => 'Android가 Ferret의 접근을 꺼 두었어요';

  @override
  String get healthChecking => '확인하는 중…';

  @override
  String healthOffHelp(String name) {
    return '$name 기기에서 Ferret → 더 활용하기 → 메시지를 확인하세요.';
  }

  @override
  String healthNoAccessHelp(String name) {
    return '$name 기기에서 Ferret을 열고 SMS를 허용하세요.';
  }

  @override
  String get healthOffThisPhone => '이 휴대폰에서 꺼져 있어요';

  @override
  String get healthOffThisPhoneHelp => '이 휴대폰에서 설정 → 컴퓨터로 보내기 → 메시지를 확인하세요.';

  @override
  String get settingsNeedsAccess => '접근 필요';

  @override
  String settingsNeedsAccessOn(String name) {
    return '$name 기기에서 접근 필요';
  }

  @override
  String healthUnreachable(String name) {
    return '$name 기기가 응답하지 않아요';
  }

  @override
  String get retry => '다시 시도';

  @override
  String get syncing => '최근 대화를 동기화하는 중…';

  @override
  String get loadingOlder => '이전 메시지를 불러오는 중…';

  @override
  String loadFailed(String name) {
    return '$name 기기에서 메시지를 불러오지 못했어요.';
  }

  @override
  String get pickConversation => '대화를 선택하세요';

  @override
  String get composerHint => '문자 메시지';

  @override
  String get send => '보내기';

  @override
  String composerOffline(String name) {
    return '$name 기기가 다시 연결되면 답장하세요.';
  }

  @override
  String composerGroup(String name) {
    return '그룹 문자는 MMS가 필요한데, $name 기기의 메시지 앱에서만 보낼 수 있어요. $name 기기에서 답장하세요.';
  }

  @override
  String composerNoSend(String name) {
    return '$name 기기에서 보내기가 꺼져 있어요. 여기서 답장하려면 $name 기기에서 Ferret을 열고 SMS를 허용하세요.';
  }

  @override
  String get sending => '보내는 중…';

  @override
  String notSentBecause(String reason) {
    return '보내지 못했어요. $reason';
  }

  @override
  String outcomeOffline(String name) {
    return '$name 기기가 연결되어 있지 않아요.';
  }

  @override
  String outcomeNoAccess(String name) {
    return '$name 기기에서 Ferret이 문자 메시지를 보내도록 허용하지 않았어요. $name 기기에서 Ferret을 열고 SMS를 허용하세요.';
  }

  @override
  String get outcomeNoRecipient => '이 대화에는 보낼 사람이 없어요.';

  @override
  String outcomeGroup(String name) {
    return '그룹 문자는 $name 기기에서만 보낼 수 있어요.';
  }

  @override
  String outcomeNoService(String name) {
    return '$name 기기의 신호가 없어요.';
  }

  @override
  String outcomeTimeout(String name) {
    return '$name 기기에서 제때 확인하지 않았어요. 다시 보내기 전에 $name 기기에서 대화를 확인하세요.';
  }

  @override
  String outcomeFailed(String name) {
    return '$name 기기에서 보내지 못했어요. 다시 보내거나 $name 기기에서 직접 보내세요.';
  }

  @override
  String get retrySend => '다시 보내기';

  @override
  String get discard => '삭제';

  @override
  String get kindFailed => '전달 안 됨';

  @override
  String get kindQueued => '보내는 중 대기';

  @override
  String get kindOutbox => '보내는 중…';

  @override
  String get photo => '사진';

  @override
  String get video => '동영상';

  @override
  String get audio => '오디오';

  @override
  String get contactCard => '연락처';

  @override
  String get attachment => '첨부 파일';

  @override
  String attachmentFrom(String name) {
    return '$name: 첨부 파일';
  }

  @override
  String latestFrom(String name, String text) {
    return '$name: $text';
  }

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String get you => '나';

  @override
  String imageFailed(String name) {
    return '$name 기기에서 사진을 불러오지 못했어요.';
  }

  @override
  String get rcsComputerNote =>
      'RCS 채팅은 여기에 표시되지 않아요. 휴대폰 알림으로 도착하고, 거기서 답장할 수 있어요.';

  @override
  String get replyAction => '답장';

  @override
  String activityTitle(String sender, String device) {
    return '$sender · $device';
  }

  @override
  String privateCover(String device) {
    return '$device 기기에 새 문자 메시지';
  }

  @override
  String get markReadAction => '읽음으로 표시';

  @override
  String get replyFailedTitle => '답장을 보내지 못했어요';

  @override
  String noticeTitleCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $count개',
    );
    return '$name · $_temp0';
  }

  @override
  String noticeGroupBody(String sender, String text) {
    return '$sender: $text';
  }

  @override
  String get notifySetting => '새 문자 메시지를 알림으로 표시';

  @override
  String get notifyDetail => '답장 버튼이 함께 표시돼요. 이미 여기서 대화를 열어 둔 경우는 제외해요.';

  @override
  String get forgetHistory => '저장된 메시지 삭제';

  @override
  String forgetDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '휴대폰이 오프라인일 때도 보이도록 Ferret이 최근 메시지를 $_temp0에 보관해요.';
  }

  @override
  String get forgetConfirmTitle => '저장된 메시지를 삭제할까요?';

  @override
  String forgetConfirmBody(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'macOS': '이 Mac',
        'windows': '이 PC',
        'other': '이 컴퓨터',
      },
    );
    return '$_temp0에 저장된 메시지를 삭제해요. 휴대폰에는 모두 그대로 남아 있어요.';
  }

  @override
  String get forgetConfirm => '삭제';

  @override
  String get cancel => '취소';

  @override
  String get searchHint => '이름, 번호, 메시지 검색';

  @override
  String get searchNoMatch => '일치하는 대화가 없어요.';

  @override
  String searchLookedThrough(int count) {
    return '이 컴퓨터의 대화 $count개를 검색했어요.';
  }

  @override
  String get searchFurther => '더 이전 대화 검색';

  @override
  String get copyCode => '코드 복사';

  @override
  String get codeCopied => '복사됨';
}
