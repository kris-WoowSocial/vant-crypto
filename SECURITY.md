# Security Policy

## Reporting a vulnerability

Please report suspected vulnerabilities privately to **security@vant.chat**.
Do not open public issues for security reports. We aim to acknowledge
reports within 48 hours.

Please include: affected component (`lib/src/...` path), protocol version
or envelope type, reproduction steps, and whether the issue affects the
shipping app or only this reference implementation.

## Scope

This repository contains the cryptographic core of Vant Chat, published
for independent review. It is the ground truth for the protocol specified
in [`vant-protocol`](https://github.com/kris-WoowSocial/vant-protocol).

- **In scope**: key generation, KDFs, envelope formats, ratchet state
  machine, sealed sender, group sender keys, call-signaling handshake,
  media encryption, dependency vulnerabilities.
- **Out of scope**: the relay/server infrastructure (report via
  `vant_chatting`), app UI, third-party SDKs.

## Known limitations

See the self-audit in
[`vant-protocol/audits/`](https://github.com/kris-WoowSocial/vant-protocol/tree/main/audits)
and `SECURITY.md` there for the canonical list, including:

- Pure-Dart ML-KEM-768 is not constant-time (no formal verification or
  side-channel analysis yet).
- Post-quantum hybrid applies to v3/v3s message envelopes; call media
  uses classical DTLS-SRTP.
- Legacy XOR codec exists for decrypting pre-E2EE history only.

## Supported versions

| Version | Supported |
|---|---|
| 0.1.x | Yes — tracks the shipping app |
