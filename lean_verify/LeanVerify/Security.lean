import LeanVerify.Invariants
namespace LeanVerify
theorem multinet_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multinet_gateMint st amt val = none := by
  simp [multinet_gateMint, hLock]

theorem multinet_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multinet_gateUnitCostWei) : multinet_gateMint st amt val = none := by
  unfold multinet_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem multinet_gate_zero_owner_rejected (st : ContractState) :
    multinet_gateAcceptOwner st 0 = none := by
  simp [multinet_gateAcceptOwner]
end LeanVerify
