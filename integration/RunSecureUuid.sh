#!/usr/bin/env bash
set -euo pipefail
umask 077
cd "$(dirname "$0")/..";compiler="${WANG_GATE_COMPILER:-wang}"
scratch=$(mktemp -d /tmp/wang-uuid-secure.XXXXXX);trap 'rm -rf -- "$scratch"' EXIT HUP INT TERM
"$compiler" check . --ownership
"$compiler" check tests/Uuid.test.wang --ownership
"$compiler" test tests/Uuid.test.wang --strict -j 1
"$compiler" test tests/Uuid.test.wang --strict --native -j 1
cat src/UuidCodec.wang integration/InternalLayout.append.txt > "$scratch/Internal.test.wang"
"$compiler" test "$scratch/Internal.test.wang" --strict -j 1
"$compiler" test "$scratch/Internal.test.wang" --strict --native -j 1
"$compiler" check integration/SecureUuidSession.wang --ownership
"$compiler" run integration/SecureUuidSession.wang
"$compiler" build-bin integration/SecureUuidSession.wang --no-plugins -o "$scratch/native"
"$scratch/native/wang-uuid"
