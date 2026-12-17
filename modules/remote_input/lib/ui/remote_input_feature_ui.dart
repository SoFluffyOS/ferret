import 'dart:async';

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:protocol/protocol.dart' show Platform;
import 'package:provider/provider.dart';
import 'package:remote_input/feature/remote_input_feature.dart';
import 'package:remote_input/l10n/l10n.dart';
import 'package:remote_input/models/models.dart';
import 'package:remote_input/services/services.dart';
import 'package:remote_input/ui/consent_prompter.dart';
import 'package:remote_input/ui/frames/frames.dart';
import 'package:remote_input/ui/lock_activity.dart';
import 'package:remote_input/ui/pages/pages.dart';
import 'package:remote_input/ui/remote_input_activity.dart';
import 'package:remote_input/ui/screen_switch_activity.dart';
import 'package:remote_input/ui/widgets/remote_input_labels.dart';
import 'package:remote_input/view_models/view_models.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// The app side of Remote input. On a phone: "Use as touchpad" on each
/// computer, and the touchpad page. On a computer: the consent dialog and
/// notice, the "Pixel is controlling this Mac · Stop" line in Activity and
/// its notice, the line once it is over, and Settings with revoke and
/// history.
class RemoteInputFeatureUi extends FeatureUi {
  RemoteInputFeatureUi({RemoteInputFeature? feature})
    : feature = feature ?? RemoteInputFeature();

  @override
  final RemoteInputFeature feature;

  late final HostViewModel hostViewModel = HostViewModel(feature);
  late final TouchpadViewModel touchpadViewModel = TouchpadViewModel(feature);
  late final ScreenSwitchViewModel screenViewModel = ScreenSwitchViewModel(
    feature,
  );
  ControlNotices? _notices;
  ScreenNotices? _screenNotices;
  ConsentPrompter? _prompter;
  VoidCallback? _revealOnAsk;

  /// When the request the app was last brought to the front for was made.
  DateTime? _revealedFor;

  @override
  String get featureId => RemoteInputFeature.featureId;

  @override
  List<LocalizationsDelegate<Object>> get localizationsDelegates => const [
    RemoteInputLocalizations.delegate,
  ];

  @override
  List<NoticeCategory> get noticeCategories => [
    ...ControlNotices.categories(platformRemoteInputL10n()),
    ...ScreenNotices.categories(platformRemoteInputL10n()),
  ];

  @override
  String title(BuildContext context) => context.remoteInputL10n.title;

  @override
  IconData get icon => LucideIcons.mousePointer2;

  @override
  Future<void> forgetPrivateHistory(FeatureContext context) async {
    await feature.settings.clearHistory();
    await feature.controlHost?.clearHistory();
  }

  @override
  Future<void> onAppStarted(FeatureContext context) async {
    if (feature.screenSwitch case final screenSwitch?) {
      _screenNotices = ScreenNotices(
        screenSwitch: screenSwitch,
        notifier: context.notifier,
        l10n: platformRemoteInputL10n(),
      )..start();
    }

    final controlHost = feature.controlHost;
    if (controlHost == null) {
      return;
    }

    _notices = ControlNotices(
      host: controlHost,
      notifier: context.notifier,
      l10n: platformRemoteInputL10n(),
      reveal: context.reveal,
    )..start();
    _prompter = ConsentPrompter(
      viewModel: hostViewModel,
      navigatorKey: context.navigatorKey,
    )..start();
    void revealOnAsk() => _revealWhenAsked(context);
    _revealOnAsk = revealOnAsk;
    hostViewModel.addListener(revealOnAsk);
    revealOnAsk();
  }

  @override
  Listenable get uiChanges => _uiChanges;

  late final Listenable _uiChanges = Listenable.merge([
    hostViewModel,
    screenViewModel,
  ]);

  /// While a device controls this computer, the menubar icon says so.
  @override
  FeatureBusy? busyState(FeatureContext feature) =>
      switch (hostViewModel.active) {
        final active? => FeatureBusy(controlledBy: active.deviceName),
        null => null,
      };

  /// Only while a device asks, or couldn't control this computer for a
  /// missing permission. Being controlled is a line in [activity].
  @override
  bool hasHomeCard(FeatureContext feature) => hostViewModel.hasCard;

  @override
  List<ActivityItem> activity(BuildContext context, FeatureContext feature) => [
    ...remoteInputActivity(
      context.remoteInputL10n,
      hostViewModel,
      thisComputer: switch (defaultTargetPlatform) {
        .macOS => .mac,
        .windows => .windows,
        _ => .linux,
      },
    ),
    ...lockActivity(
      context.remoteInputL10n,
      this.feature.locks,
      onDismiss: this.feature.dismissLock,
    ),
    if (screenViewModel.isAvailable)
      ...screenSwitchActivity(context.remoteInputL10n, screenViewModel),
  ];

