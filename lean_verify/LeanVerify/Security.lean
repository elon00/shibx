import LeanVerify.Invariants
namespace LeanVerify
theorem shibx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shibxMint st amt val = none := by
  simp [shibxMint, hLock]

theorem shibx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shibxUnitCostWei) : shibxMint st amt val = none := by
  unfold shibxMint
  simp [Nat.not_le_of_lt hUnder]

theorem shibx_zero_owner_rejected (st : ContractState) :
    shibxAcceptOwner st 0 = none := by
  simp [shibxAcceptOwner]
end LeanVerify
