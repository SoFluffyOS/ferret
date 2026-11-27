import 'package:interop_localsend/interop_localsend.dart';

/// What a paired device needs to upload over this device's LocalSend
/// server without `/prepare-upload`: where it listens, the certificate to
/// trust, and the session with a token per file.
class LocalSendTicket {
  const LocalSendTicket({
    required this.port,
    required this.fingerprint,
    required this.session,
  });

  final int port;

  /// This device's LocalSend fingerprint: the SHA-256 of its certificate.
  final String fingerprint;
  final PrepareUploadResponse session;
}
