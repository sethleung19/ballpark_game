#!/bin/sh
# Turn the test build into the public daily build.
# Usage: scripts/promote.sh path/to/number-line-test.html [out=index.html]
# The test build has `const DAILY=false;` (new random set every play).
# The daily build is the same file with `const DAILY=true;` (one set per day, resets at midnight Eastern).
set -eu
src="$1"; out="${2:-index.html}"
n=$(grep -c '^const DAILY=false;$' "$src" || true)
[ "$n" = 1 ] || { echo "expected exactly one 'const DAILY=false;' line in $src, found $n" >&2; exit 1; }
sed 's/^const DAILY=false;$/const DAILY=true;/' "$src" > "$out"
echo "wrote $out from $src (DAILY=true)"
