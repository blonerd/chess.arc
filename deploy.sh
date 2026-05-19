#!/bin/bash
# deploy.sh — Deploy ChessGame contract to Arc Testnet
# Usage: bash deploy.sh

set -e

source .env

echo "🚀 Deploying ChessGame to Arc Testnet..."
echo "📡 RPC: $ARC_TESTNET_RPC_URL"
echo "👛 Deployer: $(cast wallet address --private-key $PRIVATE_KEY)"
echo ""

# Check USDC balance
USDC_ADDR="0x1c7D4B196Cb0C7B01d743Fbc6116a902379C7238"
BALANCE=$(cast call $USDC_ADDR "balanceOf(address)(uint256)" $(cast wallet address --private-key $PRIVATE_KEY) --rpc-url $ARC_TESTNET_RPC_URL)
echo "💰 USDC Balance: $BALANCE (raw)"
echo ""

# Deploy
forge create contracts/ChessGame.sol:ChessGame \
  --rpc-url $ARC_TESTNET_RPC_URL \
  --private-key $PRIVATE_KEY \
  --broadcast

echo ""
echo "✅ Deployment complete!"
echo "📋 Copy the 'Deployed to:' address above and paste it into your .env as:"
echo "   NEXT_PUBLIC_CONTRACT_ADDRESS=0x..."
