// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class ShelfLocalizationsZh extends ShelfLocalizations {
  ShelfLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '暂存区';

  @override
  String get barEmpty => '拖放到这里，留着以后用';

  @override
  String get barDropOver => '松开即可保留';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项，已隐藏',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => '打开列表';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全部 $count 项拖出',
      one: '拖出它',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全部 $count 项',
    );
    return '$_temp0';
  }

  @override
  String get clear => '清空';

  @override
  String get clearTooltip => '清空暂存区';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '清空 $count 项',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '把全部 $count 项从暂存区移除。文件仍留在原处。',
      one: '把它从暂存区移除。文件仍留在原处。',
    );
    return '$_temp0';
  }

  @override
  String get cancel => '取消';

  @override
  String get remove => '移除';

  @override
  String removeTooltip(String name) {
    return '把 $name 从暂存区移除';
  }

  @override
  String get quickLook => '快速查看';

  @override
  String get showInFinder => '在访达中显示';

  @override
  String get copy => '复制';

  @override
  String get missing => '已移动或删除';

  @override
  String get kindFile => '文件';

  @override
  String get kindFolder => '文件夹';

  @override
  String get kindImage => '图片';

  @override
  String get kindText => '文字';

  @override
  String get kindLink => '链接';

  @override
  String get copiedHere => '已复制';

  @override
  String get droppedHere => '已拖放';

  @override
  String fromDevice(String name) {
    return '来自 $name';
  }

  @override
  String get hiddenItem => '已隐藏';

  @override
  String get empty => '暂存区里还没有东西';

  @override
  String get emptyNote => '把文件、照片、文字或链接拖放到底部的框里。它们都只保存在这台电脑上。';

  @override
  String get hiddenNote => '这台电脑关闭了隐私预览，所以内容已隐藏。';

  @override
  String get dragNote => '可以把任何内容拖到其他应用里，或拖到设备上发送。按空格键可预览。';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选 $count 项',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => '保留副本';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '你在这里或其他设备上复制的内容也会放进暂存区，直到你退出 Ferret。密码绝不会放进来。',
        'day': '你在这里或其他设备上复制的内容也会放进暂存区，保留一天。密码绝不会放进来。',
        'other': '你在这里或其他设备上复制的内容也会放进暂存区，保留 7 天。密码绝不会放进来。',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody => '只保留你拖放进来的内容。Ferret 不会为了暂存区去监视你的剪贴板。';

  @override
  String get copiesFor => '保留多久';

  @override
  String get copiesForTooltip => '复制的内容在暂存区保留多久。你拖放进来的内容会一直保留，直到你移除它。';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '到退出为止',
        'day': '1 天',
        'other': '7 天',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '直到退出 Ferret',
        'day': '保留一天',
        'other': '保留 7 天',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => '保留副本';

  @override
  String get summaryDropped => '仅限拖放的内容';

  @override
  String get back => '返回';

  @override
  String get reachTitle => '拖动时';

  @override
  String get springOpen => '悬停时打开';

  @override
  String get springOpenBody =>
      '把拖动的内容停在菜单栏图标上，等过了 Mac 设置的延迟时间，Ferret 就会连同暂存区一起打开。';

  @override
  String get boxOnDrag => '拖动时显示小框';

  @override
  String get boxOnDragBody => '拖动文件或照片时，屏幕边缘会滑出一个小暂存区。按住 fn 可跳过一次。';

  @override
  String get boxShows => '显示时机';

  @override
  String get boxShowsTooltip => '小框何时滑出：拖到靠近屏幕边缘时，或者一开始拖动就滑出。';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '靠近边缘时',
        'other': '立即',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '拖到边缘时',
        'other': '一开始拖动就显示',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => '摇动显示';

  @override
  String get shakeBody => '拖动时摇动指针，暂存区就会出现在指针旁边。';

  @override
  String get sensitivity => '灵敏度';

  @override
  String get sensitivityTooltip => '需要摇动多大幅度。“高”所需的幅度最小。';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': '低',
        'normal': '中',
        'other': '高',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => '改为按住 ⇧';

  @override
  String get shiftSummonsBody => '拖动时按住 ⇧，无需摇动就能叫出暂存区。';

  @override
  String get ignoredTitle => '忽略这些应用的拖动';

  @override
  String get ignoredNone => '没有应用。任何应用的拖动都可以叫出暂存区。';

  @override
  String get ignoredAdd => '添加应用';

  @override
  String get ignoredAddTooltip => '选择一个已打开的应用，它的拖动不会叫出暂存区。';

  @override
  String ignoredRemove(String app) {
    return '不再忽略 $app';
  }

  @override
  String get iconDropTitle => '拖放到图标上';

  @override
  String get iconDropTooltip => '在菜单栏图标上直接松开、不等它打开时，会发生什么。';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '上次的设备',
        'shelf': '暂存区',
        'other': '询问',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '发送到我上次用的设备',
        'shelf': '放进暂存区',
        'other': '每次都询问',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '文件会发送到唯一已连接的设备，或你上次用的那台，并有 3 秒时间可以撤销。文字和链接会放进暂存区。',
        'shelf': '你拖放的所有内容都会留在这台 Mac 的暂存区里。',
        'other': '拖动到图标上时 Ferret 会立刻打开，让你选择设备或暂存区。',
      },
    );
    return '$_temp0';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class ShelfLocalizationsZhHant extends ShelfLocalizationsZh {
  ShelfLocalizationsZhHant() : super('zh_Hant');

  @override
  String get title => '暫存區';

  @override
  String get barEmpty => '拖到這裡，先留著之後用';

  @override
  String get barDropOver => '放開即可保留';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目，已隱藏',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => '開啟清單';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全部 $count 個拖出來',
      one: '拖出來',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全部 $count 個',
    );
    return '$_temp0';
  }

  @override
  String get clear => '清除';

  @override
  String get clearTooltip => '清空暫存區';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '清除 $count 個',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '從暫存區移除全部 $count 個。檔案仍留在原處。',
      one: '從暫存區移除。檔案仍留在原處。',
    );
    return '$_temp0';
  }

  @override
  String get cancel => '取消';

  @override
  String get remove => '移除';

  @override
  String removeTooltip(String name) {
    return '把「$name」從暫存區移除';
  }

  @override
  String get quickLook => '快速查看';

  @override
  String get showInFinder => '在 Finder 中顯示';

  @override
  String get copy => '複製';

  @override
  String get missing => '已移動或刪除';

  @override
  String get kindFile => '檔案';

  @override
  String get kindFolder => '資料夾';

  @override
  String get kindImage => '圖片';

  @override
  String get kindText => '文字';

  @override
  String get kindLink => '連結';

  @override
  String get copiedHere => '已複製';

  @override
  String get droppedHere => '已拖入';

  @override
  String fromDevice(String name) {
    return '來自「$name」';
  }

  @override
  String get hiddenItem => '已隱藏';

  @override
  String get empty => '暫存區還沒有東西';

  @override
  String get emptyNote => '把檔案、照片、文字或連結拖到底部的方框。全都只會留在這台電腦。';

  @override
  String get hiddenNote => '這台電腦關閉私密預覽，所以已隱藏。';

  @override
  String get dragNote => '可以把任何東西拖到其他 App，或拖到裝置上傳送。按空白鍵可預覽。';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已選取 $count 個',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => '保留副本';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '你在這裡或其他裝置上複製的內容，也會放進暫存區，直到你結束 Ferret。密碼絕不會放進來。',
        'day': '你在這裡或其他裝置上複製的內容，也會放進暫存區，保留一天。密碼絕不會放進來。',
        'other': '你在這裡或其他裝置上複製的內容，也會放進暫存區，保留 7 天。密碼絕不會放進來。',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody => '只有你拖進來的東西會留在這裡。Ferret 不會為了暫存區監看你的剪貼簿。';

  @override
  String get copiesFor => '保留時間';

  @override
  String get copiesForTooltip => '複製的內容在暫存區保留多久。拖進來的東西會一直保留，直到你移除。';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '到結束為止',
        'day': '1 天',
        'other': '7 天',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': '到你結束 Ferret 為止',
        'day': '一天',
        'other': '7 天',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => '保留副本';

  @override
  String get summaryDropped => '只有拖入的內容';

  @override
  String get back => '返回';

  @override
  String get reachTitle => '拖曳時';

  @override
  String get springOpen => '停留時開啟';

  @override
  String get springOpenBody =>
      '把拖曳的東西停在選單列圖示上，Ferret 就會在 Mac 的彈出延遲過後，連同暫存區一起開啟。';

  @override
  String get boxOnDrag => '拖曳時顯示方框';

  @override
  String get boxOnDragBody => '拖曳檔案或照片時，會有一個小暫存區從螢幕側邊滑出。按住 fn 可略過一次。';

  @override
  String get boxShows => '顯示時機';

  @override
  String get boxShowsTooltip => '方框滑出的時機：拖曳靠近螢幕邊緣時，或一開始拖曳就出現。';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '到邊緣時',
        'other': '立即',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': '拖到邊緣時',
        'other': '一開始拖曳就出現',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => '搖動顯示';

  @override
  String get shakeBody => '拖曳時搖動指標，暫存區就會出現在指標旁邊。';

  @override
  String get sensitivity => '靈敏度';

  @override
  String get sensitivityTooltip => '需要搖動多用力。「高」最省力。';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': '低',
        'normal': '一般',
        'other': '高',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => '改為按住 ⇧';

  @override
  String get shiftSummonsBody => '拖曳時按住 ⇧，不用搖動就能叫出暫存區。';

  @override
  String get ignoredTitle => '忽略這些 App 的拖曳';

  @override
  String get ignoredNone => '沒有 App。任何 App 的拖曳都能叫出暫存區。';

  @override
  String get ignoredAdd => '新增 App';

  @override
  String get ignoredAddTooltip => '選一個已開啟的 App，它的拖曳不會叫出暫存區。';

  @override
  String ignoredRemove(String app) {
    return '不再忽略 $app';
  }

  @override
  String get iconDropTitle => '拖放到圖示上';

  @override
  String get iconDropTooltip => '在選單列圖示上直接放開（不等它開啟）時會發生什麼事。';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '上次的裝置',
        'shelf': '暫存區',
        'other': '詢問',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '傳送到我上次用的裝置',
        'shelf': '放進暫存區',
        'other': '每次都詢問',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': '檔案會傳到你唯一連線的裝置，或你上次用的那台，並有 3 秒可以復原。文字和連結會放進暫存區。',
        'shelf': '你放下的所有東西都會留在這台 Mac 的暫存區。',
        'other': '拖曳一到圖示，Ferret 就會開啟，讓你選擇裝置或暫存區。',
      },
    );
    return '$_temp0';
  }
}
