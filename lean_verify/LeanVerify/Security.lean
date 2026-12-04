import LeanVerify.Invariants
namespace LeanVerify
theorem ammx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ammxMint st amt val = none := by
  simp [ammxMint, hLock]

theorem ammx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ammxUnitCostWei) : ammxMint st amt val = none := by
  unfold ammxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ammx_zero_owner_rejected (st : ContractState) :
    ammxAcceptOwner st 0 = none := by
  simp [ammxAcceptOwner]
end LeanVerify
