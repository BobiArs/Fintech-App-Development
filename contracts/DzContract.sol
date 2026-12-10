// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

contract DzContract {
    event LogStr(string);

    constructor() {
        emit LogStr("Hello World!");
    }
}