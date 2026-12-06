import LeanVerify.Correctness
namespace LeanVerify
def telematix_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (telematix_gateMint telematix_gateInit 2 (2 * telematix_gateUnitCostWei)).isSome = true := by decide
example : telematix_gateMint { telematix_gateInit with locked := 2 } 1 telematix_gateUnitCostWei = none := by decide
example : telematix_gateAcceptOwner telematix_gateInit 0 = none := by decide
end LeanVerify