  @override
  Widget? buildHomeCard(BuildContext context, FeatureContext feature) {
    if (!hostViewModel.isAvailable) {
      return null;
    }

    return ChangeNotifierProvider.value(
      value: hostViewModel,
      child: const HostCardFrame(),
    );
  }

  /// On a phone: whether this phone can be [device]'s touchpad, from how
  /// the last try went. On a computer: whether [device] may control it.
  @override
  FeatureHealth? healthFor(FeatureContext feature, DeviceStatus device) {
    final session = device.session;
    if (session == null) {
      return null;
    }

    final l10n = platformRemoteInputL10n();
    if (this.feature.canControlDevice(session)) {
      return _touchpadHealth(l10n, device.device);
    }

    final takesKeyboard = _takesKeyboard(session);
    if (takesKeyboard && screenViewModel.enabled) {
      return FeatureHealth(
        .ok,
        reason: l10n.screenKeysHealth,
        help: l10n.screenKeysHealthHelp(device.device.name),
      );
    }

    if (hostViewModel.isAvailable && _isController(session)) {
      return _hostHealth(l10n, device.device.id);
    }

    if (takesKeyboard) {
      return FeatureHealth(
        .off,
        reason: l10n.summaryOff,
        help: l10n.healthScreenOffHelp(ThisComputer.here),
      );
    }

    return null;
  }

  /// This Mac can send its keyboard and mouse to [session]'s computer.
  bool _takesKeyboard(Session session) =>
      screenViewModel.isAvailable &&
      (session
              .remoteFeature(featureId)
              ?.flags
              .contains(RemoteInputFeature.screenFlag) ??
          false);

  @override
  List<FeatureAction> deviceActions(
    BuildContext context,
    FeatureContext feature,
    DeviceStatus device,
  ) {
    final session = device.session;
    if (session == null || !this.feature.canControlDevice(session)) {
      return const [];
    }

    final l10n = context.remoteInputL10n;
    final deviceId = device.device.id;
    final isLocking = this.feature.locks.any(
      (lock) => lock.deviceId == deviceId && lock.isWaiting,
    );

    return [
      FeatureAction(
        id: 'remote_input.touchpad',
        label: l10n.useAsTouchpad,
        tooltip: l10n.controlWithTouchpad(device.device.name),
        icon: LucideIcons.mousePointer2,
        onPressed: () => unawaited(_openTouchpad(feature, device)),
      ),
      FeatureAction(
        id: 'remote_input.present',
        label: l10n.presentShort,
        tooltip: l10n.presentOn(device.device.name),
        icon: LucideIcons.presentation,
        onPressed: () => unawaited(_openPresentation(feature, device)),
      ),
      if (this.feature.canLockDevice(session))
        FeatureAction(
          id: 'remote_input.lock',
          label: l10n.lockShort,
          tooltip: l10n.lockDevice(device.device.name),
          icon: LucideIcons.lock,
          homeOrder: 40,
          onPressed: switch (isLocking) {
            true => null,
            false => () => unawaited(this.feature.lockDevice(deviceId)),
          },
        ),
    ];
  }

  @override
  List<FeatureShortcut> globalShortcuts(
    BuildContext context,
    FeatureContext feature,
  ) {
    if (!screenViewModel.isAvailable || !screenViewModel.enabled) {
      return const [];
    }

    final l10n = context.remoteInputL10n;

    return [
      FeatureShortcut(
        keys: HostKind.here.nextKeys,
        label: l10n.shortcutScreenNext,
      ),
      FeatureShortcut(
        keys: HostKind.here.homeKeys,
        label: l10n.shortcutScreenHome(ThisComputer.here),
      ),
    ];
  }

