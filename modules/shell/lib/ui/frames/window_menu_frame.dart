import 'dart:async';

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/app.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/pages/pages.dart';
import 'package:shell/view_models/view_models.dart';

/// The window's keyboard shortcuts and, on a Mac, its menu bar. Both run
/// the same commands as the buttons, so everything a button does has a key
/// and a menu entry.
///
/// While Ferret is locked the Mac keeps its menu bar and keys even though
/// the window shows only the lock screen, so then the menu has only About,
/// Unlock Ferret, Hide, Quit and the Window menu, and no command runs.
class WindowMenuFrame extends StatelessWidget {
  const WindowMenuFrame({super.key, required this.child});

  final Widget child;

  /// Features give Send files and Send clipboard these places on a
  /// device's row (`FeatureAction.homeOrder`).
  static const _sendFilesOrder = 10;
  static const _sendClipboardOrder = 20;

  /// The camera's Take a photo, which ⌃⌘P runs.
  static const _takePhotoId = 'camera.photo';

  @override
  Widget build(BuildContext context) {
    final isLocked = context.select<AppLock?, bool>(
      (lock) => lock?.isLocked ?? false,
    );
    final nav = context.read<WindowNavViewModel>();
    final selection = context.select<WindowNavViewModel, WindowDestination?>(
      (viewModel) => viewModel.selection,
    );
    final isSidebarHidden = context.select<WindowNavViewModel, bool>(
      (viewModel) => viewModel.isSidebarHidden,
    );
    final isActivityPaneHidden = context.select<WindowNavViewModel, bool>(
      (viewModel) => viewModel.isActivityPaneHidden,
    );
    // The menus of the window that has the keyboard, such as a phone's
    // desktop.
    final windowMenus = context.select<WindowMenuRegistry?, List<PlatformMenu>>(
      (registry) => registry?.focusedMenus ?? const [],
    );
    final device = context.select<EngineHost, DeviceStatus?>(
      (host) => switch (selection) {
        DeviceDestination(:final deviceId) => host.statusOf(deviceId),
        _ => null,
      },
    );
    // On Activity and Settings the digits lead back to the first device,
    // so they always go somewhere.
    final sectionsDevice =
        device ??
        context.select<EngineHost, DeviceStatus?>(
          (host) => host.devices.firstOrNull,
        );
    final scope = ShellScope.of(context);
    // Rebuilds when a device connects or leaves, so ⌃⌘P finds a phone that
    // just came online.
    context.select<EngineHost, String>(
      (host) => [
        for (final device in host.devices)
          if (device.isConnected) device.device.id,
      ].join(','),
    );
    final photo = _photoTarget(context, scope, device);
    final sections = switch (sectionsDevice) {
      final DeviceStatus device => [
        (FeatureSection.overviewId, context.shellL10n.sectionOverview),
        for (final section in DeviceSections.of(
          context,
          scope.features,
          scope.featureContext,
          device,
        ))
          (section.id, section.title),
      ],
      null => const <(String, String)>[],
    };
    final commands = <WindowCommand, VoidCallback?>{
      if (!isLocked) ...{
        .addDevice: () =>
            nav.show(const PairPage(), title: context.shellL10n.pairTitle),
        .sendFiles: _actionAt(context, scope, device, _sendFilesOrder),
        .sendClipboard: _actionAt(context, scope, device, _sendClipboardOrder),
        .takePhoto: photo?.$2,
        .openSettings: () => nav.select(const SettingsDestination()),
        .openActivity: () => nav.select(const ActivityDestination()),
        .toggleSidebar: nav.toggleSidebar,
        .toggleActivityPane: nav.toggleActivityPane,
        .nextDevice: () => nav.selectDeviceBy(1),
        .previousDevice: () => nav.selectDeviceBy(-1),
        .back: () => unawaited(nav.navigatorKey.currentState?.maybePop()),
        .fixConnection: switch (device) {
          final DeviceStatus device => () => nav.show(
            DoctorPage(deviceId: device.device.id),
          ),
          null => null,
        },
        .showShortcuts: () => nav.show(
          const KeyboardShortcutsPage(),
          title: context.shellL10n.shortcutsTitle,
        ),
        // An iPad's window has no sponsor link (App Store 3.1.1) and no
        // Quit: iOS apps don't quit themselves.
        .sponsor: switch (Sponsor.isOffered) {
          true => () => unawaited(Sponsor.open()),
          false => null,
        },
        .quit: switch (defaultTargetPlatform) {
          .iOS => null,
          _ => () => unawaited(context.read<AppQuit>().quit()),
        },
      },
    };
    void selectSection(int index) {
      if (isLocked || sectionsDevice == null || index >= sections.length) {
        return;
      }

      nav.select(
        DeviceDestination(
          sectionsDevice.device.id,
          sectionId: sections[index].$1,
        ),
      );
    }

    final keyed = Shortcuts(
      shortcuts: WindowShortcuts.of(defaultTargetPlatform),
      child: Actions(
        actions: {
          WindowCommandIntent: CallbackAction<WindowCommandIntent>(
            onInvoke: (intent) => commands[intent.command]?.call(),
          ),
          SelectSectionIntent: CallbackAction<SelectSectionIntent>(
            onInvoke: (intent) => selectSection(intent.index),
          ),
        },
        child: Focus(
          autofocus: true,
          skipTraversal: true,
          child: Provider<WindowCommands?>.value(
            value: WindowCommands(
              commands,
              labels: {
                if ((isLocked, photo) case (false, (final name, _)))
                  WindowCommand.takePhoto: context.shellL10n.menuTakePhotoWith(
                    name,
                  ),
              },
            ),
            child: child,
          ),
        ),
      ),
    );
    if (defaultTargetPlatform != .macOS) {
      return keyed;
    }

    return _MenuKeeper(
      child: PlatformMenuBar(
        menus: switch (isLocked) {
          true => lockedMenus(
            context.shellL10n,
            onUnlock: switch (context.read<AppViews?>()) {
              final AppViews views => () => unawaited(views.reveal()),
              null => null,
            },
          ),
          false => _menus(
            context,
            commands: commands,
            sections: sections,
            onSection: selectSection,
            isSidebarHidden: isSidebarHidden,
            isActivityPaneHidden: isActivityPaneHidden,
            onCheckNetwork: () => nav.show(
              const DoctorPage(),
              title: context.shellL10n.doctorTitle,
            ),
            takePhotoLabel: switch (photo) {
              (final name, _) => context.shellL10n.menuTakePhotoWith(name),
              null => context.shellL10n.menuTakePhoto,
            },
            windowMenus: windowMenus,
          ),
        },
        child: keyed,
      ),
    );
  }

