# Changelog

## 0.1.0 — 2026-06-11

Initial release.

- `src/Types.mo` — all types from the Bitcoin canister Candid interface
- `src/Canister.mo` — typed `Bitcoin` actor type, default canister IDs for
  mainnet / testnet / regtest, and `createActor(network)` factory function
- Test suite verifying canister ID constants and actor principals
