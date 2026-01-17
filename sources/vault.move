module event_system::time_vault {
    use sui::object::{Self, UID};
    use sui::tx_context::{Self, TxContext};
    use sui::balance::{Self, Balance};
    use sui::coin::{Self, Coin};
    use sui::sui::SUI;
    use sui::clock::{Self, Clock};
    use sui::transfer;

    /// Error code for when someone tries to withdraw before the unlock time
    const EVaultStillLocked: u64 = 0;

    /// The Vault object that holds the funds
    public struct Vault has key {
        id: UID,
        owner: address,
        funds: Balance<SUI>,
        unlock_time_ms: u64
    }

    /// Function to deposit SUI and lock it until a specific timestamp
    public entry fun lock_funds(
        payment: Coin<SUI>,
        lock_duration_ms: u64,
        clock: &Clock,
        ctx: &mut TxContext
    ) {
        let sender = tx_context::sender(ctx);
        let unlock_timestamp = clock::timestamp_ms(clock) + lock_duration_ms;

        let vault = Vault {
            id: object::new(ctx),
            owner: sender,
            funds: coin::into_balance(payment),
            unlock_time_ms: unlock_timestamp
        };

        // We transfer the vault to the sender (Owned Object)
        transfer::transfer(vault, sender);
    }

    /// Function to withdraw funds after the time has passed
    public entry fun withdraw(
        vault: Vault,
        clock: &Clock,
        ctx: &mut TxContext
    ) {
        let Vault { id, owner, funds, unlock_time_ms } = vault;
        
        // Verify if the current time is greater than the unlock time
        assert!(clock::timestamp_ms(clock) >= unlock_time_ms, EVaultStillLocked);

        let coin = coin::from_balance(funds, ctx);
        transfer::public_transfer(coin, owner);
        
        // Delete the vault object
        object::delete(id);
    }
}