  /// The Mac's menu bar while Ferret is locked.
  @visibleForTesting
  static List<PlatformMenuItem> lockedMenus(
    ShellLocalizations l10n, {
    VoidCallback? onUnlock,
  }) => [
    PlatformMenu(
      label: l10n.appName,
      menus: [
        const PlatformMenuItemGroup(
          members: [PlatformProvidedMenuItem(type: .about)],
        ),
        PlatformMenuItemGroup(
          members: [
            PlatformMenuItem(label: l10n.menuUnlock, onSelected: onUnlock),
          ],
        ),
        const PlatformMenuItemGroup(
          members: [
            PlatformProvidedMenuItem(type: .hide),
            PlatformProvidedMenuItem(type: .hideOtherApplications),
            PlatformProvidedMenuItem(type: .showAllApplications),
          ],
        ),
        const PlatformMenuItemGroup(
          members: [PlatformProvidedMenuItem(type: .quit)],
        ),
      ],
    ),
    PlatformMenu(
      label: l10n.menuWindow,
      menus: const [
        PlatformMenuItemGroup(
          members: [
            PlatformProvidedMenuItem(type: .minimizeWindow),
            PlatformProvidedMenuItem(type: .zoomWindow),
          ],
        ),
        PlatformMenuItemGroup(
          members: [PlatformProvidedMenuItem(type: .arrangeWindowsInFront)],
        ),
      ],
    ),
  ];

  /// The device's action features placed at [order], while it is connected.
  VoidCallback? _actionAt(
    BuildContext context,
    ShellScope scope,
    DeviceStatus? device,
    int order,
  ) {
    if (device == null || !device.isConnected) {
      return null;
    }

    for (final feature in scope.features) {
      final actions = feature.deviceActions(
        context,
        scope.featureContext,
        device,
      );
      for (final action in actions) {
        if (action.homeOrder == order) {
          return action.onPressed;
        }
      }
    }

    return null;
  }

