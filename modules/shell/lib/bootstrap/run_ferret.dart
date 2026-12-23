import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_battery/ferret_battery.dart';
import 'package:ferret_bonjour/ferret_bonjour.dart';
import 'package:ferret_drag/ferret_drag.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shell/app/app.dart';
import 'package:shell/bootstrap/boot_host.dart';
import 'package:shell/bootstrap/desktop_binding.dart';
import 'package:shell/bootstrap/headless_intents.dart';
import 'package:shell/bootstrap/launch_messages.dart';
import 'package:shell/bootstrap/menubar_binding.dart';
import 'package:shell/bootstrap/menubar_boot.dart';
import 'package:shell/bootstrap/release_logging.dart';
import 'package:shell/bootstrap/splash_look.dart';
import 'package:shell/bootstrap/system_binding.dart';
import 'package:shell/feature/feature.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/pages/pages.dart';
import 'package:transport/transport.dart';

/// Starts Ferret with [features]: storage, the engine, platform hooks, and
/// the app. [onStarted] gets the running engine and the PIN lock, for
/// wiring between features that the app owns. [multicastNeed] is shared with features
/// that listen to the network themselves, such as Drop's LocalSend.
///
/// A phone or a Windows or Linux window draws its first frame right away,
/// carrying on the launch screen, and the app fades in once it is ready.
/// The Mac's popover shows nothing until the whole app is there.
Future<void> runFerret({
  required List<FeatureUi> features,
  String appVersion = '',
  void Function(FerretEngine engine, AppLockStatus lock)? onStarted,
  MulticastNeed? multicastNeed,
}) async {
  WidgetsFlutterBinding.ensureInitialized();
  installReleaseLogging();
  LaunchMessages.hold();

  Future<FerretApp> start() => _start(
    features: features,
    appVersion: appVersion,
    onStarted: onStarted,
    multicastNeed: multicastNeed,
  );

  if (Platform.isMacOS) {
    await MenubarBoot.run(start);
    return;
  }

  runApp(BootHost(start: start, look: SplashLook.current));
}

/// Everything Ferret needs before its app can show. When a step fails,
/// the engine it may have started stops again, so Try again starts clean.
Future<FerretApp> _start({
  required List<FeatureUi> features,
  required String appVersion,
  required void Function(FerretEngine engine, AppLockStatus lock)? onStarted,
  required MulticastNeed? multicastNeed,
}) async {
  FerretEngine? started;
  try {
    return await _startApp(
      features: features,
      appVersion: appVersion,
      onStarted: onStarted,
      multicastNeed: multicastNeed,
      onEngine: (engine) => started = engine,
    );
  } on Object {
    await started?.shutdown();
    rethrow;
  }
}

