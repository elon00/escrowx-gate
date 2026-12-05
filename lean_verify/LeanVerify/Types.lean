-- Grounded in escrowx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escrowx_gateUnitCostWei : Nat := 100000
def escrowx_gateMaxCap : Nat := 10000
def escrowx_gateDecimals : Nat := 18
inductive EscrowxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
