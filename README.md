# wang-uuid

English | [简体中文](README-CN.md)

UUID shape validation, version/variant inspection and wrappers around the Wang builtin v4/v7 generators.

## Secure UUID factories

Use Wang core `Crypto.SecureRandomBytes` (verified desktop API introduced
at [777b493d](https://github.com/neko233-com/wang-mig/commit/777b493dca33bd14e4bc3f81f96747f24d2e8d26)).
The optional new factories return `Result<string,string>`, never a legacy
fallback or retried random draw:

- `NewSecure()`: RFC 9562 version4, exact version/variant bits and 122
  random bits, canonical lowercase text.
- `Version7Secure()`: RFC9562 version7, Unix milliseconds from the current
  Wang host wall clock (zero/unavailable fails, not monotonic elapsed time).
  Exact 48-bit big-endian prefix and 74 random bits; lexicographic order
  across increasing millisecond values, no same-millisecond/global
  monotonic or collision guarantee.
- `Version7SecureAt(unixMilliseconds:int64)`: explicit 0..281474976710655
  inclusive timestamp, same secure random bits, rejects out-of-range before
  any entropy call. Not an externally supplied entropy API.

Check Result; provider failures propagate `EntropyUnavailable`/unsupported
from core, timestamp `InvalidTimestamp`, clock zero `ClockUnavailable`.
Never use UUID values themselves as bearer tokens or cryptographic keys.
`New()` / `V7()` remain legacy ID wrappers and preserve existing seeded or
backend-dependent semantics; not a security RNG. `Variant` returns 10
only for RFC variant nibble 8–B; other variants/invalid return0, fixing the
previous overbroad interpretation. `IsValid` still checks trimmed shape,
not semantic version/variant or entropy.

Run `WANG_GATE_COMPILER=wang bash integration/RunSecureUuid.sh`; the
internal golden bit fixture is appended to a disposable copy, never exposed
as a deterministic entropy hook.

### Scoped actual verification

Exact Wang1.0.10 compiler SHA256
`d96b52521219155ef07e0081250776515ac77ad1e186493973f2aef539a770c6`:
strict root1/16/0 and consumer2/22/0, VM/native6/6 each including four
legacy cases and corrected RFC variants, private golden bit fixture1/1
each, affected WBC secure generator1/1. Deterministic test-host zero clock
explicitly refuses; separate ordinary Mac VM and native AOT actual host
Unix millis prefix lies between observed before/after wall time. Actual
static Linux x64 independent cached Kiri network-none smoke PASS, ELF
`43c717e2226e4a1efdb575a86dcb4aca9d54f45e69aa645342e20ac74c65af4f`,
owned scratch/container removed. No Windows actual, other target,
performance, monotonic sequence or statistical security proof.

0.2 canonical `UuidCodec`: IsValid checks trimmed canonical shape within raw256 characters, not semantic version/variant. Normalize accepts exact canonical or balanced braced UUID after trimming, outputs lowercase canonical or empty on invalid, never arbitrary text. Secure factories unchanged; use checked Result, not legacy New/V7 as a security RNG, and never use UUID as a bearer token. Mac primary f8303 strict root/test/integration and 7/7 tests plus actual local entropy/wall timestamp session passed. Prior native/Linux receipts remain historical.
