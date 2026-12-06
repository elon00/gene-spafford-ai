-- Grounded in gene-spafford-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def gene_spafford_aiUnitCostWei : Nat := 1
def gene_spafford_aiMaxCap : Nat := 10000
def gene_spafford_aiDecimals : Nat := 9
inductive GeneSpaffordAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
