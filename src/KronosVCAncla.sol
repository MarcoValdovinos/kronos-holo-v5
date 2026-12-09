// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
contract KronosVCAncla {
    bytes32 public vcHash;
    string public did;
    uint256 public ancladoEn;
    address public arquitecto;
    constructor() { arquitecto = msg.sender; }
    function anclarVC(bytes32 _vcHash, string calldata _did) external {
        require(msg.sender == arquitecto, "Solo arquitecto");
        require(vcHash == bytes32(0), "Ya anclado");
        vcHash = _vcHash;
        did = _did;
        ancladoEn = block.timestamp;
    }
    function verificar(bytes32 _hash) external view returns (bool) {
        return _hash == vcHash;
    }
}
