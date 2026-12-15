// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class NotificationsLocalizationsJa extends NotificationsLocalizations {
  NotificationsLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => '通知';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0の通知をパソコンに表示します。すべてのアプリの通知が届き、不要なアプリはミュートできます。';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0の通知をパソコンで確認できます。';
  }

  @override
  String get explainerDetail => '新しい通知だけです。インターネットを経由せず、パソコンに直接届きます。';

  @override
  String get turnOn => 'オンにする';

  @override
  String get turnOff => 'オフにする';

  @override
  String get accessOn => '通知へのアクセスがオンです';

  @override
  String get accessOff => '通知へのアクセスがオフです';

  @override
  String get accessStillOff =>
      'まだオフです。「通知へのアクセス」画面で Ferret をオンにしてから、戻ってきてください。';

  @override
  String get accessHowTo => '次の画面で Ferret をオンにしてから、ここに戻ってきてください。';

  @override
  String get openAccessSettings => '通知へのアクセスを開く';

  @override
  String get openAccessShort => '設定を開く';

  @override
  String get openSettingsFailed => '設定を開けませんでした。「設定」→「通知」→「通知へのアクセス」を開いてください。';

  @override
  String get restrictedTitle => 'Android がこの設定をブロックしました';

  @override
  String get restrictedBody =>
      'アプリストア以外からインストールしたアプリでは、Android がブロックします。1回だけ許可してください。';

  @override
  String get restrictedStepOne => '「アプリ情報」を開きます。';

  @override
  String get restrictedStepTwo => '右上の ⋮ をタップし、「制限付き設定を許可」をタップします。';

  @override
  String get restrictedStepThree => '戻ってきて、もう一度「通知へのアクセス」を開きます。';

  @override
  String get openAppInfo => 'アプリ情報を開く';

  @override
  String get skipWhileUsing => 'スマートフォンの使用中は一時停止';

  @override
  String get skipWhileUsingDetail => '画面がついてロックが解除されているときは、そちらで通知を確認できます。';

  @override
  String get chooseApps => 'アプリを選択';

  @override
  String get appsAll => 'すべてのアプリ';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件を除くすべてのアプリ',
      zero: 'すべてのアプリ',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のアプリ',
      zero: 'アプリが未選択',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'すべてのアプリ';

  @override
  String get filterAllDetail => 'すべてのアプリの通知をパソコンに送ります。';

  @override
  String get filterAllExcept => '一部を除くすべてのアプリ…';

  @override
  String get filterAllExceptDetail => '通知が多いアプリをいくつかミュートします。';

  @override
  String get filterOnly => '選んだアプリのみ…';

  @override
  String get filterOnlyDetail => '必要なアプリだけを選びます。';

  @override
  String get filterBuiltIn =>
      'Ferret 自身の通知、音楽のコントロール、サイレント通知や継続中の通知は、常にスマートフォンに残ります。';

  @override
  String get appPickerMuteHint => 'パソコンに表示したくないアプリをオフにします。';

  @override
  String get appPickerOnlyHint => 'パソコンに表示したいアプリをオンにします。';

  @override
  String get appPickerApps => 'アプリ（最近使った順）';

  @override
  String get selectAll => 'すべてを選択';

  @override
  String get selectNone => '選択を解除';

  @override
  String get appPickerTitle => 'アプリを選択';

  @override
  String get appPickerSearch => 'アプリを検索';

  @override
  String get appPickerLoading => 'アプリを取得中…';

  @override
  String get appPickerEmpty => '一致するアプリがありません。';

  @override
  String appPickerFailed(String device) {
    return '$deviceからアプリを取得できませんでした。接続されているか確認してください。';
  }

  @override
  String appPickerSaveFailed(String device) {
    return '$deviceに変更を保存できませんでした。';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => '再試行';

  @override
  String get back => '戻る';

  @override
  String get noPhone => 'Android スマートフォンを接続すると、ここに通知が表示されます。';

  @override
  String phoneMirroring(String apps) {
    return 'オン · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return '$deviceではオフです';
  }

  @override
  String get phoneAccessOff => 'Android が Ferret のアクセスをオフにしました';

  @override
  String get phoneChecking => '確認中…';

  @override
  String phoneUnreachable(String device) {
    return '$deviceから応答がありません';
  }

  @override
  String get homeEmpty => 'まだ通知はありません。スマートフォンの新しい通知がここに表示されます。';

  @override
  String homeEmptyFrom(String device) {
    return 'まだ通知はありません。$deviceの新しい通知がここに表示されます。';
  }

  @override
  String get clearAll => 'すべて消去';

  @override
  String get reply => '返信';

  @override
  String get dismiss => '閉じる';

  @override
  String get offline => 'オフライン';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '不在中の通知$count件',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '不在中の通知$count件',
    );
    return '$_temp0（$apps）';
  }

  @override
  String get replyFailedTitle => '返信を送信できませんでした';

  @override
  String replyFailedBody(String device) {
    return '$deviceがオフラインか、通知がすでにありません。$deviceで返信してください。';
  }

  @override
  String get setUp => '設定する';

  @override
  String get fix => '修復';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0で通知へのアクセスがオフのため、パソコンには通知が届きません。';
  }

  @override
  String homeTurnOn(String device) {
    return 'ここに通知を表示するには、$deviceで「通知」をオンにしてください。';
  }

  @override
  String homeOffline(String device) {
    return '$deviceはオフラインです。戻ると、ここに通知が表示されます。';
  }

  @override
  String homeAccessOff(String device) {
    return '$deviceで Android が Ferret のアクセスをオフにしました。$deviceで Ferret を開いて、「修復」をタップしてください。';
  }

  @override
  String homeUnreachable(String device) {
    return '$deviceから応答がありません。$deviceで Ferret を開いてください。';
  }

  @override
  String howTitle(String device) {
    return '$deviceで「通知」をオンにする';
  }

  @override
  String howBody(String device) {
    return '$deviceで「Ferret」→「もっと便利に」→「通知」を開きます。Ferret が通知へのアクセスを求め、許可すると、すべてのアプリの通知がここに表示されます。';
  }

  @override
  String get how => '方法を見る';

  @override
  String get ok => 'OK';

  @override
  String get settingsNeedsAccess => 'アクセスが必要';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$deviceでアクセスが必要';
  }

  @override
  String get settingsPerPhone =>
      '変更しない限り、すべてのアプリの通知が届きます。アプリをミュートしたり、スマートフォンの表示をやめたりするには、ホームからそのスマートフォンを開いてください。';

  @override
  String get permissionShow => '通知をここに表示';

  @override
  String get permissionHold => '使用中は通知を保留';

  @override
  String get actionChooseApps => '通知を送るアプリを選択';

  @override
  String get actionChooseAppsShort => 'アプリを選択';

  @override
  String get healthHiddenHere => 'ここではオフです';

  @override
  String get healthHiddenHelp => '下の「通知をここに表示」をオンにしてください。';

  @override
  String healthAccessHelp(String device) {
    return '$deviceで Ferret を開いて、「修復」をタップしてください。';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0ではオフです';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return '$_temp0で「設定」→「パソコン向け」→「通知」を開いてください。';
  }

  @override
  String activityOne(String app, String title) {
    return '$app: $title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$deviceからの通知$count件',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return '$deviceからの新着通知';
  }

  @override
  String get hideCodes => 'ワンタイムコードを非表示';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'このタブレット',
        'other': 'このスマートフォン',
      },
    );
    return 'サインイン、銀行、配送のコードは$_temp0にだけ残します。パソコンにはアプリ名と「コードは非表示です」と表示されます。';
  }

  @override
  String get codeHidden => 'コードは非表示です。スマートフォンで開いてください。';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: '$appsとほか$others個のアプリからの通知がほかにもあります。',
      zero: '$appsからの通知がほかにもあります。',
    );
    return '${_temp0}Ferret では通知を控えています。';
  }

  @override
  String get replyHint => '返信';

  @override
  String get replySent => '送信しました';
}
