import 'dart:async';

import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/app/app.dart';
import 'package:shell/services/services.dart';
import 'package:shell/view_models/view_models.dart';

/// Things dragged onto a feature's own window go to what the feature
/// marked to take them with a `DropReceiverRegion`, such as a phone's
/// screen taking apps and files. The window has no device list, so
/// nothing else in it takes a drop. On a Mac its drags come through
/// [menubar], like the app window's. The zone must sit at its view's top
/// left, since drag positions are view coordinates.
class FeatureWindowDropZone extends StatefulWidget {
  const FeatureWindowDropZone({
    super.key,
    required this.menubar,
    required this.child,
  });

  final FerretMenubar menubar;
  final Widget child;

  @override
  State<FeatureWindowDropZone> createState() => _FeatureWindowDropZoneState();
}

class _FeatureWindowDropZoneState extends State<FeatureWindowDropZone> {
  late final OsDropViewModel _viewModel = OsDropViewModel(
    devices: () => const [],
    send: (_, _) async => null,
    finder: RenderTreeDropTargetFinder(viewId: () => _viewId),
    onAllowedChanged: _onAllowedChanged,
  );
  StreamSubscription<PopoverDrag>? _drags;
  int? _viewId;

  /// Nothing is taken while Ferret is locked behind its PIN.
  bool get _isLocked => ShellScope.read(context).featureContext.isLocked;

  @override
  void initState() {
    super.initState();
    _drags = widget.menubar.drags.listen(_onDrag);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _viewId = View.of(context).viewId;
  }

  @override
  void dispose() {
    unawaited(_drags?.cancel());
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;

  void _onDrag(PopoverDrag drag) {
    if (drag.viewId != _viewId) {
      return;
    }

    if (_isLocked) {
      _viewModel.cancel();
      return;
    }

    switch (drag) {
      case PopoverDragEntered(
        :final position,
        :final fileCount,
        :final fromApp,
      ):
        _viewModel.enter(position, fileCount: fileCount, fromApp: fromApp);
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

  void _onAllowedChanged(bool allowed) {
    final viewId = _viewId;
    if (viewId == null) {
      return;
    }

    unawaited(widget.menubar.setDropAllowed(viewId, allowed: allowed));
  }
}
