import 'dart:async';

/// Sends the latest value somewhere that may fail, such as a platform
/// channel: a value equal to the one that went out is skipped, and a value
/// whose send failed goes again after [retryAfter] unless a newer one went
/// out meanwhile. So a lock's emptied snapshot still reaches a home screen
/// widget whose first update failed.
class LatestSender<T extends Object> {
  LatestSender(
    this._send, {
    this.retryAfter = const Duration(seconds: 5),
  });

  final Future<void> Function(T value) _send;
  final Duration retryAfter;
  T? _sent;
  Timer? _retry;
  bool _disposed = false;

  void send(T value) {
    if (_disposed || value == _sent) {
      return;
    }

    _retry?.cancel();
    _sent = value;
    unawaited(_send(value).catchError((Object _) => _failed(value)));
  }

  void dispose() {
    _disposed = true;
    _retry?.cancel();
  }

  void _failed(T value) {
    if (_disposed || value != _sent) {
      return;
    }

    _sent = null;
    _retry = Timer(retryAfter, () => send(value));
  }
}
