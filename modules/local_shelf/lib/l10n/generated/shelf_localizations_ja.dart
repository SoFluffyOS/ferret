// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class ShelfLocalizationsJa extends ShelfLocalizations {
  ShelfLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '一時置き場';

  @override
  String get barEmpty => 'ここにドロップして保管';

  @override
  String get barDropOver => 'ドロップして保管';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目（非表示）',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'リストを開く';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目すべてをドラッグして取り出す',
      one: 'ドラッグして取り出す',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべて（$count）',
    );
    return '$_temp0';
  }

  @override
  String get clear => '消去';

  @override
  String get clearTooltip => '一時置き場をすべて空にする';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目を消去',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目すべてを一時置き場から外します。ファイルは元の場所に残ります。',
      one: '一時置き場から外します。ファイルは元の場所に残ります。',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get remove => '削除';

  @override
  String removeTooltip(String name) {
    return '$nameを一時置き場から外す';
  }

  @override
  String get quickLook => 'クイックルック';

  @override
  String get showInFinder => 'Finder で表示';

  @override
  String get copy => 'コピー';

  @override
  String get missing => '移動または削除されました';

  @override
  String get kindFile => 'ファイル';

  @override
  String get kindFolder => 'フォルダ';

  @override
  String get kindImage => '画像';

  @override
  String get kindText => 'テキスト';

  @override
  String get kindLink => 'リンク';

  @override
  String get copiedHere => 'コピー';

  @override
  String get droppedHere => 'ドロップ';

  @override
  String fromDevice(String name) {
    return '$nameから';
  }

  @override
  String get hiddenItem => '非表示';

  @override
  String get empty => '一時置き場にはまだ何もありません';

  @override
  String get emptyNote =>
      '下のボックスに、ファイル、写真、テキスト、リンクをドロップします。すべてこのパソコンの中だけに保存されます。';

  @override
  String get hiddenNote => 'このパソコンでプライベートプレビューがオフのあいだは非表示です。';

  @override
  String get dragNote => 'ほかのアプリにドラッグするか、デバイスにドラッグして送信できます。スペースキーでプレビューを表示します。';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目を選択中',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'コピーを残す';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit':
            'ここやほかのデバイスでコピーした内容も、Ferret を終了するまで一時置き場に残します。パスワードは残しません。',
        'day': 'ここやほかのデバイスでコピーした内容も、1日のあいだ一時置き場に残します。パスワードは残しません。',
        'other': 'ここやほかのデバイスでコピーした内容も、7日間一時置き場に残します。パスワードは残しません。',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'ドロップしたものだけを保管します。Ferret は一時置き場のためにクリップボードを監視しません。';

  @override
  String get copiesFor => '保持期間';

  @override
  String get copiesForTooltip => 'コピーを一時置き場に残す期間です。ドロップしたものは、外すまで残ります。';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '終了まで',
        'day': '1日',
        'other': '7日間',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Ferret を終了するまで',
        'day': '1日',
        'other': '7日間',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'コピーを残す';

  @override
  String get summaryDropped => 'ドロップしたものだけ';

  @override
  String get back => '戻る';

  @override
  String get reachTitle => 'ドラッグ中';

  @override
  String get springOpen => 'ホバーで開く';

  @override
  String get springOpenBody =>
      'ドラッグをメニューバーのアイコンの上に置くと、Mac のスプリングロードの待ち時間のあと、Ferret が一時置き場付きで開きます。';

  @override
  String get boxOnDrag => 'ドラッグ時にボックスを表示';

  @override
  String get boxOnDragBody =>
      'ファイルや写真をドラッグしているあいだ、画面の端に小さな一時置き場が現れます。fnキーを押しながらドラッグすると、1回だけ表示されません。';

  @override
  String get boxShows => '表示のタイミング';

  @override
  String get boxShowsTooltip =>
      'ボックスが現れるタイミングです。ドラッグが画面の端に近づいたとき、またはドラッグを始めてすぐ。';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '端に近づいたとき',
        'other': 'すぐに',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '端までドラッグしたとき',
        'other': 'ドラッグを始めてすぐ',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'シェイクで表示';

  @override
  String get shakeBody => 'ドラッグ中にポインタを振ると、すぐ横に一時置き場が現れます。';

  @override
  String get sensitivity => '感度';

  @override
  String get sensitivityTooltip => 'どれくらい振ると反応するかです。「高」が最も軽い動きで反応します。';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': '低',
        'normal': '標準',
        'other': '高',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => '代わりに ⇧ を押す';

  @override
  String get shiftSummonsBody => 'ドラッグ中に ⇧ を押すと、振らなくても一時置き場が現れます。';

  @override
  String get ignoredTitle => 'ドラッグを無視するアプリ';

  @override
  String get ignoredNone => 'アプリはありません。すべてのアプリからのドラッグで一時置き場が現れます。';

  @override
  String get ignoredAdd => 'アプリを追加';

  @override
  String get ignoredAddTooltip => 'ドラッグしても一時置き場を表示しないアプリを、開いているアプリから選びます。';

  @override
  String ignoredRemove(String app) {
    return '$appの無視を解除';
  }

  @override
  String get iconDropTitle => 'アイコンへのドロップ';

  @override
  String get iconDropTooltip => '開くのを待たずに、メニューバーのアイコンでドロップしたときの動作です。';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '前回のデバイス',
        'shelf': '一時置き場',
        'other': '確認する',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '前回のデバイスに送信',
        'shelf': '一時置き場に入れる',
        'other': '毎回確認する',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'ファイルは、接続中のデバイスが1台ならそのデバイスに、複数あれば前回使ったデバイスに送信されます。取り消しは3秒以内です。テキストとリンクは一時置き場に入ります。',
        'shelf': 'ドロップしたものはすべて、この Mac の一時置き場に保管されます。',
        'other': 'ドラッグがアイコンに届くとすぐに Ferret が開くので、デバイスか一時置き場を選べます。',
      },
    );
    return '$_temp0';
  }
}
