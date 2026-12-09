// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Test.sol";
import "../src/KronosOmniOmegaAct9.sol";
contract KronosOmniOmegaAct9Test is Test {
    KronosOmniOmegaAct9 c;
    function setUp() public {
        c = new KronosOmniOmegaAct9();
    }
    function testSetNodosActivos() public {
        assertEq(c.nodosActivos(), 0);
        c.setNodosActivos(5);
        assertEq(c.nodosActivos(), 5);
        c.setNodosActivos(9);
        assertEq(c.nodosActivos(), 9);
    }
    function testSoloArquitectoPuedeSetNodos() public {
        address otro = address(0x1234);
        vm.prank(otro);
        vm.expectRevert("Solo arquitecto");
        c.setNodosActivos(1);
    }
}
