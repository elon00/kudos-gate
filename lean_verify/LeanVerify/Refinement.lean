import LeanVerify.Correctness
namespace LeanVerify
def kudos_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kudos_gateMint kudos_gateInit 2 (2 * kudos_gateUnitCostWei)).isSome = true := by decide
example : kudos_gateMint { kudos_gateInit with locked := 2 } 1 kudos_gateUnitCostWei = none := by decide
example : kudos_gateAcceptOwner kudos_gateInit 0 = none := by decide
end LeanVerify
