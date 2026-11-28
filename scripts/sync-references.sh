#!/usr/bin/env bash
# Keep the shared reference files identical across command folders.
# The master copies live in skills/heritage-assess/reference/.
#   scripts/sync-references.sh          copy masters to every other folder
#   scripts/sync-references.sh --check  report drifted copies, exit 1 if any
set -euo pipefail
cd "$(dirname "$0")/.."
master=skills/heritage-assess/reference
status=0
for src in "$master"/*.md; do
  name=$(basename "$src")
  for copy in skills/*/reference/"$name"; do
    [ "$copy" = "$src" ] && continue
    if ! cmp -s "$src" "$copy"; then
      if [ "${1:-}" = "--check" ]; then
        echo "drifted: $copy"; status=1
      else
        cp "$src" "$copy"; echo "updated: $copy"
      fi
    fi
  done
done
[ "${1:-}" = "--check" ] && [ $status -eq 0 ] && echo "all reference copies match"
exit $status
