import LeanVerify.Invariants
namespace LeanVerify
theorem panthera_uncia_ice_sharding_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : panthera_uncia_ice_shardingMint st amt val = none := by
  simp [panthera_uncia_ice_shardingMint, hLock]

theorem panthera_uncia_ice_sharding_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * panthera_uncia_ice_shardingUnitCostWei) : panthera_uncia_ice_shardingMint st amt val = none := by
  unfold panthera_uncia_ice_shardingMint
  simp [Nat.not_le_of_lt hUnder]

theorem panthera_uncia_ice_sharding_zero_owner_rejected (st : ContractState) :
    panthera_uncia_ice_shardingAcceptOwner st 0 = none := by
  simp [panthera_uncia_ice_shardingAcceptOwner]
end LeanVerify
