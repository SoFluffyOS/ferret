import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/notice_buttons.dart';
import 'package:shell/services/notice_relay.dart';
import 'package:shell/services/windows_toasts.dart';

/// The app's one [LocalNotifier], on the platform notification centre.
class SystemNotifier implements LocalNotifier {
  SystemNotifier._(this._plugin, this._categories);

  static const _windowsGuid = '5b8f9a4e-3c1d-4e2a-9f6b-7d0c1e2a3b4c';
  static const _linuxIcon = 'io.sofluffy.ferret';

  /// Windows reads a toast's icon from a file: the ferret the shell bundles
  /// as an asset, next to the app.
  static String _windowsIconPath() {
    final folder = File(Platform.resolvedExecutable).parent.path;
    return [
      folder,
      'data',
      'flutter_assets',
      'packages',
      'shell',
      'assets',
      'notice_icon.png',
    ].join(Platform.pathSeparator);
  }

  static Future<SystemNotifier> create(List<NoticeCategory> categories) async {
    final plugin = FlutterLocalNotificationsPlugin();
    final notifier = SystemNotifier._(plugin, {
      for (final category in categories) category.id: category,
    });

    try {
      await plugin.initialize(
        settings: InitializationSettings(
          android: const AndroidInitializationSettings(
            '@drawable/ic_stat_ferret',
          ),
          iOS: notifier._darwinSettings(),
          macOS: notifier._darwinSettings(),
          linux: LinuxInitializationSettings(
            defaultActionName: _l10n().menuOpen,
            defaultIcon: ThemeLinuxIcon(_linuxIcon),
          ),
          windows: WindowsInitializationSettings(
            appName: 'Ferret',
            appUserModelId: 'io.sofluffy.ferret',
            guid: _windowsGuid,
            iconPath: _windowsIconPath(),
          ),
        ),
        onDidReceiveNotificationResponse: notifier._onResponse,
        onDidReceiveBackgroundNotificationResponse: relayNoticeResponse,
      );
      NoticeRelay.listen(notifier._onResponse);
      await notifier._takeLaunchResponse();
    } on Object catch (error) {
      printWarning('Notifications are unavailable', error);
    }

    return notifier;
  }

  /// The button that started the app, if one did. Features listen once
  /// they start, after this, so it goes out on the first turn after the
  /// first of them listens. Linux's plugin doesn't implement it: a notice
  /// there starts nothing.
  Future<void> _takeLaunchResponse() async {
    if (Platform.isLinux) {
      return;
    }

    try {
      final launch = await _plugin.getNotificationAppLaunchDetails();
      if (launch == null || !launch.didNotificationLaunchApp) {
        return;
      }

      _launchResponse = launch.notificationResponse;
      if (_responses.hasListener) {
        _deliverLaunchResponse();
      }
    } on Object catch (error) {
      printDebug('No notice launch details here: $error');
    }
  }

  final FlutterLocalNotificationsPlugin _plugin;
  final Map<String, NoticeCategory> _categories;
  final WindowsToasts _windowsToasts = WindowsToasts();
  late final StreamController<NoticeResponse> _responses = .broadcast(
    onListen: _deliverLaunchResponse,
  );
  NotificationResponse? _launchResponse;

  @override
  Stream<NoticeResponse> get responses => _responses.stream;

  void _deliverLaunchResponse() {
    final response = _launchResponse;
    if (response == null) {
      return;
    }

    _launchResponse = null;
    Timer.run(() => _onResponse(response));
  }

