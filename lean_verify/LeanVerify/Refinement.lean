import LeanVerify.Correctness
namespace LeanVerify
def ammxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ammxMint ammxInit 2 (2 * ammxUnitCostWei)).isSome = true := by decide
example : ammxMint { ammxInit with locked := 2 } 1 ammxUnitCostWei = none := by decide
example : ammxAcceptOwner ammxInit 0 = none := by decide
end LeanVerify
