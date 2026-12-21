/// Vant Chat cryptographic core.
///
/// This package is the security-critical code extracted from the shipping
/// Vant Chat app so it can be reviewed, tested, and verified independently.
/// The protocol it implements is specified in the companion repository
/// `vant-protocol` (spec/ directory). Any divergence between this code and
/// the spec is a bug — please report it.
library vant_crypto;

export 'src/crypto/pq_kem_service.dart';
export 'src/crypto/media_crypto.dart';
export 'src/services/peer_store.dart';
export 'src/services/identity_service.dart';
export 'src/services/message_crypto_service.dart';
export 'src/services/call_signaling_crypto.dart';
export 'src/services/group_crypto_service.dart';
export 'src/services/encryption_service.dart';
