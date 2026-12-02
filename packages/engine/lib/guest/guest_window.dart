/// One reason this device takes guests, such as "Allow once" on the screen.
/// The device stops taking guests once every window is closed.
class GuestWindow {
  GuestWindow(this._onClose);

  final void Function() _onClose;
  bool _isOpen = true;

  bool get isOpen => _isOpen;

  /// Stops taking guests for this window. Closing it again does nothing.
  /// Guest sessions that already started keep going.
  void close() {
    if (!_isOpen) {
      return;
    }

    _isOpen = false;
    _onClose();
  }
}
