import 'dart:async';
import 'dart:io';

import 'package:actions/actions.dart';
import 'package:calls/calls.dart';
import 'package:clipboard/clipboard.dart';
import 'package:drop/drop.dart';
import 'package:ferret/wiring/wiring.dart';
import 'package:find/find.dart';
import 'package:handoff/handoff.dart';
import 'package:iphone/iphone.dart';
import 'package:local_shelf/local_shelf.dart';
import 'package:media/media.dart';
import 'package:messages/messages.dart';
import 'package:notifications/notifications.dart';
import 'package:phone_camera/phone_camera.dart';
import 'package:photos/photos.dart';
import 'package:power/power.dart';
import 'package:remote_input/remote_input.dart';
import 'package:scripting/scripting.dart';
import 'package:shell/shell.dart';
import 'package:transport/transport.dart' show MulticastNeed;
import 'package:updates/updates.dart';
import 'package:wake/wake.dart';

Future<void> main(List<String> arguments) async {
  final send = await SendCommand.read(arguments);
  final multicastNeed = MulticastNeed();

  await runFerret(
    features: [
      ActionsFeatureUi(),
      CallsFeatureUi(),
      CameraFeatureUi(),
      ClipboardFeatureUi(recentClipsKeys: RecentClipsKeys.of),
      DropFeatureUi(
        filesToSend: send.files,
        handoff: send.handoff,
        multicastNeed: multicastNeed,
      ),
      FindFeatureUi(),
      HandoffFeatureUi(),
      IphoneFeatureUi(),
      MediaFeatureUi(),
      MessagesFeatureUi(),
      MirroringWays.create(),
      NotificationsFeatureUi(),
      PhotosFeatureUi(),
      PowerFeatureUi(),
      RemoteInputFeatureUi(),
      ScriptingFeatureUi(),
      ShelfFeatureUi(),
      UpdatesFeatureUi(),
      WakeFeatureUi(),
    ],
    appVersion: ferretVersion,
    multicastNeed: multicastNeed,
    onStarted: (engine, lock) {
      AndroidWidgets.attach(engine, lock: lock);
      CallMediaPause.attach(engine);
      CameraLinks.attach(engine);
      DropPhotoTransfers.attach(engine);
      MirroringWays.attach(engine);
      ScriptRequests.attach(engine, lock: lock);
      ShelfClips.attach(engine);
      unawaited(
        CliControl.attach(
          engine,
          isComputer:
              Platform.isMacOS || Platform.isWindows || Platform.isLinux,
          lock: lock,
        ),
      );
    },
  );
}
