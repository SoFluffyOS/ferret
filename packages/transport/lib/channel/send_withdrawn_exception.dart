/// A message whose turn came in the send queue after the sender stopped
/// wanting it sent: it never left this device.
class SendWithdrawnException implements Exception {
  const SendWithdrawnException();

  @override
  String toString() => 'SendWithdrawnException';
}
