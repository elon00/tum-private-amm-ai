import LeanVerify.Security
namespace LeanVerify
theorem tum_private_amm_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tum_private_amm_aiMint st amt val = some st') :
    st'.totalSupply <= tum_private_amm_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tum_private_amm_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tum_private_amm_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tum_private_amm_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tum_private_amm_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
