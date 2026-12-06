-- Grounded in tum-private-amm-ai (contracts/TUMPAMMProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_private_amm_aiUnitCostWei : Nat := 100000
def tum_private_amm_aiMaxCap : Nat := 10000
def tum_private_amm_aiDecimals : Nat := 9
inductive TumPrivateAmmAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
