-- Grounded in hashkey-liquid-staking-ai (contracts/HKSTAKEProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_liquid_staking_aiUnitCostWei : Nat := 100000
def hashkey_liquid_staking_aiMaxCap : Nat := 10000
def hashkey_liquid_staking_aiDecimals : Nat := 9
inductive HashkeyLiquidStakingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
