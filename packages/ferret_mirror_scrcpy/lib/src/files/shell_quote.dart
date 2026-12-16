/// Words for the device's shell, so a name with spaces, quotes or other
/// languages' letters stays one word.
abstract final class ShellQuote {
  static String quote(String word) => "'${word.replaceAll("'", r"'\''")}'";
}
