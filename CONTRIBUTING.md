# Contributing

## Prerequisites

- [mops](https://mops.one) — Motoko package manager

## Getting started

Install all dependencies (runs `mops install` for both `[dependencies]` and `[dev-dependencies]`):

```bash
mops install
```

## Running tests

```bash
mops test --mode wasi
```

## Type-checking

```bash
mops check src/Canister.mo src/Types.mo
```

## Design notes

This library is IC-specific by design: it provides `actor` types and default
canister principals for the ICP Bitcoin integration canister. Pure Bitcoin
protocol operations (address generation, transaction building, etc.) are out of
scope — see [mo:bitcoin](https://mops.one/bitcoin) for those.

## Keeping types in sync

The authoritative source for all types is the official Bitcoin canister Candid:

```
https://github.com/dfinity/bitcoin-canister/blob/master/canister/candid.did
```

If the canister adds or changes types, update `src/Types.mo` and `src/Canister.mo`
accordingly and bump the package version in `mops.toml`.
