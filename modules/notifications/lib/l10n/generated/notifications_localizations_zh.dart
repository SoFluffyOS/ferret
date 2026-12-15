// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class NotificationsLocalizationsZh extends NotificationsLocalizations {
  NotificationsLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '通知';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '在电脑上显示$_temp0的通知。每个应用的通知都会发过来，不想要的可以静音。';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '在电脑上查看$_temp0的通知。';
  }

  @override
  String get explainerDetail => '只显示新通知。它们直接发到你的电脑，不会经过互联网。';

  @override
  String get turnOn => '打开';

  @override
  String get turnOff => '关闭';

  @override
  String get accessOn => '通知使用权已打开';

  @override
  String get accessOff => '通知使用权已关闭';

  @override
  String get accessStillOff => '仍未打开。请在“通知使用权”界面里打开 Ferret，然后回来。';

  @override
  String get accessHowTo => '在下一个界面里打开 Ferret，然后回到这里。';

  @override
  String get openAccessSettings => '打开通知使用权';

  @override
  String get openAccessShort => '打开设置';

  @override
  String get openSettingsFailed => '无法打开设置。请自己打开 设置 → 通知 → 通知使用权。';

  @override
  String get restrictedTitle => 'Android 阻止了这项设置';

  @override
  String get restrictedBody => '对于不是从应用商店安装的应用，Android 会阻止它。请先允许一次：';

  @override
  String get restrictedStepOne => '打开“应用信息”。';

  @override
  String get restrictedStepTwo => '点按右上角的 ⋮，然后选择“允许受限设置”。';

  @override
  String get restrictedStepThree => '回来后再次打开通知使用权。';

  @override
  String get openAppInfo => '打开应用信息';

  @override
  String get skipWhileUsing => '我在使用手机时暂停';

  @override
  String get skipWhileUsingDetail => '屏幕亮着且已解锁时，你在手机上已经能看到它们。';

  @override
  String get chooseApps => '选择应用';

  @override
  String get appsAll => '所有应用';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '除 $count 个以外的所有应用',
      zero: '所有应用',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个应用',
      zero: '未选择应用',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => '所有应用';

  @override
  String get filterAllDetail => '每个应用的通知都会发到你的电脑。';

  @override
  String get filterAllExcept => '除这些应用以外…';

  @override
  String get filterAllExceptDetail => '把几个吵人的应用静音。';

  @override
  String get filterOnly => '仅这些应用…';

  @override
  String get filterOnlyDetail => '只选你想要的几个应用。';

  @override
  String get filterBuiltIn => 'Ferret 自己的通知、音乐控制，以及静默或持续显示的通知，始终只留在手机上。';

  @override
  String get appPickerMuteHint => '关闭你不想在电脑上看到的应用。';

  @override
  String get appPickerOnlyHint => '打开你想在电脑上看到的应用。';

  @override
  String get appPickerApps => '应用，按最近使用排序';

  @override
  String get selectAll => '全选';

  @override
  String get selectNone => '全不选';

  @override
  String get appPickerTitle => '选择应用';

  @override
  String get appPickerSearch => '搜索应用';

  @override
  String get appPickerLoading => '正在获取应用…';

  @override
  String get appPickerEmpty => '没有匹配的应用。';

  @override
  String appPickerFailed(String device) {
    return '无法从 $device 获取应用。请确认它已连接。';
  }

  @override
  String appPickerSaveFailed(String device) {
    return '无法在 $device 上保存这项更改。';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => '重试';

  @override
  String get back => '返回';

  @override
  String get noPhone => '连接你的 Android 手机，就能在这里看到它的通知。';

  @override
  String phoneMirroring(String apps) {
    return '已打开 · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return '$device 上已关闭';
  }

  @override
  String get phoneAccessOff => 'Android 关闭了 Ferret 的访问权限';

  @override
  String get phoneChecking => '正在检查…';

  @override
  String phoneUnreachable(String device) {
    return '$device 没有回应';
  }

  @override
  String get homeEmpty => '还没有通知。手机上的新通知会显示在这里。';

  @override
  String homeEmptyFrom(String device) {
    return '还没有通知。$device 的新通知会显示在这里。';
  }

  @override
  String get clearAll => '全部清除';

  @override
  String get reply => '回复';

  @override
  String get dismiss => '关闭';

  @override
  String get offline => '离线';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '离开期间有 $count 条通知',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '离开期间有 $count 条通知',
    );
    return '$_temp0，来自$apps';
  }

  @override
  String get replyFailedTitle => '回复未发送';

  @override
  String replyFailedBody(String device) {
    return '$device 已离线，或者这条通知已不存在。请在 $device 上回复。';
  }

  @override
  String get setUp => '设置';

  @override
  String get fix => '修复';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0上的通知使用权已关闭，所以你的电脑收不到通知。';
  }

  @override
  String homeTurnOn(String device) {
    return '请打开 $device 上的“通知”，就能在这里看到它的通知。';
  }

  @override
  String homeOffline(String device) {
    return '$device 已离线。它回来后，通知会显示在这里。';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android 关闭了 $device 上 Ferret 的访问权限。请在 $device 上打开 Ferret，然后点按“修复”。';
  }

  @override
  String homeUnreachable(String device) {
    return '$device 没有回应。请在 $device 上打开 Ferret。';
  }

  @override
  String howTitle(String device) {
    return '打开 $device 上的“通知”';
  }

  @override
  String howBody(String device) {
    return '请在 $device 上打开：Ferret → 更多功能 → 通知。Ferret 会请求通知使用权，之后每个应用的通知都会显示在这里。';
  }

  @override
  String get how => '怎么做？';

  @override
  String get ok => '知道了';

  @override
  String get settingsNeedsAccess => '需要权限';

  @override
  String settingsNeedsAccessOn(String device) {
    return '$device 需要权限';
  }

  @override
  String get settingsPerPhone =>
      '默认每个应用的通知都会发过来，你可以更改。要让某些应用静音，或不再在这里显示某部手机，请从主页打开那部手机。';

  @override
  String get permissionShow => '在这里显示它的通知';

  @override
  String get permissionHold => '使用时暂不发送';

  @override
  String get actionChooseApps => '选择通知应用';

  @override
  String get actionChooseAppsShort => '选择应用';

  @override
  String get healthHiddenHere => '已在这里关闭';

  @override
  String get healthHiddenHelp => '请打开下方的“在这里显示它的通知”。';

  @override
  String healthAccessHelp(String device) {
    return '请在 $device 上打开 Ferret，然后点按“修复”。';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '$_temp0上已关闭';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '请在$_temp0上打开：设置 → 发送到电脑 → 通知。';
  }

  @override
  String activityOne(String app, String title) {
    return '$app：$title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '来自 $device 的 $count 条通知',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return '来自 $device 的新通知';
  }

  @override
  String get hideCodes => '隐藏一次性验证码';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '这台平板',
        'other': '这部手机',
      },
    );
    return '登录、银行和快递验证码只留在$_temp0上。电脑上只显示应用名称和“验证码已隐藏”。';
  }

  @override
  String get codeHidden => '验证码已隐藏。请在手机上查看。';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: '还有来自$apps等 $others 个应用的通知。',
      zero: '还有来自$apps的通知。',
    );
    return '${_temp0}Ferret 已让它们保持安静。';
  }

  @override
  String get replyHint => '你的回复';

  @override
  String get replySent => '已发送';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class NotificationsLocalizationsZhHant extends NotificationsLocalizationsZh {
  NotificationsLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '通知';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板的',
        'other': '這支手機的',
      },
    );
    return '在你的電腦上顯示$_temp0通知。所有 App 的通知都會送來，不想看的可以靜音。';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板的',
        'other': '這支手機的',
      },
    );
    return '在電腦上查看$_temp0通知。';
  }

  @override
  String get explainerDetail => '只會傳送新通知。通知直接傳到你的電腦，不會經過網際網路。';

  @override
  String get turnOn => '開啟';

  @override
  String get turnOff => '關閉';

  @override
  String get accessOn => '通知存取權已開啟';

  @override
  String get accessOff => '通知存取權已關閉';

  @override
  String get accessStillOff => '仍未開啟。請在「通知存取權」畫面開啟 Ferret，再回來。';

  @override
  String get accessHowTo => '在下一個畫面開啟 Ferret，再回到這裡。';

  @override
  String get openAccessSettings => '開啟通知存取權';

  @override
  String get openAccessShort => '開啟設定';

  @override
  String get openSettingsFailed => '無法開啟設定。請自行開啟「設定」→「通知」→「通知存取權」。';

  @override
  String get restrictedTitle => 'Android 封鎖了這項設定';

  @override
  String get restrictedBody => 'Android 會對不是從應用程式商店安裝的 App 封鎖這項設定。只要允許一次：';

  @override
  String get restrictedStepOne => '開啟「應用程式資訊」。';

  @override
  String get restrictedStepTwo => '輕觸角落的 ⋮，再選擇「允許受限制的設定」。';

  @override
  String get restrictedStepThree => '回來後再開啟通知存取權。';

  @override
  String get openAppInfo => '開啟應用程式資訊';

  @override
  String get skipWhileUsing => '我使用手機時暫停';

  @override
  String get skipWhileUsingDetail => '螢幕亮著且已解鎖時，你已經在手機上看得到通知了。';

  @override
  String get chooseApps => '選擇 App';

  @override
  String get appsAll => '所有 App';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '除了 $count 個以外的所有 App',
      zero: '所有 App',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個 App',
      zero: '未選擇 App',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => '所有 App';

  @override
  String get filterAllDetail => '所有 App 的通知都會傳到你的電腦。';

  @override
  String get filterAllExcept => '除了這些 App…';

  @override
  String get filterAllExceptDetail => '把幾個吵人的 App 靜音。';

  @override
  String get filterOnly => '只有這些 App…';

  @override
  String get filterOnlyDetail => '選出你想要的幾個 App。';

  @override
  String get filterBuiltIn => 'Ferret 自己的通知、音樂控制，以及靜音或持續性的通知，一律只留在手機上。';

  @override
  String get appPickerMuteHint => '關閉你不想在電腦上看到的 App。';

  @override
  String get appPickerOnlyHint => '開啟你想在電腦上看到的 App。';

  @override
  String get appPickerApps => 'App，最近使用的在前';

  @override
  String get selectAll => '全選';

  @override
  String get selectNone => '全不選';

  @override
  String get appPickerTitle => '選擇 App';

  @override
  String get appPickerSearch => '搜尋 App';

  @override
  String get appPickerLoading => '正在取得 App…';

  @override
  String get appPickerEmpty => '沒有符合的 App。';

  @override
  String appPickerFailed(String device) {
    return '無法從「$device」取得 App。請確認它已連線。';
  }

  @override
  String appPickerSaveFailed(String device) {
    return '無法在「$device」上儲存這項變更。';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => '再試一次';

  @override
  String get back => '返回';

  @override
  String get noPhone => '連接你的 Android 手機，就能在這裡看到它的通知。';

  @override
  String phoneMirroring(String apps) {
    return '已開啟 · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return '「$device」上已關閉';
  }

  @override
  String get phoneAccessOff => 'Android 已關閉 Ferret 的存取權';

  @override
  String get phoneChecking => '正在檢查…';

  @override
  String phoneUnreachable(String device) {
    return '「$device」沒有回應';
  }

  @override
  String get homeEmpty => '還沒有通知。手機上的新通知會顯示在這裡。';

  @override
  String homeEmptyFrom(String device) {
    return '還沒有通知。「$device」的新通知會顯示在這裡。';
  }

  @override
  String get clearAll => '全部清除';

  @override
  String get reply => '回覆';

  @override
  String get dismiss => '關閉';

  @override
  String get offline => '離線';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '離開期間有 $count 則通知',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '離開期間有 $count 則通知',
    );
    return '$_temp0，來自 $apps';
  }

  @override
  String get replyFailedTitle => '回覆未傳送';

  @override
  String replyFailedBody(String device) {
    return '「$device」已離線，或通知已不存在。請在「$device」上回覆。';
  }

  @override
  String get setUp => '設定';

  @override
  String get fix => '修復';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0的通知存取權已關閉，所以你的電腦收不到通知。';
  }

  @override
  String homeTurnOn(String device) {
    return '開啟「$device」上的「通知」，就能在這裡看到它的通知。';
  }

  @override
  String homeOffline(String device) {
    return '「$device」已離線。它回來後，通知就會顯示在這裡。';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android 已關閉「$device」上 Ferret 的存取權。請在「$device」開啟 Ferret，再輕觸「修復」。';
  }

  @override
  String homeUnreachable(String device) {
    return '「$device」沒有回應。請在「$device」開啟 Ferret。';
  }

  @override
  String howTitle(String device) {
    return '開啟「$device」上的「通知」';
  }

  @override
  String howBody(String device) {
    return '在「$device」上：Ferret →「更多功能」→「通知」。Ferret 會要求通知存取權，之後所有 App 的通知都會顯示在這裡。';
  }

  @override
  String get how => '怎麼做？';

  @override
  String get ok => '知道了';

  @override
  String get settingsNeedsAccess => '需要存取權';

  @override
  String settingsNeedsAccessOn(String device) {
    return '「$device」需要存取權';
  }

  @override
  String get settingsPerPhone =>
      '預設會顯示所有 App 的通知，除非你更改。若要將 App 靜音，或停止在這裡顯示某支手機，請從主畫面開啟那支手機。';

  @override
  String get permissionShow => '在這裡顯示它的通知';

  @override
  String get permissionHold => '使用中時暫不顯示';

  @override
  String get actionChooseApps => '選擇通知的 App';

  @override
  String get actionChooseAppsShort => '選擇 App';

  @override
  String get healthHiddenHere => '已在這裡關閉';

  @override
  String get healthHiddenHelp => '請開啟下方的「在這裡顯示它的通知」。';

  @override
  String healthAccessHelp(String device) {
    return '在「$device」上：開啟 Ferret，再輕觸「修復」。';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '$_temp0上已關閉';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '在$_temp0上：「設定」→「傳到電腦」→「通知」。';
  }

  @override
  String activityOne(String app, String title) {
    return '$app：$title';
  }

  @override
  String activityCount(int count, String device) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '來自「$device」的 $count 則通知',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return '來自「$device」的新通知';
  }

  @override
  String get hideCodes => '隱藏一次性驗證碼';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': '這台平板',
        'other': '這支手機',
      },
    );
    return '登入、銀行和快遞的驗證碼只會留在$_temp0上。電腦只會顯示 App 和「驗證碼已隱藏」。';
  }

  @override
  String get codeHidden => '驗證碼已隱藏。請在手機上開啟。';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: '還有來自 $apps 和另外 $others 個 App 的通知。',
      zero: '還有來自 $apps 的通知。',
    );
    return '${_temp0}Ferret 已讓它們保持安靜。';
  }

  @override
  String get replyHint => '你的回覆';

  @override
  String get replySent => '已傳送';
}
