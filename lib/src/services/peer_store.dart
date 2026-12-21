import 'dart:typed_data';

/// Read-only view of the peer identity records the crypto layer needs.
///
/// The shipping app implements this over its local database (pinned peer
/// bundles, signed capability announcements, PQ encapsulation keys). This
/// interface is the ONLY storage surface the crypto core requires beyond
/// platform secure storage and SharedPreferences — it keeps the published
/// crypto code free of app-database dependencies.
abstract class VantPeerStore {
  /// This device's own opaque device id, or null before registration.
  String? get deviceId;

  /// Pinned identity bundle (base64) for [peerDeviceId], or null.
  String? getPeerBundle(String peerDeviceId);

  /// Signature-verified ML-KEM-768 encapsulation key (raw bytes) for
  /// [peerDeviceId], or null when the peer never announced a valid one.
  Uint8List? getPeerPqPublicKey(String peerDeviceId);

  /// True when [peerDeviceId] signed the given capability string
  /// (e.g. `e2e_msg`, `pq_mlkem768`, `encrypted_call`).
  bool peerHasCapability(String peerDeviceId, String capability);
}
