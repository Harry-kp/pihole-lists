# pihole-lists

One Pi-hole blocklist, rebuilt every night by GitHub Actions from the lists in `sources.txt` plus my own domains in `custom.txt`.

Pi-hole uses one URL: `https://raw.githubusercontent.com/Harry-kp/pihole-lists/main/blocklist.txt`

- **Block a domain:** add it to `custom.txt` on GitHub. `example.com` blocks that name only; `||example.com^` also blocks its subdomains. The list rebuilds within a minute; the Pi picks it up at its next list update (or run `pihole -g`).
- **Frozen lists:** `frozen.txt` holds a one-time copy of lists that stopped updating; it never changes on its own.
- **Never block a domain:** add it to `allow.txt`. It is removed even if an upstream list adds it.
- **Add or drop an upstream list:** edit `sources.txt`.

Safety: if any upstream download fails, or the list shrinks by more than half, the build fails and the last good `blocklist.txt` stays. Every change is a commit, so `git log -p blocklist.txt` shows exactly what each update added or removed.

Is a list already covered? `./check.sh <url>` prints how many of its domains are not blocked yet.

Run locally: `./build.sh` (`FORCE=1 ./build.sh` accepts a big shrink on purpose).
