import LeanVerify.Correctness
namespace LeanVerify
def soarxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (soarxMint soarxInit 2 (2 * soarxUnitCostWei)).isSome = true := by decide
example : soarxMint { soarxInit with locked := 2 } 1 soarxUnitCostWei = none := by decide
example : soarxAcceptOwner soarxInit 0 = none := by decide
end LeanVerify
