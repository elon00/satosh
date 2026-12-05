import LeanVerify.Invariants
namespace LeanVerify
theorem satosh_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : satoshMint st amt val = none := by
  simp [satoshMint, hLock]

theorem satosh_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * satoshUnitCostWei) : satoshMint st amt val = none := by
  unfold satoshMint
  simp [Nat.not_le_of_lt hUnder]

theorem satosh_zero_owner_rejected (st : ContractState) :
    satoshAcceptOwner st 0 = none := by
  simp [satoshAcceptOwner]
end LeanVerify
