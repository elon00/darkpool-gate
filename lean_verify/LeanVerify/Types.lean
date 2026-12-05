-- Grounded in darkpool-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def darkpool_gateUnitCostWei : Nat := 100000
def darkpool_gateMaxCap : Nat := 10000
def darkpool_gateDecimals : Nat := 18
inductive DarkpoolGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
