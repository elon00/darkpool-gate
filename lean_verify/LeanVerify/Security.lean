import LeanVerify.Invariants
namespace LeanVerify
theorem darkpool_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : darkpool_gateMint st amt val = none := by
  simp [darkpool_gateMint, hLock]

theorem darkpool_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * darkpool_gateUnitCostWei) : darkpool_gateMint st amt val = none := by
  unfold darkpool_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem darkpool_gate_zero_owner_rejected (st : ContractState) :
    darkpool_gateAcceptOwner st 0 = none := by
  simp [darkpool_gateAcceptOwner]
end LeanVerify
