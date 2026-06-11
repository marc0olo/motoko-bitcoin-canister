import Principal "mo:core/Principal";
import Canister "../src/Canister";

// ---------------------------------------------------------------------------
// Canister ID constants
// ---------------------------------------------------------------------------

assert Canister.MAINNET_CANISTER_ID == "ghsi2-tqaaa-aaaan-aaaca-cai";
assert Canister.TESTNET_CANISTER_ID == "g4xu7-jiaaa-aaaan-aaaaq-cai";
assert Canister.REGTEST_CANISTER_ID == "g4xu7-jiaaa-aaaan-aaaaq-cai";

// Testnet and regtest share the same canister ID (local PocketIC).
assert Canister.TESTNET_CANISTER_ID == Canister.REGTEST_CANISTER_ID;

// Mainnet and testnet use different canister IDs.
assert Canister.MAINNET_CANISTER_ID != Canister.TESTNET_CANISTER_ID;

// ---------------------------------------------------------------------------
// createActor — principal correctness
// ---------------------------------------------------------------------------

let mainnetActor = Canister.createActor(#mainnet);
let testnetActor = Canister.createActor(#testnet);
let regtestActor = Canister.createActor(#regtest);

assert Principal.toText(Principal.fromActor(mainnetActor)) == Canister.MAINNET_CANISTER_ID;
assert Principal.toText(Principal.fromActor(testnetActor)) == Canister.TESTNET_CANISTER_ID;
assert Principal.toText(Principal.fromActor(regtestActor)) == Canister.REGTEST_CANISTER_ID;

// Testnet and regtest actors point to the same principal.
assert Principal.fromActor(testnetActor) == Principal.fromActor(regtestActor);

// Mainnet actor points to a different principal than testnet.
assert Principal.fromActor(mainnetActor) != Principal.fromActor(testnetActor);
