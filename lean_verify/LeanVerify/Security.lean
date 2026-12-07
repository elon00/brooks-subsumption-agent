import LeanVerify.Invariants
namespace LeanVerify
theorem brooks_subsumption_agent_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : brooks_subsumption_agentMint st amt val = none := by
  simp [brooks_subsumption_agentMint, hLock]

theorem brooks_subsumption_agent_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * brooks_subsumption_agentUnitCostWei) : brooks_subsumption_agentMint st amt val = none := by
  unfold brooks_subsumption_agentMint
  simp [Nat.not_le_of_lt hUnder]

theorem brooks_subsumption_agent_zero_owner_rejected (st : ContractState) :
    brooks_subsumption_agentAcceptOwner st 0 = none := by
  simp [brooks_subsumption_agentAcceptOwner]
end LeanVerify
