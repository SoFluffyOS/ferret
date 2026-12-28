// The harness may only touch test/screens, so packages the app gets through
// its modules are imported without listing them in pubspec.yaml.
import 'dart:async';

import 'package:drop/drop.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';

/// Drop with every send held where the screen wants it, so the card shows
/// the same each time.
class HeldDropFeatureUi extends DropFeatureUi {
  final StreamController<FilesSendProgress> progress = StreamController();

  @override
  Future<FilesSend?> onFilesDropped(
    FeatureContext feature,
    List<String> paths, {
    String? deviceId,
  }) async => FilesSend(progress.stream, cancel: () async {});

  /// Three files dropped on Pixel 9, and how sending them goes.
  Future<void> send(
    WidgetTester tester,
    List<FilesSendProgress> steps,
  ) async {
    final context = tester.element(find.byType(DropTargetsFrame));
    final phone = context.read<EngineHost>().devices.firstWhere(
      (status) => status.device.name == 'Pixel 9',
    );
    final drops = context.read<OsDropViewModel>()
      ..hold(['/tmp/a.jpg', '/tmp/b.jpg', '/tmp/c.jpg']);
    await drops.pick(
      DeviceDropTarget(
        deviceId: phone.device.id,
        name: phone.device.name,
        isConnected: true,
      ),
    );
    steps.forEach(progress.add);
  }
}

/// Why a send failed, in the app's words.
const sendWentOffline = FilesSendFailed(
  'Pixel 9 went offline. It goes on when Pixel 9 is back.',
);
