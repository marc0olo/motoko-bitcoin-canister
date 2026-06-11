# mo:bitcoin-canister

Motoko bindings for the [ICP Bitcoin integration canister](https://github.com/dfinity/bitcoin-canister) — typed actor, default canister IDs, and all Candid API types.

## Installation

```bash
mops add bitcoin-canister
```

## Quick start

```motoko
import Bitcoin "mo:bitcoin-canister/Bitcoin";
import Types "mo:bitcoin-canister/Types";

// 1. Get the Bitcoin actor for the desired network.
let bitcoin = Bitcoin.createActor(#testnet);

// 2. Retrieve the current fee schedule once and reuse it.
//    Fees are admin-configurable — always read them at runtime.
let fees = (await bitcoin.get_config()).fees;

// 3. Attach the exact fee for each call using Motoko's (with cycles = N) syntax.
let balance : Types.Satoshi = await (with cycles = fees.get_balance)
  bitcoin.bitcoin_get_balance({
    network = #testnet;
    address = "tb1q...";
    min_confirmations = ?6;
  });

let utxos : Types.GetUtxosResponse = await (with cycles = fees.get_utxos_base)
  bitcoin.bitcoin_get_utxos({
    network = #testnet;
    address = "tb1q...";
    filter = null;
  });

let percentiles : [Types.MillisatoshiPerByte] = await (with cycles = fees.get_current_fee_percentiles)
  bitcoin.bitcoin_get_current_fee_percentiles({ network = #testnet });
```

The `fees` record from `get_config()` maps directly to each API method:

| Method | Fee field |
|--------|-----------|
| `bitcoin_get_balance` | `fees.get_balance` |
| `bitcoin_get_utxos` | `fees.get_utxos_base` |
| `bitcoin_get_current_fee_percentiles` | `fees.get_current_fee_percentiles` |
| `bitcoin_get_block_headers` | `fees.get_block_headers_base` |
| `bitcoin_send_transaction` | `fees.send_transaction_base` + `fees.send_transaction_per_byte × tx_size` |

## Default canister IDs

| Network          | Canister ID                    |
|------------------|--------------------------------|
| `#mainnet`       | `ghsi2-tqaaa-aaaan-aaaca-cai` |
| `#testnet`       | `g4xu7-jiaaa-aaaan-aaaaq-cai` |
| `#regtest`       | `g4xu7-jiaaa-aaaan-aaaaq-cai` |

> Regtest (local PocketIC) uses the same canister ID as testnet.

For custom deployments, supply the principal directly:

```motoko
let bitcoin = actor("your-canister-id") : Bitcoin.Service;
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

Cycle costs are admin-configurable and can change. Always read them at runtime
via `get_config()` as shown in the quick start above. For `bitcoin_send_transaction`
the total cost is `fees.send_transaction_base + fees.send_transaction_per_byte × tx_size_bytes`.

## Related links

- [Official Bitcoin canister Candid](https://github.com/dfinity/bitcoin-canister/blob/master/canister/candid.did)
- [ICP Bitcoin integration docs](https://docs.internetcomputer.org/guides/chain-fusion/bitcoin)
- [mo:bitcoin](https://mops.one/bitcoin) — pure Motoko Bitcoin library for address generation and transaction building

## License

Apache-2.0
