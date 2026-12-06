import LeanVerify.Security
namespace LeanVerify
theorem magnetoreception_north_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : magnetoreception_northMint st amt val = some st') :
    st'.totalSupply <= magnetoreception_northMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold magnetoreception_northMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem magnetoreception_north_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : magnetoreception_northMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold magnetoreception_northMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
