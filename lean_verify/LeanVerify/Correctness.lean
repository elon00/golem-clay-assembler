import LeanVerify.Security
namespace LeanVerify
theorem golem_clay_assembler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : golem_clay_assemblerMint st amt val = some st') :
    st'.totalSupply <= golem_clay_assemblerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold golem_clay_assemblerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem golem_clay_assembler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : golem_clay_assemblerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold golem_clay_assemblerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
