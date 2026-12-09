// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.24;
import "forge-std/Test.sol";
import "../src/KronosHoloV5.sol";

contract KronosTest is Test {
    KronosHoloV5 c;
    bytes32 trono = 0x9b1e62c04675d7168aa8c3107752de68f8144ecaf1e62866d19199e0277a112c;
    bytes32 boro = 0xa9be974b073cf4a6e1b7ca51e9a7d274ccf481151b716245e3b05dea45404100;
    bytes32 holo = 0x22caf5d61983aa130a51a90705f6804cf202865d9e88faaae14d83fbc6854b2f;

    function setUp() public {
        c = new KronosHoloV5(trono, boro, holo);
    }
    function testAncla() public view {
        assertTrue(c.verificarTrono(trono));
        assertEq(c.hashBoro(), boro);
    }
    function testGobernanza5149() public {
        uint256 id = c.crearPropuesta(keccak256("CETES 8.5%"), "CETES 8.5%", "Banxico", 10000);
        c.votar(id, 51, 49);
        // 8 campos completos: hash, dato, fuente, monto, humano, ia, ejecutada, aprobada
        (bytes32 h, string memory d, string memory f, uint256 m, uint256 vh, uint256 vi, bool ej, bool ap) = c.propuestas(id);
        assertTrue(ap);
        assertEq(vh, 51);
        assertEq(vi, 49);
        c.ejecutar(id);
    }
    function testRechazaSin51() public {
        uint256 id = c.crearPropuesta(keccak256("X"), "X", "Y", 0);
        c.votar(id, 49, 51);
        vm.expectRevert("No aprobada 51/49");
        c.ejecutar(id);
    }
}
