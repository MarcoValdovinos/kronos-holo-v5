// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosOraculoYield.sol";
contract DeployOraculo is Script {
    function run() external {
        vm.startBroadcast();
        KronosOraculoYield o = new KronosOraculoYield();
        vm.stopBroadcast();
        console.log("ORACULO:", address(o));
        console.log("CETES BPS:", o.cetesBps());
    }
}
