// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.24;
import "forge-std/Script.sol";
import "../src/KronosHoloV5.sol";

contract Deploy is Script {
    function run() external {
        // Ahora si esta dentro del proyecto, Foundry si lo deja leer
        string memory json = vm.readFile("./prueba_onchain.json");
        bytes32 trono = vm.parseJsonBytes32(json, ".hashTrono");
        bytes32 boro = vm.parseJsonBytes32(json, ".hashBoro");
        bytes32 holo = vm.parseJsonBytes32(json, ".hashHoloV5");

        vm.startBroadcast();
        KronosHoloV5 c = new KronosHoloV5(trono, boro, holo);
        vm.stopBroadcast();
        console.log("CHIP DESPLEGADO:", address(c));
    }
}
