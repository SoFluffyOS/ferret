import 'package:drop/models/background_upload_file.dart';
import 'package:drop/models/upload_ticket_refusal.dart';

/// How asking for a [BackgroundUpload] ended: the upload, or why there is
/// none.
typedef UploadTicketAnswer = ({
  BackgroundUpload? upload,
  UploadTicketRefusal? refusal,
});

/// Files a paired computer agreed to take over its LocalSend HTTPS
/// upload: `POST https://host:port/api/localsend/v2/upload` with the
/// session, file id and token of each, trusting only the certificate whose
/// SHA-256 is [fingerprint]. An iPhone hands these to a background
/// `URLSession`, which keeps going after Ferret left the screen.
class BackgroundUpload {
  const BackgroundUpload({
    required this.deviceId,
    required this.deviceName,
    required this.host,
    required this.port,
    required this.fingerprint,
    required this.sessionId,
    required this.files,
  });

  final String deviceId;
  final String deviceName;
  final String host;
  final int port;

  /// Lowercase hex SHA-256 of the computer's LocalSend certificate (DER).
  final String fingerprint;
  final String sessionId;
  final List<BackgroundUploadFile> files;

  int get totalBytes => files.fold(0, (sum, file) => sum + file.size);

  /// What the iOS side reads to start the upload.
  Map<String, Object> toMap() => {
    'deviceId': deviceId,
    'deviceName': deviceName,
    'host': host,
    'port': port,
    'fingerprint': fingerprint,
    'sessionId': sessionId,
    'files': [for (final file in files) file.toMap()],
  };
}
