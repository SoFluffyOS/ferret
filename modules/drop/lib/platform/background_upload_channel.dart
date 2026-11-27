import 'package:core/core.dart';
import 'package:drop/models/models.dart';
import 'package:flutter/services.dart';

/// Asks a paired computer for an upload ticket.
typedef UploadTicketAsker = Future<UploadTicketAnswer> Function(
  String deviceId,
  List<String> paths,
);

/// Tells a paired computer that the upload ticket it gave won't be used.
typedef UploadTicketCanceller = Future<void> Function(
  String deviceId,
  String sessionId,
);

/// The iPhone's background uploads: Ferret gets an upload ticket from the
/// computer here, and the app's `BackgroundUploader` hands the files to a
/// background `URLSession` that keeps going after Ferret left the screen.
///
/// iOS asks with `ticket` (`device`, `paths`) and gets `{ok, upload}` or
/// `{ok: false, error}`; [send] asks and passes the ticket to iOS's
/// `upload` itself.
class BackgroundUploadChannel {
  BackgroundUploadChannel(this._ask, {UploadTicketCanceller? cancel})
    : _cancel = cancel;

  static const MethodChannel _channel = MethodChannel(
    'io.sofluffy.ferret/background_upload',
  );

  final UploadTicketAsker _ask;
  final UploadTicketCanceller? _cancel;

  void attach() => _channel.setMethodCallHandler(_onCall);

  void detach() => _channel.setMethodCallHandler(null);

  /// Uploads the files at [paths] to [deviceId] in the background. Returns
  /// why it couldn't, or null once iOS took the upload over. A ticket iOS
  /// didn't take is cancelled on the computer, so it stops waiting.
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
      await _cancel?.call(upload.deviceId, upload.sessionId);
      return .failed;
    } on MissingPluginException {
      await _cancel?.call(upload.deviceId, upload.sessionId);
      return .unsupported;
    }
  }

  Future<Object?> _onCall(MethodCall call) async {
    if (call.method == 'cancel') {
      await _onCancel(call.arguments);
      return null;
    }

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

  /// iOS got a ticket but couldn't start its upload, such as when a file
  /// went missing: the computer stops waiting for it.
  Future<void> _onCancel(Object? arguments) async {
    if (arguments
        case {
          'device': final String device,
          'sessionId': final String sessionId,
        }
        when device.isNotEmpty && sessionId.isNotEmpty) {
      await _cancel?.call(device, sessionId);
    }
  }
}
