import LeanVerify.Security
namespace LeanVerify
theorem neutrino_oscillation_mesh_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : neutrino_oscillation_meshMint st amt val = some st') :
    st'.totalSupply <= neutrino_oscillation_meshMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold neutrino_oscillation_meshMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem neutrino_oscillation_mesh_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : neutrino_oscillation_meshMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold neutrino_oscillation_meshMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
