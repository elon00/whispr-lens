import LeanVerify.Correctness
namespace LeanVerify
def whispr_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (whispr_lensMint whispr_lensInit 2 (2 * whispr_lensUnitCostWei)).isSome = true := by decide
example : whispr_lensMint { whispr_lensInit with locked := 2 } 1 whispr_lensUnitCostWei = none := by decide
example : whispr_lensAcceptOwner whispr_lensInit 0 = none := by decide
end LeanVerify
