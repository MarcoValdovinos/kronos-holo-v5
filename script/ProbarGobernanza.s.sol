// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosGobernanzaMainnet.sol";
contract ProbarGobernanza is Script {
    function run() external {
        address g = vm.envAddress("GOBERNANZA");
        bytes32 h = vm.envBytes32("HASH_PROP");
        vm.startBroadcast();
        KronosGobernanzaMainnet(g).proponer(h);
        KronosGobernanzaMainnet(g).votar(h, 51, 49);
        vm.stopBroadcast();
        console.log("PROPUESTO Y VOTADO 51/49");
    }
}
