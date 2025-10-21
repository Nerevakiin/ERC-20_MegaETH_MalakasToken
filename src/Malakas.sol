// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import { ERC20 } from "openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

contract Malakas is ERC20 {
    constructor(uint256 initialSupply) ERC20("Malakas", "MLK") {
        _mint(msg.sender, initialSupply);
    }
}
