-- Grounded in donald-trump-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def donald_trump_aiUnitCostWei : Nat := 1
def donald_trump_aiMaxCap : Nat := 10000
def donald_trump_aiDecimals : Nat := 9
inductive DonaldTrumpAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
