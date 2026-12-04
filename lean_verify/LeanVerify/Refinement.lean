import LeanVerify.Correctness
namespace LeanVerify
def physicxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (physicxMint physicxInit 2 (2 * physicxUnitCostWei)).isSome = true := by decide
example : physicxMint { physicxInit with locked := 2 } 1 physicxUnitCostWei = none := by decide
example : physicxAcceptOwner physicxInit 0 = none := by decide
end LeanVerify
