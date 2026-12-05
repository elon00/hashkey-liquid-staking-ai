import LeanVerify.Transitions
namespace LeanVerify
def hashkey_liquid_staking_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_liquid_staking_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
