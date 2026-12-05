import LeanVerify.Invariants
namespace LeanVerify
theorem tide_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tideMint st amt val = none := by
  simp [tideMint, hLock]

theorem tide_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tideUnitCostWei) : tideMint st amt val = none := by
  unfold tideMint
  simp [Nat.not_le_of_lt hUnder]

theorem tide_zero_owner_rejected (st : ContractState) :
    tideAcceptOwner st 0 = none := by
  simp [tideAcceptOwner]
end LeanVerify
