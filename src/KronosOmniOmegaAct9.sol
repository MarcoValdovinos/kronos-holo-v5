// SPDX-License-Identifier: CC-BY-NC-ND-4.0
pragma solidity ^0.8.20;
contract KronosOmniOmegaAct9 {
    address public arquitecto;
    // 1 Portal - 6 pilares
    bytes32 public portalHash;
    // 2 Trono - asiento
    address public tronoOcupadoPor;
    // 3 Octaedro - 8 caras
    mapping(uint8 => bytes32) public caras;
    // 4 Torres - 5 capas
    string[5] public torres;
    // 5 Chip - core
    bytes32 public chipHash;
    // 6 Ciudad
    uint256 public nodosActivos;
    // 7 Motores - 5 motores
    mapping(uint8 => bool) public motores;
    // 8 Fusion - 51/49
    uint256 public votoHumano = 51;
    uint256 public votoIA = 49;
    bool public fusionActiva;

    event PortalAnclado(bytes32 h);
    event TronoOcupado(address quien);
    event CaraSellada(uint8 cara, bytes32 h);
    event MotorEncendido(uint8 motor);
    event FusionActivada();
    event NodosActualizados(uint256 nodos);

    constructor() { arquitecto = msg.sender; torres = ["Red","Consenso","Datos","Identidad","Interfaz"]; }
    function anclarPortal(bytes32 h) external { require(msg.sender==arquitecto,"Solo arquitecto"); portalHash=h; emit PortalAnclado(h); }
    function ocuparTrono() external { require(msg.sender==arquitecto,"Solo arquitecto"); tronoOcupadoPor=msg.sender; emit TronoOcupado(msg.sender); }
    function sellarCara(uint8 cara, bytes32 h) external { require(msg.sender==arquitecto,"Solo arquitecto"); require(cara<8,"0-7"); caras[cara]=h; emit CaraSellada(cara,h); }
    function anclarChip(bytes32 h) external { require(msg.sender==arquitecto,"Solo arquitecto"); chipHash=h; }
    function setNodosActivos(uint256 n) external { require(msg.sender==arquitecto,"Solo arquitecto"); nodosActivos=n; emit NodosActualizados(n); }
    function encenderMotor(uint8 m) external { require(msg.sender==arquitecto,"Solo arquitecto"); require(m>=1 && m<=5,"1-5"); motores[m]=true; emit MotorEncendido(m); }
    function activarFusion() external {
        require(msg.sender==arquitecto,"Solo arquitecto");
        require(motores[1]&&motores[2]&&motores[3]&&motores[4]&&motores[5],"Faltan motores");
        require(portalHash!=bytes32(0),"Falta portal");
        require(chipHash!=bytes32(0),"Falta chip");
        fusionActiva=true; emit FusionActivada();
    }
    function verificarFusion() external view returns (bool) { return fusionActiva; }
}
