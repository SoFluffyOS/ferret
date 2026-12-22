import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/app.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/frames/drop_targets_frame.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:shell/view_models/view_models.dart';

/// On computers: things dragged from another app over the window or the
/// popover (or a Mac's menubar icon, through [menubar]) turn the view they
/// are over into one drop tile per device, then show how sending goes. The zone must sit at its view's top left, since drag
/// positions are view coordinates.
class FileDropZone extends StatefulWidget {
  const FileDropZone({
    super.key,
    required this.child,
    this.menubar,
    this.footer,
  });

  final Widget child;

  /// A bar under [child] that drag tiles never cover, such as the
  /// popover's shelf, so things can be dropped on it too.
  final Widget? footer;

  /// The macOS menubar, whose icon takes drops too.
  final FerretMenubar? menubar;

  @override
  State<FileDropZone> createState() => _FileDropZoneState();
}

class _FileDropZoneState extends State<FileDropZone> {
  late final OsDropViewModel _viewModel;
  final List<StreamSubscription<Object?>> _subscriptions = [];
  ViewDrops? _drops;
  int? _viewId;

  /// Nothing is sent or kept while Ferret is locked behind its PIN.
  bool get _isLocked => ShellScope.read(context).featureContext.isLocked;

  /// The menubar icon's drops are the popover's, which is the main view.
  bool get _isMainView =>
      _viewId ==
      WidgetsBinding.instance.platformDispatcher.implicitView?.viewId;

