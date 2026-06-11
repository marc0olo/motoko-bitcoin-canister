/// Types for the ICP Bitcoin canister API.
///
/// All types match the official Bitcoin canister Candid interface:
/// https://github.com/dfinity/bitcoin-canister/blob/master/canister/candid.did
module Types {

  /// Bitcoin network.
  /// `#regtest` uses the same canister ID as `#testnet` and is used for local PocketIC testing.
  public type Network = {
    #mainnet;
    #testnet;
    #regtest;
  };

  /// Amount in satoshis.
  public type Satoshi = Nat64;

  /// Fee rate in millisatoshis per byte.
  public type MillisatoshiPerByte = Nat64;

  /// A Bitcoin block hash.
  public type BlockHash = Blob;

  /// A raw Bitcoin block header (80 bytes).
  public type BlockHeader = Blob;

  /// Bitcoin block height.
  public type BlockHeight = Nat32;

  /// A Bitcoin address (e.g. P2PKH, P2WPKH, P2SH).
  public type Address = Text;

  /// A transaction output reference.
  public type OutPoint = {
    txid : Blob;
    vout : Nat32;
  };

  /// An unspent transaction output.
  public type Utxo = {
    outpoint : OutPoint;
    value : Satoshi;
    height : BlockHeight;
  };

  /// Filter for UTXO queries.
  public type UtxosFilter = {
    #min_confirmations : Nat32;
    #page : Blob;
  };

  /// Request type for `bitcoin_get_balance` / `bitcoin_get_balance_query`.
  public type GetBalanceRequest = {
    network : Network;
    address : Address;
    min_confirmations : ?Nat32;
  };

  /// Request type for `bitcoin_get_utxos` / `bitcoin_get_utxos_query`.
  public type GetUtxosRequest = {
    network : Network;
    address : Address;
    filter : ?UtxosFilter;
  };

  /// Response type for `bitcoin_get_utxos` / `bitcoin_get_utxos_query`.
  public type GetUtxosResponse = {
    utxos : [Utxo];
    tip_block_hash : BlockHash;
    tip_height : BlockHeight;
    next_page : ?Blob;
  };

  /// Request type for `bitcoin_get_current_fee_percentiles`.
  public type GetCurrentFeePercentilesRequest = {
    network : Network;
  };

  /// Request type for `bitcoin_get_block_headers`.
  public type GetBlockHeadersRequest = {
    start_height : BlockHeight;
    end_height : ?BlockHeight;
    network : Network;
  };

  /// Response type for `bitcoin_get_block_headers`.
  public type GetBlockHeadersResponse = {
    tip_height : BlockHeight;
    block_headers : [BlockHeader];
  };

  /// Request type for `bitcoin_send_transaction`.
  public type SendTransactionRequest = {
    network : Network;
    transaction : Blob;
  };

  /// Summary of Bitcoin blockchain state returned by `get_blockchain_info`.
  public type BlockchainInfo = {
    height : BlockHeight;
    block_hash : BlockHash;
    timestamp : Nat32;
    difficulty : Nat;
    utxos_length : Nat64;
  };

  /// A simple enabled/disabled flag used in canister configuration.
  public type Flag = {
    #enabled;
    #disabled;
  };

  /// Fee schedule used by the Bitcoin canister. Retrieve the current values
  /// by calling `get_config()` — do not hardcode these.
  public type Fees = {
    get_utxos_base : Nat;
    get_utxos_cycles_per_ten_instructions : Nat;
    get_utxos_maximum : Nat;
    get_balance : Nat;
    get_balance_maximum : Nat;
    get_current_fee_percentiles : Nat;
    get_current_fee_percentiles_maximum : Nat;
    send_transaction_base : Nat;
    send_transaction_per_byte : Nat;
    get_block_headers_base : Nat;
    get_block_headers_cycles_per_ten_instructions : Nat;
    get_block_headers_maximum : Nat;
  };

  /// Full canister configuration returned by `get_config()`.
  public type Config = {
    stability_threshold : Nat;
    network : Network;
    blocks_source : Principal;
    syncing : Flag;
    fees : Fees;
    api_access : Flag;
    disable_api_if_not_fully_synced : Flag;
    watchdog_canister : ?Principal;
    burn_cycles : Flag;
    lazily_evaluate_fee_percentiles : Flag;
  };

  /// Request type for `set_config`. All fields are optional — only provided
  /// fields are updated.
  public type SetConfigRequest = {
    stability_threshold : ?Nat;
    syncing : ?Flag;
    fees : ?Fees;
    api_access : ?Flag;
    disable_api_if_not_fully_synced : ?Flag;
    watchdog_canister : ??Principal;
    burn_cycles : ?Flag;
    lazily_evaluate_fee_percentiles : ?Flag;
  };

};
