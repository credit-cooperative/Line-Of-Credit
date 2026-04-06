#!/bin/bash
set -euo pipefail

# Deploy ModuleFactory + LineFactory to Base Sepolia using Foundry script
#
# Required environment variables:
#   PRIVATE_KEY           - deployer private key
#   BASE_SEPOLIA_RPC_URL  - RPC endpoint for Base Sepolia
#
# Optional environment variables:
#   ETHERSCAN_API_KEY     - for contract verification (omit to skip)
source ../.env

for var in PRIVATE_KEY BASE_SEPOLIA_RPC_URL; do
    if [ -z "${!var:-}" ]; then
        echo "Error: $var is not set" >&2
        exit 1
    fi
done

VERIFY_FLAGS=""
if [ -n "${ETHERSCAN_API_KEY:-}" ]; then
    VERIFY_FLAGS="--verify --etherscan-api-key $ETHERSCAN_API_KEY"
fi

forge script \
    contracts/scripts/DeployLineFactory.s.sol:DeployLineFactory \
    --rpc-url "$BASE_SEPOLIA_RPC_URL" \
    --broadcast \
    -vvvv \
    $VERIFY_FLAGS
