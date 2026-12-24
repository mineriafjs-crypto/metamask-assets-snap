# MetaMask allowlist — public submission fields

Official form: https://go.metamask.io/snaps-directory-request  
Guide: https://docs.metamask.io/snaps/how-to/get-allowlisted/

| Form field | Public value |
| --- | --- |
| Snap name | SELEMAN Assets |
| Brand / website | https://explorer.primevertexlabs.com.mx |
| Snap website | https://explorer.primevertexlabs.com.mx/metamask |
| GitHub (source) | https://github.com/mineriafjs-crypto/metamask-assets-snap |
| npm package | https://www.npmjs.com/package/@oman2026/metamask-assets-snap |
| Snap ID | npm:@oman2026/metamask-assets-snap |
| Version | 1.0.5 |
| Manifest shasum | D2/TB6tHe+N0KrKBAe6zraD4LK0aZ6zjEp7uceUhEX4= |
| Icon | Official SELEMAN blue triangle (`images/icon.svg` = `/icons/smn.png`) |
| Permissions | endowment:network-access; endowment:assets (eip155:73571,5000,73572,1); snap_getPreferences |
| Key management audit | Not applicable (no entropy / account-management permissions) |
| Q13 — URL to Snap audit report | **Leave blank** (no audit required per [Get allowlisted](https://docs.metamask.io/snaps/how-to/get-allowlisted/#prerequisites)) |
| Q14 — Upload Snap audit report | **Skip / OK without file** (same reason) |

## Alignment (verified)

| Surface | Status |
| --- | --- |
| Local package.json / snap.manifest.json | 1.0.5 + triangle icon + scopes 73571/5000/73572/1 |
| npm latest | **1.0.5** (published; gitHead `26560b290e405bbefa951542555d169cbc2ca20c` no está en este repo GitHub) |
| GitHub description | Source and npm latest: 1.0.5 (aligned 2026-12-24) |
| LICENSE file | MIT LICENSE in repository root |
| Backend host | `https://explorer.primevertexlabs.com.mx` (not monarcaproject) |
| Dashboard Snap ID | `npm:@oman2026/metamask-assets-snap` |
| Dashboard retry flag | `seleman.mm.snapAsked.v9` |
| Q11 Flask UI Install Tester | Form submitted (user); Flask UI proof via `wallet_getSnaps` still recommended locally |
| Q12 Icon (SVG square) | Yes — official blue triangle |
| Typeform allowlist request | **Submitted** 2026-09-13 — review may take up to ~1 month |

After approval (≥2 MetaMask reviewers), install on MetaMask **stable** should clear *not on the allowlist*. Until then, only Flask / local verify paths apply.