Future<FerretApp> _startApp({
  required List<FeatureUi> features,
  required String appVersion,
  required void Function(FerretEngine engine, AppLockStatus lock)? onStarted,
  required MulticastNeed? multicastNeed,
  required void Function(FerretEngine engine) onEngine,
}) async {
  await initializeDateFormatting();
  if (Platform.isIOS) {
    await HeadlessIntents.awaitStopped();
  }

  final machineId = MachineId.ofThisComputer();
  final paths = await AppPaths.get();
  final settingsDirectory = await paths.create(paths.settings);
  final settings = await JsonFileSettingsStore.open(settingsDirectory.path);
  LanguagePreference.load(settings);
  final secrets = await createSecretStore(paths);
  final isHandheld = Platform.isAndroid || Platform.isIOS;
  final lockSecrets = lockSecretStore(secrets);
  final biometrics = SystemBiometricUnlock();
  final appLock = AppLock(
    secrets: lockSecrets,
    markerSecrets: switch (identical(lockSecrets, secrets)) {
      true => null,
      false => secrets,
    },
    settings: settings,
    biometrics: biometrics,
    defaultHiddenLock: switch (isHandheld) {
      true => HiddenLock.fiveMinutes,
      false => HiddenLock.never,
    },
  );
  await appLock.load();
  if (isHandheld) {
    SwitcherPrivacy(changes: appLock, isOn: () => appLock.isEnabled).start();
  }
  final pinReset = PinResetFeature(lock: appLock, canApprove: isHandheld);
  final sharedComputer = SharedComputer(
    settings,
    environment: Platform.environment,
  );
  final described = await describeThisDevice(
    name: settings.get<String>(SharedComputer.nameKey),
    appVersion: appVersion,
  );
  final device = described.renamed(sharedComputer.nameFor(described.name));

  final discovery = FerretDiscovery.forPlatform();
  final engine = await FerretEngine.create(
    secrets: secrets,
    settings: settings,
    device: device,
    features: [for (final feature in features) feature.feature, pinReset],
    discovery: discovery,
    sameAccount: SameAccount(siblingSecrets: [paths.cli.secrets]),
    multicastNeed: multicastNeed,
    machineId: await machineId,
  );
  onEngine(engine);
  pinReset.isBlocked = (deviceId) =>
      engine.access.isBlocked(deviceId, PinResetFeature.featureId);
  final localNetwork = await _localNetworkAsk(discovery, engine, settings);
  sharedComputer.follow(engine, computerName: described.name);
  final pause = PauseController(engine);
  await pause.startEngine();
  final quit = AppQuit(shutdown: engine.shutdown)..start();

  final host = EngineHost(engine);
  final system = SystemBinding(engine: engine, host: host, pause: pause);
  await system.start();
  final screen = ScreenSession.forPlatform();
  await screen.start();
  await PresenceReporter(
    engine,
    isAtScreen: () => screen.isActive,
    atScreenChanges: screen.changes,
    battery: BatterySource.current(),
  ).start();
  final systemNotifier = await SystemNotifier.create([
    for (final feature in features) ...feature.noticeCategories,
  ]);
  final notifier = EchoNotifier(
    PrivateNotifier(
      systemNotifier,
      previews: PrivatePreviews(settings),
      isAtScreen: () => screen.isActive,
      coverBody: () => _l10n().privateCoverBody,
      cancelAll: systemNotifier.cancelAll,
      lock: appLock,
      lockedCover: () {
        final l10n = _l10n();
        return (title: l10n.lockedNoticeTitle, body: l10n.lockedNoticeBody);
      },
    ),
  );
  unawaited(
    NotificationPermission(
      devices: engine.deviceChanges,
      hasDevices: () => engine.trustStore.devices.isNotEmpty,
      settings: settings,
      request: systemNotifier.requestPermission,
      asksHere: !Platform.isAndroid,
    ).start(),
  );
  LowBatteryNotices(
    devices: engine.deviceChanges,
    notifier: notifier,
    settings: settings,
    nameOf: engine.displayNameOf,
  ).start();
  final ferretMenubar = FerretMenubar();
  final engineWindows = EngineWindows.start();
  if (Platform.isLinux) {
    ViewFocus(desktop: DesktopWindow()).start();
  }
  final trayPopover = switch (engineWindows) {
    final windows? => TrayPopover(
      windows: windows,
      desktop: DesktopWindow(),
    ),
    _ => null,
  };
  final views = AppViews(
    menubar: ferretMenubar,
    settings: settings,
    desktopWindow: switch (Platform.isWindows || Platform.isLinux) {
      true => DesktopWindow(),
      false => null,
    },
    trayPopover: trayPopover,
  );
  final featureContext = FeatureContext(
    engine: engine,
    navigatorKey: switch (ferretMenubar.isSupported || trayPopover != null) {
      true => views.navigatorKey,
      false => views.mainNavigatorKey,
    },
    notifier: notifier,
    onReveal: views.reveal,
    showsPreviewsFrom: (deviceId) =>
        !appLock.isLocked &&
        screen.isActive &&
        PrivatePreviews(settings).showsFrom(deviceId),
  )..appLock = appLock;
  if (Platform.isAndroid || Platform.isIOS) {
    unawaited(
      PairLinks.forApp(
        featureContext.navigatorKey,
        (link) => LinkPairPage(link: link),
        lock: appLock,
      ).start(),
    );
  }
  final featureWindows = FeatureWindowHost(
    menubar: ferretMenubar,
    engineWindows: engineWindows,
    settings: settings,
  );
  featureContext
    ..windows = featureWindows
    ..localNetwork = localNetwork
    ..quit = quit.quit
    ..sendFiles = (paths, deviceId) async {
      if (appLock.isLocked) {
        return null;
      }

      return FeatureFiles.send(
        features,
        featureContext,
        paths,
        deviceId: deviceId,
      );
    };
  if (ferretMenubar.isSupported) {
    featureContext
      ..dragOut = MenubarDragOut(ferretMenubar)
      ..quickLook = ferretMenubar.toggleQuickLook
      ..systemDrags = MenubarSystemDrags(ferretMenubar);
    OnLock(appLock, () => unawaited(ferretMenubar.closeQuickLook())).start();
  }
  final systemDrag = FerretDrag();
  if (systemDrag.isSupported) {
    featureContext.dragOut = SystemDragOut(systemDrag);
  }
  final floatingPanel = switch (ferretMenubar.isSupported) {
    true => FloatingPanelHost(menubar: ferretMenubar),
    false => null,
  };
  featureContext.floatingPanel = floatingPanel;
  PinResetPrompter(
    feature: pinReset,
    lock: appLock,
    biometrics: biometrics,
    navigatorKey: featureContext.navigatorKey,
    notifier: notifier,
    l10n: _l10n,
  ).start();
  final navigation = WindowNavRegistry(featureContext, views: views);
  for (final feature in features) {
    unawaited(feature.onAppStarted(featureContext));
  }

  await views.start();
  await featureWindows.start();
  _lockOnItsOwn(
    appLock,
    screen: screen,
    menubar: ferretMenubar,
    views: views,
    featureWindows: featureWindows,
    floatingPanel: floatingPanel,
  );
  final menubar = MenubarBinding(
    host: host,
    pause: pause,
    features: features,
    featureContext: featureContext,
    views: views,
    navigation: navigation,
    menubar: ferretMenubar,
    quit: quit,
    lock: appLock,
  );
  await menubar.start();
  await DesktopBinding(
    host: host,
    pause: pause,
    settings: settings,
    notifier: notifier,
    quit: quit,
    lock: appLock,
  ).start();

  // Last, so a start that failed before leaves nothing listening for the
  // tray icon.
  await trayPopover?.start();

  final app = FerretApp(
    host: host,
    pause: pause,
    features: features,
    featureContext: featureContext,
    menubar: menubar.menubar,
    drops: switch (systemDrag.isSupported) {
      true => SystemViewDrops(systemDrag),
      false when ferretMenubar.isSupported => MenubarViewDrops(ferretMenubar),
      false => null,
    },
    navigation: navigation,
    featureWindows: featureWindows,
    floatingPanel: floatingPanel,
    quit: quit,
    appLock: appLock,
    views: switch (ferretMenubar.isSupported) {
      true => views,
      false => null,
    },
    trayViews: switch (trayPopover) {
      null => null,
      _ => views,
    },
  );
  onStarted?.call(engine, appLock);

  return app;
}

