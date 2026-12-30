// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

// Розмірності ефіру та ціна газу
contract EtherUnitsAndGas {
    event LogEtherUnit(string unitName, uint256 valueInWei);
    event LogGasPrice(string label, uint256 gasPriceInWei);

    constructor() {
        // Всі розмірності ефіру від wei до ETH та їх логування, виведення... ↓
        
        // 1
        uint256 oneWei = 1 wei;
        emit LogEtherUnit("1 wei", oneWei);

        // 10^3
        uint256 oneKwei = 1e3 wei;
        emit LogEtherUnit("1 kwei", oneKwei);

        // 10^6
        uint256 oneMwei = 1e6 wei;
        emit LogEtherUnit("1 mwei", oneMwei);

        // 10^9
        uint256 oneGwei = 1 gwei;
        emit LogEtherUnit("1 gwei", oneGwei);

        // 10^12 (microeth)
        uint256 oneSzabo = 1e12 wei;
        emit LogEtherUnit("1 szabo", oneSzabo);

        // 10^15 (millieth)
        uint256 oneFinney = 1e15 wei;
        emit LogEtherUnit("1 finney", oneFinney);

        // 10^18
        uint256 oneEther = 1 ether;
        emit LogEtherUnit("1 ether", oneEther);
    
        // -----------------------------------------------------------------------------

        // tx.gasprice - коли робиться деплой, у логах під  значенням 1000000000000000000 (1 ether) з'явиться ціна газу
        uint256 currGasPrice = tx.gasprice;
        emit LogGasPrice("Curr wei", currGasPrice);
    }
}