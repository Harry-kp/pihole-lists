#!/usr/bin/env bash
# Usage: ./check.sh URL...   (is this list already covered by blocklist.txt?)
# For each URL prints how many of its entries blocklist.txt does not already block
# (exactly or via a ||parent^ wildcard); with OUT=file, appends those entries there.
set -uo pipefail
cd "$(dirname "$0")" || exit; repo=$PWD base=$PWD/blocklist.txt
for u in "$@"; do
  t=$(mktemp -d)
  cp "$repo/build.sh" "$repo/allow.txt" "$t/"; : > "$t/custom.txt"; : > "$t/frozen.txt"; echo "$u" > "$t/sources.txt"
  if ! FORCE=1 "$t/build.sh" >/dev/null 2>"$t/err"; then echo "FAILED $u: $(tail -1 "$t/err")"; rm -rf "$t"; continue; fi
  awk 'NR==FNR { if (/^\|\|/) w[substr($0, 3, length($0) - 3)]; else e[$0]; next }
       { d = $0; abp = sub(/^\|\|/, "", d); sub(/\^$/, "", d)
         if (!abp && (d in e)) next
         if (d in w) next
         t = d; while (sub(/^[^.]+\./, "", t)) if (t in w) next
         print }' "$base" "$t/blocklist.txt" > "$t/new"
  echo "$(wc -l < "$t/new") new of $(wc -l < "$t/blocklist.txt")  $u"
  [ -n "${OUT:-}" ] && cat "$t/new" >> "$OUT"
  rm -rf "$t"
done
