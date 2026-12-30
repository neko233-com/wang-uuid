---
name: wang-uuid
description: "Generate/validate UUID v4/v7, explicit secure OS entropy Result and legacy seeded identifier wrappers."
---

<!-- wang-library-agent-skill:v1 -->
# wang-uuid

Use the exact package API, not a guessed standard-library equivalent.

- Package: `wang-uuid`, manifest version `0.2.0`, entry `src/UuidCodec.wang`.
- Source revision: `f691196a77a213eba4dd3f156390afdd4ea849c1` (reviewed source, not a release tag).
- Catalog source evidence: `f691196a77a213eba4dd3f156390afdd4ea849c1` (historical proof may differ from the source revision).
- Declared dependency aliases: none. Preserve a checked lock and the configured shared cache.
- Read `wang.toml`, `src/UuidCodec.wang`, and `README.md` before implementing a consumer; exact signatures and limitations live there. Relative imports are case-sensitive.
- For a new consumer, the named-ref descriptor is `UuidCodec = { git = "https://github.com/neko233-com/wang-uuid", branch = "main" }` under `[dependencies]`. Verify the resolved commit against the source you reviewed and retain its exact lock. Import with `import UuidCodec;`. Do not silently update an existing lock.

## Choose the API

`New`, `V7`, `IsValid`, `Version`, `Variant`, `Normalize`, `NewSecure`, `Version7Secure`, `Version7SecureAt`

- Use IsValid before inspection and choose appropriate version for ID ordering needs.
- NewSecure RFC9562 v4 122 random bits; Version7Secure uses Unix wall clock (zero fails), Version7SecureAt exact 0..281474976710655 millis, 74 random bits. Check typed Result, no fallback, no same-ms/global monotonic ordering. Variant10 only RFC 8–B. Actual Mac VM/native6+private1 each, WBC secure1, ordinary host clock and Linux x64 native.

## Boundaries

- Legacy New/V7 preserve seeded/backend-dependent identifiers, not cryptographic entropy. Secure factories use verified Crypto.SecureRandomBytes777b493d only and propagate failure. UUIDs are identifiers, not bearer tokens/keys or proof of CSPRNG quality. No Windows actual or other targets/security audit.

## Local validation

- Start with `wang check .`; run only the affected existing test group(s): `tests/Uuid.test.wang`.
- Example from repo root: `wang test tests/Uuid.test.wang --strict -j 1` and `wang test tests/Uuid.test.wang --strict --native -j 1`. These are commands, not new verification receipts. Use only the changed test group during development; use explicit synthetic/local service fixtures and remove only owned scratch processes/files.
- If the checked compiler or dependency rejects older syntax, migrate intentionally with tests; never disable ownership to hide a diagnostic. Do not claim TLS, live service, platform or production acceptance beyond actual evidence.

0.2 canonical `UuidCodec`: IsValid checks trimmed canonical shape within raw256 characters, not semantic version/variant. Normalize accepts exact canonical or balanced braced UUID after trimming, outputs lowercase canonical or empty on invalid, never arbitrary text. Secure factories unchanged; use checked Result, not legacy New/V7 as a security RNG, and never use UUID as a bearer token. Mac primary f8303 strict root/test/integration and 7/7 tests plus actual local entropy/wall timestamp session passed. Prior native/Linux receipts remain historical.
