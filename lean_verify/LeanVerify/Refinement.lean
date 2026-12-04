import LeanVerify.Correctness
namespace LeanVerify
def stackxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stackxMint stackxInit 2 (2 * stackxUnitCostWei)).isSome = true := by decide
example : stackxMint { stackxInit with locked := 2 } 1 stackxUnitCostWei = none := by decide
example : stackxAcceptOwner stackxInit 0 = none := by decide
end LeanVerify
