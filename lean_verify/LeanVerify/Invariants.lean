import LeanVerify.Transitions
namespace LeanVerify
def brooks_subsumption_agentSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= brooks_subsumption_agentMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
