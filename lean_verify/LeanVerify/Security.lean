import LeanVerify.Invariants
namespace LeanVerify
theorem asimov_three_laws_guard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : asimov_three_laws_guardMint st amt val = none := by
  simp [asimov_three_laws_guardMint, hLock]

theorem asimov_three_laws_guard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * asimov_three_laws_guardUnitCostWei) : asimov_three_laws_guardMint st amt val = none := by
  unfold asimov_three_laws_guardMint
  simp [Nat.not_le_of_lt hUnder]

theorem asimov_three_laws_guard_zero_owner_rejected (st : ContractState) :
    asimov_three_laws_guardAcceptOwner st 0 = none := by
  simp [asimov_three_laws_guardAcceptOwner]
end LeanVerify
