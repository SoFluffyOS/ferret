import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';

/// A computer's pairing QR code scanned with the phone's own camera opens
/// Ferret with a `ferret://pair` link. This hands each such link to [open],
/// the one Ferret started with too, and one that came while Ferret was
/// still getting ready, each once. While [lock] holds Ferret, links wait
/// for the owner: someone holding the phone can't pair it with their own
/// computer by scanning its code.
class PairLinks {
  PairLinks({
    required Stream<Uri> links,
    required Future<Uri?> Function() initial,
    Future<Uri?> Function()? latest,
    required void Function(String link) open,
    AppLockStatus? lock,
    DateTime Function()? now,
  }) : _links = links,
       _initial = initial,
       _latest = latest ?? _none,
       _open = open,
       _lock = lock,
       _now = now ?? DateTime.now;

  /// The phone's links, opened over whatever [navigatorKey] shows once
  /// [lock] lets them.
  factory PairLinks.forApp(
    GlobalKey<NavigatorState> navigatorKey,
    Widget Function(String link) page, {
    AppLockStatus? lock,
  }) {
    final appLinks = AppLinks();
    return PairLinks(
      links: appLinks.uriLinkStream,
      initial: appLinks.getInitialLink,
      latest: appLinks.getLatestLink,
      lock: lock,
      open: (link) => unawaited(_push(navigatorKey, page(link))),
    );
  }

  final Stream<Uri> _links;
  final Future<Uri?> Function() _initial;
  final Future<Uri?> Function() _latest;
  final void Function(String link) _open;
  final AppLockStatus? _lock;
  final List<String> _waiting = [];
  final DateTime Function() _now;
  final Map<String, DateTime> _opened = {};
  StreamSubscription<Uri>? _subscription;

  /// The plugin sends the link Ferret started with down the stream as well
  /// as from [_initial]; the same link this close together is that echo.
  static const _sameLink = Duration(seconds: 3);

  /// How long a link Ferret started with waits for the first screen.
  static const _navigatorPatience = Duration(seconds: 5);

  /// Listens, then catches up: the link Ferret started with, and the last
  /// one, which the plugin keeps but doesn't stream when it came before
  /// anyone listened.
  Future<void> start() async {
    _lock?.addListener(_openWaiting);
    _subscription = _links.listen(_handle);
    for (final read in [_initial, _latest]) {
      try {
        if (await read() case final link?) {
          _handle(link);
        }
      } on Object {
        // No link to catch up on, or the platform can't tell.
      }
    }
  }

  Future<void> dispose() async {
    _lock?.removeListener(_openWaiting);
    _waiting.clear();
    await _subscription?.cancel();
    _subscription = null;
  }

  void _handle(Uri uri) {
    if (!isPairLink(uri)) {
      return;
    }

    final link = uri.toString();
    final now = _now();
    if (_opened[link] case final openedAt?
        when now.difference(openedAt) < _sameLink) {
      return;
    }

    _opened[link] = now;
    if (_isLocked) {
      _waiting.add(link);
      return;
    }

    _open(link);
  }

  bool get _isLocked => _lock?.isLocked ?? false;

  void _openWaiting() {
    if (_isLocked) {
      return;
    }

    final links = [..._waiting];
    _waiting.clear();
    links.forEach(_open);
  }

  static Future<Uri?> _none() async => null;

  static bool isPairLink(Uri uri) =>
      uri.scheme == PairingCodes.scheme && uri.host == 'pair';

  static Future<void> _push(
    GlobalKey<NavigatorState> navigatorKey,
    Widget page,
  ) async {
    final deadline = DateTime.now().add(_navigatorPatience);
    while (navigatorKey.currentState == null &&
        DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }

    await navigatorKey.currentState?.push(ferretRoute<void>(page));
  }
}
