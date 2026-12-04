import LeanVerify.Invariants
namespace LeanVerify
theorem ohm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ohmMint st amt val = none := by
  simp [ohmMint, hLock]

theorem ohm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ohmUnitCostWei) : ohmMint st amt val = none := by
  unfold ohmMint
  simp [Nat.not_le_of_lt hUnder]

theorem ohm_zero_owner_rejected (st : ContractState) :
    ohmAcceptOwner st 0 = none := by
  simp [ohmAcceptOwner]
end LeanVerify
