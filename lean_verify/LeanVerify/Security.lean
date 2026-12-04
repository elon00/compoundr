import LeanVerify.Invariants
namespace LeanVerify
theorem compoundr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compoundrMint st amt val = none := by
  simp [compoundrMint, hLock]

theorem compoundr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compoundrUnitCostWei) : compoundrMint st amt val = none := by
  unfold compoundrMint
  simp [Nat.not_le_of_lt hUnder]

theorem compoundr_zero_owner_rejected (st : ContractState) :
    compoundrAcceptOwner st 0 = none := by
  simp [compoundrAcceptOwner]
end LeanVerify
