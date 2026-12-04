import LeanVerify.Security
namespace LeanVerify
theorem shibx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : shibxMint st amt val = some st') :
    st'.totalSupply <= shibxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold shibxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem shibx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : shibxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold shibxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
