// SPDX-License-Identifier: CC-BY-NC-ND-4.0
// KRONOS HOLO v5 - Chip sobre el Crater
// Arquitecto: Marco Antonio Rojas Valdovinos
// Gobernanza: 51% Humano + 49% IA = 100% Gobernable
pragma solidity ^0.8.24;

contract KronosHoloV5 {
    string public sello = "MD33_0_o";
    string public titulo = "HOLO v5 - TRONO ARQUITECTO PROTECCION ACTIVOS DIGITALES";
    bytes32 public hashTrono;
    bytes32 public hashBoro;
    bytes32 public hashHoloV5;
    address public arquitecto;
    uint256 public totalPropuestas;

    struct Propuesta {
        bytes32 hashDato;
        string datoExterno;
        string fuente;
        uint256 monto;
        uint256 votosHumano; // 51%
        uint256 votosIA;     // 49%
        bool ejecutada;
        bool aprobada;
    }
    mapping(uint256 => Propuesta) public propuestas;

    event Anclado(bytes32 hashTrono, bytes32 hashBoro, bytes32 hashHolo);
    event PropuestaCreada(uint256 id, bytes32 hashDato, string dato);
    event Votado(uint256 id, uint256 humano, uint256 ia, bool aprobada);
    event Ejecutada(uint256 id);

    constructor(bytes32 _trono, bytes32 _boro, bytes32 _holo) {
        arquitecto = msg.sender;
        hashTrono = _trono;
        hashBoro = _boro;
        hashHoloV5 = _holo;
        emit Anclado(_trono, _boro, _holo);
    }

    modifier soloArquitecto() {
        require(msg.sender == arquitecto, "Solo arquitecto");
        _;
    }

    function crearPropuesta(bytes32 _hashDato, string calldata _dato, string calldata _fuente, uint256 _monto) external soloArquitecto returns (uint256) {
        totalPropuestas++;
        propuestas[totalPropuestas] = Propuesta(_hashDato, _dato, _fuente, _monto, 0, 0, false, false);
        emit PropuestaCreada(totalPropuestas, _hashDato, _dato);
        return totalPropuestas;
    }

    // Voto 51/49: humano manda, IA optimiza
    function votar(uint256 _id, uint256 _humano, uint256 _ia) external soloArquitecto {
        Propuesta storage p = propuestas[_id];
        require(!p.ejecutada, "Ya ejecutada");
        p.votosHumano = _humano;
        p.votosIA = _ia;
        // Regla: humano debe ser >=51 y total 100
        if (_humano >= 51 && _humano + _ia == 100) {
            p.aprobada = true;
        } else {
            p.aprobada = false;
        }
        emit Votado(_id, _humano, _ia, p.aprobada);
    }

    function ejecutar(uint256 _id) external soloArquitecto {
        Propuesta storage p = propuestas[_id];
        require(p.aprobada, "No aprobada 51/49");
        require(!p.ejecutada, "Ya ejecutada");
        p.ejecutada = true;
        emit Ejecutada(_id);
    }

    function verificarTrono(bytes32 _trono) external view returns (bool) {
        return _trono == hashTrono;
    }
}
