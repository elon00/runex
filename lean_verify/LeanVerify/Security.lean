import LeanVerify.Invariants
namespace LeanVerify
theorem runex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : runexMint st amt val = none := by
  simp [runexMint, hLock]

theorem runex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * runexUnitCostWei) : runexMint st amt val = none := by
  unfold runexMint
  simp [Nat.not_le_of_lt hUnder]

theorem runex_zero_owner_rejected (st : ContractState) :
    runexAcceptOwner st 0 = none := by
  simp [runexAcceptOwner]
end LeanVerify
