# Changelog

## 0.1.0 — 2026-12-21

- Initial public extraction of the Vant Chat cryptographic core.
- `VantPeerStore` interface replaces the app-internal local storage
  dependency; all crypto logic unchanged from the shipping build.
- 89 unit tests ported from the app test suite, all passing.
