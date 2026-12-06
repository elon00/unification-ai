import LeanVerify.Correctness
namespace LeanVerify
def unification_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (unification_aiMint unification_aiInit 2 (2 * unification_aiUnitCostWei)).isSome = true := by decide
example : unification_aiMint { unification_aiInit with locked := 2 } 1 unification_aiUnitCostWei = none := by decide
example : unification_aiAcceptOwner unification_aiInit 0 = none := by decide
end LeanVerify
