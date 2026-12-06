-- Grounded in multinet-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multinet_gateUnitCostWei : Nat := 100000
def multinet_gateMaxCap : Nat := 10000
def multinet_gateDecimals : Nat := 18
inductive MultinetGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
