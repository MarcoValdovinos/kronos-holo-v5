// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosPuenteBoro.sol";
contract AnclarPuente is Script {
    bytes32 constant H = 0x12cd84f0798b00e282677ceb72e9326995dda3b24a257f5d51adfacc549dde2c;
    address constant P = 0x34c09e700E9f927C67793B78513cefD1657ef6Fd;
    function run() external {
        vm.startBroadcast();
        KronosPuenteBoro(P).anclarPuente(H);
        vm.stopBroadcast();
        console.log("PUENTE ANCLADO");
    }
}
