import 'package:core/core.dart';
import 'package:drop/models/models.dart';
import 'package:flutter/services.dart';

/// Asks a paired computer for an upload ticket.
typedef UploadTicketAsker = Future<UploadTicketAnswer> Function(
  String deviceId,
  List<String> paths,
);

/// The iPhone's background uploads: Ferret gets an upload ticket from the
/// computer here, and the app's `BackgroundUploader` hands the files to a
/// background `URLSession` that keeps going after Ferret left the screen.
///
/// iOS asks with `ticket` (`device`, `paths`) and gets `{ok, upload}` or
/// `{ok: false, error}`; [send] asks and passes the ticket to iOS's
/// `upload` itself.
class BackgroundUploadChannel {
  BackgroundUploadChannel(this._ask);

  static const MethodChannel _channel = MethodChannel(
    'io.sofluffy.ferret/background_upload',
  );

  final UploadTicketAsker _ask;

  void attach() => _channel.setMethodCallHandler(_onCall);

  void detach() => _channel.setMethodCallHandler(null);

  /// Uploads the files at [paths] to [deviceId] in the background. Returns
  /// why it couldn't, or null once iOS took the upload over.
  Future<UploadTicketRefusal?> send(String deviceId, List<String> paths) async {
    final answer = await _ask(deviceId, paths);
    final upload = answer.upload;
    if (upload == null) {
      return answer.refusal ?? .failed;
    }

    try {
      await _channel.invokeMethod<void>('upload', upload.toMap());
      return null;
    } on PlatformException catch (error) {
      printWarning('Background upload did not start', error.code);
      return .failed;
    } on MissingPluginException {
      return .unsupported;
    }
  }

  Future<Object?> _onCall(MethodCall call) async {
    if (call.method != 'ticket') {
      throw MissingPluginException(call.method);
    }

    final arguments = switch (call.arguments) {
      final Map<Object?, Object?> map => map,
      _ => const <Object?, Object?>{},
    };
    final device = switch (arguments['device']) {
      final String id => id,
      _ => '',
    };
    final paths = switch (arguments['paths']) {
      final List<Object?> list => [
        for (final path in list)
          if (path case final String text when text.isNotEmpty) text,
      ],
      _ => const <String>[],
    };
    if (device.isEmpty || paths.isEmpty) {
      return {'ok': false, 'error': UploadTicketRefusal.invalid.name};
    }

    final answer = await _ask(device, paths);
    if (answer.upload case final upload?) {
      return {'ok': true, 'upload': upload.toMap()};
    }

    return {'ok': false, 'error': (answer.refusal ?? .failed).name};
  }
}
