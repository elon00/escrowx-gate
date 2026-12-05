import LeanVerify.Correctness
namespace LeanVerify
def escrowx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escrowx_gateMint escrowx_gateInit 2 (2 * escrowx_gateUnitCostWei)).isSome = true := by decide
example : escrowx_gateMint { escrowx_gateInit with locked := 2 } 1 escrowx_gateUnitCostWei = none := by decide
example : escrowx_gateAcceptOwner escrowx_gateInit 0 = none := by decide
end LeanVerify
