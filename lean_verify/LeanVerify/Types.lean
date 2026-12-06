-- Grounded in brooks-subsumption-agent (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def brooks_subsumption_agentUnitCostWei : Nat := 100000
def brooks_subsumption_agentMaxCap : Nat := 10000
def brooks_subsumption_agentDecimals : Nat := 18
inductive BrooksSubsumptionAgentErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
