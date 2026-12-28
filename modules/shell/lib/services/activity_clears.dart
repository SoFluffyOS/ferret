import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';

/// The Activity lines the person took away, with ✕ or Clear, until Ferret
/// quits: kept in memory only, like the clips they may show. A line comes
/// back only as something new, such as the next clip.
class ActivityClears extends ChangeNotifier {
  ActivityClears();

  static final Expando<ActivityClears> _ofContext = Expando();
  static final Expando<String> _keys = Expando();

  /// The clears for the app that runs with [featureContext].
  static ActivityClears of(FeatureContext featureContext) =>
      _ofContext[featureContext] ??= ActivityClears();

  /// Names a line of the feature [featureId] by what it is and when it
  /// happened, and remembers the name on [item] for [clear].
  static ActivityItem named(String featureId, ActivityItem item) {
    _keys[item] = '$featureId\n${item.id}\n${item.at?.microsecondsSinceEpoch}';
    return item;
  }

  static String? _keyOf(ActivityItem item) => _keys[item];

  Set<String> _hidden = {};

  /// What was hidden before the last [clear], so it can be undone.
  Set<String>? _beforeClear;

  /// The lines the last [clear] took away.
  List<ActivityItem> _cleared = const [];

  bool get canUndo => _beforeClear != null;

  /// Whether [item], named by [named], was taken away.
  bool hides(ActivityItem item) => _hidden.contains(_keyOf(item));

  /// Takes [item] away, alone.
  void dismiss(ActivityItem item) {
    final key = _keyOf(item);
    if (key == null || !_hidden.add(key)) {
      return;
    }

    _beforeClear = null;
    item.onHidden?.call(true);
    notifyListeners();
  }

  /// Takes all of [items] away at once, until [undo].
  void clear(Iterable<ActivityItem> items) {
    final cleared = [
      for (final item in items)
        if (_keyOf(item) case final key? when !_hidden.contains(key)) item,
    ];
    if (cleared.isEmpty) {
      return;
    }

    _beforeClear = {..._hidden};
    _hidden = {..._hidden, for (final item in cleared) ?_keyOf(item)};
    _cleared = cleared;
    for (final item in cleared) {
      item.onHidden?.call(true);
    }

    notifyListeners();
  }

  /// Brings back what the last [clear] took away.
  void undo() {
    final before = _beforeClear;
    if (before == null) {
      return;
    }

    _hidden = before;
    _beforeClear = null;
    for (final item in _cleared) {
      item.onHidden?.call(false);
    }

    notifyListeners();
  }

  /// The chance to undo the last [clear] has passed.
  void forgetUndo() {
    if (_beforeClear == null) {
      return;
    }

    _beforeClear = null;
    notifyListeners();
  }
}
