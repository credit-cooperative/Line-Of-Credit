#!/bin/bash

# To load the variables in the .env file
source ../../.env


######################
##### Avalanche ######
######################

forge script --chain avalanche ./contracts/scripts/DeployLineFactory.s.sol:DeployLineFactory --rpc-url $AVALANCHE_RPC_URL --verifier etherscan --verifier-url $ETHERSCAN_VERIFIER_URL --etherscan-api-key $ETHERSCAN_API_KEY --broadcast --verify -vvvv

forge script --chain avalanche ./contracts/scripts/DeploySpigot.s.sol:DeploySpigot --rpc-url $AVALANCHE_RPC_URL --verifier etherscan --verifier-url $ETHERSCAN_VERIFIER_URL --etherscan-api-key $ETHERSCAN_API_KEY --broadcast --verify -vvvv