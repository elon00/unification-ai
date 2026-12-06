-- Grounded in unification-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def unification_aiUnitCostWei : Nat := 1
def unification_aiMaxCap : Nat := 10000
def unification_aiDecimals : Nat := 9
inductive UnificationAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
