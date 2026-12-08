// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
import "forge-std/Script.sol";
import "../src/KronosOmniOmegaAct9.sol";
contract ActivarOmniOmega is Script {
    address constant O = 0xa9fBFF834B948cA24A24d1b5f798b0A0dDa8d1d3;
    bytes32 constant PUENTE = 0x12cd84f0798b00e282677ceb72e9326995dda3b24a257f5d51adfacc549dde2c;
    bytes32 constant VC = 0xd6faff1ef9d4afc008ea6ef979a381c3086def9af16326a53a0fa99f2fe0946d;
    bytes32 constant C0 = 0x12cd84f0798b00e282677ceb72e9326995dda3b24a257f5d51adfacc549dde2c;
    bytes32 constant C1 = 0xd6faff1ef9d4afc008ea6ef979a381c3086def9af16326a53a0fa99f2fe0946d;
    bytes32 constant C2 = 0x44f29f7977479ab5842acba4dbfcb307201ac4e0d0984dddaa3500d5907032f2;
    bytes32 constant C3 = 0x73791c972b58ef80ce4f4a2f7174123133259aa9e06bf3a9293bdecc521447d7;
    bytes32 constant C4 = 0xd50a5f3079cf58ceb92cf142995188d8d8f5c7ea47921a06919c8c7e3861f85a;
    bytes32 constant C5 = 0x97bde31d2b79cac4875cd041610d29dc7b1e6cffd37ed8511da2d3ac053d572e;
    bytes32 constant C6 = 0xf0d7adf2780514fd1cfbd83fbf74b5ea9c369dd6e4295b96e5e5b193b96be8cc;
    bytes32 constant C7 = 0x88c40898f4d359640d1c4634be11eb5d2968c57cf0b40fcc4a331e779d29d20e;
    function run() external {
        vm.startBroadcast();
        KronosOmniOmegaAct9 o = KronosOmniOmegaAct9(O);
        o.anclarPortal(PUENTE);
        o.ocuparTrono();
        o.anclarChip(VC);
        o.sellarCara(0, C0);
        o.sellarCara(1, C1);
        o.sellarCara(2, C2);
        o.sellarCara(3, C3);
        o.sellarCara(4, C4);
        o.sellarCara(5, C5);
        o.sellarCara(6, C6);
        o.sellarCara(7, C7);
        o.encenderMotor(1);
        o.encenderMotor(2);
        o.encenderMotor(3);
        o.encenderMotor(4);
        o.encenderMotor(5);
        o.activarFusion();
        vm.stopBroadcast();
        console.log("FUSION ACTIVADA");
    }
}
