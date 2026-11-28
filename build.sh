#!/usr/bin/env bash
#
# Regenerate the three reports from the tools themselves.
#
# Nothing here is hand-written: each page is whatever its tool emits for its
# own bundled sample, so the demo cannot drift from what the code actually
# produces. Run from a checkout that sits alongside the three repos.
#
set -euo pipefail
cd "$(dirname "$0")"
ROOT="${TOOLS_ROOT:-$(cd .. && pwd)}"

run() {
  local repo="$1" bin="$2"; shift 2
  local venv="$ROOT/$repo/.venv/bin/$bin"
  if [ -x "$venv" ]; then "$venv" "$@"
  elif command -v "$bin" >/dev/null 2>&1; then "$bin" "$@"
  else echo "  ! $bin not found — skipping $repo" >&2; return 1; fi
}

echo "Regenerating reports from $ROOT"
run clauseledger clauseledger demo --format html --out clauseledger.html \
  --our-name "Acme Freight Ltd"        && echo "  ✓ clauseledger.html"
run renewal-radar radar demo --format html --out renewal-radar.html \
                                       && echo "  ✓ renewal-radar.html"
run rxaudit rxaudit demo --format html --out rxaudit.html \
  --our-name "Shree Medical Agencies"  && echo "  ✓ rxaudit.html"
echo "Done."
