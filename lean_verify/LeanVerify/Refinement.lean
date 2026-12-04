import LeanVerify.Correctness
namespace LeanVerify
def runexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (runexMint runexInit 2 (2 * runexUnitCostWei)).isSome = true := by decide
example : runexMint { runexInit with locked := 2 } 1 runexUnitCostWei = none := by decide
example : runexAcceptOwner runexInit 0 = none := by decide
end LeanVerify
