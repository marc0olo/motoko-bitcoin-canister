# mo:bitcoin-canister

Motoko bindings for the [ICP Bitcoin integration canister](https://github.com/dfinity/bitcoin-canister) — typed actor, default canister IDs, and all Candid API types.

## Installation

```bash
mops add bitcoin-canister
```

## Quick start

```motoko
import Canister "mo:bitcoin-canister/Canister";
import Types "mo:bitcoin-canister/Types";

// 1. Get the Bitcoin actor for the desired network.
let bitcoin = Canister.createActor(#testnet);

// 2. Retrieve the current fee schedule (always prefer this over hardcoded values).
let config = await bitcoin.get_config();
let fees = config.fees;

// 3. Query the balance for an address.
let balance : Types.Satoshi = await bitcoin.bitcoin_get_balance({
  network = #testnet;
  address = "tb1q...";
  min_confirmations = ?6;
});
```

## Default canister IDs

| Network          | Canister ID                    |
|------------------|--------------------------------|
| `#mainnet`       | `ghsi2-tqaaa-aaaan-aaaca-cai` |
| `#testnet`       | `g4xu7-jiaaa-aaaan-aaaaq-cai` |
| `#regtest`       | `g4xu7-jiaaa-aaaan-aaaaq-cai` |

> Regtest (local PocketIC) uses the same canister ID as testnet.

For custom deployments, supply the principal directly:

```motoko
let bitcoin = actor("your-canister-id") : Canister.Bitcoin;
```

## API methods

| Method                                  | Kind   | Description                                      |
|-----------------------------------------|--------|--------------------------------------------------|
| `bitcoin_get_balance`                   | update | Balance of a Bitcoin address                     |
| `bitcoin_get_balance_query`             | query  | Balance of a Bitcoin address (not certified)     |
| `bitcoin_get_utxos`                     | update | UTXOs for a Bitcoin address                      |
| `bitcoin_get_utxos_query`              | query  | UTXOs for a Bitcoin address (not certified)      |
| `bitcoin_get_current_fee_percentiles`  | update | 100 fee percentiles over the last 10 000 tx      |
| `bitcoin_get_block_headers`            | update | Raw block headers for a height range             |
| `bitcoin_send_transaction`             | update | Submit a raw signed Bitcoin transaction          |
| `get_config`                            | query  | Current canister config including fee schedule   |
| `set_config`                            | update | Update canister config (admin only)              |
| `get_blockchain_info`                  | query  | Current chain height, hash, difficulty, etc.     |

## Cycle costs

Cycle costs are dynamic and can change over time. Always call `get_config()` and
read the returned `fees` record before estimating how many cycles to attach to
a call.

## Related links

- [Official Bitcoin canister Candid](https://github.com/dfinity/bitcoin-canister/blob/master/canister/candid.did)
- [ICP Bitcoin integration docs](https://docs.internetcomputer.org/guides/chain-fusion/bitcoin)
- [mo:bitcoin](https://mops.one/bitcoin) — pure Motoko Bitcoin library for address generation and transaction building

## License

Apache-2.0
