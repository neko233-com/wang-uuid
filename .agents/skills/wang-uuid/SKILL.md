---
name: wang-uuid
description: "Generate and validate UUID v4/v7 values with explicit version checks."
---

<!-- wang-library-agent-skill:v1 -->
# wang-uuid

Use the exact package API, not a guessed standard-library equivalent.

- Package: `wang-uuid`, manifest version `0.1.0`, entry `src/lib.wang`.
- Source revision: `8ecef305d3c6f2462043b0cb94ef0031c2cab719` (reviewed source, not a release tag).
- Catalog source evidence: `v0.1.0` (historical proof may differ from the source revision).
- Declared dependency aliases: none. Preserve a checked lock and the configured shared cache.
- Read `wang.toml`, `src/lib.wang`, and `README.md` before implementing a consumer; exact signatures and limitations live there. Relative imports are case-sensitive.
- For a new consumer, the named-ref descriptor is `uuid = { git = "https://github.com/neko233-com/wang-uuid", branch = "main" }` under `[dependencies]`. Verify the resolved commit against the source you reviewed and retain its exact lock. Import with `import uuid;`. Do not silently update an existing lock.

## Choose the API

`New`, `V7`, `IsValid`, `Version`, `Variant`, `Normalize`

- Use IsValid before inspection and choose appropriate version for ID ordering needs.

## Boundaries

- UUIDs are identifiers, not authentication tokens or proof of CSPRNG quality.

## Local validation

- Start with `wang check .`; run only the affected existing test group(s): `tests/Uuid.test.wang`.
- Example from repo root: `wang test tests/Uuid.test.wang --strict -j 1` and `wang test tests/Uuid.test.wang --strict --native -j 1`. These are commands, not new verification receipts. Use only the changed test group during development; use explicit synthetic/local service fixtures and remove only owned scratch processes/files.
- If the checked compiler or dependency rejects older syntax, migrate intentionally with tests; never disable ownership to hide a diagnostic. Do not claim TLS, live service, platform or production acceptance beyond actual evidence.

- Current factories NewSecure, Version7Secure, Version7SecureAt return explicit Result<string,string> from verified core Crypto.SecureRandomBytes (777b493d); no weak/legacy fallback. RFC v4 122 random bits, v7 exact Unix 48-bit ms +74 random bits, lower canonical, no same-ms monotonic/global ordering claim. At validates 0..281474976710655 before entropy. Legacy New/V7 remain seeded/backend-dependent IDs not security entropy. Variant10 only RFC nibble8–B. Actual Mac VM/native6/6, private golden1/1, WBC secure1/1, ordinary actual Mac and Linux x64 wall/entropy. No Windows actual, secret logging or UUID-as-auth-token.
