// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosManifiestoAncla.sol";
contract DeployManifiesto is Script {
    function run() external {
        bytes32 h = vm.parseBytes32("0x5b01530ff0f4eabf59b073678d74c740829cc3bb24c2ed47f49fcd798fdaffa1");
        vm.startBroadcast();
        KronosManifiestoAncla m = new KronosManifiestoAncla(h);
        vm.stopBroadcast();
        console.log("MANIFIESTO ANCLA:");
        console.log(address(m));
        console.log(m.verificar(h));
    }
}
