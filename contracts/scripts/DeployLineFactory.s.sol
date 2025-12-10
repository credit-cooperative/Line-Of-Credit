// SPDX-License-Identifier: GPL-3.0
// Copyright: https://github.com/credit-cooperative/Line-Of-Credit/blob/master/COPYRIGHT.md

 pragma solidity ^0.8.16;

import {Script} from "../../lib/forge-std/src/Script.sol";
import {LineFactory} from "../modules/factories/LineFactory.sol";
import {ModuleFactory} from "../modules/factories/ModuleFactory.sol";

contract DeployLineFactory is Script {

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("AVALANCHE_PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        // Deploy ModuleFactory first
        ModuleFactory moduleFactory = new ModuleFactory();

        // Constructor arguments - fill these in before deploying
        address arbiter = address(0xC1aF21b9f237E3332843F63364A1599Aa722947c);       // Address of the arbiter
        address oracle = address(0xB8c1BF0967137a511bf3ca8af517b3Ce6d6CE4b7);        // Address of the oracle
        address payable swapTarget = payable(address(0x0000000000001fF3684f28c67538d4D072C22734)); // Address of the swap target

        LineFactory lineFactory = new LineFactory(
            address(moduleFactory),
            arbiter,
            oracle,
            swapTarget
        );

        vm.stopBroadcast();
    }
}
