import LeanVerify.Invariants
namespace LeanVerify
theorem unification_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : unification_aiMint st amt val = none := by
  simp [unification_aiMint, hLock]

theorem unification_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * unification_aiUnitCostWei) : unification_aiMint st amt val = none := by
  unfold unification_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem unification_ai_zero_owner_rejected (st : ContractState) :
    unification_aiAcceptOwner st 0 = none := by
  simp [unification_aiAcceptOwner]
end LeanVerify
