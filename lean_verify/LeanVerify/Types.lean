-- Grounded in catholic-fathers-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def catholic_fathers_aiUnitCostWei : Nat := 1
def catholic_fathers_aiMaxCap : Nat := 10000
def catholic_fathers_aiDecimals : Nat := 9
inductive CatholicFathersAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
