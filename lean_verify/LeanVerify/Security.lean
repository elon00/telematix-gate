import LeanVerify.Invariants
namespace LeanVerify
theorem telematix_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : telematix_gateMint st amt val = none := by
  simp [telematix_gateMint, hLock]

theorem telematix_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * telematix_gateUnitCostWei) : telematix_gateMint st amt val = none := by
  unfold telematix_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem telematix_gate_zero_owner_rejected (st : ContractState) :
    telematix_gateAcceptOwner st 0 = none := by
  simp [telematix_gateAcceptOwner]
end LeanVerify