  /// The phone ⌃⌘P asks for a photo: the selected device when it takes
  /// photos, else the first connected one that does. Its name and what to
  /// run, or null when none can.
  (String, VoidCallback)? _photoTarget(
    BuildContext context,
    ShellScope scope,
    DeviceStatus? selected,
  ) {
    final host = context.read<EngineHost>();
    final candidates = [?selected, ...host.devices];
    for (final device in candidates) {
      if (!device.isConnected) {
        continue;
      }

      for (final feature in scope.features) {
        for (final action in feature.deviceActions(
          context,
          scope.featureContext,
          device,
        )) {
          if ((action.id, action.onPressed) case (
            _takePhotoId,
            final run?,
          )) {
            return (device.device.name, run);
          }
        }
      }
    }

    return null;
  }

  /// Apple's order: the app, File, View, the app's own menu, Window. An
  /// entry that can't apply right now is greyed, not removed.
  List<PlatformMenuItem> _menus(
    BuildContext context, {
    required Map<WindowCommand, VoidCallback?> commands,
    required List<(String, String)> sections,
    required void Function(int index) onSection,
    required bool isSidebarHidden,
    required bool isActivityPaneHidden,
    required VoidCallback onCheckNetwork,
    required String takePhotoLabel,
    List<PlatformMenu> windowMenus = const [],
  }) {
    final l10n = context.shellL10n;
    final views = context.read<AppViews?>();
    final scope = ShellScope.of(context);
    final featureActions = [
      for (final feature in scope.features)
        ...feature.appActions(context, scope.featureContext),
    ];
    PlatformMenuItem item(String label, WindowCommand command) =>
        PlatformMenuItem(
          label: label,
          shortcut: WindowShortcuts.activatorOf(command, .macOS),
          onSelected: commands[command],
        );

    return [
      PlatformMenu(
        label: l10n.appName,
        menus: [
          const PlatformMenuItemGroup(
            members: [PlatformProvidedMenuItem(type: .about)],
          ),
          PlatformMenuItemGroup(
            members: [item(l10n.menuSettings, .openSettings)],
          ),
          const PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(type: .hide),
              PlatformProvidedMenuItem(type: .hideOtherApplications),
              PlatformProvidedMenuItem(type: .showAllApplications),
            ],
          ),
          const PlatformMenuItemGroup(
            members: [PlatformProvidedMenuItem(type: .quit)],
          ),
        ],
      ),
      PlatformMenu(
        label: l10n.menuFile,
        menus: [
          PlatformMenuItemGroup(members: [item(l10n.menuPair, .addDevice)]),
          PlatformMenuItemGroup(
            members: [
              item(l10n.menuSendFiles, .sendFiles),
              item(l10n.menuSendClipboard, .sendClipboard),
            ],
          ),
          if (featureActions.isNotEmpty)
            PlatformMenuItemGroup(
              members: [
                for (final action in featureActions)
                  PlatformMenuItem(
                    label: action.fullLabel,
                    onSelected: action.onPressed,
                  ),
              ],
            ),
          PlatformMenuItemGroup(
            members: [
              PlatformMenuItem(
                label: l10n.menuCloseWindow,
                shortcut: const SingleActivator(
                  LogicalKeyboardKey.keyW,
                  meta: true,
                ),
                onSelected: switch (views) {
                  final AppViews views => () => unawaited(views.closeWindow()),
                  null => null,
                },
              ),
            ],
          ),
        ],
      ),
      PlatformMenu(
        label: l10n.menuView,
        menus: [
          PlatformMenuItemGroup(
            members: [
              item(switch (isSidebarHidden) {
                true => l10n.menuShowSidebar,
                false => l10n.menuHideSidebar,
              }, .toggleSidebar),
              item(switch (isActivityPaneHidden) {
                true => l10n.menuShowActivityPane,
                false => l10n.menuHideActivityPane,
              }, .toggleActivityPane),
            ],
          ),
          PlatformMenuItemGroup(
            members: [
              for (final (index, (_, title)) in sections.indexed.take(
                WindowShortcuts.sectionCount,
              ))
                PlatformMenuItem(
                  label: title,
                  shortcut: WindowShortcuts.sectionActivator(index, .macOS),
                  onSelected: () => onSection(index),
                ),
              item(l10n.activityTitle, .openActivity),
            ],
          ),
          PlatformMenuItemGroup(members: [item(l10n.menuBack, .back)]),
          const PlatformMenuItemGroup(
            members: [PlatformProvidedMenuItem(type: .toggleFullScreen)],
          ),
        ],
      ),
      PlatformMenu(
        label: l10n.menuDevice,
        menus: [
          PlatformMenuItemGroup(
            members: [
              item(l10n.menuNextDevice, .nextDevice),
              item(l10n.menuPreviousDevice, .previousDevice),
            ],
          ),
          PlatformMenuItemGroup(members: [item(takePhotoLabel, .takePhoto)]),
          PlatformMenuItemGroup(
            members: [item(l10n.menuFixConnection, .fixConnection)],
          ),
        ],
      ),
      ...windowMenus,
      PlatformMenu(
        label: l10n.menuWindow,
        menus: const [
          PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(type: .minimizeWindow),
              PlatformProvidedMenuItem(type: .zoomWindow),
            ],
          ),
          PlatformMenuItemGroup(
            members: [PlatformProvidedMenuItem(type: .arrangeWindowsInFront)],
          ),
        ],
      ),
      PlatformMenu(
        label: l10n.menuHelp,
        menus: [
          PlatformMenuItemGroup(
            members: [
              PlatformMenuItem(
                label: l10n.menuKeyboardShortcuts,
                onSelected: commands[WindowCommand.showShortcuts],
              ),
            ],
          ),
          PlatformMenuItemGroup(
            members: [
              item(l10n.menuFixConnection, .fixConnection),
              PlatformMenuItem(
                label: l10n.menuCheckNetwork,
                onSelected: onCheckNetwork,
              ),
            ],
          ),
          PlatformMenuItemGroup(members: [item(l10n.menuSponsor, .sponsor)]),
        ],
      ),
    ];
  }
}

