import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_liquid_staking_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_liquid_staking_aiMint st amt val = none := by
  simp [hashkey_liquid_staking_aiMint, hLock]

theorem hashkey_liquid_staking_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_liquid_staking_aiUnitCostWei) : hashkey_liquid_staking_aiMint st amt val = none := by
  unfold hashkey_liquid_staking_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_liquid_staking_ai_zero_owner_rejected (st : ContractState) :
    hashkey_liquid_staking_aiAcceptOwner st 0 = none := by
  simp [hashkey_liquid_staking_aiAcceptOwner]
end LeanVerify
