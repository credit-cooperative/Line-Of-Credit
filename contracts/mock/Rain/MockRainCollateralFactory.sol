// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.17;
import "openzeppelin/access/Ownable.sol";
import "./MockRainCollateral.sol";

contract MockRainCollateralFactory is Ownable {

    address public controller;

    event CollateralContractCreated(address indexed collateralAddress, string name, address indexed user);

    constructor(address initialOwner, address _controller) Ownable(initialOwner) {
        controller = _controller;
    }

    function createCollateralContract(string calldata _name, address _user) external onlyOwner returns (address) {
        MockRainCollateral collateral = new MockRainCollateral(_user, address(this));
        emit CollateralContractCreated(address(collateral), _name, _user);
        return address(collateral);
    }
}