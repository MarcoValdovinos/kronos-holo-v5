// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosPuenteBoro.sol";
contract DeployPuenteBoro is Script {
    function run() external {
        vm.startBroadcast();
        KronosPuenteBoro p = new KronosPuenteBoro();
        console.log("PUENTE BORO DESPLEGADO:", address(p));
        vm.stopBroadcast();
    }
}
