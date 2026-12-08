// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
contract KronosManifiestoAncla {
    bytes32 public manifiestoHash;
    address public arquitecto;
    string public citacion;
    string public licencia;
    uint256 public fechaManifiesto;
    constructor(bytes32 _h) {
        manifiestoHash = _h;
        arquitecto = msg.sender;
        citacion = "Marco Antonio Rojas Valdovinos - KRONOS 2026";
        licencia = "CC BY-NC-ND 4.0";
        fechaManifiesto = 1784044800;
    }
    function verificar(bytes32 h) external view returns (bool) {
        return h == manifiestoHash;
    }
}
