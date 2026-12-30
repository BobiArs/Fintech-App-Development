// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;


// Курс і розмірності ефіру. Змінні та типи даних. Перетворення типів. Числові, логічні типи.
contract DataTypesLogger {
    event LogUint(string varName, uint256 val);
    event LogInt(string varName, int256 val);

    constructor() {
        // 1. Збереження температури в градусах Цельсія, яка може бути від -50 до +150
        int16 celsiusTemp = -15;
        emit LogInt("celsiusTemp", celsiusTemp);

        // 2. К-ті користувачів - Максимум очікується до 1 000 000 користувачів.
        uint24 userCount = 850_000;
        emit LogUint("userCount", userCount);

        // 3. Баланс токенів - Баланс може бути дуже великий (до 10^27).
        uint96 tokenBal = 1e27;
        emit LogUint("tokenBal", tokenBal);

        // 4. Вік користувача - від 0 до 130
        uint8 userAge = 24;
        emit LogUint("userAge", userAge);

        // 5. Рейтинг (може бути негативний) - від -100 до +100
        int8 userRat = -42;
        emit LogInt("userRat", userRat);
    }
}