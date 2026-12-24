import 'dart:async';

import 'package:shell/view_models/drop_send.dart';
import 'package:shell/view_models/os_drop_view_model.dart';

/// Where drops go on when the view they were dropped on closes, such as
/// the Mac's desktop window: to the view that is always there, so one that
/// fails later still says so. One for the whole app, above every view.
class DropHandover {
  /// The drops of the view that is always there, while it is built.
  OsDropViewModel? keeper;

  /// [closing]'s view is going away.
  void leave(OsDropViewModel closing) {
    if (keeper == closing) {
      keeper = null;
    }

    final released = closing.release();
    if (released.isEmpty) {
      return;
    }

    // Views close while the widget tree is locked, when nothing that
    // listens to the keeper could rebuild.
    scheduleMicrotask(() => _hand(released));
  }

  void _hand(List<DropSend> released) {
    final keeper = this.keeper;
    if (keeper != null) {
      keeper.takeOver(released);
      return;
    }

    for (final send in released) {
      send.unwatch();
    }
  }
}
