// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'notifications_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class NotificationsLocalizationsEs extends NotificationsLocalizations {
  NotificationsLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => 'Notificaciones';

  @override
  String explainer(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Muestra las notificaciones de $_temp0 en tu equipo. Llegan las de todas las apps y puedes silenciar las que no quieras.';
  }

  @override
  String offerDescription(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Mira en tu equipo las notificaciones de $_temp0.';
  }

  @override
  String get explainerDetail =>
      'Solo las notificaciones nuevas. Van directas a tu equipo, nunca por internet.';

  @override
  String get turnOn => 'Activar';

  @override
  String get turnOff => 'Desactivar';

  @override
  String get accessOn => 'El acceso a notificaciones está activado';

  @override
  String get accessOff => 'El acceso a notificaciones está desactivado';

  @override
  String get accessStillOff =>
      'Sigue desactivado. Activa Ferret en la pantalla Acceso a notificaciones y vuelve.';

  @override
  String get accessHowTo =>
      'En la siguiente pantalla, activa Ferret y vuelve aquí.';

  @override
  String get openAccessSettings => 'Abrir acceso a notificaciones';

  @override
  String get openAccessShort => 'Abrir ajustes';

  @override
  String get openSettingsFailed =>
      'No se pudo abrir Ajustes. Abre tú mismo Ajustes → Notificaciones → Acceso a notificaciones.';

  @override
  String get restrictedTitle => 'Android bloqueó este ajuste';

  @override
  String get restrictedBody =>
      'Android lo bloquea en las apps instaladas fuera de una tienda de aplicaciones. Permítelo una vez:';

  @override
  String get restrictedStepOne => 'Abre Información de la app.';

  @override
  String get restrictedStepTwo =>
      'Toca ⋮ en la esquina superior y luego Permitir ajustes restringidos.';

  @override
  String get restrictedStepThree =>
      'Vuelve y abre de nuevo el acceso a notificaciones.';

  @override
  String get openAppInfo => 'Abrir Información de la app';

  @override
  String get skipWhileUsing => 'Pausar mientras uso el teléfono';

  @override
  String get skipWhileUsingDetail =>
      'Cuando la pantalla está encendida y desbloqueada, ya las ves ahí.';

  @override
  String get chooseApps => 'Elegir apps';

  @override
  String get appsAll => 'Todas las apps';

  @override
  String appsAllExcept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todas las apps menos $count',
      one: 'Todas las apps menos 1',
      zero: 'Todas las apps',
    );
    return '$_temp0';
  }

  @override
  String appsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
      zero: 'Ninguna app elegida',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Todas las apps';

  @override
  String get filterAllDetail =>
      'Llegan a tu equipo las notificaciones de todas las apps.';

  @override
  String get filterAllExcept => 'Todas menos…';

  @override
  String get filterAllExceptDetail => 'Silencia unas pocas apps ruidosas.';

  @override
  String get filterOnly => 'Solo estas apps…';

  @override
  String get filterOnlyDetail => 'Elige las pocas apps que quieras.';

  @override
  String get filterBuiltIn =>
      'Las notificaciones propias de Ferret, los controles de música y las silenciosas o en curso siempre se quedan en el teléfono.';

  @override
  String get appPickerMuteHint =>
      'Desactiva las apps que no quieras en tu equipo.';

  @override
  String get appPickerOnlyHint => 'Activa las apps que quieras en tu equipo.';

  @override
  String get appPickerApps => 'Apps, las más recientes primero';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get selectNone => 'No seleccionar nada';

  @override
  String get appPickerTitle => 'Elegir apps';

  @override
  String get appPickerSearch => 'Buscar apps';

  @override
  String get appPickerLoading => 'Obteniendo las apps…';

  @override
  String get appPickerEmpty => 'Ninguna app coincide.';

  @override
  String appPickerFailed(String device) {
    return 'No se pudieron obtener las apps de $device. Comprueba que esté conectado.';
  }

  @override
  String appPickerSaveFailed(String device) {
    return 'No se pudo guardar ese cambio en $device.';
  }

  @override
  String thisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get back => 'Atrás';

  @override
  String get noPhone =>
      'Conecta tu teléfono Android para ver aquí sus notificaciones.';

  @override
  String phoneMirroring(String apps) {
    return 'Activado · $apps';
  }

  @override
  String phoneMirroringOff(String device) {
    return 'Desactivado en $device';
  }

  @override
  String get phoneAccessOff => 'Android desactivó el acceso de Ferret';

  @override
  String get phoneChecking => 'Comprobando…';

  @override
  String phoneUnreachable(String device) {
    return '$device no respondió';
  }

  @override
  String get homeEmpty =>
      'Aún no hay notificaciones. Las nuevas de tu teléfono aparecen aquí.';

  @override
  String homeEmptyFrom(String device) {
    return 'Aún no hay notificaciones. Las nuevas de $device aparecen aquí.';
  }

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get reply => 'Responder';

  @override
  String get dismiss => 'Descartar';

  @override
  String get offline => 'sin conexión';

  @override
  String whileAway(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notificaciones mientras no estabas',
      one: '1 notificación mientras no estabas',
    );
    return '$_temp0';
  }

  @override
  String whileAwayFrom(int count, String apps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notificaciones mientras no estabas',
      one: '1 notificación mientras no estabas',
    );
    return '$_temp0, de $apps';
  }

  @override
  String get replyFailedTitle => 'Respuesta no enviada';

  @override
  String replyFailedBody(String device) {
    return '$device no tiene conexión o la notificación ya no está. Responde en $device.';
  }

  @override
  String get setUp => 'Configurar';

  @override
  String get fix => 'Reparar';

  @override
  String phoneHomePaused(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'El acceso a notificaciones está desactivado en $_temp0, así que tu equipo no recibe notificaciones.';
  }

  @override
  String homeTurnOn(String device) {
    return 'Activa Notificaciones en $device para ver aquí sus notificaciones.';
  }

  @override
  String homeOffline(String device) {
    return '$device no tiene conexión. Las notificaciones aparecerán aquí cuando vuelva.';
  }

  @override
  String homeAccessOff(String device) {
    return 'Android desactivó el acceso de Ferret en $device. En $device: abre Ferret y toca Reparar.';
  }

  @override
  String homeUnreachable(String device) {
    return '$device no respondió. En $device: abre Ferret.';
  }

  @override
  String howTitle(String device) {
    return 'Activa Notificaciones en $device';
  }

  @override
  String howBody(String device) {
    return 'En $device: Ferret → Más funciones → Notificaciones. Ferret pide acceso a notificaciones y luego aquí aparecen las de todas las apps.';
  }

  @override
  String get how => '¿Cómo?';

  @override
  String get ok => 'Entendido';

  @override
  String get settingsNeedsAccess => 'Necesita acceso';

  @override
  String settingsNeedsAccessOn(String device) {
    return 'Necesita acceso en $device';
  }

  @override
  String get settingsPerPhone =>
      'Llegan las de todas las apps salvo que lo cambies. Para silenciar apps o dejar de mostrar un teléfono aquí, abre el teléfono desde Inicio.';

  @override
  String get permissionShow => 'Mostrar aquí sus notificaciones';

  @override
  String get permissionHold => 'Retenerlas mientras se usa';

  @override
  String get actionChooseApps => 'Elegir apps de notificaciones';

  @override
  String get actionChooseAppsShort => 'Elegir apps';

  @override
  String get healthHiddenHere => 'Desactivado aquí';

  @override
  String get healthHiddenHelp =>
      'Activa “Mostrar aquí sus notificaciones” más abajo.';

  @override
  String healthAccessHelp(String device) {
    return 'En $device: abre Ferret y toca Reparar.';
  }

  @override
  String healthOffThisPhone(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Desactivado en $_temp0';
  }

  @override
  String healthOffThisPhoneHelp(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'En $_temp0: Ajustes → Hacia tu equipo → Notificaciones.';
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
      other: '$count notificaciones de $device',
      one: '1 notificación de $device',
    );
    return '$_temp0';
  }

  @override
  String privateCover(String device) {
    return 'Notificación nueva de $device';
  }

  @override
  String get hideCodes => 'Ocultar códigos de un solo uso';

  @override
  String hideCodesDetail(String here) {
    String _temp0 = intl.Intl.selectLogic(
      here,
      {
        'tablet': 'esta tableta',
        'other': 'este teléfono',
      },
    );
    return 'Los códigos de inicio de sesión, del banco y de envíos se quedan en $_temp0. Los equipos muestran la app y “Código oculto”.';
  }

  @override
  String get codeHidden => 'Código oculto. Ábrelo en el teléfono.';

  @override
  String keptQuiet(String apps, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'Más de $apps y $others apps más.',
      one: 'Más de $apps y 1 app más.',
      zero: 'Más de $apps.',
    );
    return '$_temp0 Se mantienen en silencio en Ferret.';
  }

  @override
  String get replyHint => 'Tu respuesta';

  @override
  String get replySent => 'Enviado';
}
