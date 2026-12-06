import LeanVerify.Transitions
namespace LeanVerify
def panthera_uncia_ice_shardingSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= panthera_uncia_ice_shardingMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
