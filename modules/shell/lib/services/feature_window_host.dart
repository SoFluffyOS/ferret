import 'dart:async';
import 'dart:ui';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/services/engine_window.dart';
import 'package:shell/services/engine_windows.dart';
import 'package:shell/services/window_frames.dart';

/// A window open next to the others, with what its feature draws in it,
/// and whether it can be seen, where Ferret can tell.
typedef AlongsideView = ({
  FeatureWindow window,
  FlutterView view,
  ValueListenable<bool>? shown,
});

/// The window a feature opened for itself, such as a phone's screen on a
/// Mac: one more Flutter view next to the popover and the desktop window,
/// showing the same running app. This says which view it is and what the
/// feature wants drawn in it.
///
/// On Windows and Linux, windows come from Flutter itself through
/// [EngineWindows], where the Mac has its menubar plugin's: the feature's
/// one window, such as a phone's screen, and those opened alongside.

class FeatureWindowHost extends ChangeNotifier
    with WidgetsBindingObserver
    implements FeatureWindows {
  FeatureWindowHost({
    required FerretMenubar menubar,
    PlatformDispatcher? dispatcher,
    EngineWindows? engineWindows,
    SettingsStore? settings,
  }) : _menubar = menubar,
       _dispatcher = dispatcher ?? PlatformDispatcher.instance,
       _engineWindows = engineWindows,
       _frames = WindowFrames(settings);

  /// Where Flutter's windows were, to open there again: the Mac keeps its
  /// own.
  final WindowFrames _frames;

  final FerretMenubar _menubar;
  final EngineWindows? _engineWindows;

  /// The windows Flutter opened alongside, by id, on Windows and Linux.
  final Map<String, ({FeatureWindow window, EngineWindow engine})> _engine = {};

  /// The feature's one window, where Flutter opened it.
  ({FeatureWindow window, EngineWindow engine})? _picture;
  final PlatformDispatcher _dispatcher;
  StreamSubscription<int>? _closed;
  StreamSubscription<({String id, int viewId})>? _alongsideClosed;
  StreamSubscription<({String id, bool fullScreen})>? _alongsideFullScreen;

  /// The windows open next to the others that fill their screen.
  final Set<String> _fullScreen = {};

  /// The windows open next to the others, by id, and their views once
  /// Flutter has them.
  final Map<String, ({FeatureWindow window, int viewId, FlutterView? view})>
  _alongside = {};
  bool _canOpen = false;
  bool _started = false;
  bool _disposed = false;
  FeatureWindow? _window;
  int? _viewId;
  FlutterView? _view;

  @override
  bool get canOpen => _canOpen || _engineWindows != null;

  @override
  bool get canOpenAlongside => _canOpen || _engineWindows != null;

  @override
  bool get canKeepOnTop => _engineWindows?.canKeepOnTop ?? true;

  @override
  String? get openId => _window?.id ?? _picture?.window.id;

  /// What the feature wants drawn in [view].
  FeatureWindow? get window => _window;

  /// The window's view, once Flutter has it.
  FlutterView? get view => _view;

  /// The windows open next to the others whose views Flutter has, with
  /// what each feature wants drawn in them.
  /// [shown] says whether each can be seen, where Ferret can tell.
  List<AlongsideView> get alongside => [
    for (final open in _alongside.values)
      if (open.view case final view?)
        (window: open.window, view: view, shown: null),
    for (final open in _engine.values)
      if (open.engine.isOpen)
        (
          window: open.window,
          view: open.engine.view,
          shown: open.engine.shown,
        ),
    if (_picture case final open? when open.engine.isOpen)
      (window: open.window, view: open.engine.view, shown: open.engine.shown),
  ];

  Future<void> start() async {
    if (_started || !_menubar.isSupported) {
      return;
    }

    _started = true;
    WidgetsBinding.instance.addObserver(this);
    _closed = _menubar.pictureWindowClosed.listen(_forget);
    _alongsideClosed = _menubar.alongsideWindowClosed.listen(
      (closed) => _forgetAlongside(closed.id, viewId: closed.viewId),
    );
    _alongsideFullScreen = _menubar.alongsideFullScreen.listen(
      _alongsideFullScreenChanged,
    );
    _canOpen = await _menubar.isWindowSupported();
    // After a hot restart the windows are still there, with nobody drawing
    // them.
    await _menubar.closePictureWindow();
    await _menubar.closeAllAlongsideWindows();
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    if (_started) {
      WidgetsBinding.instance.removeObserver(this);
    }

    unawaited(_closed?.cancel());
    unawaited(_alongsideClosed?.cancel());
    unawaited(_alongsideFullScreen?.cancel());
    for (final id in _alongside.keys.toList()) {
      _forgetAlongside(id);
    }

    for (final open in _engine.values.toList()) {
      open.engine.close();
    }

    if (_picture case final open?) {
      _remember(open);
      open.engine.close();
    }

    if (_started) {
      unawaited(_menubar.closeAllAlongsideWindows());
    }

    super.dispose();
  }

  @override
  Future<bool> open(FeatureWindow window) async {
    if (!_canOpen) {
      return _openPicture(window);
    }

    if (_window?.id == window.id) {
      await _menubar.focusPictureWindow();
      return true;
    }

    // Asked again, as the Mac stops opening windows once Flutter refused
    // it a view: the window there is kept rather than given up for none.
    if (!await _menubar.canMakeView()) {
      return false;
    }

    // What the window showed goes before the window does, so nothing draws
    // into a view that is gone.
    final replacing = _window != null;
    _release();
    final viewId = await _openNative(window);
    if (viewId == null) {
      // Its content is gone: the old window goes too, so nothing says a
      // window is open that shows nothing.
      if (replacing) {
        await _menubar.closePictureWindow();
      }
      return false;
    }

    _window = window;
    _viewId = viewId;
    _sync();
    notifyListeners();
    return true;
  }

  @override
  Future<void> setContentSize(Size contentSize) async {
    if (_picture case final open?) {
      final bar = open.window.barHeight;
      final now = open.engine.size;
      open.engine
        ..setSize(
          turnedSize(Size(now.width, now.height - bar), contentSize) +
              Offset(0, bar),
        )
        ..keepShape(_ratioOf(contentSize), barHeight: bar);
      return;
    }

    if (_window == null) {
      return;
    }

    await _menubar.setPictureWindowSize(contentSize);
  }

  @override
  Future<void> bringToFront() async {
    if (_picture case final open?) {
      open.engine.activate();
      return;
    }

    await _menubar.focusPictureWindow();
  }

  @override
  Future<List<String>?> pickFiles() async {
    if (_window == null) {
      return null;
    }

    return _menubar.pickFilesInPictureWindow();
  }

  @override
  Future<void> startDrag() async {
    if (_window == null) {
      return;
    }

    await _menubar.dragPictureWindow();
  }

  @override
  Future<void> close() async {
    if (_picture case final open?) {
      _remember(open);
      open.engine.close();
      return;
    }

    if (_window == null) {
      return;
    }

    await _menubar.closePictureWindow();
  }

  @override
  Future<void> setFullScreen(bool fullScreen) async {
    if (_picture case final open?) {
      open.engine.setFullScreen(fullScreen);
      notifyListeners();
      return;
    }

    if (_window == null) {
      return;
    }

    await _menubar.setPictureWindowFullScreen(fullScreen);
  }

  @override
  Future<bool> isFullScreen() async {
    if (_picture case final open?) {
      return open.engine.isFullScreen;
    }

    if (_window == null) {
      return false;
    }

    return _menubar.isPictureWindowFullScreen();
  }

  @override
  Future<bool> openAlongside(FeatureWindow window) async {
    if (_disposed) {
      return false;
    }

    if (!_canOpen) {
      return _openEngine(window);
    }

    if (_alongside.containsKey(window.id)) {
      await _menubar.focusAlongsideWindow(window.id);
      return true;
    }

    final int? viewId;
    try {
      viewId = await _menubar.openAlongsideWindow(
        id: window.id,
        title: window.title,
        size: window.contentSize,
        minimumSize: window.minimumSize,
        barHeight: window.barHeight,
      );
    } on PlatformException {
      return false;
    }

    if (viewId == null) {
      return false;
    }

    // Gone meanwhile: the window that opened goes too, and its feature
    // hears that it closed, once.
    if (_disposed) {
      unawaited(_menubar.closeAlongsideWindow(window.id));
      window.onClosed?.call();
      return false;
    }

    _alongside[window.id] = (window: window, viewId: viewId, view: null);
    _sync();
    notifyListeners();
    return true;
  }

  @override
  bool isOpenAlongside(String id) =>
      _alongside.containsKey(id) || _engine.containsKey(id);

  @override
  Future<void> bringAlongsideToFront(String id) async {
    if (_engine[id] case final open?) {
      open.engine.activate();
      return;
    }

    if (!_alongside.containsKey(id)) {
      return;
    }

    await _menubar.focusAlongsideWindow(id);
  }

  @override
  Future<void> startAlongsideDrag(String id) async {
    if (!_alongside.containsKey(id)) {
      return;
    }

    await _menubar.dragAlongsideWindow(id);
  }

  @override
  Future<void> setAlongsideOnTop(String id, {required bool onTop}) async {
    if (_engine[id] case final open?) {
      open.engine.setOnTop(onTop);
      return;
    }

    if (!_alongside.containsKey(id)) {
      return;
    }

    await _menubar.setAlongsideOnTop(id, onTop: onTop);
  }

  @override
  Future<void> closeAlongside(String id) async {
    if (_engine[id] case final open?) {
      open.engine.close();
      return;
    }

    if (!_alongside.containsKey(id)) {
      return;
    }

    await _menubar.closeAlongsideWindow(id);
  }

  @override
  bool? isAlongsideFullScreen(String id) {
    if (_engine[id] case final open?) {
      return open.engine.isFullScreen;
    }

    if (!_alongside.containsKey(id)) {
      return null;
    }

    return _fullScreen.contains(id);
  }

  @override
  Future<void> setAlongsideFullScreen(
    String id, {
    required bool fullScreen,
  }) async {
    if (_engine[id] case final open?) {
      open.engine.setFullScreen(fullScreen);
      notifyListeners();
      return;
    }

    if (!_alongside.containsKey(id)) {
      return;
    }

    // The Mac says when it is done, through [_alongsideFullScreenChanged].
    await _menubar.setAlongsideFullScreen(id, fullScreen: fullScreen);
  }

  /// A Mac's window went into full screen or came out, however it was
  /// asked: from Ferret, its green button or the View menu.
  void _alongsideFullScreenChanged(({String id, bool fullScreen}) change) {
    if (_disposed || !_alongside.containsKey(change.id)) {
      return;
    }

    final changed = switch (change.fullScreen) {
      true => _fullScreen.add(change.id),
      false => _fullScreen.remove(change.id),
    };
    if (changed) {
      notifyListeners();
    }
  }

  /// The feature's one window, [window], where Flutter opens it: in place
  /// of the one open, in its picture's shape with its bar above, and as
  /// big as fits the screen without going past the picture's own size.
  /// Opened already, it comes to the front.
  bool _openPicture(FeatureWindow window) {
    final engineWindows = _engineWindows;
    if (engineWindows == null || _disposed) {
      return false;
    }

    final open = _picture;
    if (open != null && open.window.id == window.id && open.engine.isOpen) {
      open.engine.activate();
      return true;
    }

    // What the window showed goes before the window does.
    if (open != null) {
      _remember(open);
      _picture = null;
      open.engine.close();
      open.window.onClosed?.call();
    }

    // As it was last, turned to the picture's shape now, else as big as
    // fits; never past the screen.
    final kept = _frames.of(window.id);
    final picture = firstPictureSize(
      switch (kept) {
        (:final picture, position: _) => turnedSize(
          picture,
          window.contentSize,
        ),
        null => window.contentSize,
      },
      screen: _screen(),
    );
    late final EngineWindow? engine;
    engine = engineWindows.open(
      title: window.title,
      size: picture + Offset(0, window.barHeight),
      minimumSize: minimumPictureSize,
      onClosing: () => _rememberPicture(engine),
      onClosed: () => _forgetPicture(engine),
    );
    if (engine == null) {
      notifyListeners();
      return false;
    }

    _picture = (window: window, engine: engine);
    engine.keepShape(
      _ratioOf(window.contentSize),
      barHeight: window.barHeight,
    );
    if (kept?.position case final position?) {
      engine.moveTo(position);
    }

    if (window.fullScreen) {
      engine.setFullScreen(true);
    }

    notifyListeners();
    return true;
  }

  /// The smallest a picture's window gets, in points.
  static const minimumPictureSize = Size(240, 240);

  /// The share of the screen a picture's window takes at most when it
  /// opens.
  static const _screenShare = 0.85;

  /// How big [content], in its own pixels, first shows on [screen], in
  /// points: whole, at most a share of the screen, never bigger than it
  /// is.
  @visibleForTesting
  static Size firstPictureSize(Size content, {required Size screen}) {
    if (content.isEmpty) {
      return minimumPictureSize;
    }

    final scale = [
      1.0,
      screen.width * _screenShare / content.width,
      screen.height * _screenShare / content.height,
    ].reduce((smaller, next) => smaller < next ? smaller : next);

    return Size(
      (content.width * scale).roundToDouble(),
      (content.height * scale).roundToDouble(),
    );
  }

  /// [picture], a window's picture in points, after it turned into the
  /// shape of [content]: the long side stays.
  @visibleForTesting
  static Size turnedSize(Size picture, Size content) {
    if (content.isEmpty || picture.isEmpty) {
      return picture;
    }

    final long = picture.longestSide;
    final scale = long / content.longestSide;

    return Size(
      (content.width * scale).roundToDouble(),
      (content.height * scale).roundToDouble(),
    );
  }

  /// The screen Ferret is on, in points.
  Size _screen() {
    for (final display in _dispatcher.displays) {
      return display.size / display.devicePixelRatio;
    }

    return const Size(1280, 800);
  }

  static double _ratioOf(Size content) => switch (content.isEmpty) {
    true => 1,
    false => content.width / content.height,
  };

  /// Keeps where the picture's window is, and how big its picture, for
  /// the next time it opens, while it is still there.
  void _rememberPicture(EngineWindow? engine) {
    final open = _picture;
    if (open == null || !identical(open.engine, engine)) {
      return;
    }

    _remember(open);
  }

  void _remember(({FeatureWindow window, EngineWindow engine}) open) {
    final engine = open.engine;
    // Full screen says nothing about the window's own size.
    if (!engine.isOpen || engine.isFullScreen) {
      return;
    }

    final size = engine.size;
    final picture = Size(size.width, size.height - open.window.barHeight);
    if (picture.isEmpty) {
      return;
    }

    unawaited(
      _frames.keep(open.window.id, picture: picture, position: engine.position),
    );
  }

  /// The feature's window Flutter opened is gone: its feature hears it
  /// once.
  void _forgetPicture(EngineWindow? engine) {
    final open = _picture;
    if (open == null || !identical(open.engine, engine)) {
      return;
    }

    _picture = null;
    open.window.onClosed?.call();
    if (!_disposed) {
      notifyListeners();
    }
  }

  /// [window] in a window Flutter opens: in full screen when it asks for
  /// it. Opened already, it comes to the front.
  bool _openEngine(FeatureWindow window) {
    final engineWindows = _engineWindows;
    if (engineWindows == null) {
      return false;
    }

    if (_engine[window.id] case final open?) {
      open.engine.activate();
      return true;
    }

    late final EngineWindow? engine;
    engine = engineWindows.open(
      title: window.title,
      size: window.contentSize,
      minimumSize: window.minimumSize,
      onClosed: () => _forgetEngine(window.id, engine),
    );
    if (engine == null) {
      return false;
    }

    _engine[window.id] = (window: window, engine: engine);
    if (window.fullScreen) {
      engine.setFullScreen(true);
    }

    notifyListeners();
    return true;
  }

  /// The window [id] Flutter opened is gone: its feature hears it once.
  void _forgetEngine(String id, EngineWindow? engine) {
    final open = _engine[id];
    if (open == null || !identical(open.engine, engine)) {
      return;
    }

    _engine.remove(id);
    open.window.onClosed?.call();
    if (!_disposed) {
      notifyListeners();
    }
  }

  /// Views come and go through the engine, a moment apart from the
  /// plugin's own events, so this is where the window's view really
  /// appears and disappears.
  @override
  void didChangeMetrics() => _sync();

  Future<int?> _openNative(FeatureWindow window) async {
    try {
      return await _menubar.openPictureWindow(
        id: window.id,
        title: window.title,
        size: window.contentSize,
        barHeight: window.barHeight,
        fullScreen: window.fullScreen,
      );
    } on PlatformException {
      return null;
    }
  }

  void _release() {
    final window = _window;
    if (window == null) {
      return;
    }

    window.onClosed?.call();
    _window = null;
    _viewId = null;
    _view = null;
    notifyListeners();
  }

  void _forget(int viewId) {
    if (_viewId != viewId) {
      return;
    }

    _release();
  }

  /// The window [id] is gone: its feature hears it once. A late goodbye
  /// from an earlier window of the same id, with another view, is ignored.
  void _forgetAlongside(String id, {int? viewId}) {
    final open = _alongside[id];
    if (open == null || (viewId != null && open.viewId != viewId)) {
      return;
    }

    _alongside.remove(id);
    _fullScreen.remove(id);
    open.window.onClosed?.call();
    if (!_disposed) {
      notifyListeners();
    }
  }

  void _sync() {
    _syncAlongside();
    final viewId = _viewId;
    if (viewId == null) {
      return;
    }

    final view = _dispatcher.view(id: viewId);
    if (view == _view) {
      return;
    }

    if (view == null) {
      _forget(viewId);
      return;
    }

    _view = view;
    notifyListeners();
  }

  void _syncAlongside() {
    var changed = false;
    for (final MapEntry(key: id, value: open) in _alongside.entries.toList()) {
      final view = _dispatcher.view(id: open.viewId);
      if (view == open.view) {
        continue;
      }

      changed = true;
      if (view == null && open.view != null) {
        _alongside.remove(id);
        open.window.onClosed?.call();
        continue;
      }

      _alongside[id] = (window: open.window, viewId: open.viewId, view: view);
    }

    if (changed) {
      notifyListeners();
    }
  }
}
