// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class NotificationsLocalizationsRu extends NotificationsLocalizations {
  NotificationsLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Уведомления';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Показывает уведомления $_temp0 на вашем компьютере. Приходят уведомления всех приложений, а ненужные можно отключить.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этого планшета',
        'other': 'этого телефона',
      },
    );
    return 'Смотрите уведомления $_temp0 на компьютере.';
  }

  @override
  String get explainerDetail =>
      'Только новые уведомления. Они идут прямо на ваш компьютер, не через интернет.';

  @override
  String get turnOn => 'Включить';

  @override
  String get turnOff => 'Выключить';

  @override
  String get accessOn => 'Доступ к уведомлениям включён';

  @override
  String get accessOff => 'Доступ к уведомлениям выключен';

  @override
  String get accessStillOff =>
      'Всё ещё выключено. Включите Ferret на экране «Доступ к уведомлениям» и вернитесь.';

  @override
  String get accessHowTo =>
      'На следующем экране включите Ferret и вернитесь сюда.';

  @override
  String get openAccessSettings => 'Открыть доступ к уведомлениям';

  @override
  String get openAccessShort => 'Открыть настройки';

  @override
  String get openSettingsFailed =>
      'Не удалось открыть настройки. Откройте их сами: Настройки → Уведомления → Доступ к уведомлениям.';

  @override
  String get restrictedTitle => 'Android заблокировал эту настройку';

  @override
  String get restrictedBody =>
      'Android блокирует её для приложений, установленных не из магазина. Разрешите это один раз:';

  @override
  String get restrictedStepOne => 'Откройте «О приложении».';

  @override
  String get restrictedStepTwo =>
      'Нажмите ⋮ в верхнем углу, затем «Разрешить ограниченные настройки».';

  @override
  String get restrictedStepThree =>
      'Вернитесь и снова откройте доступ к уведомлениям.';

  @override
  String get openAppInfo => 'Открыть «О приложении»';

  @override
  String get skipWhileUsing => 'Приостанавливать, пока я пользуюсь телефоном';

  @override
  String get skipWhileUsingDetail =>
      'Когда экран включён и разблокирован, вы и так видите их там.';

  @override
  String get chooseApps => 'Выбрать приложения';

  @override
  String get appsAll => 'Все приложения';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все приложения, кроме $count',
      zero: 'Все приложения',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложения',
      many: '$count приложений',
      few: '$count приложения',
      one: '$count приложение',
      zero: 'Приложения не выбраны',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Все приложения';

  @override
  String get filterAllDetail =>
      'Уведомления всех приложений приходят на ваш компьютер.';

  @override
  String get filterAllExcept => 'Все, кроме…';

  @override
  String get filterAllExceptDetail => 'Отключите несколько шумных приложений.';

  @override
  String get filterOnly => 'Только эти приложения…';

  @override
  String get filterOnlyDetail => 'Выберите несколько нужных приложений.';

  @override
  String get filterBuiltIn =>
      'Уведомления самого Ferret, управление музыкой, а также беззвучные и постоянные уведомления всегда остаются на телефоне.';

  @override
  String get appPickerMuteHint =>
      'Выключите приложения, уведомления которых не нужны на компьютере.';

  @override
  String get appPickerOnlyHint =>
      'Включите приложения, уведомления которых нужны на компьютере.';

  @override
  String get appPickerApps => 'Приложения, сначала недавние';

  @override
  String get selectAll => 'Выбрать все';

  @override
  String get selectNone => 'Снять выбор';

  @override
  String get appPickerTitle => 'Выбрать приложения';

  @override
  String get appPickerSearch => 'Поиск приложений';

  @override
  String get appPickerLoading => 'Загрузка списка приложений…';

  @override
  String get appPickerEmpty => 'Подходящих приложений нет.';

  @override
  String appPickerFailed(String device) {
    return 'Не удалось получить приложения с $device. Проверьте подключение.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'Не удалось сохранить изменение на $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этот планшет',
        'other': 'этот телефон',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Повторить';

  @override
  String get back => 'Назад';

  @override
  String get noPhone =>
      'Подключите телефон на Android, чтобы видеть его уведомления здесь.';

  @override
  String phoneMirroring(String apps) {
    return 'Включено · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Выключено на $device';
  }

  @override
  String get phoneAccessOff => 'Android отключил доступ Ferret';

  @override
  String get phoneChecking => 'Проверка…';

  @override
  String phoneUnreachable(String device) {
    return 'Нет ответа от $device';
  }

  @override
  String get homeEmpty =>
      'Уведомлений пока нет. Новые с вашего телефона появятся здесь.';

  @override
  String homeEmptyFrom(String device) {
    return 'Уведомлений пока нет. Новые с $device появятся здесь.';
  }

  @override
  String get clearAll => 'Очистить все';

  @override
  String get reply => 'Ответить';

  @override
  String get dismiss => 'Закрыть';

  @override
  String get offline => 'не в сети';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уведомления, пока вас не было',
      many: '$count уведомлений, пока вас не было',
      few: '$count уведомления, пока вас не было',
      one: '$count уведомление, пока вас не было',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уведомления, пока вас не было',
      many: '$count уведомлений, пока вас не было',
      few: '$count уведомления, пока вас не было',
      one: '$count уведомление, пока вас не было',
    );
    return '$_temp0, из: $apps';
  }

  @override
  String get replyFailedTitle => 'Ответ не отправлен';

  @override
  String replyFailedBody(String device) {
    return '$device не в сети, или уведомления уже нет. Ответьте на $device.';
  }

  @override
  String get setUp => 'Настроить';

  @override
  String get fix => 'Исправить';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'Доступ к уведомлениям выключен на $_temp0, поэтому компьютер не получает уведомления.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Включите «Уведомления» на $device, чтобы видеть его уведомления здесь.';
  }

  @override
  String homeOffline(String device) {
    return '$device не в сети. Уведомления появятся здесь, когда устройство вернётся.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android отключил доступ Ferret на $device. На $device откройте Ferret и нажмите «Исправить».';
  }

  @override
  String homeUnreachable(String device) {
    return 'Нет ответа от $device. На $device откройте Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Включите «Уведомления» на $device';
  }

  @override
  String howBody(String device) {
    return 'На $device: Ferret → Больше возможностей → Уведомления. Ferret запросит доступ к уведомлениям, и уведомления всех приложений появятся здесь.';
  }

  @override
  String get how => 'Как?';

  @override
  String get ok => 'Понятно';

  @override
  String get settingsNeedsAccess => 'Нужен доступ';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Нужен доступ на $device';
  }

  @override
  String get settingsPerPhone =>
      'Приходят уведомления всех приложений, пока вы не измените это. Чтобы отключить приложения или перестать показывать телефон здесь, откройте телефон на главной.';

  @override
  String get permissionShow => 'Показывать его уведомления здесь';

  @override
  String get permissionHold => 'Не показывать, пока им пользуются';

  @override
  String get actionChooseApps => 'Выбрать приложения для уведомлений';

  @override
  String get actionChooseAppsShort => 'Выбрать приложения';

  @override
  String get healthHiddenHere => 'Здесь выключено';

  @override
  String get healthHiddenHelp =>
      'Включите «Показывать его уведомления здесь» ниже.';

  @override
  String healthAccessHelp(String device) {
    return 'На $device откройте Ferret и нажмите «Исправить».';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'Выключено на $_temp0';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'На $_temp0: Настройки → На компьютер → Уведомления.';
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
      other: '$count уведомления с $device',
      many: '$count уведомлений с $device',
      few: '$count уведомления с $device',
      one: '$count уведомление с $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Новое уведомление с $device';
  }

  @override
  String get hideCodes => 'Скрывать одноразовые коды';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'этом планшете',
        'other': 'этом телефоне',
      },
    );
    return 'Коды для входа, из банков и служб доставки остаются на $_temp0. На компьютерах видно приложение и надпись «Код скрыт».';
  }

  @override
  String get codeHidden => 'Код скрыт. Откройте его на телефоне.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Ещё из: $apps и из $others других приложений.',
      many: 'Ещё из: $apps и из $others других приложений.',
      few: 'Ещё из: $apps и из $others других приложений.',
      one: 'Ещё из: $apps и из $others другого приложения.',
      zero: 'Ещё из: $apps.',
    );
    return '$_temp0 Ferret не показывает их по одному.';
  }

  @override
  String get replyHint => 'Ваш ответ';

  @override
  String get replySent => 'Отправлено';
}
