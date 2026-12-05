import LeanVerify.Correctness
namespace LeanVerify
def darkpool_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (darkpool_gateMint darkpool_gateInit 2 (2 * darkpool_gateUnitCostWei)).isSome = true := by decide
example : darkpool_gateMint { darkpool_gateInit with locked := 2 } 1 darkpool_gateUnitCostWei = none := by decide
example : darkpool_gateAcceptOwner darkpool_gateInit 0 = none := by decide
end LeanVerify
