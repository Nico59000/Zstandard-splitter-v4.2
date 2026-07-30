#!/bin/sh
set -eu
ROOT=$(CDPATH= cd "$(dirname "$0")/.." && pwd -P)
SCRIPT=$ROOT/src/zstd-splitter.sh
help=$($SCRIPT -h)

if printf '%s\n' "$help" | grep -q ' -Q portability'; then echo 'portability query advertised in feature release' >&2; exit 1; fi
if "$SCRIPT" -Q portability -R example.invalid:/srv/backups -O dry-run=yes >/dev/null 2>&1; then echo 'unexpected portability query' >&2; exit 1; fi
"$SCRIPT" -Q config -O profile=lan -O jobs=2 -O dry-run=yes >/dev/null
"$SCRIPT" -Q config -O quorum=1 -O gc-days=7 -O dry-run=yes >/dev/null
printf 'feature matrix test passed for 4.2\n'
