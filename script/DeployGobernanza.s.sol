// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosGobernanzaMainnet.sol";
contract DeployGobernanza is Script {
    function run() external {
        address f1 = vm.envAddress("F1");
        address f2 = vm.envAddress("F2");
        address f3 = vm.envAddress("F3");
        vm.startBroadcast();
        KronosGobernanzaMainnet g = new KronosGobernanzaMainnet([f1, f2, f3]);
        console.log("GOBERNANZA DESPLEGADA:", address(g));
        vm.stopBroadcast();
    }
}
