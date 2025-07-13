// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import {MockRainCollateralFactory} from "../mock/Rain/MockRainCollateralFactory.sol";
import {MockRainCollateral} from "../mock/Rain/MockRainCollateral.sol";

contract DeployMockRainFactory is Script {
    function run() external {
        // Load constructor arguments from environment variables
        address arg1 = 0xf44B95991CaDD73ed769454A03b3820997f00873;
        

        // Load the private key from environment variables
        // uint256 deployerPrivateKey = vm.envUint("BASE_PRIVATE_KEY");
        uint256 deployerPrivateKey = vm.envUint("BASE_PRIVATE_KEY");

        // Start broadcasting transactions
        vm.startBroadcast(deployerPrivateKey);

        // Deploy the Spigot contract with the provided constructor arguments
        MockRainCollateralFactory mockRainCollateralFactory = new MockRainCollateralFactory(arg1, arg1);
        MockRainCollateral mockRainCollateral = new MockRainCollateral(arg1, address(mockRainCollateralFactory));

        // Stop broadcasting transactions
        vm.stopBroadcast();
    }
}
