import LeanVerify.Invariants
namespace LeanVerify
theorem idgate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : idgateMint st amt val = none := by
  simp [idgateMint, hLock]

theorem idgate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * idgateUnitCostWei) : idgateMint st amt val = none := by
  unfold idgateMint
  simp [Nat.not_le_of_lt hUnder]

theorem idgate_zero_owner_rejected (st : ContractState) :
    idgateAcceptOwner st 0 = none := by
  simp [idgateAcceptOwner]
end LeanVerify
