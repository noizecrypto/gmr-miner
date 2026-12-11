# gmr-miner

Container image for the gpu-mining-rental bot: `nvidia/cuda:12.8.1-base-ubuntu22.04`
with the [KRig](https://github.com/kryptex/krig-miner) Pearl (PRL) miner preinstalled under
`/opt/preinstalled/krig-<version>/`. Rented GPUs start mining without downloading the miner first.

- The miner archive is verified against the SHA256 published in the KRig GitHub release.
- The image contains no wallet addresses, accounts or keys; the pool login is passed at runtime.
- Built and published by GitHub Actions on every push to `main`:
  `ghcr.io/noizecrypto/gmr-miner:krig-<version>` and `:latest`.

Update KRig: change `KRIG_VERSION` and `KRIG_SHA256` in the `Dockerfile` (digest from the release page) and push.
