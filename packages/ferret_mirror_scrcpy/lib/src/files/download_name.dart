/// Names for files copied into a folder that may hold the same name
/// already: the copy gets ` (1)`, ` (2)`… before its extension, as
/// browsers do.
abstract final class DownloadName {
  /// [name], or the first numbered one not in [taken].
  static String free(String name, Set<String> taken) {
    if (!taken.contains(name)) {
      return name;
    }

    final dot = name.lastIndexOf('.');
    final (stem, extension) = switch (dot) {
      <= 0 => (name, ''),
      _ => (name.substring(0, dot), name.substring(dot)),
    };
    var number = 1;
    while (taken.contains('$stem ($number)$extension')) {
      number++;
    }

    return '$stem ($number)$extension';
  }
}
