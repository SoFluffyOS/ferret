/// When Ferret locks once it is hidden, in the order Settings lists them.
enum HiddenLock {
  rightAway(Duration.zero),
  oneMinute(Duration(minutes: 1)),
  fiveMinutes(Duration(minutes: 5)),
  fifteenMinutes(Duration(minutes: 15)),
  never(null);

  const HiddenLock(this.delay);

  /// How long Ferret may stay hidden: zero locks as soon as it is hidden,
  /// null never.
  final Duration? delay;

  /// The choice an older Ferret stored as minutes, where 0 meant never.
  static HiddenLock fromMinutes(int minutes) => switch (minutes) {
    <= 0 => never,
    1 => oneMinute,
    <= 5 => fiveMinutes,
    _ => fifteenMinutes,
  };

  /// The stored name, or null when [name] is none of them.
  static HiddenLock? byName(String? name) {
    for (final choice in values) {
      if (choice.name == name) {
        return choice;
      }
    }

    return null;
  }
}
