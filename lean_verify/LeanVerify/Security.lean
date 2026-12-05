import LeanVerify.Invariants
namespace LeanVerify
theorem escrowx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escrowx_gateMint st amt val = none := by
  simp [escrowx_gateMint, hLock]

theorem escrowx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escrowx_gateUnitCostWei) : escrowx_gateMint st amt val = none := by
  unfold escrowx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem escrowx_gate_zero_owner_rejected (st : ContractState) :
    escrowx_gateAcceptOwner st 0 = none := by
  simp [escrowx_gateAcceptOwner]
end LeanVerify
