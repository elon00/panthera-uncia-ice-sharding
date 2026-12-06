-- Grounded in panthera-uncia-ice-sharding (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def panthera_uncia_ice_shardingUnitCostWei : Nat := 100000
def panthera_uncia_ice_shardingMaxCap : Nat := 10000
def panthera_uncia_ice_shardingDecimals : Nat := 18
inductive PantheraUnciaIceShardingErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
