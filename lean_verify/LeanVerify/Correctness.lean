import LeanVerify.Security
namespace LeanVerify
theorem brooks_subsumption_agent_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : brooks_subsumption_agentMint st amt val = some st') :
    st'.totalSupply <= brooks_subsumption_agentMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold brooks_subsumption_agentMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem brooks_subsumption_agent_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : brooks_subsumption_agentMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold brooks_subsumption_agentMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