  @override
  Future<void> show(LocalNotice notice) async {
    final category = _categories[notice.category];
    final actions = category?.actions ?? const <NoticeAction>[];
    final id = _numericId(notice.id);

    try {
      if (Platform.isWindows && await _movedWindowsToast(id, notice)) {
        return;
      }

      final windows = _windowsToasts.toast(id, notice, actions);
      final (title, body) = switch (Platform.isWindows) {
        true => (windows.title, windows.body),
        false => (notice.title, notice.body),
      };
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        payload: notice.id,
        notificationDetails: NotificationDetails(
          android: _android(notice, actions),
          macOS: _darwin(notice),
          iOS: _darwin(notice),
          linux: LinuxNotificationDetails(
            actions: [
              for (final action in actions)
                LinuxNotificationAction(key: action.id, label: action.label),
            ],
          ),
          windows: windows.details,
        ),
      );
    } on Object catch (error) {
      printWarning('Could not show a notification', error);
    }
  }

  /// Moves the progress toast already showing for [id]. True when there is
  /// one, or there was and the person closed it: a closed one stays closed
  /// until the transfer ends.
  Future<bool> _movedWindowsToast(int id, LocalNotice notice) async {
    final bindings = _windowsToasts.update(id, notice);
    if (bindings == null) {
      return false;
    }

    final result = await _plugin
        .resolvePlatformSpecificImplementation<
          FlutterLocalNotificationsWindows
        >()
        ?.updateBindings(id: id, bindings: bindings);
    return result == .success || result == .notFound;
  }

  @override
  Future<void> cancel(String id) async {
    final numeric = _numericId(id);
    _windowsToasts.forget(numeric);
    try {
      await _plugin.cancel(id: numeric);
    } on Object catch (error) {
      printDebug('Could not cancel notification $id: $error');
    }
  }

  /// Takes away every notice Ferret has in the system's list, including
  /// ones an earlier run left there.
  Future<void> cancelAll() async {
    _windowsToasts.forgetAll();
    try {
      if (Platform.isAndroid) {
        await _cancelOwnOnAndroid();
        return;
      }

      await _plugin.cancelAll();
    } on Object catch (error) {
      printDebug('Could not cancel notifications: $error');
    }
  }

  /// Android's cancel-all would also take the native notices other plugins
  /// post, such as the ringing alarm (on `ferret.find`) and the screen
  /// sharing prompt, so only notices on this notifier's channels go.
  Future<void> _cancelOwnOnAndroid() async {
    final channels = {
      for (final channel in NoticeChannel.values)
        if (channel != .find) _channelId(channel),
    };

    final active = await _plugin.getActiveNotifications();
    for (final notice in active) {
      if (notice.id case final id? when channels.contains(notice.channelId)) {
        await _plugin.cancel(id: id, tag: notice.tag);
      }
    }
  }

  DarwinInitializationSettings _darwinSettings() =>
      DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
        notificationCategories: [
          for (final category in _categories.values)
            DarwinNotificationCategory(
              category.id,
              actions: [
                for (final action in category.actions) darwinButton(action),
              ],
            ),
        ],
      );

  /// Asks for permission to show notifications, where the platform needs it.
  Future<void> requestPermission() async {
    if (Platform.isMacOS) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, sound: true);
      return;
    }

    if (Platform.isIOS) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, sound: true);
      return;
    }

    if (Platform.isAndroid) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
    }
  }

  AndroidNotificationDetails _android(
    LocalNotice notice,
    List<NoticeAction> actions,
  ) {
    final (importance, priority) = switch (notice.channel) {
      .find => (Importance.max, Priority.max),
      .incoming => (Importance.high, Priority.high),
      .problems ||
      .transfers => (Importance.defaultImportance, Priority.defaultPriority),
      .suggestions => (Importance.low, Priority.low),
    };

    return AndroidNotificationDetails(
      _channelId(notice.channel),
      _channelName(notice.channel),
      importance: importance,
      priority: priority,
      groupKey: notice.groupKey,
      silent: notice.silent,
      onlyAlertOnce: notice.progress != null || notice.ongoing,
      ongoing: notice.ongoing,
      autoCancel: !notice.ongoing,
      visibility: androidVisibility(notice),
      showProgress: notice.progress != null,
      maxProgress: 100,
      progress: ((notice.progress ?? 0) * 100).round(),
      largeIcon: switch (notice.image) {
        final image? => ByteArrayAndroidBitmap(image),
        null => null,
      },
      actions: [for (final action in actions) androidButton(action)],
    );
  }

  DarwinNotificationDetails _darwin(LocalNotice notice) =>
      DarwinNotificationDetails(
        categoryIdentifier: notice.category,
        threadIdentifier: notice.groupKey,
        presentSound: !notice.silent,
      );

  static String _channelId(NoticeChannel channel) => 'ferret.${channel.name}';

  String _channelName(NoticeChannel channel) {
    final l10n = _l10n();
    return switch (channel) {
      .transfers => l10n.noticeChannelTransfers,
      .incoming => l10n.noticeChannelIncoming,
      .suggestions => l10n.noticeChannelSuggestions,
      .find => l10n.noticeChannelFind,
      .problems => l10n.noticeChannelProblems,
    };
  }

  static ShellLocalizations _l10n() => lookupShellLocalizations(
    AppLocale.pick(ShellLocalizations.supportedLocales),
  );

  void _onResponse(NotificationResponse response) {
    final noticeId = response.payload;
    if (noticeId == null) {
      return;
    }

    final actionId = switch (response.actionId) {
      final id? when id.isNotEmpty => id,
      _ => null,
    };
    _responses.add(
      NoticeResponse(
        noticeId: noticeId,
        actionId: actionId,
        replyText: response.input,
      ),
    );
  }

  /// Notification ids are 32-bit ints; fold the string id into one, the same
  /// on every run.
  int _numericId(String id) {
    var hash = 0x811c9dc5;
    for (final unit in id.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0x7fffffff;
    }

    return hash;
  }
}
