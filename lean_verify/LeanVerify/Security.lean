import LeanVerify.Invariants
namespace LeanVerify
theorem whispr_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : whispr_lensMint st amt val = none := by
  simp [whispr_lensMint, hLock]

theorem whispr_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * whispr_lensUnitCostWei) : whispr_lensMint st amt val = none := by
  unfold whispr_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem whispr_lens_zero_owner_rejected (st : ContractState) :
    whispr_lensAcceptOwner st 0 = none := by
  simp [whispr_lensAcceptOwner]
end LeanVerify
