import LeanVerify.Correctness
namespace LeanVerify
def brooks_subsumption_agentInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (brooks_subsumption_agentMint brooks_subsumption_agentInit 2 (2 * brooks_subsumption_agentUnitCostWei)).isSome = true := by decide
example : brooks_subsumption_agentMint { brooks_subsumption_agentInit with locked := 2 } 1 brooks_subsumption_agentUnitCostWei = none := by decide
example : brooks_subsumption_agentAcceptOwner brooks_subsumption_agentInit 0 = none := by decide
end LeanVerify
