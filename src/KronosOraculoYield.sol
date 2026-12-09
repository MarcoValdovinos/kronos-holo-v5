// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
contract KronosOraculoYield {
    uint256 public cetesBps = 850; // 8.5% CETES
    uint256 public actualizadoEn;
    address public arquitecto;
    event TasaActualizada(uint256 bps, uint256 timestamp);
    constructor() { arquitecto = msg.sender; actualizadoEn = block.timestamp; }
    function actualizarTasa(uint256 _bps) external {
        require(msg.sender == arquitecto, "Solo arquitecto");
        require(_bps <= 2000, "Max 20%");
        cetesBps = _bps;
        actualizadoEn = block.timestamp;
        emit TasaActualizada(_bps, block.timestamp);
    }
    function calcularYield(uint256 principal, uint256 dias) external view returns (uint256) {
        return (principal * cetesBps * dias) / (10000 * 365);
    }
}
