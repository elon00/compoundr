-- Grounded in compoundr (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compoundrUnitCostWei : Nat := 100000
def compoundrMaxCap : Nat := 10000
def compoundrDecimals : Nat := 18
inductive CompoundrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
