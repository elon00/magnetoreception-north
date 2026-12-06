import LeanVerify.Invariants
namespace LeanVerify
theorem magnetoreception_north_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : magnetoreception_northMint st amt val = none := by
  simp [magnetoreception_northMint, hLock]

theorem magnetoreception_north_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * magnetoreception_northUnitCostWei) : magnetoreception_northMint st amt val = none := by
  unfold magnetoreception_northMint
  simp [Nat.not_le_of_lt hUnder]

theorem magnetoreception_north_zero_owner_rejected (st : ContractState) :
    magnetoreception_northAcceptOwner st 0 = none := by
  simp [magnetoreception_northAcceptOwner]
end LeanVerify
