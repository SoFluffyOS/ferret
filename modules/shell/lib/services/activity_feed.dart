import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/activity_clears.dart';
import 'package:shell/services/group_request_items.dart';
import 'package:shell/services/private_previews.dart';

/// Every feature's activity as Home shows it: what waits for the person's
/// answer, apart at the top; then what is going on right now, then what
/// happened, newest first.
class ActivityFeed {
  const ActivityFeed({
    required this.pinned,
    required this.recent,
    this.needsYou = const [],
  });

  /// Asks each of [features] what it did, adds what the person's other
  /// devices ask of this one, and sorts the answers. Private
  /// lines from a device whose previews are off here show their cover.
  /// Lines the person took away stay away ([ActivityClears]), and every
  /// line that is over can be taken away, also one its feature keeps.
  factory ActivityFeed.gather(
    BuildContext context,
    List<FeatureUi> features,
    FeatureContext featureContext,
  ) {
    final previews = PrivatePreviews(featureContext.engine.settings);
    final hidden = context.shellL10n.privateCoverDetail(ThisComputer.here);
    final clears = ActivityClears.of(featureContext);
    ActivityItem shown(FeatureUi feature, ActivityItem item) {
      final covered = switch (item.private) {
        final private? when !previews.showsFrom(private.deviceId) =>
          item.covered(hidden),
        _ => item,
      };
      final isOver = !item.pinned && !item.needsYou;
      late final ActivityItem line;
      line = ActivityClears.named(
        feature.featureId,
        switch (isOver && covered.onDismiss == null) {
          true => covered.withDismiss(() => clears.dismiss(line)),
          false => covered,
        },
      );

      return line;
    }

    return ActivityFeed.of([
      ...GroupRequestItems.of(context, featureContext.engine),
      for (final feature in features)
        for (final item in feature.activity(context, featureContext))
          if (shown(feature, item) case final line when !clears.hides(line))
            line,
    ]);
  }

  /// Whether something above the devices already shows the screen's one
  /// filled button: a feature's home card, or a line waiting for an
  /// answer. Devices then outline all of theirs.
  static bool holdsPrimary(
    BuildContext context,
    List<FeatureUi> features,
    FeatureContext featureContext,
  ) =>
      features.any(
        (feature) =>
            feature.hasHomeCard(featureContext) &&
            feature.homeCardHoldsPrimary(featureContext),
      ) ||
      ActivityFeed.gather(context, features, featureContext).primaryItem !=
          null;

  /// Sorts [items] into Needs you, what is going on now and what happened.
  factory ActivityFeed.of(List<ActivityItem> items) {
    return ActivityFeed(
      needsYou: [
        for (final item in items)
          if (item.needsYou && !item.pinned) item,
        for (final item in items)
          if (item.needsYou && item.pinned) item,
      ],
      pinned: [
        for (final item in items)
          if (item.pinned && !item.needsYou) item,
      ],
      recent: [
        for (final item in items)
          if (!item.pinned && !item.needsYou) item,
      ]..sort(_newestFirst),
    );
  }

  static final _longAgo = DateTime.fromMillisecondsSinceEpoch(0);

  /// Shown under "Needs you", not in Activity. What waits quietly for an
  /// answer, such as a file offer, comes before what is going on right now,
  /// such as a ringing call, so it keeps the filled button.
  final List<ActivityItem> needsYou;

  final List<ActivityItem> pinned;
  final List<ActivityItem> recent;

  bool get isEmpty => pinned.isEmpty && recent.isEmpty;

  /// The lines about the device [deviceId], with those about no device in
  /// particular, such as a song playing here.
  ActivityFeed withDevice(String deviceId) {
    bool concerns(ActivityItem item) =>
        item.deviceId == null || item.deviceId == deviceId;

    return ActivityFeed(
      needsYou: needsYou.where(concerns).toList(),
      pinned: pinned.where(concerns).toList(),
      recent: recent.where(concerns).toList(),
    );
  }

  /// Only the lines about [deviceId], for Activity's filter by device.
  ActivityFeed fromDevice(String deviceId) {
    bool concerns(ActivityItem item) => item.deviceId == deviceId;

    return ActivityFeed(
      needsYou: needsYou.where(concerns).toList(),
      pinned: pinned.where(concerns).toList(),
      recent: recent.where(concerns).toList(),
    );
  }

  /// The devices the lines are about, the one with the newest line first.
  List<String> get deviceIds => {
    for (final item in [...pinned, ...recent]) ?item.deviceId,
  }.toList();

  /// The line that holds Home's one filled button: the first thing waiting
  /// for an answer (a file offer, then a ringing call), or else the first
  /// thing going on right now. Null leaves it to the first device's first
  /// action.
  ActivityItem? get primaryItem {
    for (final item in [...needsYou, ...pinned]) {
      if (item.actions.any((action) => action.primary)) {
        return item;
      }
    }

    return null;
  }

  static int _newestFirst(ActivityItem a, ActivityItem b) =>
      (b.at ?? _longAgo).compareTo(a.at ?? _longAgo);
}
