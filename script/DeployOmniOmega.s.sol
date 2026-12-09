// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosOmniOmegaAct9.sol";
contract DeployOmniOmega is Script {
    function run() external {
        vm.startBroadcast();
        KronosOmniOmegaAct9 o = new KronosOmniOmegaAct9();
        vm.stopBroadcast();
        console.log("OMNI-OMEGA:");
        console.log(address(o));
    }
}
