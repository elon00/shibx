import LeanVerify.Correctness
namespace LeanVerify
def shibxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shibxMint shibxInit 2 (2 * shibxUnitCostWei)).isSome = true := by decide
example : shibxMint { shibxInit with locked := 2 } 1 shibxUnitCostWei = none := by decide
example : shibxAcceptOwner shibxInit 0 = none := by decide
end LeanVerify
