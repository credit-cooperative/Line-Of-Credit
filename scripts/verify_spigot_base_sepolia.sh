#!/bin/bash
set -euo pipefail

# Verify a Spigot contract on Base Sepolia
#
# Required environment variables:
#   ETHERSCAN_API_KEY - BaseScan API key

if [ -z "${ETHERSCAN_API_KEY:-}" ]; then
    echo "Error: ETHERSCAN_API_KEY is not set" >&2
    exit 1
fi

SPIGOT_ADDRESS="0x975F003729488d067d7501256EB2EF6db58A24c3"
OWNER="0xB4472E4E22cE8196a678EeDBCf217326fdEb4039"
OPERATOR="0xB4472E4E22cE8196a678EeDBCf217326fdEb4039"

forge verify-contract \
    0x975F003729488d067d7501256EB2EF6db58A24c3 \
    contracts/modules/spigot/Spigot.sol:Spigot \
    --chain base-sepolia \
    --constructor-args $(cast abi-encode "constructor(address,address)" 0xB4472E4E22cE8196a678EeDBCf217326fdEb4039 0xB4472E4E22cE8196a678EeDBCf217326fdEb4039) \
    --etherscan-api-key "$ETHERSCAN_API_KEY" \
    --libraries contracts/utils/SpigotLib.sol:SpigotLib:0x4e0d85e397114896c3366a0a9487e04916fb3a36 \
    --libraries contracts/utils/LineLib.sol:LineLib:0xf579b83e5c4a4fbedee43dd42055e6b9b39f9b6a \
    --watch
