# Sui Time-Locked Vault

A smart contract implemented in Move for the Sui Blockchain that allows users to lock SUI tokens for a specific duration. The funds are held securely in a personal Vault object and can only be withdrawn after the specified time has passed.

## Features
- **Time-Bound Security**: Uses the on-chain `sui::clock` to enforce lock periods.
- **Owned Vaults**: Each deposit creates a unique `Vault` object owned by the depositor.
- **Balance Management**: Demonstrates the use of `sui::balance` for internal asset storage.

## Technical Overview
- **Language**: Move 2024
- **Network**: Sui Testnet
- **Key Concepts**: Object Ownership, Time-based Logic, Balance/Coin conversion.

## How to Interact (CLI)

### 1. Lock Funds
To lock a specific amount of SUI (e.g., 1 SUI = 1,000,000,000 MIST) for 5 minutes (300,000 ms):

sui client call --package 0x43fac6571c223e7f7dd7d362f989d8909f5b793fd223f9b222caf5585dfa1eb1 --module time_vault --function lock_funds --args <COIN_OBJECT_ID> 300000 0x6 --gas-budget 10000000

*Note: 0x6 is the shared object ID for the Sui System Clock.*

### 2. Withdraw Funds
Once the lock period expires, you can destroy the vault and reclaim your SUI:

sui client call --package 0x43fac6571c223e7f7dd7d362f989d8909f5b793fd223f9b222caf5585dfa1eb1 --module time_vault --function withdraw --args <VAULT_OBJECT_ID> 0x6 --gas-budget 10000000

## Deployment Details
- **Package ID**: 0x43fac6571c223e7f7dd7d362f989d8909f5b793fd223f9b222caf5585dfa1eb1
- **UpgradeCap**: 0xa46733bd0dc1f1981d449b088c7ac47e6d66a253e57e383215e5f66de97e68bb