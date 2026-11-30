// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'updates_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class UpdatesLocalizationsUk extends UpdatesLocalizations {
  UpdatesLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get title => 'Оновлення';

  @override
  String get checkSwitch => 'Перевіряти оновлення';

  @override
  String get checkSwitchBody =>
      'Раз на добу Ferret запитує в GitHub найновішу версію. Він не надсилає нічого про вас чи ваші пристрої.';

  @override
  String get betaSwitch => 'Включати бета-версії';

  @override
  String get betaSwitchBody =>
      'Випробуйте майбутні можливості раніше за всіх. У бета-версіях можуть бути недоліки.';

  @override
  String get checkNow => 'Перевірити зараз';

  @override
  String get checkNowTooltip =>
      'Запитати в GitHub найновішу версію Ferret зараз';

  @override
  String get checking => 'Перевірка…';

  @override
  String upToDate(String version) {
    return 'Ferret $version — найновіша версія.';
  }

  @override
  String get checkFailed =>
      'Не вдалося звʼязатися з GitHub. Спробуйте пізніше. У робочій мережі його може блокувати проксі-сервер або брандмауер.';

  @override
  String statusOff(String version) {
    return 'Ferret не перевіряє оновлення. У вас версія $version.';
  }

  @override
  String ready(String version) {
    return 'Ferret $version готовий';
  }

  @override
  String readyOut(String version) {
    return 'Вийшов Ferret $version';
  }

  @override
  String youHave(String version) {
    return 'У вас $version';
  }

  @override
  String get packageManager =>
      'Оновіть його через менеджер пакетів або центр програмного забезпечення.';

  @override
  String get manualInstall => 'Завантажте його з вебсайту, щоб установити.';

  @override
  String get install => 'Установити';

  @override
  String installTooltip(String version) {
    return 'Завантажити, перевірити й установити Ferret $version, а потім перезапустити';
  }

  @override
  String get whatsNew => 'Що нового';

  @override
  String whatsNewTitle(String version) {
    return 'Що нового у Ferret $version';
  }

  @override
  String get noNotes => 'Ця версія вийшла без приміток.';

  @override
  String get later => 'Пізніше';

  @override
  String get close => 'Закрити';

  @override
  String get downloadPage => 'Сторінка завантаження';

  @override
  String get downloadPageTooltip =>
      'Відкрити сторінку завантаження Ferret у браузері';

  @override
  String downloading(int percent) {
    return 'Завантаження… $percent%';
  }

  @override
  String get downloadingNoSize => 'Завантаження…';

  @override
  String get verifying => 'Перевірка завантаженого…';

  @override
  String get installing => 'Установлення…';

  @override
  String get restarting => 'Ferret за мить перезапуститься.';

  @override
  String get cancel => 'Скасувати';

  @override
  String get tryAgain => 'Спробувати ще раз';

  @override
  String get notInstalled => 'Оновлення не встановлено';

  @override
  String get downloadFailed =>
      'Завантаження не завершилося. Перевірте зʼєднання й спробуйте ще раз.';

  @override
  String get noFile => 'Для цієї системи в цьому випуску ще немає файлу.';

  @override
  String get checksumMissing =>
      'У цьому випуску немає контрольної суми для файлу, тому Ferret не може його перевірити. Нічого не встановлено.';

  @override
  String get checksumMismatch =>
      'Завантажений файл не відповідає контрольній сумі на GitHub, тож його могли пошкодити або змінити. Нічого не встановлено.';

  @override
  String get notSigned =>
      'Завантажений файл не має належного підпису. Нічого не встановлено.';

  @override
  String get wrongPublisher =>
      'Завантажений файл не підписано розробником Ferret. Нічого не встановлено.';

  @override
  String get notNotarized =>
      'Apple не перевірила цей файл (його не нотаризовано). Нічого не встановлено.';

  @override
  String get unsignedHere =>
      'Ця копія Ferret не підписана, тому не може визначити, хто створив оновлення. Установіть його зі сторінки завантаження.';

  @override
  String get installFailed =>
      'Ferret не зміг установити оновлення. Установіть його зі сторінки завантаження.';

  @override
  String get permissionTitle => 'Дозвольте Ferret установити своє оновлення';

  @override
  String get permissionBody =>
      'Android запитує один раз. Ferret установлює лише власні оновлення, спершу перевіривши їх.';

  @override
  String get openSettings => 'Відкрити налаштування';

  @override
  String get openSettingsTooltip =>
      'Відкрити перемикач Android «Установлення невідомих застосунків» для Ferret';

  @override
  String get confirmOnPhone => 'Підтвердьте оновлення у запиті Android.';

  @override
  String get showPrompt => 'Показати запит';

  @override
  String get showPromptTooltip =>
      'Показати запит Android на встановлення ще раз';

  @override
  String get dragTitle => 'Перетягніть Ferret у «Програми»';

  @override
  String get dragBody =>
      'Ferret не може замінити себе в цій папці без адміністратора, тому перевірене оновлення відкрито у Finder.';

  @override
  String get openPlayStore => 'Відкрити Play Маркет';

  @override
  String get openPlayStoreTooltip => 'Оновити Ferret у Play Маркеті';

  @override
  String get playStoreInstall =>
      'Оновіть його через Google Play. Там воно може з\'явитися через день.';
}
