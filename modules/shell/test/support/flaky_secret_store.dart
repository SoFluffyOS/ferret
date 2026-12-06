import 'package:core/core.dart';

/// A [MemorySecretStore] whose reads or writes fail while told to, as a
/// locked keychain or a keystore that doesn't answer does.
class FlakySecretStore extends MemorySecretStore {
  bool failReads = false;
  bool failWrites = false;

  /// When set, this many more writes go through, and the ones after fail.
  int? writesLeft;

  /// Each value written, by key, in order, including ones that failed.
  final List<(String, String)> written = [];

  @override
  Future<String?> read(String key) async {
    if (failReads) {
      throw StateError('The store did not answer');
    }

    return super.read(key);
  }

  @override
  Future<void> write(String key, String value) async {
    written.add((key, value));
    if (writesLeft case final left?) {
      writesLeft = left - 1;
    }

    if (failWrites || (writesLeft ?? 0) < 0) {
      throw StateError('The store did not answer');
    }

    return super.write(key, value);
  }
}
