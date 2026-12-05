import LeanVerify.Correctness
namespace LeanVerify
def hashkey_liquid_staking_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_liquid_staking_aiMint hashkey_liquid_staking_aiInit 2 (2 * hashkey_liquid_staking_aiUnitCostWei)).isSome = true := by decide
example : hashkey_liquid_staking_aiMint { hashkey_liquid_staking_aiInit with locked := 2 } 1 hashkey_liquid_staking_aiUnitCostWei = none := by decide
example : hashkey_liquid_staking_aiAcceptOwner hashkey_liquid_staking_aiInit 0 = none := by decide
end LeanVerify
