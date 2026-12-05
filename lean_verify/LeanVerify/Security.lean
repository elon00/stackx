import LeanVerify.Invariants
namespace LeanVerify
theorem stackx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stackxMint st amt val = none := by
  simp [stackxMint, hLock]

theorem stackx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stackxUnitCostWei) : stackxMint st amt val = none := by
  unfold stackxMint
  simp [Nat.not_le_of_lt hUnder]

theorem stackx_zero_owner_rejected (st : ContractState) :
    stackxAcceptOwner st 0 = none := by
  simp [stackxAcceptOwner]
end LeanVerify
