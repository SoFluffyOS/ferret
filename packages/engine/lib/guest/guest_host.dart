import 'package:engine/guest/guest_peer.dart';
import 'package:engine/guest/guest_window.dart';
import 'package:engine/session/session.dart';

/// Sharing once with Ferret devices that aren't paired, for the feature
/// that holds it. A guest session carries that feature only, nothing is
/// saved, and the person receiving says yes to each thing it brings.
///
/// The engine hands it to each feature next to its `FeatureHost`; a host
/// in a test may leave it out.
abstract interface class GuestHost {
  /// Whether this host shares with guests at all. Where it doesn't, there
  /// are no [guestPeers], a window stays shut and a visit can't reach.
  bool get offersGuests;

  /// Nearby devices that aren't paired and take guests right now.
  List<GuestPeer> get guestPeers;

  /// [guestPeers] each time it changes.
  Stream<List<GuestPeer>> get guestPeerChanges;

  /// Lets one device that isn't paired open a guest session for this
  /// feature until the window is closed.
  GuestWindow openToGuests();

  /// Opens a guest session to [deviceId], one of [guestPeers]. Its
  /// `Session.guestCode` is the six digits the other screen shows too.
  /// Throws a `GuestFailure` when it can't.
  Future<Session> visitAsGuest(String deviceId);

  /// The open guest session with [deviceId], either way, or null.
  Session? guestSessionFor(String deviceId);
}

/// What the engine offers for guests, by feature: each feature gets a
/// [GuestHost] tied to its own id.
abstract interface class GuestEngine {
  List<GuestPeer> get guestPeers;

  Stream<List<GuestPeer>> get guestPeerChanges;

  GuestWindow openToGuests(String featureId);

  Future<Session> visitAsGuest(String deviceId, String featureId);

  Session? guestSessionFor(String deviceId, String featureId);
}
