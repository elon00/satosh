import LeanVerify.Correctness
namespace LeanVerify
def satoshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (satoshMint satoshInit 2 (2 * satoshUnitCostWei)).isSome = true := by decide
example : satoshMint { satoshInit with locked := 2 } 1 satoshUnitCostWei = none := by decide
example : satoshAcceptOwner satoshInit 0 = none := by decide
end LeanVerify
