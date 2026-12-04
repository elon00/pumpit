import LeanVerify.Correctness
namespace LeanVerify
def pumpitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pumpitMint pumpitInit 2 (2 * pumpitUnitCostWei)).isSome = true := by decide
example : pumpitMint { pumpitInit with locked := 2 } 1 pumpitUnitCostWei = none := by decide
example : pumpitAcceptOwner pumpitInit 0 = none := by decide
end LeanVerify
