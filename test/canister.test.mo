import Principal "mo:core/Principal";
import Bitcoin "../src/Bitcoin";

// ---------------------------------------------------------------------------
// Canister ID constants
// ---------------------------------------------------------------------------

assert Bitcoin.MAINNET_CANISTER_ID == "ghsi2-tqaaa-aaaan-aaaca-cai";
assert Bitcoin.TESTNET_CANISTER_ID == "g4xu7-jiaaa-aaaan-aaaaq-cai";
assert Bitcoin.REGTEST_CANISTER_ID == "g4xu7-jiaaa-aaaan-aaaaq-cai";

// Testnet and regtest share the same canister ID (local PocketIC).
assert Bitcoin.TESTNET_CANISTER_ID == Bitcoin.REGTEST_CANISTER_ID;

// Mainnet and testnet use different canister IDs.
assert Bitcoin.MAINNET_CANISTER_ID != Bitcoin.TESTNET_CANISTER_ID;

// ---------------------------------------------------------------------------
// createActor — principal correctness
// ---------------------------------------------------------------------------

let mainnetActor = Bitcoin.createActor(#mainnet);
let testnetActor = Bitcoin.createActor(#testnet);
let regtestActor = Bitcoin.createActor(#regtest);

assert Principal.toText(Principal.fromActor(mainnetActor)) == Bitcoin.MAINNET_CANISTER_ID;
assert Principal.toText(Principal.fromActor(testnetActor)) == Bitcoin.TESTNET_CANISTER_ID;
assert Principal.toText(Principal.fromActor(regtestActor)) == Bitcoin.REGTEST_CANISTER_ID;

// Testnet and regtest actors point to the same principal.
assert Principal.fromActor(testnetActor) == Principal.fromActor(regtestActor);

// Mainnet actor points to a different principal than testnet.
assert Principal.fromActor(mainnetActor) != Principal.fromActor(testnetActor);
