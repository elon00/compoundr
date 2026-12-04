import LeanVerify.Correctness
namespace LeanVerify
def compoundrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compoundrMint compoundrInit 2 (2 * compoundrUnitCostWei)).isSome = true := by decide
example : compoundrMint { compoundrInit with locked := 2 } 1 compoundrUnitCostWei = none := by decide
example : compoundrAcceptOwner compoundrInit 0 = none := by decide
end LeanVerify
