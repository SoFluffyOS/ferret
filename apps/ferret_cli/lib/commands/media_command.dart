import 'package:args/command_runner.dart';
import 'package:core/core.dart';
import 'package:ferret_cli/cli_environment.dart';
import 'package:ferret_cli/commands/app_answer.dart';

/// `ferret-cli media <device> [toggle|next|previous]`: plays or pauses, or
/// skips, what one of your devices plays, through the Ferret app running
/// here.
class MediaCommand extends Command<int> {
  MediaCommand(this._environment) {
    argParser.addFlag(
      'json',
      negatable: false,
      help: 'Print the answer as JSON, for scripts.',
    );
  }

  final CliEnvironment _environment;

  /// What the last word can be. Without one, it plays or pauses.
  static const List<String> actions = ['toggle', 'next', 'previous'];

  @override
  String get name => 'media';

  @override
  String get description =>
      'Play or pause, or skip, what one of your devices plays, through the '
      'Ferret app running here.';

  @override
  String get invocation => 'ferret-cli media <device> [toggle|next|previous]';

  @override
  Future<int> run() async {
    final words = argResults?.rest ?? const [];
    if (words.isEmpty) {
      usageException('Name the device, then toggle, next or previous.');
    }

    final last = words.last.toLowerCase();
    final (device, action) = switch (words.length > 1 &&
        actions.contains(last)) {
      true => (words.sublist(0, words.length - 1).join(' '), last),
      false => (words.join(' '), actions.first),
    };
    final answer = await AppControl(
      _environment.appRoot,
    ).ask('media', {'device': device, 'action': action});

    return AppAnswer.report(
      _environment,
      answer,
      asJson: argResults?['json'] == true,
      describe: (answer) => switch (action) {
        'next' => 'Skipped to the next one on ${answer['device']}.',
        'previous' => 'Went back on ${answer['device']}.',
        _ => 'Play or pause sent to ${answer['device']}.',
      },
    );
  }
}
