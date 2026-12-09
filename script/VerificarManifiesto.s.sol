// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosManifiestoAncla.sol";

contract VerificarManifiesto is Script {
    function run() external view {
        // Dirección del contrato desplegado en Sepolia
        KronosManifiestoAncla m = KronosManifiestoAncla(0xc0D0CD026E950e9c71B18FE3cB4658A82f0dE5DC);
        
        // Hash REAL de tu manifiesto (sin el texto de "STRIPPED")
        bytes32 h = 0x5b01530ff0f4eabf59b073678d74c740829cc3bb24c2ed47f49fcd798fdaffa1;
        
        console.log("Verificando hash en el contrato...");
        console.log(m.verificar(h)); // Debe imprimir true
        console.log("Hash guardado en el contrato:");
        console.logBytes32(m.manifiestoHash());
    }
}
