# vant-crypto

The cryptographic core of [Vant Chat](https://vant.chat) — extracted from
the shipping application so it can be read, reviewed, and tested
independently of the closed-source app.

This is the code that implements the protocol specified in
[`vant-protocol`](https://github.com/kris-WoowSocial/vant-protocol).
If this repository and the specification disagree, that is a bug —
please report it via the security contact in `vant-protocol/SECURITY.md`.

## Contents

| Module | What it implements |
|---|---|
| `PqKemService` | ML-KEM-768 (NIST FIPS 203) key encapsulation — pure-Dart `cipherlib` backend |
| `IdentityService` | Per-device X25519 + Ed25519 + ML-KEM-768 identity, secure-storage lifecycle, signed capability announcements |
| `RatchetCore` (in `message_crypto_service.dart`) | Per-peer double ratchet: X25519 DH ratchet + HKDF chains, AES-256-GCM, v3 hybrid PQ epochs |
| `MessageCryptoService` | Envelope construction/parsing: `v2`, `v2s`, `v3`, `v3s` wire formats, sealed sender |
| `CallSignalingCrypto` | Call key agreement: X25519 + Ed25519 + HKDF, DTLS fingerprint binding, SDP/ICE encryption |
| `GroupCryptoService` | Group sender keys (`v2g:`/`v3g:`), VGK1 rotation |
| `MediaCrypto` | Per-file AES-256-GCM for media blobs; key travels inside the sealed message payload |
| `EncryptionService` | Legacy static-XOR codec — **decrypt-only compatibility** for pre-E2EE history; never used on the outgoing path |

## Fidelity

The files under `lib/src/` are copied from the shipping app with the
minimum changes needed to compile standalone:

- `LocalStorageService` (app database) is replaced by the
  [`VantPeerStore`](lib/src/services/peer_store.dart) interface — four
  read-only methods: `deviceId`, `getPeerBundle`,
  `getPeerPqPublicKey`, `peerHasCapability`.
- Everything else — key derivation, envelope byte layouts, ratchet state
  machines, domain-separation strings, padding rules — is unchanged.

The shipping app registers a `VantPeerStore` adapter backed by its local
database before constructing these services.

## Tests

89 tests covering the ratchet state machine, all envelope formats,
sealed-sender construction, ML-KEM-768 KEM round-trips and malformed-key
handling, call-signaling handshake (including fixed vectors reproduced
independently in Python/Node), group sender keys, media encryption, and
identity-storage failure states.

```sh
flutter pub get
flutter test
```

## Known limitations

See [`vant-protocol` SECURITY.md](https://github.com/kris-WoowSocial/vant-protocol/blob/main/SECURITY.md)
and the self-audit in
[`vant-protocol/audits/`](https://github.com/kris-WoowSocial/vant-protocol/tree/main/audits).
Headline items: pure-Dart KEM is not constant-time; calls do not yet use
the PQ hybrid; the relay necessarily sees routing metadata; the legacy
XOR codec exists for history decryption only.

## License

MIT — see [LICENSE](LICENSE).

## Security

Report vulnerabilities to **security@vant.chat** — see
[SECURITY.md](SECURITY.md). Known limitations are published in the
self-audit linked above; we disclose findings rather than claim
perfection.