ShellLocalizations _l10n() => lookupShellLocalizations(
  AppLocale.pick(ShellLocalizations.supportedLocales),
);

/// Locks [lock] when the person leaves the screen, and once Ferret has
/// been hidden for as long as they picked: on a Mac or Windows while neither
/// the popover nor a window shows, elsewhere while the app is in the
/// background.
void _lockOnItsOwn(
  AppLock lock, {
  required ScreenSession screen,
  required FerretMenubar menubar,
  required AppViews views,
  required FeatureWindowHost featureWindows,
  required FloatingPanelHost? floatingPanel,
}) {
  if (Platform.isWindows) {
    final shown = WindowsShown(
      desktop: DesktopWindow(),
      featureWindows: featureWindows,
      popover: views.trayPopover,
    );
    AppLockTriggers(
      lock,
      atScreenChanges: screen.changes,
      shownChanges: shown.changes,
    ).start();
    unawaited(shown.start());
    if (views.trayPopover case final popover?) {
      _holdPopoverWhilePrompting(lock, popover.setHeldOpen);
    }
    return;
  }

  if (!menubar.isSupported) {
    AppLockTriggers(
      lock,
      atScreenChanges: screen.changes,
      followsLifecycle: true,
    ).start();
    return;
  }

  final shown = ViewsShown(
    menubar: menubar,
    views: views,
    featureWindows: featureWindows,
    floatingPanel: floatingPanel,
  )..start();
  AppLockTriggers(
    lock,
    atScreenChanges: screen.changes,
    shownChanges: shown.changes,
  ).start();
  _holdPopoverWhilePrompting(lock, menubar.setHeldOpen);
}

/// The Touch ID or Windows Hello prompt takes the focus, which closes the
/// popover. Ferret would then count as hidden, and with "Right away" lock
/// again behind the prompt it just passed.
void _holdPopoverWhilePrompting(
  AppLock lock,
  Future<void> Function(bool heldOpen) setHeldOpen,
) {
  var held = false;
  lock.addListener(() {
    if (lock.isPrompting == held) {
      return;
    }

    held = lock.isPrompting;
    unawaited(setHeldOpen(held));
  });
}

/// On an iPhone, discovery waits for the person unless they went on
/// before or something is paired. Elsewhere nothing asks.
Future<LocalNetworkAsk?> _localNetworkAsk(
  Discovery discovery,
  FerretEngine engine,
  SettingsStore settings,
) async {
  if (discovery is! HeldDiscovery) {
    return null;
  }

  bool hasDevices() => engine.trustStore.devices.isNotEmpty;
  if (LocalNetworkAsk.releasedAtLaunch(settings, hasDevices: hasDevices())) {
    await discovery.release();
  }

  return LocalNetworkAsk(
    settings: settings,
    held: discovery,
    hasDevices: hasDevices,
    deviceChanges: engine.trustStore.changes,
  );
}
