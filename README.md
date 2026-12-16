# Pi-hole Blocklist: 44 trusted lists, one URL, updated daily

[![Update](https://github.com/Harry-kp/pihole-lists/actions/workflows/update.yml/badge.svg)](https://github.com/Harry-kp/pihole-lists/actions/workflows/update.yml)
![Domains](https://img.shields.io/badge/domains-1.67M-2ea44f)
![Last update](https://img.shields.io/github/last-commit/Harry-kp/pihole-lists?label=updated)
![Stars](https://img.shields.io/github/stars/Harry-kp/pihole-lists?style=social)

One deduplicated DNS blocklist for **Pi-hole v6** and **AdGuard Home**. It blocks ads, trackers, malware, phishing, scams, and phone/TV telemetry. It merges HaGeZi, OISD, StevenBlack, 1Hosts, Phishing Army and 39 more well-known lists, and is rebuilt every day by GitHub Actions.

```
https://raw.githubusercontent.com/Harry-kp/pihole-lists/main/blocklist.txt
```

## Add it

- **Pi-hole v6:** *Lists* → paste the URL → *Add blocklist* → *Tools* → *Update Gravity*.
- **AdGuard Home:** *Filters* → *DNS blocklists* → *Add blocklist* → *Add a custom list* → paste the URL.

You can disable the lists already merged here ([sources.txt](sources.txt)); keeping them only adds duplicates.

## Why use this list

- **One URL instead of 44.** Your DNS server downloads a single file.
- **No duplicates.** It also drops entries that a wildcard rule already covers: `ads.example.com` goes when `||example.com^` is present. Same protection, smaller list.
- **Tested before added.** New lists are checked against the 10,000 most visited websites ([Tranco](https://tranco-list.eu)); a list that would block popular sites or whole hosting platforms (all Blogger blogs, for example) is left out.
- **Never ships a broken list.** If any source fails to download, or the list shrinks by more than half, that day's update is skipped and the last good list stays.
- **No dead lists.** Lists that stopped updating were copied once into [custom.txt](custom.txt) instead of being downloaded forever.
- **Every change is visible.** Each update is a commit, so `git log -p blocklist.txt` shows exactly what was added or removed.

## What is inside

| Category | Lists |
|---|---|
| Ads and tracking | [HaGeZi Ultimate](https://github.com/hagezi/dns-blocklists) and Pop-Up Ads, [OISD Big](https://oisd.nl), [StevenBlack](https://github.com/StevenBlack/hosts), [1Hosts Lite](https://github.com/badmojr/1Hosts), [AdAway](https://adaway.org), AdGuard DNS, EasyList, EasyPrivacy, Admiral and Prigent via [firebog](https://firebog.net), [Peter Lowe](https://pgl.yoyo.org/adservers/), [Frogeye first- and multi-party trackers](https://hostfiles.frogeye.fr), [AdGuard CNAME-cloaked trackers](https://github.com/AdguardTeam/cname-trackers), [KADhosts](https://github.com/PolishFiltersTeam/KADhosts), [YouTube ads](https://github.com/kboghdady/youTube_ads_4_pi-hole) |
| Malware, phishing, scams | HaGeZi Threat Intelligence and Fake, [Phishing Army Extended](https://phishing.army), [DandelionSprout Anti-Malware](https://github.com/DandelionSprout/adfilt), [CyberHost Malware](https://lists.cyberhost.uk), [NoTrack Malware](https://gitlab.com/quidsup/notrack-blocklists), Prigent Crypto, [Stalkerware indicators](https://github.com/AssoEchap/stalkerware-indicators), [malware-filter](https://gitlab.com/malware-filter) (URLhaus malware, phishing), [RPiList Phishing](https://github.com/RPiList/specials), [NoCoin](https://github.com/hoshsadiq/adblock-nocoin-list) (crypto miners) |
| Phone, TV and app telemetry | HaGeZi native trackers (TikTok, Samsung, Xiaomi, OPPO/Realme, Vivo, Huawei, Apple, Amazon, Windows/Office, LG webOS, Roku), [Perflyst](https://github.com/Perflyst/PiHoleBlocklist) (Android, Smart TV, Fire TV, session replay) |
| Copied once, no longer updated upstream | FadeMind hosts.extras, anudeepND (ads, coin miners, Facebook), WindowsSpyBlocker, GoodbyeAds, Spam404, firebog w3kbl |

**What DNS blocking cannot do:** ads inside YouTube, Instagram and Facebook feeds come from the same servers as the videos and posts. No DNS list can block them without breaking the app, so this one does not try.

## Something broke?

[Open an issue](https://github.com/Harry-kp/pihole-lists/issues/new) with the domain. Until it is fixed, add the domain to your Pi-hole or AdGuard Home allowlist.

## Build your own

Fork this repo, edit `sources.txt` and `custom.txt`, and enable Actions in your fork. Your list is then at `https://raw.githubusercontent.com/<you>/pihole-lists/main/blocklist.txt`. Run `./build.sh` to build it locally.

## License

The combined list is GPL-3.0 because it includes GPL-3.0 sources (HaGeZi, OISD, NoTrack). Each source keeps its own license; thanks to every maintainer listed above.
