#!/bin/bash

# To load the variables in the .env file
source ../../.env


######################
##### Avalanche ######
######################

forge script --chain avalanche ./contracts/scripts/DeployLineFactory.s.sol:DeployLineFactory --rpc-url $AVALANCHE_RPC_URL --etherscan-api-key $SNOWSCAN_API_KEY --broadcast --verify -vvvv
