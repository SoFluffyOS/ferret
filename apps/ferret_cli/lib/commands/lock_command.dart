import 'package:args/command_runner.dart';
import 'package:core/core.dart';
import 'package:ferret_cli/cli_environment.dart';
import 'package:ferret_cli/commands/app_answer.dart';

/// `ferret-cli lock <computer>`: locks another computer's screen right
/// away, through the Ferret app running here. That computer doesn't ask
/// its owner first.
class LockCommand extends Command<int> {
  LockCommand(this._environment) {
    argParser.addFlag(
      'json',
      negatable: false,
      help: 'Print the answer as JSON, for scripts.',
    );
  }

  final CliEnvironment _environment;

  @override
  String get name => 'lock';

  @override
  String get description =>
      "Lock another computer's screen, through the Ferret app running here.";

  @override
  String get invocation => 'ferret-cli lock <computer>';

  @override
  Future<int> run() async {
    final words = argResults?.rest ?? const [];
    if (words.isEmpty) {
      usageException('Name the computer to lock.');
    }

    final answer = await AppControl(
      _environment.appRoot,
    ).ask('lock', {'device': words.join(' ')});

    return AppAnswer.report(
      _environment,
      answer,
      asJson: argResults?['json'] == true,
      describe: (answer) => '${answer['device']} is locked.',
      explain: (answer) => switch (answer['result']) {
        'denied' =>
          "${answer['device']} doesn't let this computer lock it. "
              'Turn it on there.',
        _ => null,
      },
    );
  }
}
