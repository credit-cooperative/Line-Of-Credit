// SPDX-License-Identifier: GPL-3.0
// Copyright: https://github.com/credit-cooperative/Line-Of-Credit/blob/master/COPYRIGHT.md

 pragma solidity ^0.8.16;

import {Script} from "../../lib/forge-std/src/Script.sol";
import {Spigot} from "../modules/spigot/Spigot.sol";

contract DeploySpigot is Script {

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("AVALANCHE_PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        Spigot spigot = new Spigot(0xC1aF21b9f237E3332843F63364A1599Aa722947c, 0xC1aF21b9f237E3332843F63364A1599Aa722947c);

        vm.stopBroadcast();
    }
}
