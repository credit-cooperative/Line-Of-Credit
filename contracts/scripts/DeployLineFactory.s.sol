// SPDX-License-Identifier: GPL-3.0
// Copyright: https://github.com/credit-cooperative/Line-Of-Credit/blob/master/COPYRIGHT.md

 pragma solidity ^0.8.16;

import {Script, console} from "../../lib/forge-std/src/Script.sol";
import {ModuleFactory} from "../modules/factories/ModuleFactory.sol";
import {LineFactory} from "../modules/factories/LineFactory.sol";

contract DeployLineFactory is Script {

    address constant ARBITER = 0xB4472E4E22cE8196a678EeDBCf217326fdEb4039;
    address constant ORACLE = 0x6373c5BeAD0F67A17f53633cdCBF5248Ef882AEB;
    address payable constant SWAP_TARGET = payable(0x0000000000005E88410CcDFaDe4a5EfaE4b49562);

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        ModuleFactory moduleFactory = new ModuleFactory();
        console.log("ModuleFactory deployed at:", address(moduleFactory));

        LineFactory lineFactory = new LineFactory(address(moduleFactory), ARBITER, ORACLE, SWAP_TARGET);
        console.log("LineFactory deployed at:", address(lineFactory));

        vm.stopBroadcast();
    }
}
