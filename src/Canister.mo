/// Actor type and factory for the ICP Bitcoin canister.
///
/// Official Candid: https://github.com/dfinity/bitcoin-canister/blob/master/canister/candid.did
/// ICP Bitcoin docs: https://docs.internetcomputer.org/guides/chain-fusion/bitcoin
import Types "Types";

module {

  /// Mainnet Bitcoin canister principal.
  public let MAINNET_CANISTER_ID : Text = "ghsi2-tqaaa-aaaan-aaaca-cai";

  /// Testnet Bitcoin canister principal.
  public let TESTNET_CANISTER_ID : Text = "g4xu7-jiaaa-aaaan-aaaaq-cai";

  /// Regtest Bitcoin canister principal (same as testnet; used in local PocketIC).
  public let REGTEST_CANISTER_ID : Text = "g4xu7-jiaaa-aaaan-aaaaq-cai";

  /// The typed actor interface for the ICP Bitcoin canister.
  ///
  /// For a custom deployment use:
  /// ```motoko
  /// actor("your-canister-id") : Canister.Bitcoin
  /// ```
  public type Bitcoin = actor {
    /// Returns the balance of a Bitcoin address (update call).
    bitcoin_get_balance : (Types.GetBalanceRequest) -> async Types.Satoshi;

    /// Returns the balance of a Bitcoin address (query call — faster but not certified).
    bitcoin_get_balance_query : query (Types.GetBalanceRequest) -> async Types.Satoshi;

    /// Returns the UTXOs of a Bitcoin address (update call).
    bitcoin_get_utxos : (Types.GetUtxosRequest) -> async Types.GetUtxosResponse;

    /// Returns the UTXOs of a Bitcoin address (query call — faster but not certified).
    bitcoin_get_utxos_query : query (Types.GetUtxosRequest) -> async Types.GetUtxosResponse;

    /// Returns the 100 fee percentiles measured in millisatoshi/byte over the
    /// last 10 000 transactions within the Bitcoin network.
    bitcoin_get_current_fee_percentiles : (Types.GetCurrentFeePercentilesRequest) -> async [Types.MillisatoshiPerByte];

    /// Returns Bitcoin block headers in the given height range.
    bitcoin_get_block_headers : (Types.GetBlockHeadersRequest) -> async Types.GetBlockHeadersResponse;

    /// Sends a raw Bitcoin transaction to the network.
    bitcoin_send_transaction : (Types.SendTransactionRequest) -> async ();

    /// Returns the current canister configuration, including the `fees` record.
    /// Always call this before estimating cycle costs.
    get_config : query () -> async Types.Config;

    /// Updates canister configuration (admin only). All fields are optional.
    set_config : (Types.SetConfigRequest) -> async ();

    /// Returns a summary of the current Bitcoin blockchain state tracked by
    /// this canister.
    get_blockchain_info : query () -> async Types.BlockchainInfo;
  };

  /// Returns the Bitcoin canister actor for the given network using the
  /// well-known, default canister IDs.
  ///
  /// ```motoko
  /// let bitcoin = Canister.createActor(#testnet);
  /// let config = await bitcoin.get_config();
  /// let fees = config.fees;
  /// ```
  ///
  /// For custom deployments supply the principal directly:
  /// ```motoko
  /// let bitcoin = actor("your-id") : Canister.Bitcoin;
  /// ```
  public func createActor(network : Types.Network) : Bitcoin {
    let id = switch network {
      case (#mainnet) MAINNET_CANISTER_ID;
      case (#testnet) TESTNET_CANISTER_ID;
      case (#regtest) REGTEST_CANISTER_ID;
    };
    actor (id) : Bitcoin;
  };

};
