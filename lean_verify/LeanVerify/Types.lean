-- Grounded in idgate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def idgateUnitCostWei : Nat := 100000
def idgateMaxCap : Nat := 10000
def idgateDecimals : Nat := 18
inductive IdgateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
