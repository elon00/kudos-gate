import LeanVerify.Invariants
namespace LeanVerify
theorem kudos_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kudos_gateMint st amt val = none := by
  simp [kudos_gateMint, hLock]

theorem kudos_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kudos_gateUnitCostWei) : kudos_gateMint st amt val = none := by
  unfold kudos_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem kudos_gate_zero_owner_rejected (st : ContractState) :
    kudos_gateAcceptOwner st 0 = none := by
  simp [kudos_gateAcceptOwner]
end LeanVerify
