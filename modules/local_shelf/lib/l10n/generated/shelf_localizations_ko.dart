// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class ShelfLocalizationsKo extends ShelfLocalizations {
  ShelfLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get title => '임시 보관함';

  @override
  String get barEmpty => '여기에 놓아서 나중을 위해 보관';

  @override
  String get barDropOver => '놓아서 보관';

  @override
  String barCount(int count) {
    return '항목 $count개';
  }

  @override
  String barHidden(int count) {
    return '항목 $count개, 숨겨짐';
  }

  @override
  String get barOpen => '목록 열기';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 모두 끌어내기',
      one: '끌어내기',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '전체 $count개',
    );
    return '$_temp0';
  }

  @override
  String get clear => '비우기';

  @override
  String get clearTooltip => '임시 보관함에서 모두 빼기';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 비우기',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개를 모두 임시 보관함에서 빼요. 파일은 원래 위치에 그대로 있어요.',
      one: '임시 보관함에서 빼요. 파일은 원래 위치에 그대로 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => '취소';

  @override
  String get remove => '제거';

  @override
  String removeTooltip(String name) {
    return '임시 보관함에서 $name 빼기';
  }

  @override
  String get quickLook => '빠른 보기';

  @override
  String get showInFinder => 'Finder에서 보기';

  @override
  String get copy => '복사';

  @override
  String get missing => '이동되었거나 삭제됨';

  @override
  String get kindFile => '파일';

  @override
  String get kindFolder => '폴더';

  @override
  String get kindImage => '사진';

  @override
  String get kindText => '텍스트';

  @override
  String get kindLink => '링크';

  @override
  String get copiedHere => '복사함';

  @override
  String get droppedHere => '놓음';

  @override
  String fromDevice(String name) {
    return '$name 기기에서';
  }

  @override
  String get hiddenItem => '숨겨짐';

  @override
  String get empty => '임시 보관함이 비어 있어요';

  @override
  String get emptyNote => '아래쪽 상자에 파일, 사진, 텍스트나 링크를 놓으세요. 모두 이 컴퓨터에만 남아요.';

  @override
  String get hiddenNote => '이 컴퓨터에서 비공개 미리보기가 꺼져 있는 동안 숨겨져요.';

  @override
  String get dragNote =>
      '다른 앱으로 끌어내거나 기기 위에 놓아 보낼 수 있어요. 스페이스 바를 누르면 미리 볼 수 있어요.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => '사본 유지';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit':
            '여기나 다른 기기에서 복사한 내용도 Ferret을 종료할 때까지 임시 보관함에 담아요. 비밀번호는 담지 않아요.',
        'day': '여기나 다른 기기에서 복사한 내용도 하루 동안 임시 보관함에 담아요. 비밀번호는 담지 않아요.',
        'other': '여기나 다른 기기에서 복사한 내용도 7일 동안 임시 보관함에 담아요. 비밀번호는 담지 않아요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      '직접 놓은 항목만 남아요. Ferret은 임시 보관함을 위해 클립보드를 지켜보지 않아요.';

  @override
  String get copiesFor => '보관 기간';

  @override
  String get copiesForTooltip =>
      '복사한 항목이 임시 보관함에 머무는 시간이에요. 직접 놓은 항목은 뺄 때까지 남아요.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '종료할 때까지',
        'day': '1일',
        'other': '7일',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Ferret을 종료할 때까지',
        'day': '하루 동안',
        'other': '7일 동안',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => '사본 유지';

  @override
  String get summaryDropped => '직접 놓은 항목만';

  @override
  String get back => '뒤로';

  @override
  String get reachTitle => '끌어오는 동안';

  @override
  String get springOpen => '올려 두면 열기';

  @override
  String get springOpenBody =>
      '메뉴 막대 아이콘 위에 항목을 끌어다 두면 Mac의 스프링 로딩 지연 시간 뒤에 Ferret이 임시 보관함과 함께 열려요.';

  @override
  String get boxOnDrag => '끌 때 상자 표시';

  @override
  String get boxOnDragBody =>
      '파일이나 사진을 끄는 동안 화면 가장자리에서 작은 임시 보관함이 나타나요. fn 키를 누르고 있으면 한 번 건너뛰어요.';

  @override
  String get boxShows => '표시 시점';

  @override
  String get boxShowsTooltip =>
      '상자가 나타나는 때예요. 끌어온 항목이 화면 가장자리에 가까워질 때 또는 끌기 시작하자마자예요.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '가장자리에서',
        'other': '바로',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '가장자리로 끌 때',
        'other': '끌기 시작하자마자',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => '흔들어서 표시';

  @override
  String get shakeBody => '끄는 동안 포인터를 흔들면 포인터 바로 옆에 임시 보관함이 나타나요.';

  @override
  String get sensitivity => '민감도';

  @override
  String get sensitivityTooltip => '얼마나 흔들어야 하는지 정해요. 높음은 가장 조금만 흔들어도 돼요.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': '낮음',
        'normal': '보통',
        'other': '높음',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => '대신 ⇧ 누르기';

  @override
  String get shiftSummonsBody => '끄는 동안 ⇧를 누르고 있으면 흔들지 않아도 임시 보관함이 나타나요.';

  @override
  String get ignoredTitle => '다음 앱의 드래그 무시';

  @override
  String get ignoredNone => '앱이 없어요. 모든 앱에서 끌 때 임시 보관함이 나타날 수 있어요.';

  @override
  String get ignoredAdd => '앱 추가';

  @override
  String get ignoredAddTooltip => '끌어도 임시 보관함이 나타나지 않게 할 열려 있는 앱을 고르세요.';

  @override
  String ignoredRemove(String app) {
    return '$app 무시 해제';
  }

  @override
  String get iconDropTitle => '아이콘에 놓기';

  @override
  String get iconDropTooltip => '열리기를 기다리지 않고 메뉴 막대 아이콘 위에서 바로 놓을 때의 동작이에요.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '마지막 기기',
        'shelf': '임시 보관함',
        'other': '물어보기',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '마지막으로 쓴 기기로 보내기',
        'shelf': '임시 보관함에 넣기',
        'other': '매번 물어보기',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '파일은 연결된 기기가 하나뿐이면 그 기기로, 아니면 마지막으로 쓴 기기로 가고, 3초 안에 되돌릴 수 있어요. 텍스트와 링크는 임시 보관함에 들어가요.',
        'shelf': '놓은 항목은 모두 이 Mac의 임시 보관함에 남아요.',
        'other': '끌어온 항목이 아이콘에 닿으면 바로 Ferret이 열려서 기기나 임시 보관함을 고를 수 있어요.',
      },
    );
    return '$_temp0';
  }
}
