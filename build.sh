#!/usr/bin/env bash
# Builds blocklist.txt: every list in sources.txt + custom.txt + frozen.txt, minus allow.txt.
# Refuses to publish if a download fails or the list shrinks by more than half
# (FORCE=1 overrides, e.g. after removing a source on purpose).
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

clean() { grep -Ev '^[[:space:]]*(#|$)' "$@" | tr -d '\r' | sed -E 's/[[:space:]]+$//' || true; }

clean sources.txt | while read -r url; do
  curl -fsSL --retry 3 -m 300 "$url" || { echo "download failed: $url" >&2; exit 1; }
  echo
done > "$tmp/raw"

# Keeps two line formats Pi-hole understands: "x" blocks exactly x,
# "||x^" blocks x and all its subdomains. Hosts lines (0.0.0.0 x) become "x".
d='([a-z0-9_][a-z0-9_-]*\.)+[a-z0-9-]+'
cat "$tmp/raw" custom.txt frozen.txt | tr -d '\r' | tr '[:upper:]' '[:lower:]' \
  | sed -E 's/#.*//; s/^(0\.0\.0\.0|127\.0\.0\.1|::1?)[[:space:]]+//; s/\^.*$/^/; s/[[:space:]]+$//' \
  | grep -E "^($d|\|\|$d\^)$" \
  | grep -vE '^[0-9.]+$|^(localhost|local|broadcasthost)(\.localdomain)?$' \
  | grep -vxFf <(clean allow.txt | tr '[:upper:]' '[:lower:]' | sed 'p; s/.*/||&^/'; echo '#none') \
  | sort -u > "$tmp/all"

# Drop entries already covered by a wildcard: "a.x.com" or "||a.x.com^" when "||x.com^" exists.
awk 'NR==FNR { if (/^\|\|/) w[substr($0, 3, length($0) - 3)]; next }
     { d = $0; abp = sub(/^\|\|/, "", d); sub(/\^$/, "", d)
       if (!abp && (d in w)) next
       while (sub(/^[^.]+\./, "", d)) if (d in w) next
       print }' "$tmp/all" "$tmp/all" > "$tmp/out"

old=$(wc -l 2>/dev/null < blocklist.txt) || old=0
new=$(wc -l < "$tmp/out")
if [ "${FORCE:-0}" != 1 ] && [ "$new" -lt $((old / 2)) ]; then
  echo "refusing: list shrank from $old to $new domains (FORCE=1 to accept)" >&2; exit 1
fi
mv "$tmp/out" blocklist.txt
echo "blocklist.txt: $new domains (was $old)"
