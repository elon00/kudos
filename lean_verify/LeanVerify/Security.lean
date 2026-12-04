import LeanVerify.Invariants
namespace LeanVerify
theorem kudos_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kudosMint st amt val = none := by
  simp [kudosMint, hLock]

theorem kudos_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kudosUnitCostWei) : kudosMint st amt val = none := by
  unfold kudosMint
  simp [Nat.not_le_of_lt hUnder]

theorem kudos_zero_owner_rejected (st : ContractState) :
    kudosAcceptOwner st 0 = none := by
  simp [kudosAcceptOwner]
end LeanVerify
