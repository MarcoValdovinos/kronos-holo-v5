// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosGobernanzaMainnet.sol";
contract ProbarGobernanza2 is Script {
    // Hash fijo - KRONOS-PROP-001 - CETES 8.5% Banxico
    bytes32 constant HASH_PROP = 0x44f29f7977479ab5842acba4dbfcb307201ac4e0d0984dddaa3500d5907032f2;
    address constant GOB = 0xC17d2A5FAddD8AFd7E5B51E68e64aa1862d2A119;
    function run() external {
        vm.startBroadcast();
        KronosGobernanzaMainnet(GOB).proponer(HASH_PROP);
        KronosGobernanzaMainnet(GOB).votar(HASH_PROP, 51, 49);
        vm.stopBroadcast();
        console.log("PROPUESTO Y VOTADO 51/49 - HASH:");
        console.logBytes32(HASH_PROP);
    }
}
