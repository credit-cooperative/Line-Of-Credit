pragma solidity ^0.8.20;

library Denominations {
    // ETH doesn't have a contract address on mainnet as it's the native currency
    // Using address(0) to represent native ETH
    address public constant ETH = 0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE;
    address public constant USD = 0x0000000000000000000000000000000000000348;
    
    // Common denomination units
    uint256 public constant WEI = 1;
    uint256 public constant GWEI = 10**9;
    uint256 public constant ETH_DECIMALS = 18;
    uint256 public constant ETH_UNIT = 10**18;  // 1 ETH = 10^18 wei
    
    // Commonly used wrapped ETH contract on mainnet
    address public constant WETH = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
}