  @override
  void initState() {
    super.initState();
    final host = context.read<EngineHost>();
    final menubar = widget.menubar;
    final drops = context.read<ViewDrops?>();
    _drops = drops;
    _viewModel = OsDropViewModel(
      devices: () => [
        for (final status in host.devices)
          DeviceDropTarget(
            deviceId: status.device.id,
            name: status.device.name,
            isConnected: status.isConnected,
          ),
      ],
      send: _dispatch,
      sendText: _dispatchText,
      settings: ShellScope.read(context).featureContext.engine.settings,
      finder: RenderTreeDropTargetFinder(viewId: () => _viewId),
      onAllowedChanged: _onAllowedChanged,
      onFinished: () => unawaited(menubar?.closeIfOpenedByDrag()),
      onFailed: () => unawaited(menubar?.show()),
    );
    if (drops != null) {
      _subscriptions.add(drops.drags.listen(_onDrag));
    }
    if (menubar != null) {
      _subscriptions
        ..add(menubar.drops.listen(_onIconDrop))
        ..add(
          menubar.iconTextDrops.listen(
            (drop) => unawaited(_onIconText(drop.$1, isLink: drop.$2)),
          ),
        )
        ..add(menubar.noticeActions.listen((_) => _onUndo()));
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final viewId = View.of(context).viewId;
    if (viewId == _viewId) {
      return;
    }

    _viewId = viewId;
    unawaited(_drops?.watch(viewId));
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }

    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _viewModel,
      child: _withFooter(
        Stack(
          children: [
            widget.child,
            const Positioned.fill(child: DropTargetsFrame()),
          ],
        ),
      ),
    );
  }

  Widget _withFooter(Widget content) {
    final footer = widget.footer;
    if (footer == null) {
      return content;
    }

    return FooterOverlay(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Expanded(child: content),
          Builder(
            builder: (context) => DragOverScope(
              isDragging: context.select<OsDropViewModel, bool>(
                (viewModel) => viewModel.isChoosing,
              ),
              child: footer,
            ),
          ),
        ],
      ),
    );
  }

  void _onAllowedChanged(bool allowed) {
    final viewId = _viewId;
    if (allowed && _isLocked) {
      return;
    }

    if (viewId == null) {
      return;
    }

    unawaited(_drops?.setDropAllowed(viewId, allowed: allowed));
  }

  /// Each view has its own zone, and a drag belongs to the one it is over.
  void _onDrag(PopoverDrag drag) {
    if (drag.viewId != _viewId) {
      return;
    }

    // A drag that began before the lock still has to end, or its tiles
    // stay over the popover after unlocking with no way to cancel them.
    if (_isLocked) {
      if (drag is! PopoverDragEntered && drag is! PopoverDragMoved) {
        _viewModel.exit();
      }

      return;
    }

    switch (drag) {
      case PopoverDragEntered(
        :final position,
        :final fileCount,
        :final kind,
        :final fromApp,
      ):
        _viewModel.enter(
          position,
          fileCount: fileCount,
          kind: switch (kind) {
            .files => .files,
            .text => .text,
            .link => .link,
          },
          fromApp: fromApp,
        );
      case PopoverDragMoved(:final position):
        _viewModel.move(position);
      case PopoverDragExited():
        _viewModel.exit();
      case PopoverDragDropped(:final paths, :final position):
        unawaited(_viewModel.drop(paths, position));
      case PopoverTextDropped(:final text, :final position, :final isLink):
        unawaited(_viewModel.dropText(text, position, isLink: isLink));
    }
  }

  /// Dropped on the icon before the popover opened, as Settings → Shelf
  /// says: to the only connected device or the one used last, after a
  /// moment to undo it; on the shelf; or the popover opens on the tiles
  /// to pick one.
  Future<void> _onIconDrop(List<String> paths) async {
    if (!_isMainView) {
      return;
    }

    if (_isLocked) {
      await widget.menubar?.show();
      return;
    }

    final scope = ShellScope.read(context);
    final mode = MenubarDrops(scope.featureContext.engine.settings).iconDrop;
    final outcome = await _viewModel.dropOnIcon(
      paths,
      mode: mode,
      keeper: scope.featureContext.dropKeeper,
    );
    await _tell(outcome);
  }

  /// Text and links let go on the icon: a guess would be wrong more often
  /// than not, so they stay on the shelf.
  Future<void> _onIconText(String text, {required bool isLink}) async {
    if (!_isMainView) {
      return;
    }

    if (_isLocked) {
      await widget.menubar?.show();
      return;
    }

    final outcome = await _viewModel.dropTextOnIcon(
      text,
      isLink: isLink,
      keeper: ShellScope.read(context).featureContext.dropKeeper,
    );
    await _tell(outcome);
  }

  Future<void> _tell(IconDropOutcome outcome) async {
    final menubar = widget.menubar;
    if (menubar == null || !mounted) {
      return;
    }

    final l10n = context.shellL10n;
    switch (outcome) {
      case IconDropPending(:final target, :final count):
        await menubar.showIconNotice(
          l10n.iconDropSending(count, target.name),
          action: l10n.iconDropUndo,
          duration: _viewModel.undoWindow,
        );
      case IconDropKept():
        await menubar.showIconNotice(l10n.iconDropKept);
      case IconDropHeld():
        await menubar.show();
      case IconDropRefused():
        break;
    }
  }

  void _onUndo() {
    if (!_isMainView) {
      return;
    }

    _viewModel.undoIconDrop();
  }

  Future<Stream<FilesSendProgress>?> _dispatch(
    List<String> paths,
    String? deviceId,
  ) async {
    if (!mounted || _isLocked) {
      return null;
    }

    final scope = ShellScope.read(context);
    return FeatureFiles.send(
      scope.features,
      scope.featureContext,
      paths,
      deviceId: deviceId,
    );
  }

  /// Text goes to the first feature that takes text (the clipboard), a
  /// link to the first that takes links (Handoff).
  Future<Stream<FilesSendProgress>?> _dispatchText(
    String text,
    String? deviceId, {
    required bool isLink,
  }) async {
    if (!mounted || _isLocked) {
      return null;
    }

    final scope = ShellScope.read(context);
    final link = switch (isLink) {
      true => Uri.tryParse(text.trim()),
      false => null,
    };
    for (final feature in scope.features) {
      final progress = switch (link) {
        final link? => await feature.onLinkDropped(
          scope.featureContext,
          link,
          deviceId: deviceId,
        ),
        null => await feature.onTextDropped(
          scope.featureContext,
          text,
          deviceId: deviceId,
        ),
      };
      if (progress != null) {
        return progress;
      }
    }

    return null;
  }
}
