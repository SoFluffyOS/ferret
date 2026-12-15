import 'package:ferret_mirroring/ferret_mirroring.dart';

/// What Android's package manager printed after an install, read as how
/// it went.
abstract final class PmOutput {
  static final RegExp _code = RegExp(r'INSTALL_(?:PARSE_)?FAILED_[A-Z0-9_]+');
  static final RegExp _failure = RegExp(r'Failure \[([^\]]*)\]');
  static final RegExp _session = RegExp(r'\[(\d+)\]');

  /// The install's result from [output]: `Success`, or a failure with the
  /// code Android gave.
  static InstallResult resultOf(String output) {
    final lines = output.split('\n').map((line) => line.trim());
    if (lines.any((line) => line.startsWith('Success'))) {
      return const InstallResult.installed();
    }

    final code =
        _code.stringMatch(output) ??
        _failure.firstMatch(output)?.group(1) ??
        _firstLine(output);

    return InstallResult.failed(InstallFailure.ofCode(code), code: code);
  }

  /// The session `pm install-create` made, from its
  /// `Success: created install session [1234]`.
  static int? sessionOf(String output) {
    if (!output.contains('Success')) {
      return null;
    }

    return int.tryParse(_session.firstMatch(output)?.group(1) ?? '');
  }

  static String _firstLine(String output) {
    final line = output.trim().split('\n').first.trim();
    return switch (line) {
      '' => 'UNKNOWN',
      _ => line,
    };
  }
}
