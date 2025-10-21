// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {Malakas} from "../src/Malakas.sol";
import {console} from "forge-std/console.sol";

contract MalakasScript is Script {
    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        // Deploy with 1,000,000 tokens (18 decimals)
        Malakas malakas = new Malakas(1_000_000 * 10 ** 18);

        vm.stopBroadcast();

        console.log("Malakas deployed to:", address(malakas));
    }
}
