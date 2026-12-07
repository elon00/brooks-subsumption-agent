import LeanVerify.State
namespace LeanVerify
def brooks_subsumption_agentMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * brooks_subsumption_agentUnitCostWei then none
  else if st.totalSupply + amount > brooks_subsumption_agentMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def brooks_subsumption_agentAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
