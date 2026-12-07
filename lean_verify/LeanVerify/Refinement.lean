import LeanVerify.Correctness
namespace LeanVerify
def panthera_uncia_ice_shardingInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (panthera_uncia_ice_shardingMint panthera_uncia_ice_shardingInit 2 (2 * panthera_uncia_ice_shardingUnitCostWei)).isSome = true := by decide
example : panthera_uncia_ice_shardingMint { panthera_uncia_ice_shardingInit with locked := 2 } 1 panthera_uncia_ice_shardingUnitCostWei = none := by decide
example : panthera_uncia_ice_shardingAcceptOwner panthera_uncia_ice_shardingInit 0 = none := by decide
end LeanVerify