  @override
  Widget? buildSettings(BuildContext context, FeatureContext feature) {
    final sections = [
      if (hostViewModel.isAvailable) _hostSettings(),
      if (screenViewModel.isAvailable) _screenSettings(),
      if (this.feature.canControl) _touchpadSettings(),
    ];
    if (sections.isEmpty) {
      return null;
    }

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final (index, section) in sections.indexed) ...[
          if (index > 0) Spacing.v24,
          section,
        ],
      ],
    );
  }

  /// A computer gets "Pointer and keyboard" (being controlled), a phone
  /// gets "Touchpad". Neither is called Control, which is the page's name.
  @override
  List<FeatureSettings> settingsSections(
    BuildContext context,
    FeatureContext feature,
  ) {
    final l10n = context.remoteInputL10n;

    return [
      if (hostViewModel.isAvailable)
        FeatureSettings(
          group: .control,
          title: l10n.settingsHostTitle,
          child: _hostSettings(),
          summary: _hostSummary(l10n),
          isOn: hostViewModel.enabled && _hostIsReady,
          needsAttention: hostViewModel.lostAccess,
        ),
      if (screenViewModel.isAvailable)
        FeatureSettings(
          group: .control,
          title: l10n.settingsScreenTitle,
          child: _screenSettings(),
          summary: switch (screenViewModel.enabled) {
            true => l10n.summaryOn,
            false => l10n.summaryOff,
          },
          isOn: screenViewModel.enabled,
          needsAttention: screenViewModel.needsAccess,
        ),
      if (this.feature.canControl)
        FeatureSettings(
          group: .control,
          title: l10n.settingsTouchpadTitle,
          child: _touchpadSettings(),
        ),
    ];
  }

  /// On a computer, whether [device] may control it without asking. Shown
  /// for phones, and for any device that was allowed before.
  @override
  List<DevicePermission> devicePermissions(
    BuildContext context,
    FeatureContext feature,
    DeviceStatus device,
  ) {
    final deviceId = device.device.id;
    final settings = this.feature.settings;
    final allowed = settings.isAlwaysAllowed(deviceId);
    final applies = allowed || _isController(device.session);
    if (!hostViewModel.isAvailable || !applies) {
      return const [];
    }

    final l10n = context.remoteInputL10n;
    final mayLock = settings.lockDevices.contains(deviceId);
    return [
      DevicePermission(
        label: l10n.permissionAlways(_thisComputer.name),
        detail: switch (settings.enabled) {
          true => l10n.permissionAlwaysDetail,
          false => l10n.permissionAlwaysOff,
        },
        value: allowed,
        onChanged: (value) => unawaited(_setAlwaysAllowed(deviceId, value)),
      ),
      if (this.feature.flags.contains(RemoteInputFeature.lockFlag) && !allowed)
        DevicePermission(
          label: l10n.permissionLock(_thisComputer.name),
          detail: l10n.permissionLockDetail,
          value: mayLock,
          onChanged: (value) => unawaited(_setMayLock(deviceId, value)),
        ),
    ];
  }

  /// Stops listening, for tests and hot restarts.
  Future<void> dispose() async {
    await _notices?.dispose();
    await _screenNotices?.dispose();
    screenViewModel.dispose();
    _prompter?.dispose();
    if (_revealOnAsk case final revealOnAsk?) {
      hostViewModel.removeListener(revealOnAsk);
    }

    hostViewModel.dispose();
    touchpadViewModel.dispose();
  }

  /// Brings Ferret to the front once per request, so the owner sees the
  /// question, or why it failed, right away.
  void _revealWhenAsked(FeatureContext context) {
    final askedAt =
        hostViewModel.pending?.askedAt ?? hostViewModel.permissionAsk?.askedAt;
    if (askedAt == null || _revealedFor == askedAt) {
      return;
    }

    _revealedFor = askedAt;
    unawaited(context.reveal());
  }

  Future<void> _openTouchpad(
    FeatureContext context,
    DeviceStatus device,
  ) async {
    final deviceId = device.device.id;
    unawaited(touchpadViewModel.start(deviceId));
    await context.push<void>(
      ChangeNotifierProvider.value(
        value: touchpadViewModel,
        child: TouchpadPage(
          deviceId: deviceId,
          deviceName: device.device.name,
          hostKind: _hostKindOf(device.device.platform),
        ),
      ),
    );
  }

  /// Each talk starts with its own timer and slides showing.
  Future<void> _openPresentation(
    FeatureContext context,
    DeviceStatus device,
  ) async {
    final deviceId = device.device.id;
    final presentation = PresentationViewModel(feature);
    unawaited(touchpadViewModel.start(deviceId));
    await context.push<void>(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: touchpadViewModel),
          ChangeNotifierProvider.value(value: presentation),
        ],
        child: PresentationPage(
          deviceId: deviceId,
          deviceName: device.device.name,
          hostKind: _hostKindOf(device.device.platform),
        ),
      ),
    );
    presentation.dispose();
  }

  Widget _hostSettings() => ChangeNotifierProvider.value(
    value: hostViewModel,
    child: const HostSettingsFrame(),
  );

  Widget _screenSettings() => ChangeNotifierProvider.value(
    value: screenViewModel,
    child: const ScreenSwitchSettingsFrame(),
  );

  Widget _touchpadSettings() => ChangeNotifierProvider.value(
    value: touchpadViewModel,
    child: const ControllerSettingsFrame(),
  );

  bool get _hostIsReady => hostViewModel.status?.isReady ?? false;

  HostKind get _thisComputer => switch (defaultTargetPlatform) {
    .macOS => .mac,
    .windows => .windows,
    _ => .linux,
  };

  /// Whether [session]'s device offers itself as a touchpad, or lends a
  /// computer's own keyboard and mouse.
  bool _isController(Session? session) {
    final flags = session?.remoteFeature(featureId)?.flags ?? const [];
    return flags.contains(RemoteInputFeature.controllerFlag) ||
        flags.contains(RemoteInputFeature.screenSenderFlag);
  }

  String _hostSummary(RemoteInputLocalizations l10n) {
    if (!hostViewModel.enabled) {
      return l10n.summaryOff;
    }

    return switch (hostViewModel.status?.state) {
      .ready => l10n.summaryOn,
      .needsPermission => l10n.summaryNeedsAccess,
      _ => l10n.summaryUnavailable,
    };
  }

  /// Turning it off also ends that device's control, if it has it.
  Future<void> _setAlwaysAllowed(String deviceId, bool allowed) async {
    if (allowed) {
      await feature.settings.allow(deviceId);
      return;
    }

    await hostViewModel.revoke(deviceId);
  }

  Future<void> _setMayLock(String deviceId, bool allowed) async {
    if (allowed) {
      await feature.settings.allowLock(deviceId);
      return;
    }

    await feature.settings.revokeLock(deviceId);
  }

  FeatureHealth _touchpadHealth(
    RemoteInputLocalizations l10n,
    TrustedDevice device,
  ) {
    final name = device.name;
    final last = feature.client?.lastFor(device.id);

    return switch (last) {
      OutgoingControl(phase: .active) => FeatureHealth(
        .ok,
        reason: l10n.healthControlling(name),
      ),
      OutgoingControl(phase: .denied, denial: .needsPermission) =>
        FeatureHealth(
          .needsAttention,
          reason: l10n.healthNeedsPermission(
            name,
            l10n.hostKey(HostKind.of(device.platform)),
          ),
          help: l10n.healthNeedsPermissionHelp(name),
        ),
      OutgoingControl(phase: .denied, denial: .unsupported) => FeatureHealth(
        .off,
        reason: l10n.healthUnsupported(name),
        help: l10n.healthUnsupportedHelp(name),
      ),
      OutgoingControl(phase: .denied, denial: .turnedOff) => FeatureHealth(
        .off,
        reason: l10n.healthTurnedOff(name),
        help: l10n.healthTurnedOffHelp(
          name,
          _hostKindOf(device.platform).name,
        ),
      ),
      OutgoingControl(phase: .denied, denial: .version) => FeatureHealth(
        .off,
        reason: l10n.healthVersion(name),
        help: l10n.healthVersionHelp(name),
      ),
      OutgoingControl(phase: .unreachable) => FeatureHealth(
        .failing,
        reason: l10n.healthNotAnswering(name),
        help: l10n.healthNotAnsweringHelp(name),
      ),
      OutgoingControl(always: true) => FeatureHealth(
        .ok,
        reason: l10n.healthAlways(name),
      ),
      _ => FeatureHealth(.ok, reason: l10n.healthAsksFirst(name)),
    };
  }

  FeatureHealth _hostHealth(RemoteInputLocalizations l10n, String deviceId) {
    final host = _thisComputer.name;
    if (!hostViewModel.enabled) {
      return FeatureHealth(
        .off,
        reason: l10n.healthHostOff(host),
        help: l10n.healthHostOffHelp(ThisComputer.here),
      );
    }

    final state = hostViewModel.status?.state;
    if (state == .needsPermission) {
      return FeatureHealth(
        switch (hostViewModel.lostAccess) {
          true => .needsAttention,
          false => .off,
        },
        reason: l10n.healthHostNeedsAccess(host),
        help: l10n.healthHostNeedsAccessHelp,
        onFix: () => unawaited(hostViewModel.requestAccess()),
      );
    }

    if (state != .ready) {
      return FeatureHealth(
        .off,
        reason: l10n.healthHostUnavailable,
        help: l10n.healthHostUnavailableHelp,
      );
    }

    if (hostViewModel.active?.deviceId == deviceId) {
      return FeatureHealth(.ok, reason: l10n.healthHostControlling(host));
    }

    if (feature.settings.isAlwaysAllowed(deviceId)) {
      return FeatureHealth(.ok, reason: l10n.healthHostAlways(host));
    }

    return FeatureHealth(.ok, reason: l10n.healthHostAsks(host));
  }

  HostKind _hostKindOf(Platform platform) => switch (platform) {
    .PLATFORM_MACOS || .PLATFORM_IOS => HostKind.mac,
    .PLATFORM_WINDOWS => HostKind.windows,
    _ => HostKind.linux,
  };
}
