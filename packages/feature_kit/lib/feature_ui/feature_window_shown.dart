import 'package:feature_kit/feature_ui/feature_window.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Whether the [FeatureWindow] around its content can be seen: false while
/// the person has minimized it, so the content can stop what only shows.
class FeatureWindowShown extends InheritedNotifier<ValueListenable<bool>> {
  const FeatureWindowShown({
    super.key,
    required ValueListenable<bool> shown,
    required super.child,
  }) : super(notifier: shown);

  /// True outside a window that says otherwise.
  static bool of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<FeatureWindowShown>()
          ?.notifier
          ?.value ??
      true;
}
