# SELEMAN Assets (MetaMask Snap)

SIP-29 Snap that supplies **asset metadata, fiat prices, market data, and historical
series** to MetaMask Tokens for:

| Scope | Network |
| --- | --- |
| `eip155:73571` | SELEMAN Chain (SMN) |
| `eip155:5000` | Mantle (fork / lab) |
| `eip155:73572` | SELEMAN Ethereum USDT lab |
| `eip155:1` | Ethereum (lab / pricing path) |

## npm (allowlist target)

| Field | Value |
| --- | --- |
| Package | [`@oman2026/metamask-assets-snap`](https://www.npmjs.com/package/@oman2026/metamask-assets-snap) |
| Version | `1.0.5` |
| Snap ID | `npm:@oman2026/metamask-assets-snap` |
| Manifest shasum | `D2/TB6tHe+N0KrKBAe6zraD4LK0aZ6zjEp7uceUhEX4=` |
| Icon | Official SELEMAN blue triangle (`images/icon.svg`, same as `/icons/smn.png`) |
| Source repo | https://github.com/mineriafjs-crypto/metamask-assets-snap |
| platformVersion | `12.0.0` |

## Permissions (`snap.manifest.json`)

- `endowment:network-access`
- `endowment:assets` — scopes `eip155:73571`, `eip155:5000`, `eip155:73572`, `eip155:1`
- `snap_getPreferences`

No key-management permissions (`snap_getBip32Entropy`, `snap_manageAccounts`, etc.).

## Public product URLs

- Brand / explorer: https://explorer.primevertexlabs.com.mx
- Snap / MetaMask page: https://explorer.primevertexlabs.com.mx/metamask
- Trust Wallet page: https://explorer.primevertexlabs.com.mx/trust-wallet

The Snap calls only these public SIP-29 backend routes (no API keys in the client):

- `POST /api/v1/metamask-snap/assets/lookup`
- `POST /api/v1/metamask-snap/assets/conversion`
- `POST /api/v1/metamask-snap/assets/historical`
- `POST /api/v1/metamask-snap/assets/market-data`

Base host: `https://explorer.primevertexlabs.com.mx`

## Build from this repository

```bash
npm install
npm run build
```

Requires Node.js 18+. Output: `dist/bundle.js` (shasum must match the table above after publish).

## Allowlist

This Snap uses permissions that are **not** on MetaMask’s open-permissions list, so
MetaMask Stable requires allowlisting. Use **MetaMask Flask** to test from npm before
allowlist approval.

Allowlist Typeform request: **submitted** 2026-09-13 (review may take up to ~1 month).
Until approval, Stable may still show *not on the allowlist*.

- Docs: https://docs.metamask.io/snaps/how-to/get-allowlisted/
- Form: https://go.metamask.io/snaps-directory-request
- Install Flask: https://docs.metamask.io/snaps/get-started/install-flask/
- Snap Install Tester: https://montoya.github.io/snap-install-tester/ (version **1.0.5**)

## License

MIT
