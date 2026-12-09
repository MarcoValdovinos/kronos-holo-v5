// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosVCAncla.sol";
contract DeployVCAncla is Script {
    bytes32 constant H = 0xd6faff1ef9d4afc008ea6ef979a381c3086def9af16326a53a0fa99f2fe0946d;
    string constant D = "did:ethr:11155111:0xef48539cf653E44cA6C7DC0501EF768668185cdf";
    function run() external {
        vm.startBroadcast();
        KronosVCAncla a = new KronosVCAncla();
        a.anclarVC(H, D);
        vm.stopBroadcast();
        console.log("VC ANCLADA EN:");
        console.log(address(a));
        console.log("HASH:");
        console.logBytes32(H);
    }
}
