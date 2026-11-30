// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class UpdatesLocalizationsRu extends UpdatesLocalizations {
  UpdatesLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Обновления';

  @override
  String get checkSwitch => 'Проверять обновления';

  @override
  String get checkSwitchBody =>
      'Раз в день Ferret спрашивает у GitHub, какая версия последняя. Ничего о вас и ваших устройствах он не отправляет.';

  @override
  String get betaSwitch => 'Получать бета-версии';

  @override
  String get betaSwitchBody =>
      'Пробуйте новое раньше всех. В бета-версиях бывают недоработки.';

  @override
  String get checkNow => 'Проверить сейчас';

  @override
  String get checkNowTooltip =>
      'Спросить у GitHub, какая версия Ferret последняя';

  @override
  String get checking => 'Проверка…';

  @override
  String upToDate(String version) {
    return 'Ferret $version — последняя версия.';
  }

  @override
  String get checkFailed =>
      'Не удалось связаться с GitHub. Повторите позже. В рабочей сети его может блокировать прокси или брандмауэр.';

  @override
  String statusOff(String version) {
    return 'Ferret не проверяет обновления. У вас версия $version.';
  }

  @override
  String ready(String version) {
    return 'Готова версия Ferret $version';
  }

  @override
  String readyOut(String version) {
    return 'Вышла версия Ferret $version';
  }

  @override
  String youHave(String version) {
    return 'У вас версия $version';
  }

  @override
  String get packageManager =>
      'Обновите через менеджер пакетов или центр приложений.';

  @override
  String get manualInstall => 'Скачайте её на сайте, чтобы установить.';

  @override
  String get install => 'Установить';

  @override
  String installTooltip(String version) {
    return 'Скачать, проверить и установить Ferret $version, затем перезапустить';
  }

  @override
  String get whatsNew => 'Что нового';

  @override
  String whatsNewTitle(String version) {
    return 'Что нового в Ferret $version';
  }

  @override
  String get noNotes => 'У этой версии нет описания.';

  @override
  String get later => 'Позже';

  @override
  String get close => 'Закрыть';

  @override
  String get downloadPage => 'Страница загрузки';

  @override
  String get downloadPageTooltip =>
      'Открыть страницу загрузки Ferret в браузере';

  @override
  String downloading(int percent) {
    return 'Загрузка… $percent%';
  }

  @override
  String get downloadingNoSize => 'Загрузка…';

  @override
  String get verifying => 'Проверка загруженного файла…';

  @override
  String get installing => 'Установка…';

  @override
  String get restarting => 'Ferret сейчас перезапустится.';

  @override
  String get cancel => 'Отмена';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get notInstalled => 'Обновление не установлено';

  @override
  String get downloadFailed =>
      'Загрузка не завершилась. Проверьте подключение и повторите.';

  @override
  String get noFile => 'Для этой системы в этой версии пока нет файла.';

  @override
  String get checksumMissing =>
      'В этой версии нет контрольной суммы файла, поэтому Ferret не может его проверить. Ничего не установлено.';

  @override
  String get checksumMismatch =>
      'Загруженный файл не совпадает с контрольной суммой на GitHub, возможно, он повреждён или изменён. Ничего не установлено.';

  @override
  String get notSigned =>
      'У загруженного файла нет правильной подписи. Ничего не установлено.';

  @override
  String get wrongPublisher =>
      'Загруженный файл подписан не разработчиком Ferret. Ничего не установлено.';

  @override
  String get notNotarized =>
      'Apple не проверила этот файл (он не прошёл нотаризацию). Ничего не установлено.';

  @override
  String get unsignedHere =>
      'Эта копия Ferret не подписана, поэтому не может определить, кто создал обновление. Установите его со страницы загрузки.';

  @override
  String get installFailed =>
      'Ferret не удалось установить обновление. Установите его со страницы загрузки.';

  @override
  String get permissionTitle => 'Разрешите Ferret устанавливать обновления';

  @override
  String get permissionBody =>
      'Android спросит один раз. Ferret устанавливает только свои обновления, предварительно проверив их.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get openSettingsTooltip =>
      'Открыть переключатель «Установка неизвестных приложений» для Ferret в Android';

  @override
  String get confirmOnPhone => 'Подтвердите обновление в окне Android.';

  @override
  String get showPrompt => 'Показать окно';

  @override
  String get showPromptTooltip => 'Снова показать окно установки Android';

  @override
  String get dragTitle => 'Перетащите Ferret в «Программы»';

  @override
  String get dragBody =>
      'Ferret не может заменить себя в этой папке без прав администратора, поэтому проверенное обновление открыто в Finder.';

  @override
  String get openPlayStore => 'Открыть Play Маркет';

  @override
  String get openPlayStoreTooltip => 'Обновить Ferret в Play Маркете';

  @override
  String get playStoreInstall =>
      'Обновите его через Google Play. Там оно может появиться через день.';
}
