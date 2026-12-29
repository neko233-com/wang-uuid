#!/usr/bin/env bash
# Explicit tiny cached Linux x64 Kiri gate only when idle. Never pull an image.
set -euo pipefail
umask 077
cd "$(dirname "$0")/..";compiler="${WANG_GATE_COMPILER:-wang}"
scratch=$(mktemp -d /tmp/wang-uuid-linux.XXXXXX);trap 'rm -rf -- "$scratch"' EXIT HUP INT TERM
WANG_ZIG_AUTO_DOWNLOAD=0 "$compiler" build-bin integration/SecureUuidSession.wang --target linux --no-plugins -o "$scratch/linux"
shasum -a256 "$scratch/linux/wang-uuid"
docker --context kiri run --rm --pull never --platform linux/amd64 --memory 128m --cpus 1 --pids-limit 32 --network none --label wang.fixture=secure-uuid-proof -i ubuntu:24.04 sh -c 'set -eu; uname -m; cat >/tmp/probe; chmod 700 /tmp/probe; /tmp/probe; rm /tmp/probe' < "$scratch/linux/wang-uuid"
[[ -z "$(docker --context kiri ps -aq --filter label=wang.fixture=secure-uuid-proof)" ]]
