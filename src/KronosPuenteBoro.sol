// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
contract KronosPuenteBoro {
    bytes32 public bridgeHash;
    uint256 public ancladoEn;
    address public arquitecto;
    constructor() { arquitecto = msg.sender; }
    function anclarPuente(bytes32 _bridgeHash) external {
        require(msg.sender == arquitecto, "Solo arquitecto");
        require(bridgeHash == bytes32(0), "Ya anclado");
        bridgeHash = _bridgeHash;
        ancladoEn = block.timestamp;
    }
    function verificar(bytes32 _hash) external view returns (bool) {
        return _hash == bridgeHash;
    }
}
