import LeanVerify.Security
namespace LeanVerify
theorem panthera_uncia_ice_sharding_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : panthera_uncia_ice_shardingMint st amt val = some st') :
    st'.totalSupply <= panthera_uncia_ice_shardingMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold panthera_uncia_ice_shardingMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem panthera_uncia_ice_sharding_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : panthera_uncia_ice_shardingMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold panthera_uncia_ice_shardingMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