/// Leaves the app its own menu when the window closes. The menu bar goes
/// with the window's widgets, and with Ferret kept in the Dock that would
/// leave no Quit and no Settings behind the Apple menu.
class _MenuKeeper extends StatefulWidget {
  const _MenuKeeper({required this.child});

  final Widget child;

  @override
  State<_MenuKeeper> createState() => _MenuKeeperState();
}

class _MenuKeeperState extends State<_MenuKeeper> {
  late ShellLocalizations _l10n;
  late final WindowNavRegistry _registry = context.read<WindowNavRegistry>();
  late final AppViews? _views = context.read<AppViews?>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _l10n = context.shellL10n;
  }

  late final WindowMenuRegistry? _windowMenus = context
      .read<WindowMenuRegistry?>();

  @override
  void initState() {
    super.initState();
    // The window's menu bar builds the menus while it is open.
    _windowMenus?.reclaim();
  }

  /// Runs after the window's menu bar cleared itself: children go first.
  @override
  void dispose() {
    final windowMenus = _windowMenus;
    if (windowMenus == null) {
      WidgetsBinding.instance.platformMenuDelegate.setMenus(_left(const []));
      super.dispose();
      return;
    }

    windowMenus.leave(_left);
    super.dispose();
  }

  /// The menus left with the window closed: the app's, then those of the
  /// window that has the keyboard, then Window.
  List<PlatformMenuItem> _left(List<PlatformMenu> windowMenus) => [
    PlatformMenu(
      label: _l10n.appName,
      menus: [
        const PlatformMenuItemGroup(
          members: [PlatformProvidedMenuItem(type: .about)],
        ),
        PlatformMenuItemGroup(
          members: [
            PlatformMenuItem(
              label: _l10n.menuSettings,
              shortcut: WindowShortcuts.activatorOf(.openSettings, .macOS),
              onSelected: () => unawaited(_openSettings()),
            ),
          ],
        ),
        const PlatformMenuItemGroup(
          members: [
            PlatformProvidedMenuItem(type: .hide),
            PlatformProvidedMenuItem(type: .hideOtherApplications),
            PlatformProvidedMenuItem(type: .showAllApplications),
          ],
        ),
        const PlatformMenuItemGroup(
          members: [PlatformProvidedMenuItem(type: .quit)],
        ),
      ],
    ),
    ...windowMenus,
    if (windowMenus.isNotEmpty)
      PlatformMenu(
        label: _l10n.menuWindow,
        menus: const [
          PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(type: .minimizeWindow),
              PlatformProvidedMenuItem(type: .zoomWindow),
            ],
          ),
        ],
      ),
  ];

  Future<void> _openSettings() async {
    await _views?.reveal();
    _registry.open(const SettingsDestination());
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
